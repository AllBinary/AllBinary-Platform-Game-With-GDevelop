/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.TimeDelayHelper

// jclass GDUtil extends Object
// jfield GDUtil commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper fStringMaker
GDUtil__sinit: i64 = 0;
GDUtil__sv_instance: i64 = 0;
GDUtil__sget_instance :: proc() -> i64 { GDUtil__clinit(); return GDUtil__sv_instance; }
GDUtil__sset_instance :: proc(v: i64) -> i64 { GDUtil__clinit(); GDUtil__sv_instance = v; return v; }
GDUtil__clinit :: proc() -> i64 {
    if GDUtil__sinit != 0 { return 0; }
    GDUtil__sinit = 1;
    Object__clinit();
    GDUtil__sv_instance = GDUtil__new_0();
    return 0;
}
GDUtil__initFields :: proc(this: i64) -> i64 {
    GDUtil__uset_commonSeps(this, CommonSeps__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDUtil__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDUtil__uset_randomFactory(this, MyRandomFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDUtil__uset_gameGlobalsFactory(this, GameGlobalsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDUtil__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDUtil__uset_globalsGameTickTimeDelayHelper(this, GameTickTimeDelayHelper__new_1(System__s_currentTimeMillis_0()));
    if jexc != 0 { return 0; }
    GDUtil__uset_fStringMaker(this, StringMaker__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDUtil__initFields(this);
}
GDUtil__new_0 :: proc() -> i64 {
    GDUtil__clinit();
    this := jnew(jcid_GDUtil, jsize_GDUtil);
    GDUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDUtil__s_getInstance_0 :: proc() -> i64 {
    GDUtil__clinit();
        { return GDUtil__sget_instance(); }
    return 0;
}
GDUtil__m_TimeDelta_0 :: proc(this: i64) -> i64 {
        { return jd(jf(jgetf_timeDelta(GDUtil__uget_globalsGameTickTimeDelayHelper(this))) * jf(jd(0.001))); }
    return 0;
}
GDUtil__m_SceneWindowWidth_0 :: proc(this: i64) -> i64 {
        { return jm_getLastWidth_0(GDUtil__uget_gameTickDisplayInfoSingleton(this)); }
    return 0;
}
GDUtil__m_SceneWindowHeight_0 :: proc(this: i64) -> i64 {
        { return jm_getLastHeight_0(GDUtil__uget_gameTickDisplayInfoSingleton(this)); }
    return 0;
}
GDUtil__m_Random_1 :: proc(this: i64, p_range: i64) -> i64 {
    l_range: i64 = p_range;
        { return jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), ji(l_range + 1)); }
    return 0;
}
GDUtil__m_Random_b_1 :: proc(this: i64, p_range: i64) -> i64 {
    l_range: i64 = p_range;
        { return jd2f(jd(jf((jd2f(jl2d(jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), jr_d2i((jd(jf(l_range) * jf(jd(1000.0)))))))))) / jf(jd(1000.0)))); }
    return 0;
}
GDUtil__m_RandomFloatInRange_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
        l_next: i64 = (jd(jf(l_max) - jf(l_min)));
        l_nextF: i64 = jd2f(jd(jf(jd2f(l_next)) * jf(jd(1000.0))));
        l_nextI: i64 = Math__s_roundFloat_1(l_nextF);
        if jexc != 0 { return 0; }
        l_random: i64 = jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), l_nextI);
        if jexc != 0 { return 0; }
        l_randomF: i64 = jd2f(jl2d(l_random));
        l_result: i64 = jd2f(jd(jf(jd2f(l_min)) + jf((jd2f(jd(jf(l_randomF) / jf(jd(1000.0))))))));
        { return l_result; }
    return 0;
}
GDUtil__m_RandomFloatInRange_b_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
        l_nextF: i64 = jd2f(jd(jf((jd2f(jd(jf(l_max) - jf(l_min))))) * jf(jd(1000.0))));
        l_nextI: i64 = Math__s_roundFloat_1(l_nextF);
        if jexc != 0 { return 0; }
        l_random: i64 = jm_getAbsoluteNextInt_1(GDUtil__uget_randomFactory(this), l_nextI);
        if jexc != 0 { return 0; }
        l_randomF: i64 = jd2f(jl2d(l_random));
        l_result: i64 = jd2f(jd(jf(l_min) + jf((jd2f(jd(jf(l_randomF) / jf(jd(1000.0))))))));
        { return l_result; }
    return 0;
}
GDUtil__m_Variable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_Variable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_Variable_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_Variable_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_VariableString_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
        { return l_string; }
    return 0;
}
GDUtil__m_VariableString_b_1 :: proc(this: i64, p_anyType: i64) -> i64 {
    l_anyType: i64 = p_anyType;
        { return jm_toString_0(l_anyType); }
    return 0;
}
GDUtil__m_VariableString_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_VariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDUtil__m_VariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDUtil__m_GlobalVariable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVariable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVariable_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVariable_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVariableString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDUtil__m_GlobalVariableChildCount_c_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDUtil__m_GlobalVarToJSON_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_GlobalVarToJSON_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_GlobalVarToJSON_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_ToJSONType_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jm_getJSONType_0(l_value); }
    return 0;
}
GDUtil__m_ToJSON_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jm_toJSONAsString_0(l_value); }
    return 0;
}
GDUtil__m_ToJSON_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_ToJSON_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_ToJSON_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_SceneInstancesCount_1 :: proc(this: i64, p_size: i64) -> i64 {
    l_size: i64 = p_size;
        { return l_size; }
    return 0;
}
GDUtil__m_MouseX_0 :: proc(this: i64) -> i64 {
        { return jm_getX_0(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))); }
    return 0;
}
GDUtil__m_MouseY_0 :: proc(this: i64) -> i64 {
        { return jm_getY_0(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))); }
    return 0;
}
GDUtil__m_MouseX_2 :: proc(this: i64, p_string: i64, p_value: i64) -> i64 {
    l_string: i64 = p_string;
    l_value: i64 = p_value;
        { return jm_getX_0(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))); }
    return 0;
}
GDUtil__m_MouseY_2 :: proc(this: i64, p_string: i64, p_value: i64) -> i64 {
    l_string: i64 = p_string;
    l_value: i64 = p_value;
        { return jm_getY_0(jgetf_point(GDUtil__uget_gameGlobalsFactory(this))); }
    return 0;
}
GDUtil__m_CameraX_2 :: proc(this: i64, p_string: i64, p_value: i64) -> i64 {
    l_string: i64 = p_string;
    l_value: i64 = p_value;
        { return 0; }
    return 0;
}
GDUtil__m_CameraY_2 :: proc(this: i64, p_string: i64, p_value: i64) -> i64 {
    l_string: i64 = p_string;
    l_value: i64 = p_value;
        { return 0; }
    return 0;
}
GDUtil__m_CameraWidth_2 :: proc(this: i64, p_string: i64, p_value: i64) -> i64 {
    l_string: i64 = p_string;
    l_value: i64 = p_value;
        { return jm_getLastWidth_0(GDUtil__uget_gameTickDisplayInfoSingleton(this)); }
    return 0;
}
GDUtil__m_TimerElapsedTime_1 :: proc(this: i64, p_timeDelayHelper: i64) -> i64 {
    l_timeDelayHelper: i64 = p_timeDelayHelper;
        { return jidiv(jm_getElapsed_1(l_timeDelayHelper, jgetf_lastStartTime(GDUtil__uget_globalsGameTickTimeDelayHelper(this))), 1000); }
    return 0;
}
GDUtil__m_floor_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_floor_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jd2f(jl2d(l_value)); }
    return 0;
}
GDUtil__m_floor_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jd2f(Math__s_floor_1(l_value)); }
    return 0;
}
GDUtil__m_mod_2 :: proc(this: i64, p_value: i64, p_mod: i64) -> i64 {
    l_value: i64 = p_value;
    l_mod: i64 = p_mod;
        { return jirem(l_value, l_mod); }
    return 0;
}
GDUtil__m_round_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_round_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_round_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jd2f(jl2d(Math__s_roundFloat_1(l_value))); }
    return 0;
}
GDUtil__m_abs_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_iabs(l_value); }
    return 0;
}
GDUtil__m_abs_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_dabs(l_value); }
    return 0;
}
GDUtil__m_log2_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return Math__s_log_1(jl2d(l_value)); }
    return 0;
}
GDUtil__m_sin_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
        { return Math__s_sin_1(l_angle); }
    return 0;
}
GDUtil__m_cos_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
        { return Math__s_cos_1(l_angle); }
    return 0;
}
GDUtil__m_min_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
        { return jr_lmin(l_min, l_max); }
    return 0;
}
GDUtil__m_max_2 :: proc(this: i64, p_min: i64, p_max: i64) -> i64 {
    l_min: i64 = p_min;
    l_max: i64 = p_max;
        { return jr_lmax(l_min, l_max); }
    return 0;
}
GDUtil__m_ceil_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_d2i(Math__s_ceil_1(l_value)); }
    return 0;
}
GDUtil__m_ToRad_1 :: proc(this: i64, p_angdeg: i64) -> i64 {
    l_angdeg: i64 = p_angdeg;
        { return l_angdeg; }
    return 0;
}
GDUtil__m_TimeFromStart_0 :: proc(this: i64) -> i64 {
        { return jidiv(jm_getTimeFromStart_0(GDUtil__uget_globalsGameTickTimeDelayHelper(this)), 100); }
    return 0;
}
GDUtil__m_NewLine_0 :: proc(this: i64) -> i64 {
        { return jgetf_NEW_LINE(GDUtil__uget_commonSeps(this)); }
    return 0;
}
GDUtil__m_LastTouchId_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDUtil__m_LastEndedTouchId_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDUtil__m_TouchX_3 :: proc(this: i64, p_touchId: i64, p_name: i64, p_unknown: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    l_name: i64 = p_name;
    l_unknown: i64 = p_unknown;
        { return 0; }
    return 0;
}
GDUtil__m_TouchY_3 :: proc(this: i64, p_touchId: i64, p_name: i64, p_unknown: i64) -> i64 {
    l_touchId: i64 = p_touchId;
    l_name: i64 = p_name;
    l_unknown: i64 = p_unknown;
        { return 0; }
    return 0;
}
GDUtil__m_ToNumber_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
        { return Float__s_parseFloat_1(l_string); }
    return 0;
}
GDUtil__m_StrLength_1 :: proc(this: i64, p_string: i64) -> i64 {
    l_string: i64 = p_string;
        { return jm_length_0(l_string); }
    return 0;
}
GDUtil__m_StrFind_2 :: proc(this: i64, p_string: i64, p_key: i64) -> i64 {
    l_string: i64 = p_string;
    l_key: i64 = p_key;
        { return jm_indexOf_1(l_string, l_key); }
    return 0;
}
GDUtil__m_StrReplaceAll_3 :: proc(this: i64, p_string: i64, p_find: i64, p_replace: i64) -> i64 {
    l_string: i64 = p_string;
    l_find: i64 = p_find;
    l_replace: i64 = p_replace;
        { return jm_replace_2(l_string, l_find, l_replace); }
    return 0;
}
GDUtil__m_SubStr_3 :: proc(this: i64, p_string: i64, p_startIndex: i64, p_endIndex: i64) -> i64 {
    l_string: i64 = p_string;
    l_startIndex: i64 = p_startIndex;
    l_endIndex: i64 = p_endIndex;
        { return jm_substring_2(l_string, l_startIndex, l_endIndex); }
    return 0;
}
GDUtil__m_ToString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDUtil__m_ToString_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        if jt(jb(jm_abs_1(this, l_value) > 499)) {
            { return jr_strOfLong(l_value); }
        } else {
            { return jm_getString_1(GDUtil__uget_smallIntegerSingletonFactory(this), l_value); }
        }
    return 0;
}
GDUtil__m_ToString_c_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_LargeNumberToString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(l_value); }
    return 0;
}
GDUtil__m_LargeNumberToString_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return jr_strOfLong(jr_d2l(l_value)); }
    return 0;
}
GDUtil__m_ToString_d_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        jm_delete_2(GDUtil__uget_fStringMaker(this), 0, jm_length_0(GDUtil__uget_fStringMaker(this)));
        if jexc != 0 { return 0; }
        { return jm_toString_0(jm_appendfloat_1(GDUtil__uget_fStringMaker(this), l_value)); }
    return 0;
}
GDUtil__m_ToNotString_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}

