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
  (JR/fdefault this :fStringMaker nil)
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :randomFactory (JR/scall 'MyRandomFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :globalsGameTickTimeDelayHelper (GameTickTimeDelayHelper/jnew_1 (java.lang.System/currentTimeMillis)))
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
        (* (JR/fget (JR/fget this :globalsGameTickTimeDelayHelper) :timeDelta) 0.001)))

    
(defn jm_SceneWindowWidth_0 [this]
  (let []
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0)))

    
(defn jm_SceneWindowHeight_0 [this]
  (let []
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastHeight_0)))

    
(defn jm_Random_1_oI [this p_range]
  (let [ l_range p_range]
        (JR/invoke (JR/fget this :randomFactory) :jm_getAbsoluteNextInt_1 (unchecked-int (unchecked-add l_range 1)))))
(JR/signature 'GDUtil :jm_Random_1 "I" 'jm_Random_1_oI)

(declare jm_Random_1_oI jm_Random_1_oD)
(defn jm_Random_1 [& jargs]
  (JR/overload "jm_Random_1" [["I" jm_Random_1_oI]["D" jm_Random_1_oD]] (rest jargs) jargs))

    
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

    
(defn jm_GlobalVariableString_1 [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_GlobalVariableString_1 "Ljava/lang/String;" 'jm_GlobalVariableString_1)

    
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

    
(defn jm_MouseX_2 [this p_string p_value]
  (let [ l_string p_string l_value p_value]
        (JR/invoke (JR/fget (JR/fget this :gameGlobalsFactory) :point) :jm_getX_0)))
(JR/signature 'GDUtil :jm_MouseX_2 "Ljava/lang/String;I" 'jm_MouseX_2)

    
(defn jm_MouseY_2 [this p_string p_value]
  (let [ l_string p_string l_value p_value]
        (JR/invoke (JR/fget (JR/fget this :gameGlobalsFactory) :point) :jm_getY_0)))
(JR/signature 'GDUtil :jm_MouseY_2 "Ljava/lang/String;I" 'jm_MouseY_2)

    
(defn jm_CameraX_2 [this p_string p_value]
  (let [ l_string p_string l_value p_value]
        0))
(JR/signature 'GDUtil :jm_CameraX_2 "Ljava/lang/String;I" 'jm_CameraX_2)

    
(defn jm_CameraY_2 [this p_string p_value]
  (let [ l_string p_string l_value p_value]
        0))
(JR/signature 'GDUtil :jm_CameraY_2 "Ljava/lang/String;I" 'jm_CameraY_2)

    
(defn jm_CameraWidth_2 [this p_string p_value]
  (let [ l_string p_string l_value p_value]
        (JR/invoke (JR/fget this :gameTickDisplayInfoSingleton) :jm_getLastWidth_0)))
(JR/signature 'GDUtil :jm_CameraWidth_2 "Ljava/lang/String;I" 'jm_CameraWidth_2)

    
(defn jm_TimerElapsedTime_1 [this p_timeDelayHelper]
  (let [ l_timeDelayHelper p_timeDelayHelper]
        (JR/div (JR/invoke l_timeDelayHelper :jm_getElapsed_1 (JR/fget (JR/fget this :globalsGameTickTimeDelayHelper) :lastStartTime)) 1000)))
(JR/signature 'GDUtil :jm_TimerElapsedTime_1 "Lorg/allbinary/time/TimeDelayHelper;" 'jm_TimerElapsedTime_1)

    
(defn jm_floor_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_floor_1 "I" 'jm_floor_1_oI)

(declare jm_floor_1_oI jm_floor_1_oJ jm_floor_1_oF)
(defn jm_floor_1 [& jargs]
  (JR/overload "jm_floor_1" [["I" jm_floor_1_oI]["J" jm_floor_1_oJ]["F" jm_floor_1_oF]] (rest jargs) jargs))

    
(defn jm_floor_1_oJ [this p_value]
  (let [ l_value p_value]
        (JR/f32 l_value)))
(JR/signature 'GDUtil :jm_floor_1 "J" 'jm_floor_1_oJ)

    
(defn jm_floor_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/f32 (java.lang.Math/floor (double (double (JR/c2i l_value)))))))
(JR/signature 'GDUtil :jm_floor_1 "F" 'jm_floor_1_oF)

    
(defn jm_mod_2 [this p_value p_mod]
  (let [ l_value p_value l_mod p_mod]
        (rem l_value l_mod)))
(JR/signature 'GDUtil :jm_mod_2 "II" 'jm_mod_2)

    
(defn jm_round_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_round_1 "I" 'jm_round_1_oI)

(declare jm_round_1_oI jm_round_1_oJ jm_round_1_oF)
(defn jm_round_1 [& jargs]
  (JR/overload "jm_round_1" [["I" jm_round_1_oI]["J" jm_round_1_oJ]["F" jm_round_1_oF]] (rest jargs) jargs))

    
(defn jm_round_1_oJ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDUtil :jm_round_1 "J" 'jm_round_1_oJ)

    
(defn jm_round_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/f32 (java.lang.Math/round (double l_value)))))
(JR/signature 'GDUtil :jm_round_1 "F" 'jm_round_1_oF)

    
(defn jm_abs_1_oI [this p_value]
  (let [ l_value p_value]
        (abs l_value)))
(JR/signature 'GDUtil :jm_abs_1 "I" 'jm_abs_1_oI)

(declare jm_abs_1_oI jm_abs_1_oF)
(defn jm_abs_1 [& jargs]
  (JR/overload "jm_abs_1" [["I" jm_abs_1_oI]["F" jm_abs_1_oF]] (rest jargs) jargs))

    
(defn jm_abs_1_oF [this p_value]
  (let [ l_value p_value]
        (abs l_value)))
(JR/signature 'GDUtil :jm_abs_1 "F" 'jm_abs_1_oF)

    
(defn jm_log2_1 [this p_value]
  (let [ l_value p_value]
        (java.lang.Math/log (double (double (JR/c2i l_value))))))
(JR/signature 'GDUtil :jm_log2_1 "I" 'jm_log2_1)

    
(defn jm_sin_1 [this p_angle]
  (let [ l_angle p_angle]
        (java.lang.Math/sin (double l_angle))))
(JR/signature 'GDUtil :jm_sin_1 "D" 'jm_sin_1)

    
(defn jm_cos_1 [this p_angle]
  (let [ l_angle p_angle]
        (java.lang.Math/cos (double l_angle))))
(JR/signature 'GDUtil :jm_cos_1 "D" 'jm_cos_1)

    
(defn jm_min_2 [this p_min p_max]
  (let [ l_min p_min l_max p_max]
        (min l_min l_max)))
(JR/signature 'GDUtil :jm_min_2 "II" 'jm_min_2)

    
(defn jm_max_2 [this p_min p_max]
  (let [ l_min p_min l_max p_max]
        (max l_min l_max)))
(JR/signature 'GDUtil :jm_max_2 "II" 'jm_max_2)

    
(defn jm_ceil_1 [this p_value]
  (let [ l_value p_value]
        (JR/d2i (java.lang.Math/ceil (double l_value)))))
(JR/signature 'GDUtil :jm_ceil_1 "D" 'jm_ceil_1)

    
(defn jm_ToRad_1 [this p_angdeg]
  (let [ l_angdeg p_angdeg]
        l_angdeg))
(JR/signature 'GDUtil :jm_ToRad_1 "D" 'jm_ToRad_1)

    
(defn jm_TimeFromStart_0 [this]
  (let []
        (JR/div (JR/invoke (JR/fget this :globalsGameTickTimeDelayHelper) :jm_getTimeFromStart_0) 100)))

    
(defn jm_NewLine_0 [this]
  (let []
        (JR/fget (JR/fget this :commonSeps) :NEW_LINE)))

    
(defn jm_LastTouchId_0 [this]
  (let []
        0))

    
(defn jm_LastEndedTouchId_0 [this]
  (let []
        0))

    
(defn jm_TouchX_3 [this p_touchId p_name p_unknown]
  (let [ l_touchId p_touchId l_name p_name l_unknown p_unknown]
        0))
(JR/signature 'GDUtil :jm_TouchX_3 "ILjava/lang/String;I" 'jm_TouchX_3)

    
(defn jm_TouchY_3 [this p_touchId p_name p_unknown]
  (let [ l_touchId p_touchId l_name p_name l_unknown p_unknown]
        0))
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



