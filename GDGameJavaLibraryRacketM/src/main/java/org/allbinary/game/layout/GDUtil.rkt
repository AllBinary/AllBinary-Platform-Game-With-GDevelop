#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Date.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Float.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDSceneGlobals.rkt" (GDSceneGlobals.jm_hasCurrent_0 GDSceneGlobals.jm_current_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelper.rkt" (GameTickTimeDelayHelper.jnew_1)])
(provide (all-defined-out))

(define GDUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDUtil")
    (field [f_commonSeps JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_randomFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_globalsGameTickTimeDelayHelper JR.null])
    (field [f_adaptResolution #f])
    (field [f_resizeMode JR.null])
    (field [f_resolutionWidth 0])
    (field [f_resolutionHeight 0])
    (field [f_currentSceneName JR.null])
    (field [f_fStringMaker JR.null])
    (define/public (jm_TimeDelta_0)
    (let ()
      (let/ec jreturn
        (jreturn (* (JR.toDouble (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper this))) .001)))))
    (define/public (jm_setAdaptResolution_3 _enabled _projectWidth _projectHeight)
    (let ()
      (let/ec jreturn
        (when (and _enabled (= (JR.get-field f_resolutionWidth this) 0))
            (begin
            (JR.send this jm_setResolution_2 _projectWidth _projectHeight)))
        (JR.set-field! f_adaptResolution this _enabled))))
    (define/public (jm_setResizeMode_1 _mode)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_resizeMode this _mode))))
    (define/public (jm_mouseInsideCanvas_0)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _x (JR.send this jm_MouseX_0))
        (set! _y (JR.send this jm_MouseY_0))
        (jreturn (and (and (and (>= _x 0) (>= _y 0)) (< _x (JR.send this jm_ScreenWidth_0))) (< _y (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastHeight_0)))))))
    (define/public (jm_setResolution_2 _width _height)
    (let ()
      (let/ec jreturn
        (when (and (> _width 0) (> _height 0))
            (begin
            (JR.set-field! f_resolutionWidth this _width)
            (JR.set-field! f_resolutionHeight this _height))))))
    (define/public (jm_resetResolution_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_adaptResolution this #f)
        (JR.set-field! f_resizeMode this "")
        (JR.set-field! f_resolutionWidth this 0)
        (JR.set-field! f_resolutionHeight this 0))))
    (define/public (jm_ScreenWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastWidth_0)))))
    (define/public (jm_setCurrentSceneName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentSceneName this _name))))
    (define/public (jm_CurrentSceneName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentSceneName this)))))
    (define/public (jm_SceneWindowWidth_0)
    (let ([_physical JR.null][_other JR.null])
      (let/ec jreturn
        (set! _physical (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastWidth_0))
        (set! _other (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastHeight_0))
        (when (and (and (and (and (JR.get-field f_adaptResolution this) (> (JR.get-field f_resolutionHeight this) 0)) (> _physical 0)) (> _other 0)) (or (equal? "adaptWidth" (JR.get-field f_resizeMode this)) (and (equal? "scaleOuter" (JR.get-field f_resizeMode this)) (> (JR.i64 (* (JR.castIntegral 'LONG _physical) (JR.get-field f_resolutionHeight this))) (JR.i64 (* (JR.castIntegral 'LONG _other) (JR.get-field f_resolutionWidth this)))))))
            (begin
            (jreturn (JR.castIntegral 'INT (JR.ldiv (JR.i64 (* (JR.castIntegral 'LONG (JR.get-field f_resolutionHeight this)) _physical)) _other)))))
        (jreturn (if (> (JR.get-field f_resolutionWidth this) 0) (JR.get-field f_resolutionWidth this) _physical)))))
    (define/public (jm_getWindowHeightScale_1 _designHeight)
    (let ([_height JR.null])
      (let/ec jreturn
        (set! _height (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastHeight_0))
        (jreturn (if (> _height 0) (JR.f32 (JR.fdiv (JR.f32 _height) (JR.f32 _designHeight))) (JR.f32 1.0))))))
    (define/public (jm_SceneWindowHeight_0)
    (let ([_physical JR.null][_other JR.null])
      (let/ec jreturn
        (set! _physical (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastHeight_0))
        (set! _other (JR.send (JR.get-field f_gameTickDisplayInfoSingleton this) jm_getLastWidth_0))
        (when (and (and (and (and (JR.get-field f_adaptResolution this) (> (JR.get-field f_resolutionWidth this) 0)) (> _physical 0)) (> _other 0)) (or (equal? "adaptHeight" (JR.get-field f_resizeMode this)) (and (equal? "scaleOuter" (JR.get-field f_resizeMode this)) (> (JR.i64 (* (JR.castIntegral 'LONG _physical) (JR.get-field f_resolutionWidth this))) (JR.i64 (* (JR.castIntegral 'LONG _other) (JR.get-field f_resolutionHeight this)))))))
            (begin
            (jreturn (JR.castIntegral 'INT (JR.ldiv (JR.i64 (* (JR.castIntegral 'LONG (JR.get-field f_resolutionWidth this)) _physical)) _other)))))
        (jreturn (if (> (JR.get-field f_resolutionHeight this) 0) (JR.get-field f_resolutionHeight this) _physical)))))
    (define/public (jm_createTint_1 _argb)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (BasicColorFactory.jm_getInstance_0) jm_createInstanceA_2 (bitwise-and _argb (JR.i32 #xff000000)) (bitwise-and _argb #xffffff))))))
    (define/public (jm_RandomInRange_2 _a _b)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (min _a _b) (JR.send this jm_Random_1 (JR.i32 (abs (JR.i32 (- _b _a)))))))))))
    (define/public (jm_CameraBorderLeft_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_CameraX_2 "" 0) (JR.idiv (JR.send this jm_SceneWindowWidth_0) 2)))))))
    (define/public (jm_CameraBorderLeft_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraBorderLeft_2 _layer 0)))))
    (define/public (jm_CameraBorderTop_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraBorderTop_2 _layer 0)))))
    (define/public (jm_CameraBorderBottom_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraBorderBottom_2 _layer 0)))))
    (define/public (jm_CameraZoom_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (if (GDSceneGlobals.jm_hasCurrent_0) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraZoom_1 _layer) 1.0)))))
    (define/public (jm_CameraBorderLeft_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_CameraX_2 _layer _camera) (JR.idiv (JR.send this jm_SceneWindowWidth_0) 2)))))))
    (define/public (jm_CameraBorderTop_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_CameraY_2 _layer _camera) (JR.idiv (JR.send this jm_SceneWindowHeight_0) 2)))))))
    (define/public (jm_CameraBorderRight_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_CameraBorderLeft_2 _layer _camera) (JR.send this jm_SceneWindowWidth_0)))))))
    (define/public (jm_CameraBorderBottom_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_CameraBorderTop_2 _layer _camera) (JR.send this jm_SceneWindowHeight_0)))))))
    (define/public (jm_CameraBorderTop_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_CameraY_2 "" 0) (JR.idiv (JR.send this jm_SceneWindowHeight_0) 2)))))))
    (define/public (jm_CameraBorderRight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_CameraBorderLeft_0) (JR.send this jm_SceneWindowWidth_0)))))))
    (define/public (jm_CameraBorderRight_1 _layer)
    (let ([_width JR.null])
      (let/ec jreturn
        (set! _width (JR.send this jm_SceneWindowWidth_0))
        (jreturn (JR.i32 (+ (JR.i32 (- (JR.send this jm_CameraX_2 _layer 0) (JR.idiv _width 2))) _width))))))
    (define/public (jm_CameraBorderBottom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_CameraBorderTop_0) (JR.send this jm_SceneWindowHeight_0)))))))
    (define/public (jm_CursorX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_MouseX_0) (JR.send this jm_CameraBorderLeft_0)))))))
    (define/public (jm_CursorY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_MouseY_0) (JR.send this jm_CameraBorderTop_0)))))))
    (define/public (jm_CursorX_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_MouseX_0) (JR.send this jm_CameraBorderLeft_2 _layer _camera)))))))
    (define/public (jm_CursorY_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_MouseY_0) (JR.send this jm_CameraBorderTop_2 _layer _camera)))))))
    (define/public (jm_Random_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_range)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextInt_1 (JR.i32 (+ _range 1))))))) jp1)]
        [else
         ((lambda (_range)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (/ (JR.f32 (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextInt_1 (JR.castIntegral 'INT (* _range 1000.0)))) 1000.0)))))) jp1)]))
    (define/public (jm_DistanceBetweenPositions_4 _x _y _otherX _otherY)
    (let ([_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _dx (- _otherX _x))
        (set! _dy (- _otherY _y))
        (jreturn (sqrt (+ (* _dx _dx) (* _dy _dy)))))))
    (define/public (jm_lerp_3 _start _end _fraction)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble _start) (* (- (JR.toDouble _end) (JR.toDouble _start)) _fraction))))))))
    (define/public (jm_RandomWithStep_3 jp1 jp2 jp3)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2) (exact-integer? jp3))
         ((lambda (_min _max _step)
    (let ([_stride JR.null][_choices JR.null])
      (let/ec jreturn
        (when (<= _max _min)
            (begin
            (jreturn _min)))
        (set! _stride (max 1 _step))
        (set! _choices (JR.i64 (+ (JR.ldiv (JR.i64 (- (JR.castIntegral 'LONG _max) _min)) _stride) 1)))
        (when (<= _choices (Integer.jstatic_MAX_VALUE))
            (begin
            (jreturn (JR.castIntegral 'INT (JR.i32 (+ _min (JR.i64 (* (JR.send this jm_Random_1 (JR.i32 (- (JR.castIntegral 'INT _choices) 1))) _stride))))))))
        (jreturn (JR.castIntegral 'INT (JR.i64 (+ _min (JR.i64 (* (JR.castIntegral 'LONG (* (random) (JR.toDouble _choices))) _stride))))))))) jp1 jp2 jp3)]
        [else
         ((lambda (_min _max _step)
    (let ([_intervals JR.null][_choices JR.null])
      (let/ec jreturn
        (when (or (<= _max _min) (<= _step 0.0))
            (begin
            (jreturn _min)))
        (set! _intervals (JR.fdiv (- _max _min) _step))
        (set! _choices (+ (floor (+ _intervals (ulp _intervals))) 1.0))
        (jreturn (min _max (+ _min (* (floor (* (random) _choices)) _step))))))) jp1 jp2 jp3)]))
    (define/public (jm_RandomFloat_1 _range)
    (let ()
      (let/ec jreturn
        (when (<= _range 0.0)
            (begin
            (jreturn 0.0)))
        (jreturn (JR.send this jm_Random_1 _range)))))
    (define/public (jm_RandomFloatInRange_2 jp1 jp2)
      (cond
        [(and (real? jp1) (real? jp2))
         ((lambda (_min _max)
    (let ([_next JR.null][_nextF JR.null][_nextI JR.null][_random JR.null][_randomF JR.null][_result JR.null])
      (let/ec jreturn
        (set! _next (- _max _min))
        (set! _nextF (JR.f32 (* (JR.f32 _next) 1000.0)))
        (set! _nextI (JR.round JR.d2i _nextF))
        (set! _random (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextInt_1 _nextI))
        (set! _randomF (JR.f32 _random))
        (set! _result (JR.f32 (+ (JR.f32 _min) (JR.f32 (/ _randomF 1000.0)))))
        (jreturn _result)))) jp1 jp2)]
        [else
         ((lambda (_min _max)
    (let ([_nextF JR.null][_nextI JR.null][_random JR.null][_randomF JR.null][_result JR.null])
      (let/ec jreturn
        (set! _nextF (JR.f32 (* (JR.f32 (JR.f32 (- _max _min))) 1000.0)))
        (set! _nextI (JR.round JR.d2i _nextF))
        (set! _random (JR.send (JR.get-field f_randomFactory this) jm_getAbsoluteNextInt_1 _nextI))
        (set! _randomF (JR.f32 _random))
        (set! _result (JR.f32 (+ (JR.f32 _min) (JR.f32 (/ _randomF 1000.0)))))
        (jreturn _result)))) jp1 jp2)]))
    (define/public (jm_Variable_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (real? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (real? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]))
    (define/public (jm_VariableString_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_string)
    (let ()
      (let/ec jreturn
        (jreturn _string)))) jp1)]
        [else
         ((lambda (_anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.toString _anyType))))) jp1)]))
    (define/public (jm_VariableChildCount_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (vector? jp1)))
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]
        [else
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]))
    (define/public (jm_GlobalVariable_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]))
    (define/public (jm_GlobalVariableString_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]))
    (define/public (jm_GlobalVariableChildCount_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (vector? jp1)))
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]
        [(and (or (JR.null? jp1) (JR.arrayOf? jp1 #\I)))
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]
        [else
         ((lambda (_array)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length _array))))) jp1)]))
    (define/public (jm_GlobalVarToJSON_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]))
    (define/public (jm_ToJSONType_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send _value jm_getJSONType_0)))))
    (define/public (jm_ToJSON_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send _value jm_toJSONAsString_0))))) jp1)]))
    (define/public (jm_SceneInstancesCount_1 _size)
    (let ()
      (let/ec jreturn
        (jreturn _size))))
    (define/public (jm_MouseX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_point (JR.get-field f_gameGlobalsFactory this)) jm_getX_0)))))
    (define/public (jm_MouseY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_point (JR.get-field f_gameGlobalsFactory this)) jm_getY_0)))))
    (define/public (jm_MouseX_2 _layer _camera)
    (let ([_zoom JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _zoom (if (GDSceneGlobals.jm_hasCurrent_0) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraZoom_1 _layer) 1.0))
        (set! _offset (JR.i32 (- (JR.send this jm_MouseX_0) (JR.idiv (JR.send this jm_SceneWindowWidth_0) 2))))
        (jreturn (JR.i32 (+ (JR.send this jm_CameraX_2 _layer _camera) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _offset) _zoom)))))))))
    (define/public (jm_MouseY_2 _layer _camera)
    (let ([_zoom JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _zoom (if (GDSceneGlobals.jm_hasCurrent_0) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraZoom_1 _layer) 1.0))
        (set! _offset (JR.i32 (- (JR.send this jm_MouseY_0) (JR.idiv (JR.send this jm_SceneWindowHeight_0) 2))))
        (jreturn (JR.i32 (+ (JR.send this jm_CameraY_2 _layer _camera) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (JR.toDouble _offset) _zoom)))))))))
    (define/public (jm_CameraCenterX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraX_2 "" 0)))))
    (define/public (jm_CameraCenterY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraY_2 "" 0)))))
    (define/public (jm_CameraCenterX_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraX_2 _layer 0)))))
    (define/public (jm_CameraCenterY_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraY_2 _layer 0)))))
    (define/public (jm_CameraCenterX_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraX_2 _layer _camera)))))
    (define/public (jm_CameraCenterY_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraY_2 _layer _camera)))))
    (define/public (jm_CameraX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraX_2 "" 0)))))
    (define/public (jm_CameraX_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (if (GDSceneGlobals.jm_hasCurrent_0) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraLeft_1 _layer) 0) (JR.idiv (JR.send this jm_SceneWindowWidth_0) 2)))))))
    (define/public (jm_CameraY_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (if (GDSceneGlobals.jm_hasCurrent_0) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraTop_1 _layer) 0) (JR.idiv (JR.send this jm_SceneWindowHeight_0) 2)))))))
    (define/public (jm_CameraWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraWidth_2 "" 0)))))
    (define/public (jm_CameraHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_CameraHeight_2 "" 0)))))
    (define/public (jm_CameraWidth_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_SceneWindowWidth_0)))))
    (define/public (jm_CameraHeight_2 _layer _camera)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_SceneWindowHeight_0)))))
    (define/public (jm_TimerElapsedTime_1 _timeDelayHelper)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send _timeDelayHelper jm_getElapsed_1 (JR.get-field f_lastStartTime (JR.get-field f_globalsGameTickTimeDelayHelper this))) 1000)))))
    (define/public (jm_GetArgumentAsNumber_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn _value))))
    (define/public (jm_trunc_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT _value)))))
    (define/public (jm_floor_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 _value))))) jp1)]
        [(and (real? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (floor (JR.toDouble _value))))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (floor _value)))))) jp1)]))
    (define/public (jm_mod_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2))
         ((lambda (_value _mod)
    (let ()
      (let/ec jreturn
        (jreturn (JR.irem _value _mod))))) jp1 jp2)]
        [else
         ((lambda (_value _mod)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (JR.frem _value _mod)))))) jp1 jp2)]))
    (define/public (jm_XFromAngleAndDistance_2 _degrees _distance)
    (let ()
      (let/ec jreturn
        (jreturn (* _distance (cos (toRadians _degrees)))))))
    (define/public (jm_YFromAngleAndDistance_2 _degrees _distance)
    (let ()
      (let/ec jreturn
        (jreturn (* _distance (sin (toRadians _degrees)))))))
    (define/public (jm_AngleDifference_2 _first _second)
    (let ()
      (let/ec jreturn
        (jreturn (IEEEremainder (- _first _second) 360.0)))))
    (define/public (jm_AngleBetweenPositions_4 _x1 _y1 _x2 _y2)
    (let ()
      (let/ec jreturn
        (jreturn (toDegrees (atan2 (- _y2 _y1) (- _x2 _x1)))))))
    (define/public (jm_clamp_3 _value _minimum _maximum)
    (let ()
      (let/ec jreturn
        (jreturn (min _maximum (max _minimum _value))))))
    (define/public (jm_round_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [(and (real? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.round JR.d2l _value))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (JR.round JR.d2i _value)))))) jp1)]))
    (define/public (jm_abs_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (abs _value)))))) jp1)]
        [(and (real? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (abs _value))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (abs _value))))) jp1)]))
    (define/public (jm_log2_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (log (JR.toDouble _value))))))
    (define/public (jm_sqrt_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (sqrt _value)))))
    (define/public (jm_sin_1 _angle)
    (let ()
      (let/ec jreturn
        (jreturn (sin _angle)))))
    (define/public (jm_cos_1 _angle)
    (let ()
      (let/ec jreturn
        (jreturn (cos _angle)))))
    (define/public (jm_min_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2))
         ((lambda (_min _max)
    (let ()
      (let/ec jreturn
        (jreturn (min _min _max))))) jp1 jp2)]
        [else
         ((lambda (_first _second)
    (let ()
      (let/ec jreturn
        (jreturn (min _first _second))))) jp1 jp2)]))
    (define/public (jm_max_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2))
         ((lambda (_min _max)
    (let ()
      (let/ec jreturn
        (jreturn (max _min _max))))) jp1 jp2)]
        [else
         ((lambda (_first _second)
    (let ()
      (let/ec jreturn
        (jreturn (max _first _second))))) jp1 jp2)]))
    (define/public (jm_ceil_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (ceil _value))))))
    (define/public (jm_ToRad_1 _angdeg)
    (let ()
      (let/ec jreturn
        (jreturn _angdeg))))
    (define/public (jm_Time_1 _field)
    (let ([_now JR.null])
      (let/ec jreturn
        (set! _now (Date.jnew_0))
        (let ([jswitch _field]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.send _now jm_getTime_0)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send _now jm_getHours_0)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.send _now jm_getMinutes_0)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.send _now jm_getSeconds_0)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (JR.send _now jm_getDate_0)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (JR.send _now jm_getMonth_0)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (JR.send _now jm_getYear_0)) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (JR.send _now jm_getDay_0)) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (JR.ldiv (JR.i32 (- (JR.send _now jm_getTime_0) (JR.send (Date.jnew_3 (JR.send _now jm_getYear_0) 0 0) jm_getTime_0))) 86400000)) (jcase10))]
        [jcase10 (lambda () (void)
                (jreturn 0))]) (cond
        [(or (equal? jswitch "timestamp")) (jcase1)]
        [(or (equal? jswitch "hour")) (jcase2)]
        [(or (equal? jswitch "min")) (jcase3)]
        [(or (equal? jswitch "sec")) (jcase4)]
        [(or (equal? jswitch "mday")) (jcase5)]
        [(or (equal? jswitch "mon")) (jcase6)]
        [(or (equal? jswitch "year")) (jcase7)]
        [(or (equal? jswitch "wday")) (jcase8)]
        [(or (equal? jswitch "yday")) (jcase9)] [else (jcase10)])))))))
    (define/public (jm_TimeFromStart_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.ldiv (JR.send (JR.get-field f_globalsGameTickTimeDelayHelper this) jm_getTimeFromStart_0) 100)))))
    (define/public (jm_NewLine_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NEW_LINE (JR.get-field f_commonSeps this))))))
    (define/public (jm_LastTouchId_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_LastEndedTouchId_0)
    (let ()
      (let/ec jreturn
        (jreturn 0))))
    (define/public (jm_StartedTouchCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_startedTouches_0)))))
    (define/public (jm_StartedTouchId_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_startedId_1 _index)))))
    (define/public (jm_TouchX_1 _touchId)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_touchCoordinate_2 _touchId #t)))))
    (define/public (jm_TouchY_1 _touchId)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_touchCoordinate_2 _touchId #f)))))
    (define/public (jm_TouchX_3 _touchId _name _unknown)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_TouchX_1 _touchId) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraLeft_1 _name)))))))
    (define/public (jm_TouchY_3 _touchId _name _unknown)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ (JR.send this jm_TouchY_1 _touchId) (JR.send (JR.get-field f_instructions (GDSceneGlobals.jm_current_0)) jm_cameraTop_1 _name)))))))
    (define/public (jm_ToNumber_1 _string)
    (let ()
      (let/ec jreturn
        (jreturn (Float.jm_parseFloat_1 _string)))))
    (define/public (jm_StrLength_1 _string)
    (let ()
      (let/ec jreturn
        (jreturn (string-length _string)))))
    (define/public (jm_StrFind_2 _string _key)
    (let ()
      (let/ec jreturn
        (jreturn (JR.indexOf _string _key)))))
    (define/public (jm_StrReplaceAll_3 _string _find _replace)
    (let ()
      (let/ec jreturn
        (jreturn (JR.replace _string _find _replace)))))
    (define/public (jm_SubStr_3 _string _startIndex _endIndex)
    (let ()
      (let/ec jreturn
        (jreturn (JR.substring _string _startIndex _endIndex)))))
    (define/public (jm_ToString_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (if (> (JR.send this jm_abs_1 _value) 499)
            (begin
            (jreturn (JR.str _value)))
            (begin
            (jreturn (JR.send (JR.get-field f_smallIntegerSingletonFactory this) jm_getString_1 _value))))))) jp1)]
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn _value)))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_fStringMaker this) jm_delete_2 0 (JR.valueCall (JR.get-field f_fStringMaker this) 'jm_length_0))
        (jreturn (JR.send (JR.send (JR.get-field f_fStringMaker this) jm_appendfloat_1 _value) jm_toString_0))))) jp1)]))
    (define/public (jm_LargeNumberToString_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str _value))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.castIntegral 'LONG _value)))))) jp1)]))
    (define/public (jm_ToNotString_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn _value))))))
(define (GDUtil.jclassValue) GDUtil%)
(JR.registerType "GDUtil" GDUtil%)

(define GDUtil.jcell_instance 'jnone)
(define (GDUtil.jstatic_instance)
  (when (eq? GDUtil.jcell_instance 'jnone) (set! GDUtil.jcell_instance (GDUtil.jnew_0)))
  GDUtil.jcell_instance)
(define (GDUtil.jsetstatic_instance value) (set! GDUtil.jcell_instance value))

(define (GDUtil.jinit_0 this)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_randomFactory this (MyRandomFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_globalsGameTickTimeDelayHelper this (GameTickTimeDelayHelper.jnew_1 (JR.currentTimeMillis)))
    
    (set-field! f_resizeMode this "")
    
    
    (set-field! f_currentSceneName this "")
    (set-field! f_fStringMaker this (StringMaker.jnew_0))
  (void))
(define (GDUtil.jnew_0)
  (define this (new GDUtil% [jclass "GDUtil"]))
  (GDUtil.jinit_0 this)
  this)

(define (GDUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDUtil.jstatic_instance)))))



