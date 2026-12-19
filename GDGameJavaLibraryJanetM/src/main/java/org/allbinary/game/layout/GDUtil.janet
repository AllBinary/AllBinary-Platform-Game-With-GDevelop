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
(var jm_SceneWindowWidth nil)
(var jm_SceneWindowHeight nil)
(var jm_Random_1 nil)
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
(var jm_GlobalVariableString nil)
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
(var jm_CameraX nil)
(var jm_CameraY nil)
(var jm_CameraWidth nil)
(var jm_TimerElapsedTime nil)
(var jm_floor_1 nil)
(var jm_floor_1 nil)
(var jm_floor_1 nil)
(var jm_mod nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_abs_1 nil)
(var jm_abs_1 nil)
(var jm_log2 nil)
(var jm_sin nil)
(var jm_cos nil)
(var jm_min nil)
(var jm_max nil)
(var jm_ceil nil)
(var jm_ToRad nil)
(var jm_TimeFromStart nil)
(var jm_NewLine nil)
(var jm_LastTouchId nil)
(var jm_LastEndedTouchId nil)
(var jm_TouchX nil)
(var jm_TouchY nil)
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
    (var this (JR/constructorTable @{:jclass "GDUtil" :jname "org.allbinary.game.layout.GDUtil" :f_commonSeps nil :f_smallIntegerSingletonFactory nil :f_randomFactory nil :f_gameGlobalsFactory nil :f_gameTickDisplayInfoSingleton nil :f_globalsGameTickTimeDelayHelper nil :f_fStringMaker nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    (put this :f_randomFactory (MyRandomFactory/jm_getInstance))
    (put this :f_gameGlobalsFactory (GameGlobalsFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_globalsGameTickTimeDelayHelper (GameTickTimeDelayHelper/jnew_1 (JR/currentTimeMillis)))
    (put this :f_fStringMaker (StringMaker/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_TimeDelta (fn jm_TimeDelta [this]
        (* ((this :f_globalsGameTickTimeDelayHelper) :f_timeDelta) .001)))
    
(set jm_SceneWindowWidth (fn jm_SceneWindowWidth [this]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth)))
    
(set jm_SceneWindowHeight (fn jm_SceneWindowHeight [this]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastHeight)))
    
(set jm_Random_1 (JR/overload jm_Random_1 ["Any" "INT" ] (fn  [this _range]
        (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt (JR/i32 (+ _range 1))))))
    
(set jm_Random_1 (JR/overload jm_Random_1 ["Any" "DOUBLE" ] (fn  [this _range]
        (/ (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt (JR/d2i (* _range 1000))) 1000))))
    
(set jm_RandomFloatInRange_2 (JR/overload jm_RandomFloatInRange_2 ["Any" "DOUBLE" "DOUBLE" ] (fn  [this _min _max]
        (var _next (- _max _min))
        (var _nextF (* _next 1000))
        (var _nextI (math/round _nextF))
        (var _random (JR/invoke (this :f_randomFactory) :jm_getAbsoluteNextInt _nextI))
        (var _randomF _random)
        (var _result (+ _min (/ _randomF 1000)))
        _result)))
    
(set jm_RandomFloatInRange_2 (JR/overload jm_RandomFloatInRange_2 ["Any" "FLOAT" "FLOAT" ] (fn  [this _min _max]
        (var _nextF (* (- _max _min) 1000))
        (var _nextI (math/round _nextF))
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
    
(set jm_GlobalVariableString (fn jm_GlobalVariableString [this _value]
        _value))
    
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
    
(set jm_MouseX_2 (fn jm_MouseX_2 [this _string _value]
        (JR/invoke ((this :f_gameGlobalsFactory) :f_point) :jm_getX)))
    
(set jm_MouseY_2 (fn jm_MouseY_2 [this _string _value]
        (JR/invoke ((this :f_gameGlobalsFactory) :f_point) :jm_getY)))
    
(set jm_CameraX (fn jm_CameraX [this _string _value]
        0))
    
(set jm_CameraY (fn jm_CameraY [this _string _value]
        0))
    
(set jm_CameraWidth (fn jm_CameraWidth [this _string _value]
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_getLastWidth)))
    
(set jm_TimerElapsedTime (fn jm_TimerElapsedTime [this _timeDelayHelper]
        (JR/idiv (JR/invoke _timeDelayHelper :jm_getElapsed ((this :f_globalsGameTickTimeDelayHelper) :f_lastStartTime)) 1000)))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "LONG" ] (fn  [this _value]
        _value)))
    
(set jm_floor_1 (JR/overload jm_floor_1 ["Any" "FLOAT" ] (fn  [this _value]
        (math/floor _value))))
    
(set jm_mod (fn jm_mod [this _value _mod]
        (% _value _mod)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "LONG" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "FLOAT" ] (fn  [this _value]
        (math/round _value))))
    
(set jm_abs_1 (JR/overload jm_abs_1 ["Any" "INT" ] (fn  [this _value]
        (math/abs _value))))
    
(set jm_abs_1 (JR/overload jm_abs_1 ["Any" "FLOAT" ] (fn  [this _value]
        (math/abs _value))))
    
(set jm_log2 (fn jm_log2 [this _value]
        (math/log _value)))
    
(set jm_sin (fn jm_sin [this _angle]
        (math/sin _angle)))
    
(set jm_cos (fn jm_cos [this _angle]
        (math/cos _angle)))
    
(set jm_min (fn jm_min [this _min _max]
        (min _min _max)))
    
(set jm_max (fn jm_max [this _min _max]
        (max _min _max)))
    
(set jm_ceil (fn jm_ceil [this _value]
        (JR/d2i (math/ceil _value))))
    
(set jm_ToRad (fn jm_ToRad [this _angdeg]
        _angdeg))
    
(set jm_TimeFromStart (fn jm_TimeFromStart [this]
        (JR/idiv (JR/invoke (this :f_globalsGameTickTimeDelayHelper) :jm_getTimeFromStart) 100)))
    
(set jm_NewLine (fn jm_NewLine [this]
        ((this :f_commonSeps) :f_NEW_LINE)))
    
(set jm_LastTouchId (fn jm_LastTouchId [this]
        0))
    
(set jm_LastEndedTouchId (fn jm_LastEndedTouchId [this]
        0))
    
(set jm_TouchX (fn jm_TouchX [this _touchId _name _unknown]
        0))
    
(set jm_TouchY (fn jm_TouchY [this _touchId _name _unknown]
        0))
    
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

(set jproto @{:java-type "GDUtil" :java-interfaces [] :jm_TimeDelta jm_TimeDelta :jm_TimeDelta_0 jm_TimeDelta :jm_SceneWindowWidth jm_SceneWindowWidth :jm_SceneWindowWidth_0 jm_SceneWindowWidth :jm_SceneWindowHeight jm_SceneWindowHeight :jm_SceneWindowHeight_0 jm_SceneWindowHeight :jm_Random_1 jm_Random_1 :jm_Random_1 jm_Random_1 :jm_RandomFloatInRange_2 jm_RandomFloatInRange_2 :jm_RandomFloatInRange_2 jm_RandomFloatInRange_2 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableString_1 jm_VariableString_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariable_1 jm_GlobalVariable_1 :jm_GlobalVariableString jm_GlobalVariableString :types_jm_GlobalVariableString_1 ["Any" "String" ]  :jm_GlobalVariableString_1 jm_GlobalVariableString :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVariableChildCount_1 jm_GlobalVariableChildCount_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_GlobalVarToJSON_1 jm_GlobalVarToJSON_1 :jm_ToJSONType jm_ToJSONType :types_jm_ToJSONType_1 ["Any" "GDStructure" ]  :jm_ToJSONType_1 jm_ToJSONType :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_ToJSON_1 jm_ToJSON_1 :jm_SceneInstancesCount jm_SceneInstancesCount :jm_SceneInstancesCount_1 jm_SceneInstancesCount :jm_MouseX_0 jm_MouseX_0 :jm_MouseY_0 jm_MouseY_0 :jm_MouseX_2 jm_MouseX_2 :types_jm_MouseX_2 ["Any" "String" "INT" ]  :jm_MouseY_2 jm_MouseY_2 :types_jm_MouseY_2 ["Any" "String" "INT" ]  :jm_CameraX jm_CameraX :types_jm_CameraX_2 ["Any" "String" "INT" ]  :jm_CameraX_2 jm_CameraX :jm_CameraY jm_CameraY :types_jm_CameraY_2 ["Any" "String" "INT" ]  :jm_CameraY_2 jm_CameraY :jm_CameraWidth jm_CameraWidth :types_jm_CameraWidth_2 ["Any" "String" "INT" ]  :jm_CameraWidth_2 jm_CameraWidth :jm_TimerElapsedTime jm_TimerElapsedTime :types_jm_TimerElapsedTime_1 ["Any" "TimeDelayHelper" ]  :jm_TimerElapsedTime_1 jm_TimerElapsedTime :jm_floor_1 jm_floor_1 :jm_floor_1 jm_floor_1 :jm_floor_1 jm_floor_1 :jm_mod jm_mod :jm_mod_2 jm_mod :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_abs_1 jm_abs_1 :jm_abs_1 jm_abs_1 :jm_log2 jm_log2 :jm_log2_1 jm_log2 :jm_sin jm_sin :jm_sin_1 jm_sin :jm_cos jm_cos :jm_cos_1 jm_cos :jm_min jm_min :jm_min_2 jm_min :jm_max jm_max :jm_max_2 jm_max :jm_ceil jm_ceil :jm_ceil_1 jm_ceil :jm_ToRad jm_ToRad :jm_ToRad_1 jm_ToRad :jm_TimeFromStart jm_TimeFromStart :jm_TimeFromStart_0 jm_TimeFromStart :jm_NewLine jm_NewLine :jm_NewLine_0 jm_NewLine :jm_LastTouchId jm_LastTouchId :jm_LastTouchId_0 jm_LastTouchId :jm_LastEndedTouchId jm_LastEndedTouchId :jm_LastEndedTouchId_0 jm_LastEndedTouchId :jm_TouchX jm_TouchX :types_jm_TouchX_3 ["Any" "INT" "String" "INT" ]  :jm_TouchX_3 jm_TouchX :jm_TouchY jm_TouchY :types_jm_TouchY_3 ["Any" "INT" "String" "INT" ]  :jm_TouchY_3 jm_TouchY :jm_ToNumber jm_ToNumber :types_jm_ToNumber_1 ["Any" "String" ]  :jm_ToNumber_1 jm_ToNumber :jm_StrLength jm_StrLength :types_jm_StrLength_1 ["Any" "String" ]  :jm_StrLength_1 jm_StrLength :jm_StrFind jm_StrFind :types_jm_StrFind_2 ["Any" "String" "String" ]  :jm_StrFind_2 jm_StrFind :jm_StrReplaceAll jm_StrReplaceAll :types_jm_StrReplaceAll_3 ["Any" "String" "String" "String" ]  :jm_StrReplaceAll_3 jm_StrReplaceAll :jm_SubStr jm_SubStr :types_jm_SubStr_3 ["Any" "String" "INT" "INT" ]  :jm_SubStr_3 jm_SubStr :jm_ToString_1 jm_ToString_1 :jm_ToString_1 jm_ToString_1 :jm_ToString_1 jm_ToString_1 :jm_LargeNumberToString_1 jm_LargeNumberToString_1 :jm_LargeNumberToString_1 jm_LargeNumberToString_1 :jm_ToString_1 jm_ToString_1 :jm_ToNotString jm_ToNotString :jm_ToNotString_1 jm_ToNotString})


