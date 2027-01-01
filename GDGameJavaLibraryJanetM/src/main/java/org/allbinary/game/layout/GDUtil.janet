# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Date :as Date)
(defn- GDSceneGlobals/jm_hasCurrent [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDSceneGlobals" "jm_hasCurrent" args))
(defn- GDSceneGlobals/jm_current [& args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDSceneGlobals" "jm_current" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- GameGlobalsFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/canvas/GameGlobalsFactory" "jm_getInstance" args))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- GameTickTimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelper" "jnew_1" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Float :as Float)
(import ../../../../java/lang/Math :as Math)

# Java class GDUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_TimeDelta nil)
(var jm_setAdaptResolution nil)
(var jm_setResizeMode nil)
(var jm_mouseInsideCanvas nil)
(var jm_setResolution nil)
(var jm_resetResolution nil)
(var jm_ScreenWidth nil)
(var jm_setCurrentSceneName nil)
(var jm_CurrentSceneName nil)
(var jm_SceneWindowWidth nil)
(var jm_getWindowHeightScale nil)
(var jm_SceneWindowHeight nil)
(var jm_createTint nil)
(var jm_RandomInRange nil)
(var jm_CameraBorderLeft_0 nil)
(var jm_CameraBorderLeft_1 nil)
(var jm_CameraBorderTop_1 nil)
(var jm_CameraBorderBottom_1 nil)
(var jm_CameraZoom nil)
(var jm_CameraBorderLeft_2 nil)
(var jm_CameraBorderTop_2 nil)
(var jm_CameraBorderRight_2 nil)
(var jm_CameraBorderBottom_2 nil)
(var jm_CameraBorderTop_0 nil)
(var jm_CameraBorderRight_0 nil)
(var jm_CameraBorderRight_1 nil)
(var jm_CameraBorderBottom_0 nil)
(var jm_CursorX_0 nil)
(var jm_CursorY_0 nil)
(var jm_CursorX_2 nil)
(var jm_CursorY_2 nil)
(var jm_Random_1 nil)
(var jm_DistanceBetweenPositions nil)
(var jm_lerp nil)
(var jm_RandomWithStep_3 nil)
(var jm_RandomWithStep_3 nil)
(var jm_RandomFloat nil)
(var jm_Random_1 nil)
(var jm_RandomFloatInRange_2 nil)
(var jm_RandomFloatInRange_2 nil)
(var jm_Variable_1 nil)
(var jm_Variable_1 nil)
(var jm_Variable_1 nil)
(var jm_Variable_1 nil)
(var jm_VariableString_1 nil)
(var jm_VariableString_1 nil)
(var jm_VariableString_1 nil)
(var jm_VariableChildCount_1 nil)
(var jm_VariableChildCount_1 nil)
(var jm_GlobalVariable_1 nil)
(var jm_GlobalVariable_1 nil)
(var jm_GlobalVariable_1 nil)
(var jm_GlobalVariable_1 nil)
(var jm_GlobalVariableString_1 nil)
(var jm_GlobalVariableString_1 nil)
(var jm_GlobalVariableString_1 nil)
(var jm_GlobalVariableChildCount_1 nil)
(var jm_GlobalVariableChildCount_1 nil)
(var jm_GlobalVariableChildCount_1 nil)
(var jm_GlobalVarToJSON_1 nil)
(var jm_GlobalVarToJSON_1 nil)
(var jm_GlobalVarToJSON_1 nil)
(var jm_ToJSONType nil)
(var jm_ToJSON_1 nil)
(var jm_ToJSON_1 nil)
(var jm_ToJSON_1 nil)
(var jm_ToJSON_1 nil)
(var jm_SceneInstancesCount nil)
(var jm_MouseX_0 nil)
(var jm_MouseY_0 nil)
(var jm_MouseX_2 nil)
(var jm_MouseY_2 nil)
(var jm_CameraCenterX_0 nil)
(var jm_CameraCenterY_0 nil)
(var jm_CameraCenterX_1 nil)
(var jm_CameraCenterY_1 nil)
(var jm_CameraCenterX_2 nil)
(var jm_CameraCenterY_2 nil)
(var jm_CameraX_0 nil)
(var jm_CameraX_2 nil)
(var jm_CameraY nil)
(var jm_CameraWidth_0 nil)
(var jm_CameraHeight_0 nil)
(var jm_CameraWidth_2 nil)
(var jm_CameraHeight_2 nil)
(var jm_TimerElapsedTime nil)
(var jm_GetArgumentAsNumber nil)
(var jm_trunc nil)
(var jm_floor_1 nil)
(var jm_floor_1 nil)
(var jm_floor_1 nil)
(var jm_floor_1 nil)
(var jm_mod_2 nil)
(var jm_mod_2 nil)
(var jm_XFromAngleAndDistance nil)
(var jm_YFromAngleAndDistance nil)
(var jm_AngleDifference nil)
(var jm_AngleBetweenPositions nil)
(var jm_clamp nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_abs_1 nil)
(var jm_abs_1 nil)
(var jm_abs_1 nil)
(var jm_log2 nil)
(var jm_sqrt nil)
(var jm_sin nil)
(var jm_cos nil)
(var jm_min_2 nil)
(var jm_max_2 nil)
(var jm_min_2 nil)
(var jm_max_2 nil)
(var jm_ceil nil)
(var jm_ToRad nil)
(var jm_Time nil)
(var jm_TimeFromStart nil)
(var jm_NewLine nil)
(var jm_LastTouchId nil)
(var jm_LastEndedTouchId nil)
(var jm_StartedTouchCount nil)
(var jm_StartedTouchId nil)
(var jm_TouchX_1 nil)
(var jm_TouchY_1 nil)
(var jm_TouchX_3 nil)
(var jm_TouchY_3 nil)
(var jm_ToNumber nil)
(var jm_StrLength nil)
(var jm_StrFind nil)
(var jm_StrReplaceAll nil)
(var jm_SubStr nil)
(var jm_ToString_1 nil)
(var jm_ToString_1 nil)
(var jm_ToString_1 nil)
(var jm_LargeNumberToString_1 nil)
(var jm_LargeNumberToString_1 nil)
(var jm_ToString_1 nil)
(var jm_ToNotString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDUtil" :jname "org.allbinary.game.layout.GDUtil" :f_commonSeps nil :f_smallIntegerSingletonFactory nil :f_randomFactory nil :f_gameGlobalsFactory nil :f_gameTickDisplayInfoSingleton nil :f_globalsGameTickTimeDelayHelper nil :f_adaptResolution false :f_resizeMode nil :f_resolutionWidth 0 :f_resolutionHeight 0 :f_currentSceneName nil :f_fStringMaker nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_randomFactory (MyRandomFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_globalsGameTickTimeDelayHelper (GameTickTimeDelayHelper/jnew_1 (JR/currentTimeMillis)))
    
    (put this :f_resizeMode "")
    
    
    (put this :f_currentSceneName "")
    (put this :f_fStringMaker (StringMaker/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_TimeDelta (fn jm_TimeDelta [this]
        (* (JR/l2d ((this :f_globalsGameTickTimeDelayHelper) :f_timeDelta)) .001)))
    
(set jm_setAdaptResolution (fn jm_setAdaptResolution [this _enabled _projectWidth _projectHeight]
        (if (and _enabled (= (this :f_resolutionWidth) 0))
            (do
            (JR/invoke this :jm_setResolution _projectWidth _projectHeight)))
        (set (this :f_adaptResolution) _enabled)))
    
(set jm_setResizeMode (fn jm_setResizeMode [this _mode]
        (set (this :f_resizeMode) _mode)))
    
(set jm_mouseInsideCanvas (fn jm_mouseInsideCanvas [this]
        (var _x (JR/invoke this :jm_MouseX))
        (var _y (JR/invoke this :jm_MouseY))
        (and (and (and (>= _x 0) (>= _y 0)) (< _x (JR/invoke this :jm_ScreenWidth))) (< _y (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight)))))
    
(set jm_setResolution (fn jm_setResolution [this _width _height]
        (if (and (> _width 0) (> _height 0))
            (do
            (set (this :f_resolutionWidth) _width)
            (set (this :f_resolutionHeight) _height)))))
    
(set jm_resetResolution (fn jm_resetResolution [this]
        (set (this :f_adaptResolution) false)
        (set (this :f_resizeMode) "")
        (set (this :f_resolutionWidth) 0)
        (set (this :f_resolutionHeight) 0)))
    
(set jm_ScreenWidth (fn jm_ScreenWidth [this]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth)))
    
(set jm_setCurrentSceneName (fn jm_setCurrentSceneName [this _name]
        (set (this :f_currentSceneName) _name)))
    
(set jm_CurrentSceneName (fn jm_CurrentSceneName [this]
        (this :f_currentSceneName)))
    
(set jm_SceneWindowWidth (fn jm_SceneWindowWidth [this]
        (var _physical (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth))
        (var _other (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight))
        (if (and (and (and (and (this :f_adaptResolution) (> (this :f_resolutionHeight) 0)) (> _physical 0)) (> _other 0)) (or (= "adaptWidth" (this :f_resizeMode)) (and (= "scaleOuter" (this :f_resizeMode)) (JR/lgt (JR/lmul _physical (this :f_resolutionHeight)) (JR/lmul _other (this :f_resolutionWidth))))))
            (do
            (break (JR/l2i (JR/ldiv (JR/lmul (this :f_resolutionHeight) _physical) _other)))))
        (break (if (> (this :f_resolutionWidth) 0) (this :f_resolutionWidth) _physical))))
    
(set jm_getWindowHeightScale (fn jm_getWindowHeightScale [this _designHeight]
        (var _height (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight))
        (if (> _height 0) (/ _height _designHeight) 1.0)))
    
(set jm_SceneWindowHeight (fn jm_SceneWindowHeight [this]
        (var _physical (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight))
        (var _other (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth))
        (if (and (and (and (and (this :f_adaptResolution) (> (this :f_resolutionWidth) 0)) (> _physical 0)) (> _other 0)) (or (= "adaptHeight" (this :f_resizeMode)) (and (= "scaleOuter" (this :f_resizeMode)) (JR/lgt (JR/lmul _physical (this :f_resolutionWidth)) (JR/lmul _other (this :f_resolutionHeight))))))
            (do
            (break (JR/l2i (JR/ldiv (JR/lmul (this :f_resolutionWidth) _physical) _other)))))
        (break (if (> (this :f_resolutionHeight) 0) (this :f_resolutionHeight) _physical))))
    
(set jm_createTint (fn jm_createTint [this _argb]
        (JR/invoke (BasicColorFactory/jm_getInstance) :jm_createInstanceA (JR/bitAnd _argb (JR/i32 0xff000000)) (JR/bitAnd _argb 0xffffff))))
    
(set jm_RandomInRange (fn jm_RandomInRange [this _a _b]
        (JR/add (min _a _b) (JR/invoke this :jm_Random (JR/i32 (math/abs (JR/i32 (- _b _a))))) true)))
    
(set jm_CameraBorderLeft_0 (fn jm_CameraBorderLeft_0 [this]
        (JR/i32 (- (JR/invoke this :jm_CameraX "" 0) (JR/idiv (JR/invoke this :jm_SceneWindowWidth) 2)))))
    
(set jm_CameraBorderLeft_1 (fn jm_CameraBorderLeft_1 [this _layer]
        (JR/invoke this :jm_CameraBorderLeft _layer 0)))
    
(set jm_CameraBorderTop_1 (fn jm_CameraBorderTop_1 [this _layer]
        (JR/invoke this :jm_CameraBorderTop _layer 0)))
    
(set jm_CameraBorderBottom_1 (fn jm_CameraBorderBottom_1 [this _layer]
        (JR/invoke this :jm_CameraBorderBottom _layer 0)))
    
(set jm_CameraZoom (fn jm_CameraZoom [this _layer _camera]
        (if (GDSceneGlobals/jm_hasCurrent) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraZoom _layer) 1.0)))
    
(set jm_CameraBorderLeft_2 (fn jm_CameraBorderLeft_2 [this _layer _camera]
        (JR/i32 (- (JR/invoke this :jm_CameraX _layer _camera) (JR/idiv (JR/invoke this :jm_SceneWindowWidth) 2)))))
    
(set jm_CameraBorderTop_2 (fn jm_CameraBorderTop_2 [this _layer _camera]
        (JR/i32 (- (JR/invoke this :jm_CameraY _layer _camera) (JR/idiv (JR/invoke this :jm_SceneWindowHeight) 2)))))
    
(set jm_CameraBorderRight_2 (fn jm_CameraBorderRight_2 [this _layer _camera]
        (JR/i32 (+ (JR/invoke this :jm_CameraBorderLeft _layer _camera) (JR/invoke this :jm_SceneWindowWidth)))))
    
(set jm_CameraBorderBottom_2 (fn jm_CameraBorderBottom_2 [this _layer _camera]
        (JR/i32 (+ (JR/invoke this :jm_CameraBorderTop _layer _camera) (JR/invoke this :jm_SceneWindowHeight)))))
    
(set jm_CameraBorderTop_0 (fn jm_CameraBorderTop_0 [this]
        (JR/i32 (- (JR/invoke this :jm_CameraY "" 0) (JR/idiv (JR/invoke this :jm_SceneWindowHeight) 2)))))
    
(set jm_CameraBorderRight_0 (fn jm_CameraBorderRight_0 [this]
        (JR/i32 (+ (JR/invoke this :jm_CameraBorderLeft) (JR/invoke this :jm_SceneWindowWidth)))))
    
(set jm_CameraBorderRight_1 (fn jm_CameraBorderRight_1 [this _layer]
        (var _width (JR/invoke this :jm_SceneWindowWidth))
        (JR/i32 (+ (JR/i32 (- (JR/invoke this :jm_CameraX _layer 0) (JR/idiv _width 2))) _width))))
    
(set jm_CameraBorderBottom_0 (fn jm_CameraBorderBottom_0 [this]
        (JR/i32 (+ (JR/invoke this :jm_CameraBorderTop) (JR/invoke this :jm_SceneWindowHeight)))))
    
(set jm_CursorX_0 (fn jm_CursorX_0 [this]
        (JR/i32 (+ (JR/invoke this :jm_MouseX) (JR/invoke this :jm_CameraBorderLeft)))))
    
(set jm_CursorY_0 (fn jm_CursorY_0 [this]
        (JR/i32 (+ (JR/invoke this :jm_MouseY) (JR/invoke this :jm_CameraBorderTop)))))
    
(set jm_CursorX_2 (fn jm_CursorX_2 [this _layer _camera]
        (JR/i32 (+ (JR/invoke this :jm_MouseX) (JR/invoke this :jm_CameraBorderLeft _layer _camera)))))
    
(set jm_CursorY_2 (fn jm_CursorY_2 [this _layer _camera]
        (JR/i32 (+ (JR/invoke this :jm_MouseY) (JR/invoke this :jm_CameraBorderTop _layer _camera)))))
    
(set jm_Random_1 (JR/overload jm_Random_1 ["Any" "INT" ] (fn  [this _range]
        (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt (JR/i32 (+ _range 1))))))
    
(set jm_DistanceBetweenPositions (fn jm_DistanceBetweenPositions [this _x _y _otherX _otherY]
        (var _dx (- _otherX _x))
        (var _dy (- _otherY _y))
        (math/sqrt (+ (* _dx _dx) (* _dy _dy)))))
    
(set jm_lerp (fn jm_lerp [this _start _end _fraction]
        (JR/l2i (JR/javaRound (+ _start (* (- _end _start) _fraction)) false))))
    
(set jm_RandomWithStep_3 (JR/overload jm_RandomWithStep_3 ["Any" "DOUBLE" "DOUBLE" "DOUBLE" ] (fn  [this _min _max _step]
        (if (or (<= _max _min) (<= _step 0))
            (do
            (break _min)))
        (var _intervals (/ (- _max _min) _step))
        (var _choices (+ (math/floor (+ _intervals (JR/math_ulp _intervals))) 1))
        (break (min _max (+ _min (* (math/floor (* (math/random) _choices)) _step)))))))
    
(set jm_RandomWithStep_3 (JR/overload jm_RandomWithStep_3 ["Any" "INT" "INT" "INT" ] (fn  [this _min _max _step]
        (if (<= _max _min)
            (do
            (break _min)))
        (var _stride (max 1 _step))
        (var _choices (JR/ladd (JR/ldiv (JR/lsub _max _min) _stride) 1))
        (if (JR/lle _choices (Integer/jstatic_MAX_VALUE))
            (do
            (break (JR/add _min (JR/lmul (JR/invoke this :jm_Random (JR/i32 (- (JR/l2i _choices) 1))) _stride) true))))
        (break (JR/l2i (JR/ladd _min (JR/lmul (JR/d2l (* (math/random) (JR/l2d _choices))) _stride)))))))
    
(set jm_RandomFloat (fn jm_RandomFloat [this _range]
        (if (<= _range 0)
            (do
            (break 0)))
        (break (JR/invoke this :jm_Random _range))))
    
(set jm_Random_1 (JR/overload jm_Random_1 ["Any" "DOUBLE" ] (fn  [this _range]
        (/ (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt (JR/d2i (* _range 1000))) 1000))))
    
(set jm_RandomFloatInRange_2 (JR/overload jm_RandomFloatInRange_2 ["Any" "DOUBLE" "DOUBLE" ] (fn  [this _min _max]
        (var _next (- _max _min))
        (var _nextF (* (JR/f32 _next) 1000))
        (var _nextI (JR/javaRound _nextF true))
        (var _random (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt _nextI))
        (var _randomF _random)
        (var _result (+ (JR/f32 _min) (/ _randomF 1000)))
        _result)))
    
(set jm_RandomFloatInRange_2 (JR/overload jm_RandomFloatInRange_2 ["Any" "FLOAT" "FLOAT" ] (fn  [this _min _max]
        (var _nextF (* (- _max _min) 1000))
        (var _nextI (JR/javaRound _nextF true))
        (var _random (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt _nextI))
        (var _randomF _random)
        (var _result (+ _min (/ _randomF 1000)))
        _result)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "FLOAT" ] (fn  [this _value]
        _value)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "DOUBLE" ] (fn  [this _value]
        _value)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_VariableString_1 (JR/overload jm_VariableString_1 ["Any" "String" ] (fn  [this _string]
        _string)))
    
(set jm_VariableString_1 (JR/overload jm_VariableString_1 ["Any" "Any" ] (fn  [this _anyType]
        (JR/toString _anyType))))
    
(set jm_VariableString_1 (JR/overload jm_VariableString_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_VariableChildCount_1 (JR/overload jm_VariableChildCount_1 ["Any" "[String" ] (fn  [this _array]
        (length _array))))
    
(set jm_VariableChildCount_1 (JR/overload jm_VariableChildCount_1 ["Any" "[I" ] (fn  [this _array]
        (length _array))))
    
(set jm_GlobalVariable_1 (JR/overload jm_GlobalVariable_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVariable_1 (JR/overload jm_GlobalVariable_1 ["Any" "FLOAT" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVariable_1 (JR/overload jm_GlobalVariable_1 ["Any" "LONG" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVariable_1 (JR/overload jm_GlobalVariable_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVariableString_1 (JR/overload jm_GlobalVariableString_1 ["Any" "INT" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_GlobalVariableString_1 (JR/overload jm_GlobalVariableString_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_GlobalVariableString_1 (JR/overload jm_GlobalVariableString_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVariableChildCount_1 (JR/overload jm_GlobalVariableChildCount_1 ["Any" "[String" ] (fn  [this _array]
        (length _array))))
    
(set jm_GlobalVariableChildCount_1 (JR/overload jm_GlobalVariableChildCount_1 ["Any" "[I" ] (fn  [this _array]
        (length _array))))
    
(set jm_GlobalVariableChildCount_1 (JR/overload jm_GlobalVariableChildCount_1 ["Any" "[J" ] (fn  [this _array]
        (length _array))))
    
(set jm_GlobalVarToJSON_1 (JR/overload jm_GlobalVarToJSON_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_GlobalVarToJSON_1 (JR/overload jm_GlobalVarToJSON_1 ["Any" "INT" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_GlobalVarToJSON_1 (JR/overload jm_GlobalVarToJSON_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_ToJSONType (fn jm_ToJSONType [this _value]
        (JR/invoke _value :jm_getJSONType)))
    
(set jm_ToJSON_1 (JR/overload jm_ToJSON_1 ["Any" "GDStructure" ] (fn  [this _value]
        (JR/invoke _value :jm_toJSONAsString))))
    
(set jm_ToJSON_1 (JR/overload jm_ToJSON_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_ToJSON_1 (JR/overload jm_ToJSON_1 ["Any" "INT" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_ToJSON_1 (JR/overload jm_ToJSON_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_SceneInstancesCount (fn jm_SceneInstancesCount [this _size]
        _size))
    
(set jm_MouseX_0 (fn jm_MouseX_0 [this]
        (JR/invoke ((this :f_gameGlobalsFactory) :f_point) :jm_getX)))
    
(set jm_MouseY_0 (fn jm_MouseY_0 [this]
        (JR/invoke ((this :f_gameGlobalsFactory) :f_point) :jm_getY)))
    
(set jm_MouseX_2 (fn jm_MouseX_2 [this _layer _camera]
        (var _zoom (if (GDSceneGlobals/jm_hasCurrent) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraZoom _layer) 1.0))
        (var _offset (JR/i32 (- (JR/invoke this :jm_MouseX) (JR/idiv (JR/invoke this :jm_SceneWindowWidth) 2))))
        (JR/i32 (+ (JR/invoke this :jm_CameraX _layer _camera) (JR/l2i (JR/javaRound (/ _offset _zoom) false))))))
    
(set jm_MouseY_2 (fn jm_MouseY_2 [this _layer _camera]
        (var _zoom (if (GDSceneGlobals/jm_hasCurrent) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraZoom _layer) 1.0))
        (var _offset (JR/i32 (- (JR/invoke this :jm_MouseY) (JR/idiv (JR/invoke this :jm_SceneWindowHeight) 2))))
        (JR/i32 (+ (JR/invoke this :jm_CameraY _layer _camera) (JR/l2i (JR/javaRound (/ _offset _zoom) false))))))
    
(set jm_CameraCenterX_0 (fn jm_CameraCenterX_0 [this]
        (JR/invoke this :jm_CameraX "" 0)))
    
(set jm_CameraCenterY_0 (fn jm_CameraCenterY_0 [this]
        (JR/invoke this :jm_CameraY "" 0)))
    
(set jm_CameraCenterX_1 (fn jm_CameraCenterX_1 [this _layer]
        (JR/invoke this :jm_CameraX _layer 0)))
    
(set jm_CameraCenterY_1 (fn jm_CameraCenterY_1 [this _layer]
        (JR/invoke this :jm_CameraY _layer 0)))
    
(set jm_CameraCenterX_2 (fn jm_CameraCenterX_2 [this _layer _camera]
        (JR/invoke this :jm_CameraX _layer _camera)))
    
(set jm_CameraCenterY_2 (fn jm_CameraCenterY_2 [this _layer _camera]
        (JR/invoke this :jm_CameraY _layer _camera)))
    
(set jm_CameraX_0 (fn jm_CameraX_0 [this]
        (JR/invoke this :jm_CameraX "" 0)))
    
(set jm_CameraX_2 (fn jm_CameraX_2 [this _layer _camera]
        (JR/i32 (+ (if (GDSceneGlobals/jm_hasCurrent) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraLeft _layer) 0) (JR/idiv (JR/invoke this :jm_SceneWindowWidth) 2)))))
    
(set jm_CameraY (fn jm_CameraY [this _layer _camera]
        (JR/i32 (+ (if (GDSceneGlobals/jm_hasCurrent) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraTop _layer) 0) (JR/idiv (JR/invoke this :jm_SceneWindowHeight) 2)))))
    
(set jm_CameraWidth_0 (fn jm_CameraWidth_0 [this]
        (JR/invoke this :jm_CameraWidth "" 0)))
    
(set jm_CameraHeight_0 (fn jm_CameraHeight_0 [this]
        (JR/invoke this :jm_CameraHeight "" 0)))
    
(set jm_CameraWidth_2 (fn jm_CameraWidth_2 [this _layer _camera]
        (JR/invoke this :jm_SceneWindowWidth)))
    
(set jm_CameraHeight_2 (fn jm_CameraHeight_2 [this _layer _camera]
        (JR/invoke this :jm_SceneWindowHeight)))
    
(set jm_TimerElapsedTime (fn jm_TimerElapsedTime [this _timeDelayHelper]
        (JR/ldiv (JR/invoke _timeDelayHelper :jm_getElapsed ((this :f_globalsGameTickTimeDelayHelper) :f_lastStartTime)) 1000)))
    
(set jm_GetArgumentAsNumber (fn jm_GetArgumentAsNumber [this _value]
        _value))
    
(set jm_trunc (fn jm_trunc [this _value]
        (JR/d2i _value)))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/l2d _value))))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "FLOAT" ] (fn  [this _value]
        (JR/f32 (math/floor _value)))))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "DOUBLE" ] (fn  [this _value]
        (JR/d2i (math/floor _value)))))
    
(set jm_mod_2 (JR/overload jm_mod_2 ["Any" "DOUBLE" "DOUBLE" ] (fn  [this _value _mod]
        (JR/f32 (% _value _mod)))))
    
(set jm_mod_2 (JR/overload jm_mod_2 ["Any" "INT" "INT" ] (fn  [this _value _mod]
        (JR/irem _value _mod))))
    
(set jm_XFromAngleAndDistance (fn jm_XFromAngleAndDistance [this _degrees _distance]
        (* _distance (math/cos (* _degrees (/ math/pi 180))))))
    
(set jm_YFromAngleAndDistance (fn jm_YFromAngleAndDistance [this _degrees _distance]
        (* _distance (math/sin (* _degrees (/ math/pi 180))))))
    
(set jm_AngleDifference (fn jm_AngleDifference [this _first _second]
        (JR/math_IEEEremainder (- _first _second) 360.0)))
    
(set jm_AngleBetweenPositions (fn jm_AngleBetweenPositions [this _x1 _y1 _x2 _y2]
        (* (math/atan2 (- _y2 _y1) (- _x2 _x1)) (/ 180 math/pi))))
    
(set jm_clamp (fn jm_clamp [this _value _minimum _maximum]
        (min _maximum (max _minimum _value))))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "LONG" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "DOUBLE" ] (fn  [this _value]
        (JR/javaRound _value false))))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "FLOAT" ] (fn  [this _value]
        (JR/javaRound _value true))))
    
(set jm_abs_1 (JR/overload jm_abs_1 ["Any" "INT" ] (fn  [this _value]
        (JR/i32 (math/abs _value)))))
    
(set jm_abs_1 (JR/overload jm_abs_1 ["Any" "DOUBLE" ] (fn  [this _value]
        (math/abs _value))))
    
(set jm_abs_1 (JR/overload jm_abs_1 ["Any" "FLOAT" ] (fn  [this _value]
        (math/abs _value))))
    
(set jm_log2 (fn jm_log2 [this _value]
        (math/log _value)))
    
(set jm_sqrt (fn jm_sqrt [this _value]
        (math/sqrt _value)))
    
(set jm_sin (fn jm_sin [this _angle]
        (math/sin _angle)))
    
(set jm_cos (fn jm_cos [this _angle]
        (math/cos _angle)))
    
(set jm_min_2 (JR/overload jm_min_2 ["Any" "DOUBLE" "DOUBLE" ] (fn  [this _first _second]
        (min _first _second))))
    
(set jm_max_2 (JR/overload jm_max_2 ["Any" "DOUBLE" "DOUBLE" ] (fn  [this _first _second]
        (max _first _second))))
    
(set jm_min_2 (JR/overload jm_min_2 ["Any" "INT" "INT" ] (fn  [this _min _max]
        (min _min _max))))
    
(set jm_max_2 (JR/overload jm_max_2 ["Any" "INT" "INT" ] (fn  [this _min _max]
        (max _min _max))))
    
(set jm_ceil (fn jm_ceil [this _value]
        (JR/d2i (math/ceil _value))))
    
(set jm_ToRad (fn jm_ToRad [this _angdeg]
        _angdeg))
    
(set jm_Time (fn jm_Time [this _field]
    (label jreturn
        (var _now (Date/jnew_0))
        (do (def jswitch _field)
            (cond
                (or (= jswitch "timestamp")) (do
                (return jreturn (JR/invoke _now :jm_getTime)))
                (or (= jswitch "hour")) (do
                (return jreturn (JR/invoke _now :jm_getHours)))
                (or (= jswitch "min")) (do
                (return jreturn (JR/invoke _now :jm_getMinutes)))
                (or (= jswitch "sec")) (do
                (return jreturn (JR/invoke _now :jm_getSeconds)))
                (or (= jswitch "mday")) (do
                (return jreturn (JR/invoke _now :jm_getDate)))
                (or (= jswitch "mon")) (do
                (return jreturn (JR/invoke _now :jm_getMonth)))
                (or (= jswitch "year")) (do
                (return jreturn (JR/invoke _now :jm_getYear)))
                (or (= jswitch "wday")) (do
                (return jreturn (JR/invoke _now :jm_getDay)))
                (or (= jswitch "yday")) (do
                (return jreturn (JR/ldiv (JR/lsub (JR/invoke _now :jm_getTime) (JR/invoke (Date/jnew_3 (JR/invoke _now :jm_getYear) 0 0) :jm_getTime)) 86400000)))
                (do
                (return jreturn 0)))))))
    
(set jm_TimeFromStart (fn jm_TimeFromStart [this]
        (JR/ldiv (JR/invoke (this :f_globalsGameTickTimeDelayHelper) :jm_getTimeFromStart) 100)))
    
(set jm_NewLine (fn jm_NewLine [this]
        ((this :f_commonSeps) :f_NEW_LINE)))
    
(set jm_LastTouchId (fn jm_LastTouchId [this]
        0))
    
(set jm_LastEndedTouchId (fn jm_LastEndedTouchId [this]
        0))
    
(set jm_StartedTouchCount (fn jm_StartedTouchCount [this]
        (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_startedTouches)))
    
(set jm_StartedTouchId (fn jm_StartedTouchId [this _index]
        (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_startedId _index)))
    
(set jm_TouchX_1 (fn jm_TouchX_1 [this _touchId]
        (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_touchCoordinate _touchId true)))
    
(set jm_TouchY_1 (fn jm_TouchY_1 [this _touchId]
        (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_touchCoordinate _touchId false)))
    
(set jm_TouchX_3 (fn jm_TouchX_3 [this _touchId _name _unknown]
        (JR/i32 (+ (JR/invoke this :jm_TouchX _touchId) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraLeft _name)))))
    
(set jm_TouchY_3 (fn jm_TouchY_3 [this _touchId _name _unknown]
        (JR/i32 (+ (JR/invoke this :jm_TouchY _touchId) (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_cameraTop _name)))))
    
(set jm_ToNumber (fn jm_ToNumber [this _string]
        (Float/jm_parseFloat _string)))
    
(set jm_StrLength (fn jm_StrLength [this _string]
        (length _string)))
    
(set jm_StrFind (fn jm_StrFind [this _string _key]
        (JR/indexOf _string _key)))
    
(set jm_StrReplaceAll (fn jm_StrReplaceAll [this _string _find _replace]
        (JR/replace _string _find _replace)))
    
(set jm_SubStr (fn jm_SubStr [this _string _startIndex _endIndex]
        (JR/substring _string _startIndex _endIndex)))
    
(set jm_ToString_1 (JR/overload jm_ToString_1 ["Any" "String" ] (fn  [this _value]
        _value)))
    
(set jm_ToString_1 (JR/overload jm_ToString_1 ["Any" "INT" ] (fn  [this _value]
        (if (> (JR/invoke this :jm_abs _value) 499)
            (do
            (break (JR/str _value)))
            (do
            (break (JR/invoke (this :f_smallIntegerSingletonFactory) :jm_getString _value)))))))
    
(set jm_ToString_1 (JR/overload jm_ToString_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_LargeNumberToString_1 (JR/overload jm_LargeNumberToString_1 ["Any" "LONG" ] (fn  [this _value]
        (JR/str _value))))
    
(set jm_LargeNumberToString_1 (JR/overload jm_LargeNumberToString_1 ["Any" "FLOAT" ] (fn  [this _value]
        (JR/str (JR/d2l _value)))))
    
(set jm_ToString_1 (JR/overload jm_ToString_1 ["Any" "FLOAT" ] (fn  [this _value]
        (JR/invoke (this :f_fStringMaker) :jm_delete 0 (JR/invoke (this :f_fStringMaker) :jm_length))
        (JR/invoke (JR/invoke (this :f_fStringMaker) :jm_appendfloat _value) :jm_toString))))
    
(set jm_ToNotString (fn jm_ToNotString [this _value]
        _value))

(set jproto @{:java-type "GDUtil" :java-interfaces [] :jm_TimeDelta jm_TimeDelta :jm_TimeDelta_0 jm_TimeDelta :jm_setAdaptResolution jm_setAdaptResolution :jm_setAdaptResolution_3 jm_setAdaptResolution :jm_setResizeMode jm_setResizeMode :types_jm_setResizeMode_1 ["Any" "String" ]  :jm_setResizeMode_1 jm_setResizeMode :jm_mouseInsideCanvas jm_mouseInsideCanvas :jm_mouseInsideCanvas_0 jm_mouseInsideCanvas :jm_setResolution jm_setResolution :jm_setResolution_2 jm_setResolution :jm_resetResolution jm_resetResolution :jm_resetResolution_0 jm_resetResolution :jm_ScreenWidth jm_ScreenWidth :jm_ScreenWidth_0 jm_ScreenWidth :jm_setCurrentSceneName jm_setCurrentSceneName :types_jm_setCurrentSceneName_1 ["Any" "String" ]  :jm_setCurrentSceneName_1 jm_setCurrentSceneName :jm_CurrentSceneName jm_CurrentSceneName :jm_CurrentSceneName_0 jm_CurrentSceneName :jm_SceneWindowWidth jm_SceneWindowWidth :jm_SceneWindowWidth_0 jm_SceneWindowWidth :jm_getWindowHeightScale jm_getWindowHeightScale :jm_getWindowHeightScale_1 jm_getWindowHeightScale :jm_SceneWindowHeight jm_SceneWindowHeight :jm_SceneWindowHeight_0 jm_SceneWindowHeight :jm_createTint jm_createTint :jm_createTint_1 jm_createTint :jm_RandomInRange jm_RandomInRange :jm_RandomInRange_2 jm_RandomInRange :jm_CameraBorderLeft_0 jm_CameraBorderLeft_0 :jm_CameraBorderLeft_1 jm_CameraBorderLeft_1 :types_jm_CameraBorderLeft_1 ["Any" "String" ]  :jm_CameraBorderTop_1 jm_CameraBorderTop_1 :types_jm_CameraBorderTop_1 ["Any" "String" ]  :jm_CameraBorderBottom_1 jm_CameraBorderBottom_1 :types_jm_CameraBorderBottom_1 ["Any" "String" ]  :jm_CameraZoom jm_CameraZoom :types_jm_CameraZoom_2 ["Any" "String" "INT" ]  :jm_CameraZoom_2 jm_CameraZoom :jm_CameraBorderLeft_2 jm_CameraBorderLeft_2 :types_jm_CameraBorderLeft_2 ["Any" "String" "INT" ]  :jm_CameraBorderTop_2 jm_CameraBorderTop_2 :types_jm_CameraBorderTop_2 ["Any" "String" "INT" ]  :jm_CameraBorderRight_2 jm_CameraBorderRight_2 :types_jm_CameraBorderRight_2 ["Any" "String" "INT" ]  :jm_CameraBorderBottom_2 jm_CameraBorderBottom_2 :types_jm_CameraBorderBottom_2 ["Any" "String" "INT" ]  :jm_CameraBorderTop_0 jm_CameraBorderTop_0 :jm_CameraBorderRight_0 jm_CameraBorderRight_0 :jm_CameraBorderRight_1 jm_CameraBorderRight_1 :types_jm_CameraBorderRight_1 ["Any" "String" ]  :jm_CameraBorderBottom_0 jm_CameraBorderBottom_0 :jm_CursorX_0 jm_CursorX_0 :jm_CursorY_0 jm_CursorY_0 :jm_CursorX_2 jm_CursorX_2 :types_jm_CursorX_2 ["Any" "String" "INT" ]  :jm_CursorY_2 jm_CursorY_2 :types_jm_CursorY_2 ["Any" "String" "INT" ]  :jm_Random_1 jm_Random_1 :jm_DistanceBetweenPositions jm_DistanceBetweenPositions :jm_DistanceBetweenPositions_4 jm_DistanceBetweenPositions :jm_lerp jm_lerp :jm_lerp_3 jm_lerp :jm_RandomWithStep_3 jm_RandomWithStep_3 :jm_RandomWithStep_3 jm_RandomWithStep_3 :jm_RandomFloat jm_RandomFloat :jm_RandomFloat_1 jm_RandomFloat :jm_Random_1 jm_Random_1 :jm_RandomFloatInRange_2 jm_RandomFloatInRange_2 :jm_RandomFloatInRange_2 jm_RandomFloatInRange_2 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariableString_1 jm_GlobalVariableString_1 :jm_GlobalVariableString_1 jm_GlobalVariableString_1 :jm_GlobalVariableString_1 jm_GlobalVariableString_1 :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_ToJSONType jm_ToJSONType :types_jm_ToJSONType_1 ["Any" "GDStructure" ]  :jm_ToJSONType_1 jm_ToJSONType :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_SceneInstancesCount jm_SceneInstancesCount :jm_SceneInstancesCount_1 jm_SceneInstancesCount :jm_MouseX_0 jm_MouseX_0 :jm_MouseY_0 jm_MouseY_0 :jm_MouseX_2 jm_MouseX_2 :types_jm_MouseX_2 ["Any" "String" "INT" ]  :jm_MouseY_2 jm_MouseY_2 :types_jm_MouseY_2 ["Any" "String" "INT" ]  :jm_CameraCenterX_0 jm_CameraCenterX_0 :jm_CameraCenterY_0 jm_CameraCenterY_0 :jm_CameraCenterX_1 jm_CameraCenterX_1 :types_jm_CameraCenterX_1 ["Any" "String" ]  :jm_CameraCenterY_1 jm_CameraCenterY_1 :types_jm_CameraCenterY_1 ["Any" "String" ]  :jm_CameraCenterX_2 jm_CameraCenterX_2 :types_jm_CameraCenterX_2 ["Any" "String" "INT" ]  :jm_CameraCenterY_2 jm_CameraCenterY_2 :types_jm_CameraCenterY_2 ["Any" "String" "INT" ]  :jm_CameraX_0 jm_CameraX_0 :jm_CameraX_2 jm_CameraX_2 :types_jm_CameraX_2 ["Any" "String" "INT" ]  :jm_CameraY jm_CameraY :types_jm_CameraY_2 ["Any" "String" "INT" ]  :jm_CameraY_2 jm_CameraY :jm_CameraWidth_0 jm_CameraWidth_0 :jm_CameraHeight_0 jm_CameraHeight_0 :jm_CameraWidth_2 jm_CameraWidth_2 :types_jm_CameraWidth_2 ["Any" "String" "INT" ]  :jm_CameraHeight_2 jm_CameraHeight_2 :types_jm_CameraHeight_2 ["Any" "String" "INT" ]  :jm_TimerElapsedTime jm_TimerElapsedTime :types_jm_TimerElapsedTime_1 ["Any" "TimeDelayHelper" ]  :jm_TimerElapsedTime_1 jm_TimerElapsedTime :jm_GetArgumentAsNumber jm_GetArgumentAsNumber :jm_GetArgumentAsNumber_1 jm_GetArgumentAsNumber :jm_trunc jm_trunc :jm_trunc_1 jm_trunc :jm_floor_1 jm_floor_1 :jm_floor_1 jm_floor_1 :jm_floor_1 jm_floor_1 :jm_floor_1 jm_floor_1 :jm_mod_2 jm_mod_2 :jm_mod_2 jm_mod_2 :jm_XFromAngleAndDistance jm_XFromAngleAndDistance :jm_XFromAngleAndDistance_2 jm_XFromAngleAndDistance :jm_YFromAngleAndDistance jm_YFromAngleAndDistance :jm_YFromAngleAndDistance_2 jm_YFromAngleAndDistance :jm_AngleDifference jm_AngleDifference :jm_AngleDifference_2 jm_AngleDifference :jm_AngleBetweenPositions jm_AngleBetweenPositions :jm_AngleBetweenPositions_4 jm_AngleBetweenPositions :jm_clamp jm_clamp :jm_clamp_3 jm_clamp :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_abs_1 jm_abs_1 :jm_abs_1 jm_abs_1 :jm_abs_1 jm_abs_1 :jm_log2 jm_log2 :jm_log2_1 jm_log2 :jm_sqrt jm_sqrt :jm_sqrt_1 jm_sqrt :jm_sin jm_sin :jm_sin_1 jm_sin :jm_cos jm_cos :jm_cos_1 jm_cos :jm_min_2 jm_min_2 :jm_max_2 jm_max_2 :jm_min_2 jm_min_2 :jm_max_2 jm_max_2 :jm_ceil jm_ceil :jm_ceil_1 jm_ceil :jm_ToRad jm_ToRad :jm_ToRad_1 jm_ToRad :jm_Time jm_Time :types_jm_Time_1 ["Any" "String" ]  :jm_Time_1 jm_Time :jm_TimeFromStart jm_TimeFromStart :jm_TimeFromStart_0 jm_TimeFromStart :jm_NewLine jm_NewLine :jm_NewLine_0 jm_NewLine :jm_LastTouchId jm_LastTouchId :jm_LastTouchId_0 jm_LastTouchId :jm_LastEndedTouchId jm_LastEndedTouchId :jm_LastEndedTouchId_0 jm_LastEndedTouchId :jm_StartedTouchCount jm_StartedTouchCount :jm_StartedTouchCount_0 jm_StartedTouchCount :jm_StartedTouchId jm_StartedTouchId :jm_StartedTouchId_1 jm_StartedTouchId :jm_TouchX_1 jm_TouchX_1 :jm_TouchY_1 jm_TouchY_1 :jm_TouchX_3 jm_TouchX_3 :types_jm_TouchX_3 ["Any" "INT" "String" "INT" ]  :jm_TouchY_3 jm_TouchY_3 :types_jm_TouchY_3 ["Any" "INT" "String" "INT" ]  :jm_ToNumber jm_ToNumber :types_jm_ToNumber_1 ["Any" "String" ]  :jm_ToNumber_1 jm_ToNumber :jm_StrLength jm_StrLength :types_jm_StrLength_1 ["Any" "String" ]  :jm_StrLength_1 jm_StrLength :jm_StrFind jm_StrFind :types_jm_StrFind_2 ["Any" "String" "String" ]  :jm_StrFind_2 jm_StrFind :jm_StrReplaceAll jm_StrReplaceAll :types_jm_StrReplaceAll_3 ["Any" "String" "String" "String" ]  :jm_StrReplaceAll_3 jm_StrReplaceAll :jm_SubStr jm_SubStr :types_jm_SubStr_3 ["Any" "String" "INT" "INT" ]  :jm_SubStr_3 jm_SubStr :jm_ToString_1 jm_ToString_1 :jm_ToString_1 jm_ToString_1 :jm_ToString_1 jm_ToString_1 :jm_LargeNumberToString_1 jm_LargeNumberToString_1 :jm_LargeNumberToString_1 jm_LargeNumberToString_1 :jm_ToString_1 jm_ToString_1 :jm_ToNotString jm_ToNotString :jm_ToNotString_1 jm_ToNotString})


