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

(ns GDUtil)

(JR/register 'GDUtil nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDUtil/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :commonSeps nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :randomFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :globalsGameTickTimeDelayHelper nil)
  (JR/fdefault this :adaptResolution false)
  (JR/fdefault this :resizeMode nil)
  (JR/fdefault this :resolutionWidth 0)
  (JR/fdefault this :resolutionHeight 0)
  (JR/fdefault this :currentSceneName nil)
  (JR/fdefault this :fStringMaker nil)
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :randomFactory (JR/scall 'MyRandomFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :globalsGameTickTimeDelayHelper (GameTickTimeDelayHelper/jnew_1 (java.lang.System/currentTimeMillis)))
    (JR/fset this :resizeMode "")
    (JR/fset this :currentSceneName "")
    (JR/fset this :fStringMaker (StringMaker/jnew_0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDUtil)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDUtil/jstatic_instance)))

    
(defn jm_TimeDelta_0 [this]
  (let []
        (* (double (JR/c2i (JR/fget (JR/fget this :globalsGameTickTimeDelayHelper) :timeDelta))) 0.001)))

    
(defn jm_setAdaptResolution_3 [this p_enabled p_projectWidth p_projectHeight]
  (let [ l_enabled p_enabled l_projectWidth p_projectWidth l_projectHeight p_projectHeight]
        (if (and l_enabled (== (JR/fget this :resolutionWidth) 0))
            (do
            (JR/invoke this :jm_setResolution_2 l_projectWidth l_projectHeight)))
        (JR/fset this :adaptResolution l_enabled)))
(JR/signature 'GDUtil :jm_setAdaptResolution_3 "ZII" 'jm_setAdaptResolution_3)

    
(defn jm_setResizeMode_1 [this p_mode]
  (let [ l_mode p_mode]
        (JR/fset this :resizeMode l_mode)))
(JR/signature 'GDUtil :jm_setResizeMode_1 "Ljava/lang/String;" 'jm_setResizeMode_1)

    
(defn jm_mouseInsideCanvas_0 [this]
  (let [ l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_x (JR/invoke this :jm_MouseX_0))
        (vreset! l_y (JR/invoke this :jm_MouseY_0))
        (and (and (and (>= @l_x 0) (>= @l_y 0)) (< @l_x (JR/invoke this :jm_ScreenWidth_0))) (< @l_y (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0)))))

    
(defn jm_setResolution_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (if (and (> l_width 0) (> l_height 0))
            (do
            (JR/fset this :resolutionWidth l_width)
            (JR/fset this :resolutionHeight l_height)))))
(JR/signature 'GDUtil :jm_setResolution_2 "II" 'jm_setResolution_2)

    
(defn jm_resetResolution_0 [this]
  (let []
        (JR/fset this :adaptResolution false)
        (JR/fset this :resizeMode "")
        (JR/fset this :resolutionWidth 0)
        (JR/fset this :resolutionHeight 0)))

    
(defn jm_ScreenWidth_0 [this]
  (let []
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0)))

    
(defn jm_setCurrentSceneName_1 [this p_name]
  (let [ l_name p_name]
        (JR/fset this :currentSceneName l_name)))
(JR/signature 'GDUtil :jm_setCurrentSceneName_1 "Ljava/lang/String;" 'jm_setCurrentSceneName_1)

    
(defn jm_CurrentSceneName_0 [this]
  (let []
        (JR/fget this :currentSceneName)))

    
(defn jm_SceneWindowWidth_0 [this]
  (let [ l_physical (volatile! nil) l_other (volatile! nil)](JR/method
        (vreset! l_physical (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0))
        (vreset! l_other (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0))
        (if (and (and (and (and (JR/fget this :adaptResolution) (> (JR/fget this :resolutionHeight) 0)) (> @l_physical 0)) (> @l_other 0)) (or (JR/sequals "adaptWidth" (JR/fget this :resizeMode)) (and (JR/sequals "scaleOuter" (JR/fget this :resizeMode)) (> (unchecked-multiply @l_physical (JR/fget this :resolutionHeight)) (unchecked-multiply @l_other (JR/fget this :resolutionWidth))))))
            (do
            (JR/jreturn (JR/i32 (JR/ldiv (unchecked-multiply (JR/fget this :resolutionHeight) @l_physical) @l_other)))))
        (if (> (JR/fget this :resolutionWidth) 0) (JR/fget this :resolutionWidth) @l_physical))))

    
(defn jm_getWindowHeightScale_1 [this p_designHeight]
  (let [ l_designHeight p_designHeight l_height (volatile! nil)]
        (vreset! l_height (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0))
        (if (> @l_height 0) (/ (double (JR/f32 @l_height)) (JR/f32 l_designHeight)) 1.0)))
(JR/signature 'GDUtil :jm_getWindowHeightScale_1 "I" 'jm_getWindowHeightScale_1)

    
(defn jm_SceneWindowHeight_0 [this]
  (let [ l_physical (volatile! nil) l_other (volatile! nil)](JR/method
        (vreset! l_physical (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0))
        (vreset! l_other (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0))
        (if (and (and (and (and (JR/fget this :adaptResolution) (> (JR/fget this :resolutionWidth) 0)) (> @l_physical 0)) (> @l_other 0)) (or (JR/sequals "adaptHeight" (JR/fget this :resizeMode)) (and (JR/sequals "scaleOuter" (JR/fget this :resizeMode)) (> (unchecked-multiply @l_physical (JR/fget this :resolutionWidth)) (unchecked-multiply @l_other (JR/fget this :resolutionHeight))))))
            (do
            (JR/jreturn (JR/i32 (JR/ldiv (unchecked-multiply (JR/fget this :resolutionWidth) @l_physical) @l_other)))))
        (if (> (JR/fget this :resolutionHeight) 0) (JR/fget this :resolutionHeight) @l_physical))))

    
(defn jm_createTint_1 [this p_argb]
  (let [ l_argb p_argb]
        (JR/invoke (JR/scall 'BasicColorFactory :jm_getInstance_0) :jm_createInstanceA_2 (bit-and l_argb (unchecked-int 0xff000000)) (bit-and l_argb (unchecked-int 0xffffff)))))
(JR/signature 'GDUtil :jm_createTint_1 "I" 'jm_createTint_1)

    
(defn jm_RandomInRange_2 [this p_a p_b]
  (let [ l_a p_a l_b p_b]
        (JR/add (min l_a l_b) (JR/invoke this :jm_Random_1 (abs (unchecked-int (unchecked-subtract l_b l_a)))))))
(JR/signature 'GDUtil :jm_RandomInRange_2 "II" 'jm_RandomInRange_2)

    
(defn jm_CameraBorderLeft_0 [this]
  (let []
        (unchecked-int (unchecked-subtract (JR/invoke this :jm_CameraX_2 "" 0) (JR/idiv (JR/invoke this :jm_SceneWindowWidth_0) 2)))))

    
(defn jm_CameraBorderLeft_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke this :jm_CameraBorderLeft_2 l_layer 0)))
(JR/signature 'GDUtil :jm_CameraBorderLeft_1 "Ljava/lang/String;" 'jm_CameraBorderLeft_1)

    
(defn jm_CameraBorderTop_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke this :jm_CameraBorderTop_2 l_layer 0)))
(JR/signature 'GDUtil :jm_CameraBorderTop_1 "Ljava/lang/String;" 'jm_CameraBorderTop_1)

    
(defn jm_CameraBorderBottom_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke this :jm_CameraBorderBottom_2 l_layer 0)))
(JR/signature 'GDUtil :jm_CameraBorderBottom_1 "Ljava/lang/String;" 'jm_CameraBorderBottom_1)

    
(defn jm_CameraZoom_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (if (JR/scall 'GDSceneGlobals :jm_hasCurrent_0) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraZoom_1 l_layer) 1.0)))
(JR/signature 'GDUtil :jm_CameraZoom_2 "Ljava/lang/String;I" 'jm_CameraZoom_2)

    
(defn jm_CameraBorderLeft_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-subtract (JR/invoke this :jm_CameraX_2 l_layer l_camera) (JR/idiv (JR/invoke this :jm_SceneWindowWidth_0) 2)))))
(JR/signature 'GDUtil :jm_CameraBorderLeft_2 "Ljava/lang/String;I" 'jm_CameraBorderLeft_2)

    
(defn jm_CameraBorderTop_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-subtract (JR/invoke this :jm_CameraY_2 l_layer l_camera) (JR/idiv (JR/invoke this :jm_SceneWindowHeight_0) 2)))))
(JR/signature 'GDUtil :jm_CameraBorderTop_2 "Ljava/lang/String;I" 'jm_CameraBorderTop_2)

    
(defn jm_CameraBorderRight_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraBorderLeft_2 l_layer l_camera) (JR/invoke this :jm_SceneWindowWidth_0)))))
(JR/signature 'GDUtil :jm_CameraBorderRight_2 "Ljava/lang/String;I" 'jm_CameraBorderRight_2)

    
(defn jm_CameraBorderBottom_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraBorderTop_2 l_layer l_camera) (JR/invoke this :jm_SceneWindowHeight_0)))))
(JR/signature 'GDUtil :jm_CameraBorderBottom_2 "Ljava/lang/String;I" 'jm_CameraBorderBottom_2)

    
(defn jm_CameraBorderTop_0 [this]
  (let []
        (unchecked-int (unchecked-subtract (JR/invoke this :jm_CameraY_2 "" 0) (JR/idiv (JR/invoke this :jm_SceneWindowHeight_0) 2)))))

    
(defn jm_CameraBorderRight_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraBorderLeft_0) (JR/invoke this :jm_SceneWindowWidth_0)))))

    
(defn jm_CameraBorderRight_1 [this p_layer]
  (let [ l_layer p_layer l_width (volatile! nil)]
        (vreset! l_width (JR/invoke this :jm_SceneWindowWidth_0))
        (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract (JR/invoke this :jm_CameraX_2 l_layer 0) (JR/idiv @l_width 2))) @l_width))))
(JR/signature 'GDUtil :jm_CameraBorderRight_1 "Ljava/lang/String;" 'jm_CameraBorderRight_1)

    
(defn jm_CameraBorderBottom_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraBorderTop_0) (JR/invoke this :jm_SceneWindowHeight_0)))))

    
(defn jm_CursorX_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/invoke this :jm_MouseX_0) (JR/invoke this :jm_CameraBorderLeft_0)))))

    
(defn jm_CursorY_0 [this]
  (let []
        (unchecked-int (unchecked-add (JR/invoke this :jm_MouseY_0) (JR/invoke this :jm_CameraBorderTop_0)))))

    
(defn jm_CursorX_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (JR/invoke this :jm_MouseX_0) (JR/invoke this :jm_CameraBorderLeft_2 l_layer l_camera)))))
(JR/signature 'GDUtil :jm_CursorX_2 "Ljava/lang/String;I" 'jm_CursorX_2)

    
(defn jm_CursorY_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (JR/invoke this :jm_MouseY_0) (JR/invoke this :jm_CameraBorderTop_2 l_layer l_camera)))))
(JR/signature 'GDUtil :jm_CursorY_2 "Ljava/lang/String;I" 'jm_CursorY_2)

    
(defn jm_Random_1_oI [this p_range]
  (let [ l_range p_range]
        (JR/invoke (JR/fget this :randomFactory) :jm_getAbsoluteNextInt_1 (unchecked-int (unchecked-add l_range 1)))))
(JR/signature 'GDUtil :jm_Random_1 "I" 'jm_Random_1_oI)

(declare jm_Random_1_oI jm_Random_1_oD)
(defn jm_Random_1 [& jargs]
  (JR/overload "jm_Random_1" [["I" jm_Random_1_oI]["D" jm_Random_1_oD]] (rest jargs) jargs))

    
(defn jm_DistanceBetweenPositions_4 [this p_x p_y p_otherX p_otherY]
  (let [ l_x p_x l_y p_y l_otherX p_otherX l_otherY p_otherY l_dx (volatile! nil) l_dy (volatile! nil)]
        (vreset! l_dx (- l_otherX l_x))
        (vreset! l_dy (- l_otherY l_y))
        (java.lang.Math/sqrt (double (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy))))))
(JR/signature 'GDUtil :jm_DistanceBetweenPositions_4 "DDDD" 'jm_DistanceBetweenPositions_4)

    
(defn jm_lerp_3 [this p_start p_end p_fraction]
  (let [ l_start p_start l_end p_end l_fraction p_fraction]
        (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i l_start)) (* (- (double (JR/c2i l_end)) (double (JR/c2i l_start))) l_fraction)))))))
(JR/signature 'GDUtil :jm_lerp_3 "IID" 'jm_lerp_3)

    
(defn jm_RandomWithStep_3_oDDD [this p_min p_max p_step]
  (let [ l_min p_min l_max p_max l_step p_step l_intervals (volatile! nil) l_choices (volatile! nil)](JR/method
        (if (or (<= l_max l_min) (<= l_step 0.0))
            (do
            (JR/jreturn l_min)))
        (vreset! l_intervals (/ (double (- l_max l_min)) l_step))
        (vreset! l_choices (JR/add (java.lang.Math/floor (double (JR/add @l_intervals (java.lang.Math/ulp (double @l_intervals))))) 1.0))
        (min l_max (JR/add l_min (* (java.lang.Math/floor (double (* (java.lang.Math/random) @l_choices))) l_step))))))
(JR/signature 'GDUtil :jm_RandomWithStep_3 "DDD" 'jm_RandomWithStep_3_oDDD)

(declare jm_RandomWithStep_3_oDDD jm_RandomWithStep_3_oIII)
(defn jm_RandomWithStep_3 [& jargs]
  (JR/overload "jm_RandomWithStep_3" [["DDD" jm_RandomWithStep_3_oDDD]["III" jm_RandomWithStep_3_oIII]] (rest jargs) jargs))

    
(defn jm_RandomWithStep_3_oIII [this p_min p_max p_step]
  (let [ l_min p_min l_max p_max l_step p_step l_stride (volatile! nil) l_choices (volatile! nil)](JR/method
        (if (<= l_max l_min)
            (do
            (JR/jreturn l_min)))
        (vreset! l_stride (max 1 l_step))
        (vreset! l_choices (unchecked-add (JR/ldiv (unchecked-subtract l_max l_min) @l_stride) 1))
        (if (<= @l_choices java.lang.Integer/MAX_VALUE)
            (do
            (JR/jreturn (JR/i32 (JR/add l_min (unchecked-multiply (JR/invoke this :jm_Random_1 (unchecked-int (unchecked-subtract (JR/i32 @l_choices) 1))) @l_stride))))))
        (JR/i32 (unchecked-add l_min (unchecked-multiply (JR/d2l (* (java.lang.Math/random) (double (JR/c2i @l_choices)))) @l_stride))))))
(JR/signature 'GDUtil :jm_RandomWithStep_3 "III" 'jm_RandomWithStep_3_oIII)

    
(defn jm_RandomFloat_1 [this p_range]
  (let [ l_range p_range](JR/method
        (if (<= l_range 0.0)
            (do
            (JR/jreturn 0.0)))
        (JR/invoke this :jm_Random_1 l_range))))
(JR/signature 'GDUtil :jm_RandomFloat_1 "D" 'jm_RandomFloat_1)

    
(defn jm_Random_1_oD [this p_range]
  (let [ l_range p_range]
        (/ (double (JR/f32 (JR/invoke (JR/fget this :randomFactory) :jm_getAbsoluteNextInt_1 (JR/d2i (* l_range 1000.0))))) 1000.0)))
(JR/signature 'GDUtil :jm_Random_1 "D" 'jm_Random_1_oD)

    
(defn jm_RandomFloatInRange_2_oDD [this p_min p_max]
  (let [ l_min p_min l_max p_max l_next (volatile! nil) l_nextF (volatile! nil) l_nextI (volatile! nil) l_random (volatile! nil) l_randomF (volatile! nil) l_result (volatile! nil)]
        (vreset! l_next (- l_max l_min))
        (vreset! l_nextF (* (JR/f32 @l_next) 1000.0))
        (vreset! l_nextI (java.lang.Math/round (double @l_nextF)))
        (vreset! l_random (JR/invoke (JR/fget this :randomFactory) :jm_getAbsoluteNextInt_1 @l_nextI))
        (vreset! l_randomF (JR/f32 @l_random))
        (vreset! l_result (JR/add (JR/f32 l_min) (/ (double @l_randomF) 1000.0)))
        @l_result))
(JR/signature 'GDUtil :jm_RandomFloatInRange_2 "DD" 'jm_RandomFloatInRange_2_oDD)

(declare jm_RandomFloatInRange_2_oDD jm_RandomFloatInRange_2_oFF)
(defn jm_RandomFloatInRange_2 [& jargs]
  (JR/overload "jm_RandomFloatInRange_2" [["DD" jm_RandomFloatInRange_2_oDD]["FF" jm_RandomFloatInRange_2_oFF]] (rest jargs) jargs))

    
(defn jm_RandomFloatInRange_2_oFF [this p_min p_max]
  (let [ l_min p_min l_max p_max l_nextF (volatile! nil) l_nextI (volatile! nil) l_random (volatile! nil) l_randomF (volatile! nil) l_result (volatile! nil)]
        (vreset! l_nextF (* (- l_max l_min) 1000.0))
        (vreset! l_nextI (java.lang.Math/round (double @l_nextF)))
        (vreset! l_random (JR/invoke (JR/fget this :randomFactory) :jm_getAbsoluteNextInt_1 @l_nextI))
        (vreset! l_randomF (JR/f32 @l_random))
        (vreset! l_result (JR/add l_min (/ (double @l_randomF) 1000.0)))
        @l_result))
(JR/signature 'GDUtil :jm_RandomFloatInRange_2 "FF" 'jm_RandomFloatInRange_2_oFF)

    
(defn jm_Variable_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_Variable_1 "I" 'jm_Variable_1_oI)

(declare jm_Variable_1_oI jm_Variable_1_oF jm_Variable_1_oD jm_Variable_1_oLjava_lang_String_)
(defn jm_Variable_1 [& jargs]
  (JR/overload "jm_Variable_1" [["I" jm_Variable_1_oI]["F" jm_Variable_1_oF]["D" jm_Variable_1_oD]["Ljava/lang/String;" jm_Variable_1_oLjava_lang_String_]] (rest jargs) jargs))

    
(defn jm_Variable_1_oF [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_Variable_1 "F" 'jm_Variable_1_oF)

    
(defn jm_Variable_1_oD [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_Variable_1 "D" 'jm_Variable_1_oD)

    
(defn jm_Variable_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_Variable_1 "Ljava/lang/String;" 'jm_Variable_1_oLjava_lang_String_)

    
(defn jm_VariableString_1_oLjava_lang_String_ [this p_string]
  (let [ l_string p_string]
        l_string))
(JR/signature 'GDUtil :jm_VariableString_1 "Ljava/lang/String;" 'jm_VariableString_1_oLjava_lang_String_)

(declare jm_VariableString_1_oLjava_lang_String_ jm_VariableString_1_oLjava_lang_Object_ jm_VariableString_1_oI)
(defn jm_VariableString_1 [& jargs]
  (JR/overload "jm_VariableString_1" [["Ljava/lang/String;" jm_VariableString_1_oLjava_lang_String_]["Ljava/lang/Object;" jm_VariableString_1_oLjava_lang_Object_]["I" jm_VariableString_1_oI]] (rest jargs) jargs))

    
(defn jm_VariableString_1_oLjava_lang_Object_ [this p_anyType]
  (let [ l_anyType p_anyType]
        (JR/to-string-of l_anyType)))
(JR/signature 'GDUtil :jm_VariableString_1 "Ljava/lang/Object;" 'jm_VariableString_1_oLjava_lang_Object_)

    
(defn jm_VariableString_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_VariableString_1 "I" 'jm_VariableString_1_oI)

    
(defn jm_VariableChildCount_1_oALjava_lang_String_ [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDUtil :jm_VariableChildCount_1 "[Ljava/lang/String;" 'jm_VariableChildCount_1_oALjava_lang_String_)

(declare jm_VariableChildCount_1_oALjava_lang_String_ jm_VariableChildCount_1_oAI)
(defn jm_VariableChildCount_1 [& jargs]
  (JR/overload "jm_VariableChildCount_1" [["[Ljava/lang/String;" jm_VariableChildCount_1_oALjava_lang_String_]["[I" jm_VariableChildCount_1_oAI]] (rest jargs) jargs))

    
(defn jm_VariableChildCount_1_oAI [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDUtil :jm_VariableChildCount_1 "[I" 'jm_VariableChildCount_1_oAI)

    
(defn jm_GlobalVariable_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariable_1 "Ljava/lang/String;" 'jm_GlobalVariable_1_oLjava_lang_String_)

(declare jm_GlobalVariable_1_oLjava_lang_String_ jm_GlobalVariable_1_oF jm_GlobalVariable_1_oJ jm_GlobalVariable_1_oI)
(defn jm_GlobalVariable_1 [& jargs]
  (JR/overload "jm_GlobalVariable_1" [["Ljava/lang/String;" jm_GlobalVariable_1_oLjava_lang_String_]["F" jm_GlobalVariable_1_oF]["J" jm_GlobalVariable_1_oJ]["I" jm_GlobalVariable_1_oI]] (rest jargs) jargs))

    
(defn jm_GlobalVariable_1_oF [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariable_1 "F" 'jm_GlobalVariable_1_oF)

    
(defn jm_GlobalVariable_1_oJ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariable_1 "J" 'jm_GlobalVariable_1_oJ)

    
(defn jm_GlobalVariable_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariable_1 "I" 'jm_GlobalVariable_1_oI)

    
(defn jm_GlobalVariableString_1_oI [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_GlobalVariableString_1 "I" 'jm_GlobalVariableString_1_oI)

(declare jm_GlobalVariableString_1_oI jm_GlobalVariableString_1_oJ jm_GlobalVariableString_1_oLjava_lang_String_)
(defn jm_GlobalVariableString_1 [& jargs]
  (JR/overload "jm_GlobalVariableString_1" [["I" jm_GlobalVariableString_1_oI]["J" jm_GlobalVariableString_1_oJ]["Ljava/lang/String;" jm_GlobalVariableString_1_oLjava_lang_String_]] (rest jargs) jargs))

    
(defn jm_GlobalVariableString_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_GlobalVariableString_1 "J" 'jm_GlobalVariableString_1_oJ)

    
(defn jm_GlobalVariableString_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariableString_1 "Ljava/lang/String;" 'jm_GlobalVariableString_1_oLjava_lang_String_)

    
(defn jm_GlobalVariableChildCount_1_oALjava_lang_String_ [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDUtil :jm_GlobalVariableChildCount_1 "[Ljava/lang/String;" 'jm_GlobalVariableChildCount_1_oALjava_lang_String_)

(declare jm_GlobalVariableChildCount_1_oALjava_lang_String_ jm_GlobalVariableChildCount_1_oAI jm_GlobalVariableChildCount_1_oAJ)
(defn jm_GlobalVariableChildCount_1 [& jargs]
  (JR/overload "jm_GlobalVariableChildCount_1" [["[Ljava/lang/String;" jm_GlobalVariableChildCount_1_oALjava_lang_String_]["[I" jm_GlobalVariableChildCount_1_oAI]["[J" jm_GlobalVariableChildCount_1_oAJ]] (rest jargs) jargs))

    
(defn jm_GlobalVariableChildCount_1_oAI [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDUtil :jm_GlobalVariableChildCount_1 "[I" 'jm_GlobalVariableChildCount_1_oAI)

    
(defn jm_GlobalVariableChildCount_1_oAJ [this p_array]
  (let [ l_array p_array]
        (JR/alen l_array)))
(JR/signature 'GDUtil :jm_GlobalVariableChildCount_1 "[J" 'jm_GlobalVariableChildCount_1_oAJ)

    
(defn jm_GlobalVarToJSON_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVarToJSON_1 "Ljava/lang/String;" 'jm_GlobalVarToJSON_1_oLjava_lang_String_)

(declare jm_GlobalVarToJSON_1_oLjava_lang_String_ jm_GlobalVarToJSON_1_oI jm_GlobalVarToJSON_1_oJ)
(defn jm_GlobalVarToJSON_1 [& jargs]
  (JR/overload "jm_GlobalVarToJSON_1" [["Ljava/lang/String;" jm_GlobalVarToJSON_1_oLjava_lang_String_]["I" jm_GlobalVarToJSON_1_oI]["J" jm_GlobalVarToJSON_1_oJ]] (rest jargs) jargs))

    
(defn jm_GlobalVarToJSON_1_oI [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_GlobalVarToJSON_1 "I" 'jm_GlobalVarToJSON_1_oI)

    
(defn jm_GlobalVarToJSON_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_GlobalVarToJSON_1 "J" 'jm_GlobalVarToJSON_1_oJ)

    
(defn jm_ToJSONType_1 [this p_value]
  (let [ l_value p_value]
        (JR/invoke l_value :jm_getJSONType_0)))
(JR/signature 'GDUtil :jm_ToJSONType_1 "Lorg/allbinary/game/configuration/persistance/GDStructure;" 'jm_ToJSONType_1)

    
(defn jm_ToJSON_1_oLorg_allbinary_game_configuration_persistance_GDStructure_ [this p_value]
  (let [ l_value p_value]
        (JR/invoke l_value :jm_toJSONAsString_0)))
(JR/signature 'GDUtil :jm_ToJSON_1 "Lorg/allbinary/game/configuration/persistance/GDStructure;" 'jm_ToJSON_1_oLorg_allbinary_game_configuration_persistance_GDStructure_)

(declare jm_ToJSON_1_oLorg_allbinary_game_configuration_persistance_GDStructure_ jm_ToJSON_1_oLjava_lang_String_ jm_ToJSON_1_oI jm_ToJSON_1_oJ)
(defn jm_ToJSON_1 [& jargs]
  (JR/overload "jm_ToJSON_1" [["Lorg/allbinary/game/configuration/persistance/GDStructure;" jm_ToJSON_1_oLorg_allbinary_game_configuration_persistance_GDStructure_]["Ljava/lang/String;" jm_ToJSON_1_oLjava_lang_String_]["I" jm_ToJSON_1_oI]["J" jm_ToJSON_1_oJ]] (rest jargs) jargs))

    
(defn jm_ToJSON_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_ToJSON_1 "Ljava/lang/String;" 'jm_ToJSON_1_oLjava_lang_String_)

    
(defn jm_ToJSON_1_oI [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_ToJSON_1 "I" 'jm_ToJSON_1_oI)

    
(defn jm_ToJSON_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_ToJSON_1 "J" 'jm_ToJSON_1_oJ)

    
(defn jm_SceneInstancesCount_1 [this p_size]
  (let [ l_size p_size]
        l_size))
(JR/signature 'GDUtil :jm_SceneInstancesCount_1 "I" 'jm_SceneInstancesCount_1)

    
(defn jm_MouseX_0 [this]
  (let []
        (JR/invoke (JR/fget (JR/fget this :gameGlobalsFactory) :point) :jm_getX_0)))

    
(defn jm_MouseY_0 [this]
  (let []
        (JR/invoke (JR/fget (JR/fget this :gameGlobalsFactory) :point) :jm_getY_0)))

    
(defn jm_MouseX_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera l_zoom (volatile! nil) l_offset (volatile! nil)]
        (vreset! l_zoom (if (JR/scall 'GDSceneGlobals :jm_hasCurrent_0) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraZoom_1 l_layer) 1.0))
        (vreset! l_offset (unchecked-int (unchecked-subtract (JR/invoke this :jm_MouseX_0) (JR/idiv (JR/invoke this :jm_SceneWindowWidth_0) 2))))
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraX_2 l_layer l_camera) (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_offset))) @l_zoom))))))))
(JR/signature 'GDUtil :jm_MouseX_2 "Ljava/lang/String;I" 'jm_MouseX_2)

    
(defn jm_MouseY_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera l_zoom (volatile! nil) l_offset (volatile! nil)]
        (vreset! l_zoom (if (JR/scall 'GDSceneGlobals :jm_hasCurrent_0) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraZoom_1 l_layer) 1.0))
        (vreset! l_offset (unchecked-int (unchecked-subtract (JR/invoke this :jm_MouseY_0) (JR/idiv (JR/invoke this :jm_SceneWindowHeight_0) 2))))
        (unchecked-int (unchecked-add (JR/invoke this :jm_CameraY_2 l_layer l_camera) (JR/i32 (java.lang.Math/round (double (/ (double (double (JR/c2i @l_offset))) @l_zoom))))))))
(JR/signature 'GDUtil :jm_MouseY_2 "Ljava/lang/String;I" 'jm_MouseY_2)

    
(defn jm_CameraCenterX_0 [this]
  (let []
        (JR/invoke this :jm_CameraX_2 "" 0)))

    
(defn jm_CameraCenterY_0 [this]
  (let []
        (JR/invoke this :jm_CameraY_2 "" 0)))

    
(defn jm_CameraCenterX_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke this :jm_CameraX_2 l_layer 0)))
(JR/signature 'GDUtil :jm_CameraCenterX_1 "Ljava/lang/String;" 'jm_CameraCenterX_1)

    
(defn jm_CameraCenterY_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke this :jm_CameraY_2 l_layer 0)))
(JR/signature 'GDUtil :jm_CameraCenterY_1 "Ljava/lang/String;" 'jm_CameraCenterY_1)

    
(defn jm_CameraCenterX_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (JR/invoke this :jm_CameraX_2 l_layer l_camera)))
(JR/signature 'GDUtil :jm_CameraCenterX_2 "Ljava/lang/String;I" 'jm_CameraCenterX_2)

    
(defn jm_CameraCenterY_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (JR/invoke this :jm_CameraY_2 l_layer l_camera)))
(JR/signature 'GDUtil :jm_CameraCenterY_2 "Ljava/lang/String;I" 'jm_CameraCenterY_2)

    
(defn jm_CameraX_0 [this]
  (let []
        (JR/invoke this :jm_CameraX_2 "" 0)))

    
(defn jm_CameraX_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (if (JR/scall 'GDSceneGlobals :jm_hasCurrent_0) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraLeft_1 l_layer) 0) (JR/idiv (JR/invoke this :jm_SceneWindowWidth_0) 2)))))
(JR/signature 'GDUtil :jm_CameraX_2 "Ljava/lang/String;I" 'jm_CameraX_2)

    
(defn jm_CameraY_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (unchecked-int (unchecked-add (if (JR/scall 'GDSceneGlobals :jm_hasCurrent_0) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraTop_1 l_layer) 0) (JR/idiv (JR/invoke this :jm_SceneWindowHeight_0) 2)))))
(JR/signature 'GDUtil :jm_CameraY_2 "Ljava/lang/String;I" 'jm_CameraY_2)

    
(defn jm_CameraWidth_0 [this]
  (let []
        (JR/invoke this :jm_CameraWidth_2 "" 0)))

    
(defn jm_CameraHeight_0 [this]
  (let []
        (JR/invoke this :jm_CameraHeight_2 "" 0)))

    
(defn jm_CameraWidth_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (JR/invoke this :jm_SceneWindowWidth_0)))
(JR/signature 'GDUtil :jm_CameraWidth_2 "Ljava/lang/String;I" 'jm_CameraWidth_2)

    
(defn jm_CameraHeight_2 [this p_layer p_camera]
  (let [ l_layer p_layer l_camera p_camera]
        (JR/invoke this :jm_SceneWindowHeight_0)))
(JR/signature 'GDUtil :jm_CameraHeight_2 "Ljava/lang/String;I" 'jm_CameraHeight_2)

    
(defn jm_TimerElapsedTime_1 [this p_timeDelayHelper]
  (let [ l_timeDelayHelper p_timeDelayHelper]
        (JR/ldiv (JR/invoke l_timeDelayHelper :jm_getElapsed_1 (JR/fget (JR/fget this :globalsGameTickTimeDelayHelper) :lastStartTime)) 1000)))
(JR/signature 'GDUtil :jm_TimerElapsedTime_1 "Lorg/allbinary/time/TimeDelayHelper;" 'jm_TimerElapsedTime_1)

    
(defn jm_GetArgumentAsNumber_1 [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GetArgumentAsNumber_1 "I" 'jm_GetArgumentAsNumber_1)

    
(defn jm_trunc_1 [this p_value]
  (let [ l_value p_value]
        (JR/d2i l_value)))
(JR/signature 'GDUtil :jm_trunc_1 "D" 'jm_trunc_1)

    
(defn jm_floor_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_floor_1 "I" 'jm_floor_1_oI)

(declare jm_floor_1_oI jm_floor_1_oJ jm_floor_1_oF jm_floor_1_oD)
(defn jm_floor_1 [& jargs]
  (JR/overload "jm_floor_1" [["I" jm_floor_1_oI]["J" jm_floor_1_oJ]["F" jm_floor_1_oF]["D" jm_floor_1_oD]] (rest jargs) jargs))

    
(defn jm_floor_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/f32 l_value)))
(JR/signature 'GDUtil :jm_floor_1 "J" 'jm_floor_1_oJ)

    
(defn jm_floor_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/f32 (java.lang.Math/floor (double (double (JR/c2i l_value)))))))
(JR/signature 'GDUtil :jm_floor_1 "F" 'jm_floor_1_oF)

    
(defn jm_floor_1_oD [this p_value]
  (let [ l_value p_value]
        (JR/d2i (java.lang.Math/floor (double l_value)))))
(JR/signature 'GDUtil :jm_floor_1 "D" 'jm_floor_1_oD)

    
(defn jm_mod_2_oDD [this p_value p_mod]
  (let [ l_value p_value l_mod p_mod]
        (JR/f32 (rem l_value l_mod))))
(JR/signature 'GDUtil :jm_mod_2 "DD" 'jm_mod_2_oDD)

(declare jm_mod_2_oDD jm_mod_2_oII)
(defn jm_mod_2 [& jargs]
  (JR/overload "jm_mod_2" [["DD" jm_mod_2_oDD]["II" jm_mod_2_oII]] (rest jargs) jargs))

    
(defn jm_mod_2_oII [this p_value p_mod]
  (let [ l_value p_value l_mod p_mod]
        (rem l_value l_mod)))
(JR/signature 'GDUtil :jm_mod_2 "II" 'jm_mod_2_oII)

    
(defn jm_XFromAngleAndDistance_2 [this p_degrees p_distance]
  (let [ l_degrees p_degrees l_distance p_distance]
        (* l_distance (java.lang.Math/cos (double (java.lang.Math/toRadians (double l_degrees)))))))
(JR/signature 'GDUtil :jm_XFromAngleAndDistance_2 "DD" 'jm_XFromAngleAndDistance_2)

    
(defn jm_YFromAngleAndDistance_2 [this p_degrees p_distance]
  (let [ l_degrees p_degrees l_distance p_distance]
        (* l_distance (java.lang.Math/sin (double (java.lang.Math/toRadians (double l_degrees)))))))
(JR/signature 'GDUtil :jm_YFromAngleAndDistance_2 "DD" 'jm_YFromAngleAndDistance_2)

    
(defn jm_AngleDifference_2 [this p_first p_second]
  (let [ l_first p_first l_second p_second]
        (java.lang.Math/IEEEremainder (double (- l_first l_second)) (double 360.0))))
(JR/signature 'GDUtil :jm_AngleDifference_2 "DD" 'jm_AngleDifference_2)

    
(defn jm_AngleBetweenPositions_4 [this p_x1 p_y1 p_x2 p_y2]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2]
        (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (- l_y2 l_y1)) (double (- l_x2 l_x1)))))))
(JR/signature 'GDUtil :jm_AngleBetweenPositions_4 "DDDD" 'jm_AngleBetweenPositions_4)

    
(defn jm_clamp_3 [this p_value p_minimum p_maximum]
  (let [ l_value p_value l_minimum p_minimum l_maximum p_maximum]
        (min l_maximum (max l_minimum l_value))))
(JR/signature 'GDUtil :jm_clamp_3 "III" 'jm_clamp_3)

    
(defn jm_round_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_round_1 "I" 'jm_round_1_oI)

(declare jm_round_1_oI jm_round_1_oJ jm_round_1_oD jm_round_1_oF)
(defn jm_round_1 [& jargs]
  (JR/overload "jm_round_1" [["I" jm_round_1_oI]["J" jm_round_1_oJ]["D" jm_round_1_oD]["F" jm_round_1_oF]] (rest jargs) jargs))

    
(defn jm_round_1_oJ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_round_1 "J" 'jm_round_1_oJ)

    
(defn jm_round_1_oD [this p_value]
  (let [ l_value p_value]
        (java.lang.Math/round (double l_value))))
(JR/signature 'GDUtil :jm_round_1 "D" 'jm_round_1_oD)

    
(defn jm_round_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/f32 (java.lang.Math/round (double l_value)))))
(JR/signature 'GDUtil :jm_round_1 "F" 'jm_round_1_oF)

    
(defn jm_abs_1_oI [this p_value]
  (let [ l_value p_value]
        (abs l_value)))
(JR/signature 'GDUtil :jm_abs_1 "I" 'jm_abs_1_oI)

(declare jm_abs_1_oI jm_abs_1_oD jm_abs_1_oF)
(defn jm_abs_1 [& jargs]
  (JR/overload "jm_abs_1" [["I" jm_abs_1_oI]["D" jm_abs_1_oD]["F" jm_abs_1_oF]] (rest jargs) jargs))

    
(defn jm_abs_1_oD [this p_value]
  (let [ l_value p_value]
        (abs l_value)))
(JR/signature 'GDUtil :jm_abs_1 "D" 'jm_abs_1_oD)

    
(defn jm_abs_1_oF [this p_value]
  (let [ l_value p_value]
        (abs l_value)))
(JR/signature 'GDUtil :jm_abs_1 "F" 'jm_abs_1_oF)

    
(defn jm_log2_1 [this p_value]
  (let [ l_value p_value]
        (java.lang.Math/log (double (double (JR/c2i l_value))))))
(JR/signature 'GDUtil :jm_log2_1 "I" 'jm_log2_1)

    
(defn jm_sqrt_1 [this p_value]
  (let [ l_value p_value]
        (java.lang.Math/sqrt (double l_value))))
(JR/signature 'GDUtil :jm_sqrt_1 "D" 'jm_sqrt_1)

    
(defn jm_sin_1 [this p_angle]
  (let [ l_angle p_angle]
        (java.lang.Math/sin (double l_angle))))
(JR/signature 'GDUtil :jm_sin_1 "D" 'jm_sin_1)

    
(defn jm_cos_1 [this p_angle]
  (let [ l_angle p_angle]
        (java.lang.Math/cos (double l_angle))))
(JR/signature 'GDUtil :jm_cos_1 "D" 'jm_cos_1)

    
(defn jm_min_2_oDD [this p_first p_second]
  (let [ l_first p_first l_second p_second]
        (min l_first l_second)))
(JR/signature 'GDUtil :jm_min_2 "DD" 'jm_min_2_oDD)

(declare jm_min_2_oDD jm_min_2_oII)
(defn jm_min_2 [& jargs]
  (JR/overload "jm_min_2" [["DD" jm_min_2_oDD]["II" jm_min_2_oII]] (rest jargs) jargs))

    
(defn jm_max_2_oDD [this p_first p_second]
  (let [ l_first p_first l_second p_second]
        (max l_first l_second)))
(JR/signature 'GDUtil :jm_max_2 "DD" 'jm_max_2_oDD)

(declare jm_max_2_oDD jm_max_2_oII)
(defn jm_max_2 [& jargs]
  (JR/overload "jm_max_2" [["DD" jm_max_2_oDD]["II" jm_max_2_oII]] (rest jargs) jargs))

    
(defn jm_min_2_oII [this p_min p_max]
  (let [ l_min p_min l_max p_max]
        (min l_min l_max)))
(JR/signature 'GDUtil :jm_min_2 "II" 'jm_min_2_oII)

    
(defn jm_max_2_oII [this p_min p_max]
  (let [ l_min p_min l_max p_max]
        (max l_min l_max)))
(JR/signature 'GDUtil :jm_max_2 "II" 'jm_max_2_oII)

    
(defn jm_ceil_1 [this p_value]
  (let [ l_value p_value]
        (JR/d2i (java.lang.Math/ceil (double l_value)))))
(JR/signature 'GDUtil :jm_ceil_1 "D" 'jm_ceil_1)

    
(defn jm_ToRad_1 [this p_angdeg]
  (let [ l_angdeg p_angdeg]
        l_angdeg))
(JR/signature 'GDUtil :jm_ToRad_1 "D" 'jm_ToRad_1)

    
(defn jm_Time_1 [this p_field]
  (let [ l_field p_field l_now (volatile! nil)](JR/method
        (vreset! l_now (JR/jvm-new java.util.Date))
        (let [jswitch l_field]
            (cond
            (or (JR/case-eq jswitch "timestamp")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getTime_0)))
            (or (JR/case-eq jswitch "hour")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getHours_0)))
            (or (JR/case-eq jswitch "min")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getMinutes_0)))
            (or (JR/case-eq jswitch "sec")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getSeconds_0)))
            (or (JR/case-eq jswitch "mday")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getDate_0)))
            (or (JR/case-eq jswitch "mon")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getMonth_0)))
            (or (JR/case-eq jswitch "year")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getYear_0)))
            (or (JR/case-eq jswitch "wday")) (do
                (JR/jreturn (JR/invoke @l_now :jm_getDay_0)))
            (or (JR/case-eq jswitch "yday")) (do
                (JR/jreturn (JR/ldiv (unchecked-subtract (JR/invoke @l_now :jm_getTime_0) (JR/invoke (JR/jvm-new java.util.Date (JR/invoke @l_now :jm_getYear_0) 0 0) :jm_getTime_0)) 86400000)))
            :else (do
                (JR/jreturn 0)))))))
(JR/signature 'GDUtil :jm_Time_1 "Ljava/lang/String;" 'jm_Time_1)

    
(defn jm_TimeFromStart_0 [this]
  (let []
        (JR/ldiv (JR/invoke (JR/fget this :globalsGameTickTimeDelayHelper) :jm_getTimeFromStart_0) 100)))

    
(defn jm_NewLine_0 [this]
  (let []
        (JR/fget (JR/fget this :commonSeps) :NEW_LINE)))

    
(defn jm_LastTouchId_0 [this]
  (let []
        0))

    
(defn jm_LastEndedTouchId_0 [this]
  (let []
        0))

    
(defn jm_StartedTouchCount_0 [this]
  (let []
        (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_startedTouches_0)))

    
(defn jm_StartedTouchId_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_startedId_1 l_index)))
(JR/signature 'GDUtil :jm_StartedTouchId_1 "I" 'jm_StartedTouchId_1)

    
(defn jm_TouchX_1 [this p_touchId]
  (let [ l_touchId p_touchId]
        (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_touchCoordinate_2 l_touchId true)))
(JR/signature 'GDUtil :jm_TouchX_1 "I" 'jm_TouchX_1)

    
(defn jm_TouchY_1 [this p_touchId]
  (let [ l_touchId p_touchId]
        (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_touchCoordinate_2 l_touchId false)))
(JR/signature 'GDUtil :jm_TouchY_1 "I" 'jm_TouchY_1)

    
(defn jm_TouchX_3 [this p_touchId p_name p_unknown]
  (let [ l_touchId p_touchId l_name p_name l_unknown p_unknown]
        (unchecked-int (unchecked-add (JR/invoke this :jm_TouchX_1 l_touchId) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraLeft_1 l_name)))))
(JR/signature 'GDUtil :jm_TouchX_3 "ILjava/lang/String;I" 'jm_TouchX_3)

    
(defn jm_TouchY_3 [this p_touchId p_name p_unknown]
  (let [ l_touchId p_touchId l_name p_name l_unknown p_unknown]
        (unchecked-int (unchecked-add (JR/invoke this :jm_TouchY_1 l_touchId) (JR/invoke (JR/fget (JR/scall 'GDSceneGlobals :jm_current_0) :instructions) :jm_cameraTop_1 l_name)))))
(JR/signature 'GDUtil :jm_TouchY_3 "ILjava/lang/String;I" 'jm_TouchY_3)

    
(defn jm_ToNumber_1 [this p_string]
  (let [ l_string p_string]
        (java.lang.Float/parseFloat l_string)))
(JR/signature 'GDUtil :jm_ToNumber_1 "Ljava/lang/String;" 'jm_ToNumber_1)

    
(defn jm_StrLength_1 [this p_string]
  (let [ l_string p_string]
        (JR/slength l_string)))
(JR/signature 'GDUtil :jm_StrLength_1 "Ljava/lang/String;" 'jm_StrLength_1)

    
(defn jm_StrFind_2 [this p_string p_key]
  (let [ l_string p_string l_key p_key]
        (JR/invoke l_string :jm_indexOf_1 l_key)))
(JR/signature 'GDUtil :jm_StrFind_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_StrFind_2)

    
(defn jm_StrReplaceAll_3 [this p_string p_find p_replace]
  (let [ l_string p_string l_find p_find l_replace p_replace]
        (JR/invoke l_string :jm_replace_2 l_find l_replace)))
(JR/signature 'GDUtil :jm_StrReplaceAll_3 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_StrReplaceAll_3)

    
(defn jm_SubStr_3 [this p_string p_startIndex p_endIndex]
  (let [ l_string p_string l_startIndex p_startIndex l_endIndex p_endIndex]
        (JR/invoke l_string :jm_substring_2 l_startIndex l_endIndex)))
(JR/signature 'GDUtil :jm_SubStr_3 "Ljava/lang/String;II" 'jm_SubStr_3)

    
(defn jm_ToString_1_oLjava_lang_String_ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_ToString_1 "Ljava/lang/String;" 'jm_ToString_1_oLjava_lang_String_)

(declare jm_ToString_1_oLjava_lang_String_ jm_ToString_1_oI jm_ToString_1_oJ jm_ToString_1_oF)
(defn jm_ToString_1 [& jargs]
  (JR/overload "jm_ToString_1" [["Ljava/lang/String;" jm_ToString_1_oLjava_lang_String_]["I" jm_ToString_1_oI]["J" jm_ToString_1_oJ]["F" jm_ToString_1_oF]] (rest jargs) jargs))

    
(defn jm_ToString_1_oI [this p_value]
  (let [ l_value p_value]
        (if (> (JR/invoke this :jm_abs_1 l_value) 499)
            (do
            (JR/s l_value))
            (do
            (JR/invoke (JR/fget this :smallIntegerSingletonFactory) :jm_getString_1 l_value)))))
(JR/signature 'GDUtil :jm_ToString_1 "I" 'jm_ToString_1_oI)

    
(defn jm_ToString_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_ToString_1 "J" 'jm_ToString_1_oJ)

    
(defn jm_LargeNumberToString_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/s l_value)))
(JR/signature 'GDUtil :jm_LargeNumberToString_1 "J" 'jm_LargeNumberToString_1_oJ)

(declare jm_LargeNumberToString_1_oJ jm_LargeNumberToString_1_oF)
(defn jm_LargeNumberToString_1 [& jargs]
  (JR/overload "jm_LargeNumberToString_1" [["J" jm_LargeNumberToString_1_oJ]["F" jm_LargeNumberToString_1_oF]] (rest jargs) jargs))

    
(defn jm_LargeNumberToString_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/s (JR/d2l l_value))))
(JR/signature 'GDUtil :jm_LargeNumberToString_1 "F" 'jm_LargeNumberToString_1_oF)

    
(defn jm_ToString_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/invoke (JR/fget this :fStringMaker) :jm_delete_2 0 (JR/invoke (JR/fget this :fStringMaker) :jm_length_0))
        (JR/to-string-of (JR/invoke (JR/fget this :fStringMaker) :jm_appendfloat_1 l_value))))
(JR/signature 'GDUtil :jm_ToString_1 "F" 'jm_ToString_1_oF)

    
(defn jm_ToNotString_1 [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_ToNotString_1 "I" 'jm_ToNotString_1)



