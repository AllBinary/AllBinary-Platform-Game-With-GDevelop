;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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

(defclass GDUtil (JObject)
  ((f_commonSeps :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_randomFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_globalsGameTickTimeDelayHelper :initform nil)
   (f_adaptResolution :initform nil)
   (f_resizeMode :initform nil)
   (f_resolutionWidth :initform 0)
   (f_resolutionHeight :initform 0)
   (f_currentSceneName :initform nil)
   (f_fStringMaker :initform nil)))

(defvar GDUtil.jcell_instance :jnone)
(defun GDUtil.jstatic_instance ()
  (when (eq GDUtil.jcell_instance :jnone) (setf GDUtil.jcell_instance (GDUtil.jnew_0)))
  GDUtil.jcell_instance)
(defun (setf GDUtil.jstatic_instance) (value) (setf GDUtil.jcell_instance value))

(defun GDUtil.jnew_0 ()
  (let ((this (make-instance 'GDUtil)))
    (GDUtil.jinit_0 this)
    this))

(defun GDUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_randomFactory) (MyRandomFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_globalsGameTickTimeDelayHelper) (GameTickTimeDelayHelper.jnew_1 (JR.currentTimeMillis)))
    
    (setf (slot-value this 'f_resizeMode) "")
    
    
    (setf (slot-value this 'f_currentSceneName) "")
    (setf (slot-value this 'f_fStringMaker) (StringMaker.jnew_0))
  this)

    
(defun GDUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_TimeDelta_0) (defgeneric jm_TimeDelta_0 (this)))
(defmethod jm_TimeDelta_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (* (coerce (slot-value (JR.lexicalField this 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta) 'double-float) .001d0)))))

    
(unless (fboundp 'jm_setAdaptResolution_3) (defgeneric jm_setAdaptResolution_3 (this p1 p2 p3)))
(defmethod jm_setAdaptResolution_3 ((this GDUtil) _enabled _projectWidth _projectHeight)
  (declare (ignorable this _enabled _projectWidth _projectHeight))
  (let ()
    (block jreturn
        (if (and _enabled (= (JR.lexicalField this 'f_resolutionWidth) 0))
            (progn
            (jm_setResolution_2 this _projectWidth _projectHeight)))
        (setf (JR.lexicalField this 'f_adaptResolution) _enabled))))

    
(unless (fboundp 'jm_setResizeMode_1) (defgeneric jm_setResizeMode_1 (this p1)))
(defmethod jm_setResizeMode_1 ((this GDUtil) _mode)
  (declare (ignorable this _mode))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_resizeMode) _mode))))

    
(unless (fboundp 'jm_mouseInsideCanvas_0) (defgeneric jm_mouseInsideCanvas_0 (this)))
(defmethod jm_mouseInsideCanvas_0 ((this GDUtil))
  (declare (ignorable this))
  (let (_x _y)
  (declare (ignorable _x _y))
    (block jreturn
        (setf _x (jm_MouseX_0 this))
        (setf _y (jm_MouseY_0 this))
        (return-from jreturn (and (and (and (>= _x 0) (>= _y 0)) (< _x (jm_ScreenWidth_0 this))) (< _y (jm_getLastHeight_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton))))))))

    
(unless (fboundp 'jm_setResolution_2) (defgeneric jm_setResolution_2 (this p1 p2)))
(defmethod jm_setResolution_2 ((this GDUtil) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (if (and (> _width 0) (> _height 0))
            (progn
            (setf (JR.lexicalField this 'f_resolutionWidth) _width)
            (setf (JR.lexicalField this 'f_resolutionHeight) _height))))))

    
(unless (fboundp 'jm_resetResolution_0) (defgeneric jm_resetResolution_0 (this)))
(defmethod jm_resetResolution_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_adaptResolution) nil)
        (setf (JR.lexicalField this 'f_resizeMode) "")
        (setf (JR.lexicalField this 'f_resolutionWidth) 0)
        (setf (JR.lexicalField this 'f_resolutionHeight) 0))))

    
(unless (fboundp 'jm_ScreenWidth_0) (defgeneric jm_ScreenWidth_0 (this)))
(defmethod jm_ScreenWidth_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getLastWidth_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton))))))

    
(unless (fboundp 'jm_setCurrentSceneName_1) (defgeneric jm_setCurrentSceneName_1 (this p1)))
(defmethod jm_setCurrentSceneName_1 ((this GDUtil) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_currentSceneName) _name))))

    
(unless (fboundp 'jm_CurrentSceneName_0) (defgeneric jm_CurrentSceneName_0 (this)))
(defmethod jm_CurrentSceneName_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_currentSceneName)))))

    
(unless (fboundp 'jm_SceneWindowWidth_0) (defgeneric jm_SceneWindowWidth_0 (this)))
(defmethod jm_SceneWindowWidth_0 ((this GDUtil))
  (declare (ignorable this))
  (let (_physical _other)
  (declare (ignorable _physical _other))
    (block jreturn
        (setf _physical (jm_getLastWidth_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton)))
        (setf _other (jm_getLastHeight_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton)))
        (if (and (and (and (and (JR.lexicalField this 'f_adaptResolution) (> (JR.lexicalField this 'f_resolutionHeight) 0)) (> _physical 0)) (> _other 0)) (or (equal "adaptWidth" (JR.lexicalField this 'f_resizeMode)) (and (equal "scaleOuter" (JR.lexicalField this 'f_resizeMode)) (> (JR.i64 (* (JR.i64 _physical) (JR.i64 (JR.lexicalField this 'f_resolutionHeight)))) (JR.i64 (* (JR.i64 _other) (JR.i64 (JR.lexicalField this 'f_resolutionWidth))))))))
            (progn
            (return-from jreturn (JR.i32 (JR.ldiv (JR.i64 (* (JR.i64 (JR.lexicalField this 'f_resolutionHeight)) (JR.i64 _physical))) (JR.i64 _other))))))
        (return-from jreturn (if (> (JR.lexicalField this 'f_resolutionWidth) 0) (JR.lexicalField this 'f_resolutionWidth) _physical)))))

    
(unless (fboundp 'jm_getWindowHeightScale_1) (defgeneric jm_getWindowHeightScale_1 (this p1)))
(defmethod jm_getWindowHeightScale_1 ((this GDUtil) _designHeight)
  (declare (ignorable this _designHeight))
  (let (_height)
  (declare (ignorable _height))
    (block jreturn
        (setf _height (jm_getLastHeight_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton)))
        (return-from jreturn (if (> _height 0) (/ (coerce _height 'single-float) (coerce _designHeight 'single-float)) 1.0f0)))))

    
(unless (fboundp 'jm_SceneWindowHeight_0) (defgeneric jm_SceneWindowHeight_0 (this)))
(defmethod jm_SceneWindowHeight_0 ((this GDUtil))
  (declare (ignorable this))
  (let (_physical _other)
  (declare (ignorable _physical _other))
    (block jreturn
        (setf _physical (jm_getLastHeight_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton)))
        (setf _other (jm_getLastWidth_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton)))
        (if (and (and (and (and (JR.lexicalField this 'f_adaptResolution) (> (JR.lexicalField this 'f_resolutionWidth) 0)) (> _physical 0)) (> _other 0)) (or (equal "adaptHeight" (JR.lexicalField this 'f_resizeMode)) (and (equal "scaleOuter" (JR.lexicalField this 'f_resizeMode)) (> (JR.i64 (* (JR.i64 _physical) (JR.i64 (JR.lexicalField this 'f_resolutionWidth)))) (JR.i64 (* (JR.i64 _other) (JR.i64 (JR.lexicalField this 'f_resolutionHeight))))))))
            (progn
            (return-from jreturn (JR.i32 (JR.ldiv (JR.i64 (* (JR.i64 (JR.lexicalField this 'f_resolutionWidth)) (JR.i64 _physical))) (JR.i64 _other))))))
        (return-from jreturn (if (> (JR.lexicalField this 'f_resolutionHeight) 0) (JR.lexicalField this 'f_resolutionHeight) _physical)))))

    
(unless (fboundp 'jm_createTint_1) (defgeneric jm_createTint_1 (this p1)))
(defmethod jm_createTint_1 ((this GDUtil) _argb)
  (declare (ignorable this _argb))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createInstanceA_2 (BasicColorFactory.jm_getInstance_0) (logand _argb (JR.i32 #xff000000)) (logand _argb #xffffff))))))

    
(unless (fboundp 'jm_RandomInRange_2) (defgeneric jm_RandomInRange_2 (this p1 p2)))
(defmethod jm_RandomInRange_2 ((this GDUtil) _a _b)
  (declare (ignorable this _a _b))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (min _a _b) (jm_Random_1 this (abs (JR.i32 (- _b _a))))))))))

    
(unless (fboundp 'jm_CameraBorderLeft_0) (defgeneric jm_CameraBorderLeft_0 (this)))
(defmethod jm_CameraBorderLeft_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_CameraX_2 this "" 0) (JR.idiv (jm_SceneWindowWidth_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraBorderLeft_1) (defgeneric jm_CameraBorderLeft_1 (this p1)))
(defmethod jm_CameraBorderLeft_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraBorderLeft_2 this _layer 0)))))

    
(unless (fboundp 'jm_CameraBorderTop_1) (defgeneric jm_CameraBorderTop_1 (this p1)))
(defmethod jm_CameraBorderTop_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraBorderTop_2 this _layer 0)))))

    
(unless (fboundp 'jm_CameraBorderBottom_1) (defgeneric jm_CameraBorderBottom_1 (this p1)))
(defmethod jm_CameraBorderBottom_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraBorderBottom_2 this _layer 0)))))

    
(unless (fboundp 'jm_CameraZoom_2) (defgeneric jm_CameraZoom_2 (this p1 p2)))
(defmethod jm_CameraZoom_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (if (GDSceneGlobals.jm_hasCurrent_0) (jm_cameraZoom_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer) 1.0d0)))))

    
(unless (fboundp 'jm_CameraBorderLeft_2) (defgeneric jm_CameraBorderLeft_2 (this p1 p2)))
(defmethod jm_CameraBorderLeft_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_CameraX_2 this _layer _camera) (JR.idiv (jm_SceneWindowWidth_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraBorderTop_2) (defgeneric jm_CameraBorderTop_2 (this p1 p2)))
(defmethod jm_CameraBorderTop_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_CameraY_2 this _layer _camera) (JR.idiv (jm_SceneWindowHeight_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraBorderRight_2) (defgeneric jm_CameraBorderRight_2 (this p1 p2)))
(defmethod jm_CameraBorderRight_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_CameraBorderLeft_2 this _layer _camera) (jm_SceneWindowWidth_0 this)))))))

    
(unless (fboundp 'jm_CameraBorderBottom_2) (defgeneric jm_CameraBorderBottom_2 (this p1 p2)))
(defmethod jm_CameraBorderBottom_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_CameraBorderTop_2 this _layer _camera) (jm_SceneWindowHeight_0 this)))))))

    
(unless (fboundp 'jm_CameraBorderTop_0) (defgeneric jm_CameraBorderTop_0 (this)))
(defmethod jm_CameraBorderTop_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_CameraY_2 this "" 0) (JR.idiv (jm_SceneWindowHeight_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraBorderRight_0) (defgeneric jm_CameraBorderRight_0 (this)))
(defmethod jm_CameraBorderRight_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_CameraBorderLeft_0 this) (jm_SceneWindowWidth_0 this)))))))

    
(unless (fboundp 'jm_CameraBorderRight_1) (defgeneric jm_CameraBorderRight_1 (this p1)))
(defmethod jm_CameraBorderRight_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let (_width)
  (declare (ignorable _width))
    (block jreturn
        (setf _width (jm_SceneWindowWidth_0 this))
        (return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_CameraX_2 this _layer 0) (JR.idiv _width 2))) _width))))))

    
(unless (fboundp 'jm_CameraBorderBottom_0) (defgeneric jm_CameraBorderBottom_0 (this)))
(defmethod jm_CameraBorderBottom_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_CameraBorderTop_0 this) (jm_SceneWindowHeight_0 this)))))))

    
(unless (fboundp 'jm_CursorX_0) (defgeneric jm_CursorX_0 (this)))
(defmethod jm_CursorX_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_MouseX_0 this) (jm_CameraBorderLeft_0 this)))))))

    
(unless (fboundp 'jm_CursorY_0) (defgeneric jm_CursorY_0 (this)))
(defmethod jm_CursorY_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_MouseY_0 this) (jm_CameraBorderTop_0 this)))))))

    
(unless (fboundp 'jm_CursorX_2) (defgeneric jm_CursorX_2 (this p1 p2)))
(defmethod jm_CursorX_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_MouseX_0 this) (jm_CameraBorderLeft_2 this _layer _camera)))))))

    
(unless (fboundp 'jm_CursorY_2) (defgeneric jm_CursorY_2 (this p1 p2)))
(defmethod jm_CursorY_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_MouseY_0 this) (jm_CameraBorderTop_2 this _layer _camera)))))))

    
(JR.defmethod jm_Random_1 ((this GDUtil) _range)
  (JR.overload (list
    (list (lambda ( _range) 
  (let ()
    (block jreturn
        (return-from jreturn (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_randomFactory) (JR.i32 (+ _range 1))))))) (list "I"))
    (list (lambda ( _range) 
  (let ()
    (block jreturn
        (return-from jreturn (/ (coerce (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_randomFactory) (JR.i32 (* _range 1000.0d0))) 'single-float) 1000.0f0))))) (list "D"))) _range))

    
(unless (fboundp 'jm_DistanceBetweenPositions_4) (defgeneric jm_DistanceBetweenPositions_4 (this p1 p2 p3 p4)))
(defmethod jm_DistanceBetweenPositions_4 ((this GDUtil) _x _y _otherX _otherY)
  (declare (ignorable this _x _y _otherX _otherY))
  (let (_dx _dy)
  (declare (ignorable _dx _dy))
    (block jreturn
        (setf _dx (- _otherX _x))
        (setf _dy (- _otherY _y))
        (return-from jreturn (sqrt (+ (* _dx _dx) (* _dy _dy)))))))

    
(unless (fboundp 'jm_lerp_3) (defgeneric jm_lerp_3 (this p1 p2 p3)))
(defmethod jm_lerp_3 ((this GDUtil) _start _end _fraction)
  (declare (ignorable this _start _end _fraction))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (JR.round (+ (coerce _start 'double-float) (* (- (coerce _end 'double-float) (coerce _start 'double-float)) _fraction))))))))

    
(JR.defmethod jm_RandomWithStep_3 ((this GDUtil) _min _max _step)
  (JR.overload (list
    (list (lambda ( _min _max _step) 
  (let (_intervals _choices)
  (declare (ignorable _intervals _choices))
    (block jreturn
        (if (or (<= _max _min) (<= _step 0.0d0))
            (progn
            (return-from jreturn _min)))
        (setf _intervals (/ (- _max _min) _step))
        (setf _choices (+ (ffloor (+ _intervals (JR.ulp _intervals))) 1.0d0))
        (return-from jreturn (min _max (+ _min (* (ffloor (* (random 1d0) _choices)) _step))))))) (list "D" "D" "D"))
    (list (lambda ( _min _max _step) 
  (let (_stride _choices)
  (declare (ignorable _stride _choices))
    (block jreturn
        (if (<= _max _min)
            (progn
            (return-from jreturn _min)))
        (setf _stride (max 1 _step))
        (setf _choices (JR.i64 (+ (JR.ldiv (JR.i64 (- (JR.i64 _max) (JR.i64 _min))) _stride) 1)))
        (if (<= _choices (JR.i64 (Integer.jstatic_MAX_VALUE)))
            (progn
            (return-from jreturn (JR.i32 (JR.i32 (+ _min (JR.i64 (* (jm_Random_1 this (JR.i32 (- (JR.i32 _choices) 1))) _stride))))))))
        (return-from jreturn (JR.i32 (JR.i64 (+ (JR.i64 _min) (JR.i64 (* (JR.d2l (* (random 1d0) (coerce _choices 'double-float))) _stride))))))))) (list "I" "I" "I"))) _min _max _step))

    
    
(unless (fboundp 'jm_RandomFloat_1) (defgeneric jm_RandomFloat_1 (this p1)))
(defmethod jm_RandomFloat_1 ((this GDUtil) _range)
  (declare (ignorable this _range))
  (let ()
    (block jreturn
        (if (<= _range 0.0d0)
            (progn
            (return-from jreturn 0.0f0)))
        (return-from jreturn (jm_Random_1 this _range)))))

    
    
(JR.defmethod jm_RandomFloatInRange_2 ((this GDUtil) _min _max)
  (JR.overload (list
    (list (lambda ( _min _max) 
  (let (_next _nextF _nextI _random _randomF _result)
  (declare (ignorable _next _nextF _nextI _random _randomF _result))
    (block jreturn
        (setf _next (- _max _min))
        (setf _nextF (* (coerce _next 'single-float) 1000.0f0))
        (setf _nextI (JR.round _nextF))
        (setf _random (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_randomFactory) _nextI))
        (setf _randomF (coerce _random 'single-float))
        (setf _result (+ (coerce _min 'single-float) (/ _randomF 1000.0f0)))
        (return-from jreturn _result)))) (list "D" "D"))
    (list (lambda ( _min _max) 
  (let (_nextF _nextI _random _randomF _result)
  (declare (ignorable _nextF _nextI _random _randomF _result))
    (block jreturn
        (setf _nextF (* (- _max _min) 1000.0f0))
        (setf _nextI (JR.round _nextF))
        (setf _random (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_randomFactory) _nextI))
        (setf _randomF (coerce _random 'single-float))
        (setf _result (+ _min (/ _randomF 1000.0f0)))
        (return-from jreturn _result)))) (list "F" "F"))) _min _max))

    
    
(JR.defmethod jm_Variable_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "F"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "D"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))) _value))

    
    
    
    
(JR.defmethod jm_VariableString_1 ((this GDUtil) _string)
  (JR.overload (list
    (list (lambda ( _string) 
  (let ()
    (block jreturn
        (return-from jreturn _string)))) (list "S"))
    (list (lambda ( _anyType) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.toString _anyType))))) (list "L:Any"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))) _string))

    
    
    
(JR.defmethod jm_VariableChildCount_1 ((this GDUtil) _array)
  (JR.overload (list
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[L"))
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[I"))) _array))

    
    
(JR.defmethod jm_GlobalVariable_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "F"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))) _value))

    
    
    
    
(JR.defmethod jm_GlobalVariableString_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))) _value))

    
    
    
(JR.defmethod jm_GlobalVariableChildCount_1 ((this GDUtil) _array)
  (JR.overload (list
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[L"))
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[I"))
    (list (lambda ( _array) 
  (let ()
    (block jreturn
        (return-from jreturn (length _array))))) (list "[J"))) _array))

    
    
    
(JR.defmethod jm_GlobalVarToJSON_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "J"))) _value))

    
    
    
(unless (fboundp 'jm_ToJSONType_1) (defgeneric jm_ToJSONType_1 (this p1)))
(defmethod jm_ToJSONType_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getJSONType_0 _value)))))

    
(JR.defmethod jm_ToJSON_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (jm_toJSONAsString_0 _value))))) (list "L:GDStructure"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "J"))) _value))

    
    
    
    
(unless (fboundp 'jm_SceneInstancesCount_1) (defgeneric jm_SceneInstancesCount_1 (this p1)))
(defmethod jm_SceneInstancesCount_1 ((this GDUtil) _size)
  (declare (ignorable this _size))
  (let ()
    (block jreturn
        (return-from jreturn _size))))

    
(unless (fboundp 'jm_MouseX_0) (defgeneric jm_MouseX_0 (this)))
(defmethod jm_MouseX_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getX_0 (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_point))))))

    
(unless (fboundp 'jm_MouseY_0) (defgeneric jm_MouseY_0 (this)))
(defmethod jm_MouseY_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getY_0 (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_point))))))

    
(unless (fboundp 'jm_MouseX_2) (defgeneric jm_MouseX_2 (this p1 p2)))
(defmethod jm_MouseX_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let (_zoom _offset)
  (declare (ignorable _zoom _offset))
    (block jreturn
        (setf _zoom (if (GDSceneGlobals.jm_hasCurrent_0) (jm_cameraZoom_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer) 1.0d0))
        (setf _offset (JR.i32 (- (jm_MouseX_0 this) (JR.idiv (jm_SceneWindowWidth_0 this) 2))))
        (return-from jreturn (JR.i32 (+ (jm_CameraX_2 this _layer _camera) (JR.i32 (JR.round (/ (coerce _offset 'double-float) _zoom)))))))))

    
(unless (fboundp 'jm_MouseY_2) (defgeneric jm_MouseY_2 (this p1 p2)))
(defmethod jm_MouseY_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let (_zoom _offset)
  (declare (ignorable _zoom _offset))
    (block jreturn
        (setf _zoom (if (GDSceneGlobals.jm_hasCurrent_0) (jm_cameraZoom_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer) 1.0d0))
        (setf _offset (JR.i32 (- (jm_MouseY_0 this) (JR.idiv (jm_SceneWindowHeight_0 this) 2))))
        (return-from jreturn (JR.i32 (+ (jm_CameraY_2 this _layer _camera) (JR.i32 (JR.round (/ (coerce _offset 'double-float) _zoom)))))))))

    
(unless (fboundp 'jm_CameraCenterX_0) (defgeneric jm_CameraCenterX_0 (this)))
(defmethod jm_CameraCenterX_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraX_2 this "" 0)))))

    
(unless (fboundp 'jm_CameraCenterY_0) (defgeneric jm_CameraCenterY_0 (this)))
(defmethod jm_CameraCenterY_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraY_2 this "" 0)))))

    
(unless (fboundp 'jm_CameraCenterX_1) (defgeneric jm_CameraCenterX_1 (this p1)))
(defmethod jm_CameraCenterX_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraX_2 this _layer 0)))))

    
(unless (fboundp 'jm_CameraCenterY_1) (defgeneric jm_CameraCenterY_1 (this p1)))
(defmethod jm_CameraCenterY_1 ((this GDUtil) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraY_2 this _layer 0)))))

    
(unless (fboundp 'jm_CameraCenterX_2) (defgeneric jm_CameraCenterX_2 (this p1 p2)))
(defmethod jm_CameraCenterX_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraX_2 this _layer _camera)))))

    
(unless (fboundp 'jm_CameraCenterY_2) (defgeneric jm_CameraCenterY_2 (this p1 p2)))
(defmethod jm_CameraCenterY_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraY_2 this _layer _camera)))))

    
(unless (fboundp 'jm_CameraX_0) (defgeneric jm_CameraX_0 (this)))
(defmethod jm_CameraX_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraX_2 this "" 0)))))

    
(unless (fboundp 'jm_CameraX_2) (defgeneric jm_CameraX_2 (this p1 p2)))
(defmethod jm_CameraX_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (if (GDSceneGlobals.jm_hasCurrent_0) (jm_cameraLeft_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer) 0) (JR.idiv (jm_SceneWindowWidth_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraY_2) (defgeneric jm_CameraY_2 (this p1 p2)))
(defmethod jm_CameraY_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (if (GDSceneGlobals.jm_hasCurrent_0) (jm_cameraTop_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _layer) 0) (JR.idiv (jm_SceneWindowHeight_0 this) 2)))))))

    
(unless (fboundp 'jm_CameraWidth_0) (defgeneric jm_CameraWidth_0 (this)))
(defmethod jm_CameraWidth_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraWidth_2 this "" 0)))))

    
(unless (fboundp 'jm_CameraHeight_0) (defgeneric jm_CameraHeight_0 (this)))
(defmethod jm_CameraHeight_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_CameraHeight_2 this "" 0)))))

    
(unless (fboundp 'jm_CameraWidth_2) (defgeneric jm_CameraWidth_2 (this p1 p2)))
(defmethod jm_CameraWidth_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (jm_SceneWindowWidth_0 this)))))

    
(unless (fboundp 'jm_CameraHeight_2) (defgeneric jm_CameraHeight_2 (this p1 p2)))
(defmethod jm_CameraHeight_2 ((this GDUtil) _layer _camera)
  (declare (ignorable this _layer _camera))
  (let ()
    (block jreturn
        (return-from jreturn (jm_SceneWindowHeight_0 this)))))

    
(unless (fboundp 'jm_TimerElapsedTime_1) (defgeneric jm_TimerElapsedTime_1 (this p1)))
(defmethod jm_TimerElapsedTime_1 ((this GDUtil) _timeDelayHelper)
  (declare (ignorable this _timeDelayHelper))
  (let ()
    (block jreturn
        (return-from jreturn (JR.ldiv (jm_getElapsed_1 _timeDelayHelper (slot-value (JR.lexicalField this 'f_globalsGameTickTimeDelayHelper) 'f_lastStartTime)) 1000)))))

    
(unless (fboundp 'jm_GetArgumentAsNumber_1) (defgeneric jm_GetArgumentAsNumber_1 (this p1)))
(defmethod jm_GetArgumentAsNumber_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_trunc_1) (defgeneric jm_trunc_1 (this p1)))
(defmethod jm_trunc_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 _value)))))

    
(JR.defmethod jm_floor_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (coerce _value 'single-float))))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (coerce (ffloor (coerce _value 'double-float)) 'single-float))))) (list "F"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (ffloor _value)))))) (list "D"))) _value))

    
    
    
    
(JR.defmethod jm_mod_2 ((this GDUtil) _value _mod)
  (JR.overload (list
    (list (lambda ( _value _mod) 
  (let ()
    (block jreturn
        (return-from jreturn (coerce (rem _value _mod) 'single-float))))) (list "D" "D"))
    (list (lambda ( _value _mod) 
  (let ()
    (block jreturn
        (return-from jreturn (rem _value _mod))))) (list "I" "I"))) _value _mod))

    
    
(unless (fboundp 'jm_XFromAngleAndDistance_2) (defgeneric jm_XFromAngleAndDistance_2 (this p1 p2)))
(defmethod jm_XFromAngleAndDistance_2 ((this GDUtil) _degrees _distance)
  (declare (ignorable this _degrees _distance))
  (let ()
    (block jreturn
        (return-from jreturn (* _distance (cos (JR.toRadians _degrees)))))))

    
(unless (fboundp 'jm_YFromAngleAndDistance_2) (defgeneric jm_YFromAngleAndDistance_2 (this p1 p2)))
(defmethod jm_YFromAngleAndDistance_2 ((this GDUtil) _degrees _distance)
  (declare (ignorable this _degrees _distance))
  (let ()
    (block jreturn
        (return-from jreturn (* _distance (sin (JR.toRadians _degrees)))))))

    
(unless (fboundp 'jm_AngleDifference_2) (defgeneric jm_AngleDifference_2 (this p1 p2)))
(defmethod jm_AngleDifference_2 ((this GDUtil) _first _second)
  (declare (ignorable this _first _second))
  (let ()
    (block jreturn
        (return-from jreturn (JR.IEEEremainder (- _first _second) 360.0d0)))))

    
(unless (fboundp 'jm_AngleBetweenPositions_4) (defgeneric jm_AngleBetweenPositions_4 (this p1 p2 p3 p4)))
(defmethod jm_AngleBetweenPositions_4 ((this GDUtil) _x1 _y1 _x2 _y2)
  (declare (ignorable this _x1 _y1 _x2 _y2))
  (let ()
    (block jreturn
        (return-from jreturn (JR.toDegrees (atan (- _y2 _y1) (- _x2 _x1)))))))

    
(unless (fboundp 'jm_clamp_3) (defgeneric jm_clamp_3 (this p1 p2 p3)))
(defmethod jm_clamp_3 ((this GDUtil) _value _minimum _maximum)
  (declare (ignorable this _value _minimum _maximum))
  (let ()
    (block jreturn
        (return-from jreturn (min _maximum (max _minimum _value))))))

    
(JR.defmethod jm_round_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.round _value))))) (list "D"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (coerce (JR.round _value) 'single-float))))) (list "F"))) _value))

    
    
    
    
(JR.defmethod jm_abs_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (abs _value))))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (abs _value))))) (list "D"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (abs _value))))) (list "F"))) _value))

    
    
    
(unless (fboundp 'jm_log2_1) (defgeneric jm_log2_1 (this p1)))
(defmethod jm_log2_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn (log (coerce _value 'double-float))))))

    
(unless (fboundp 'jm_sqrt_1) (defgeneric jm_sqrt_1 (this p1)))
(defmethod jm_sqrt_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn (sqrt _value)))))

    
(unless (fboundp 'jm_sin_1) (defgeneric jm_sin_1 (this p1)))
(defmethod jm_sin_1 ((this GDUtil) _angle)
  (declare (ignorable this _angle))
  (let ()
    (block jreturn
        (return-from jreturn (sin _angle)))))

    
(unless (fboundp 'jm_cos_1) (defgeneric jm_cos_1 (this p1)))
(defmethod jm_cos_1 ((this GDUtil) _angle)
  (declare (ignorable this _angle))
  (let ()
    (block jreturn
        (return-from jreturn (cos _angle)))))

    
(JR.defmethod jm_min_2 ((this GDUtil) _first _second)
  (JR.overload (list
    (list (lambda ( _first _second) 
  (let ()
    (block jreturn
        (return-from jreturn (min _first _second))))) (list "D" "D"))
    (list (lambda ( _min _max) 
  (let ()
    (block jreturn
        (return-from jreturn (min _min _max))))) (list "I" "I"))) _first _second))

    
(JR.defmethod jm_max_2 ((this GDUtil) _first _second)
  (JR.overload (list
    (list (lambda ( _first _second) 
  (let ()
    (block jreturn
        (return-from jreturn (max _first _second))))) (list "D" "D"))
    (list (lambda ( _min _max) 
  (let ()
    (block jreturn
        (return-from jreturn (max _min _max))))) (list "I" "I"))) _first _second))

    
    
    
(unless (fboundp 'jm_ceil_1) (defgeneric jm_ceil_1 (this p1)))
(defmethod jm_ceil_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (fceiling _value))))))

    
(unless (fboundp 'jm_ToRad_1) (defgeneric jm_ToRad_1 (this p1)))
(defmethod jm_ToRad_1 ((this GDUtil) _angdeg)
  (declare (ignorable this _angdeg))
  (let ()
    (block jreturn
        (return-from jreturn _angdeg))))

    
(unless (fboundp 'jm_Time_1) (defgeneric jm_Time_1 (this p1)))
(defmethod jm_Time_1 ((this GDUtil) _field)
  (declare (ignorable this _field))
  (let (_now)
  (declare (ignorable _now))
    (block jreturn
        (setf _now (Date.jnew_0))
        (let ((jswitch _field))
            (cond
                ((or (equal jswitch "timestamp"))
                (return-from jreturn (jm_getTime_0 _now)))
                ((or (equal jswitch "hour"))
                (return-from jreturn (jm_getHours_0 _now)))
                ((or (equal jswitch "min"))
                (return-from jreturn (jm_getMinutes_0 _now)))
                ((or (equal jswitch "sec"))
                (return-from jreturn (jm_getSeconds_0 _now)))
                ((or (equal jswitch "mday"))
                (return-from jreturn (jm_getDate_0 _now)))
                ((or (equal jswitch "mon"))
                (return-from jreturn (jm_getMonth_0 _now)))
                ((or (equal jswitch "year"))
                (return-from jreturn (jm_getYear_0 _now)))
                ((or (equal jswitch "wday"))
                (return-from jreturn (jm_getDay_0 _now)))
                ((or (equal jswitch "yday"))
                (return-from jreturn (JR.ldiv (JR.i64 (- (jm_getTime_0 _now) (jm_getTime_0 (Date.jnew_3 (jm_getYear_0 _now) 0 0)))) 86400000)))
                (t
                (return-from jreturn 0)))))))

    
(unless (fboundp 'jm_TimeFromStart_0) (defgeneric jm_TimeFromStart_0 (this)))
(defmethod jm_TimeFromStart_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.ldiv (jm_getTimeFromStart_0 (JR.lexicalField this 'f_globalsGameTickTimeDelayHelper)) 100)))))

    
(unless (fboundp 'jm_NewLine_0) (defgeneric jm_NewLine_0 (this)))
(defmethod jm_NewLine_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (JR.lexicalField this 'f_commonSeps) 'f_NEW_LINE)))))

    
(unless (fboundp 'jm_LastTouchId_0) (defgeneric jm_LastTouchId_0 (this)))
(defmethod jm_LastTouchId_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_LastEndedTouchId_0) (defgeneric jm_LastEndedTouchId_0 (this)))
(defmethod jm_LastEndedTouchId_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_StartedTouchCount_0) (defgeneric jm_StartedTouchCount_0 (this)))
(defmethod jm_StartedTouchCount_0 ((this GDUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_startedTouches_0 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions))))))

    
(unless (fboundp 'jm_StartedTouchId_1) (defgeneric jm_StartedTouchId_1 (this p1)))
(defmethod jm_StartedTouchId_1 ((this GDUtil) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn (jm_startedId_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _index)))))

    
(unless (fboundp 'jm_TouchX_1) (defgeneric jm_TouchX_1 (this p1)))
(defmethod jm_TouchX_1 ((this GDUtil) _touchId)
  (declare (ignorable this _touchId))
  (let ()
    (block jreturn
        (return-from jreturn (jm_touchCoordinate_2 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _touchId t)))))

    
(unless (fboundp 'jm_TouchY_1) (defgeneric jm_TouchY_1 (this p1)))
(defmethod jm_TouchY_1 ((this GDUtil) _touchId)
  (declare (ignorable this _touchId))
  (let ()
    (block jreturn
        (return-from jreturn (jm_touchCoordinate_2 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _touchId nil)))))

    
(unless (fboundp 'jm_TouchX_3) (defgeneric jm_TouchX_3 (this p1 p2 p3)))
(defmethod jm_TouchX_3 ((this GDUtil) _touchId _name _unknown)
  (declare (ignorable this _touchId _name _unknown))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_TouchX_1 this _touchId) (jm_cameraLeft_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _name)))))))

    
(unless (fboundp 'jm_TouchY_3) (defgeneric jm_TouchY_3 (this p1 p2 p3)))
(defmethod jm_TouchY_3 ((this GDUtil) _touchId _name _unknown)
  (declare (ignorable this _touchId _name _unknown))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (jm_TouchY_1 this _touchId) (jm_cameraTop_1 (slot-value (GDSceneGlobals.jm_current_0) 'f_instructions) _name)))))))

    
(unless (fboundp 'jm_ToNumber_1) (defgeneric jm_ToNumber_1 (this p1)))
(defmethod jm_ToNumber_1 ((this GDUtil) _string)
  (declare (ignorable this _string))
  (let ()
    (block jreturn
        (return-from jreturn (Float.jm_parseFloat_1 _string)))))

    
(unless (fboundp 'jm_StrLength_1) (defgeneric jm_StrLength_1 (this p1)))
(defmethod jm_StrLength_1 ((this GDUtil) _string)
  (declare (ignorable this _string))
  (let ()
    (block jreturn
        (return-from jreturn (length _string)))))

    
(unless (fboundp 'jm_StrFind_2) (defgeneric jm_StrFind_2 (this p1 p2)))
(defmethod jm_StrFind_2 ((this GDUtil) _string _key)
  (declare (ignorable this _string _key))
  (let ()
    (block jreturn
        (return-from jreturn (JR.indexOf _string _key)))))

    
(unless (fboundp 'jm_StrReplaceAll_3) (defgeneric jm_StrReplaceAll_3 (this p1 p2 p3)))
(defmethod jm_StrReplaceAll_3 ((this GDUtil) _string _find _replace)
  (declare (ignorable this _string _find _replace))
  (let ()
    (block jreturn
        (return-from jreturn (JR.replace _string _find _replace)))))

    
(unless (fboundp 'jm_SubStr_3) (defgeneric jm_SubStr_3 (this p1 p2 p3)))
(defmethod jm_SubStr_3 ((this GDUtil) _string _startIndex _endIndex)
  (declare (ignorable this _string _startIndex _endIndex))
  (let ()
    (block jreturn
        (return-from jreturn (JR.substring _string _startIndex _endIndex)))))

    
(JR.defmethod jm_ToString_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn _value)))) (list "S"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (if (> (jm_abs_1 this _value) 499)
            (progn
            (return-from jreturn (JR.str _value)))
            (progn
            (return-from jreturn (jm_getString_1 (JR.lexicalField this 'f_smallIntegerSingletonFactory) _value))))))) (list "I"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_fStringMaker) 0 (jm_length_0 (JR.lexicalField this 'f_fStringMaker)))
        (return-from jreturn (jm_toString_0 (jm_appendfloat_1 (JR.lexicalField this 'f_fStringMaker) _value)))))) (list "F"))) _value))

    
    
    
(JR.defmethod jm_LargeNumberToString_1 ((this GDUtil) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str _value))))) (list "J"))
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.str (JR.d2l _value)))))) (list "F"))) _value))

    
    
    
(unless (fboundp 'jm_ToNotString_1) (defgeneric jm_ToNotString_1 (this p1)))
(defmethod jm_ToNotString_1 ((this GDUtil) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (return-from jreturn _value))))


(JR.classPackage "GDUtil" "org.allbinary.game.layout")

