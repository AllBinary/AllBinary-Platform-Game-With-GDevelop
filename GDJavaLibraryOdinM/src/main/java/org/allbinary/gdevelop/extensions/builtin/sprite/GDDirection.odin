/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.sprite
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDDirection extends Object
// jfield GDDirection logUtil looping timeBetweenFrames spriteList
GDDirection__sinit: i64 = 0;
GDDirection__clinit :: proc() -> i64 {
    if GDDirection__sinit != 0 { return 0; }
    GDDirection__sinit = 1;
    Object__clinit();
    return 0;
}
GDDirection__initFields :: proc(this: i64) -> i64 {
    GDDirection__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDDirection__uset_spriteList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDDirection__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDDirection__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDDirection__uset_looping(this, jm_getBoolean_1(l_jsonObject, jgetf_LOOPING(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDDirection__uset_timeBetweenFrames(this, jm_getInt_1(l_jsonObject, jgetf_TIME_BETWEEN_FRAMES(l_projectStrings)));
        if jexc != 0 { return 0; }
        l_jsonArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_SPRITES(l_projectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66195 := true;
            for {
                if !jfirst_N66195 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66195 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDDirection__uget_spriteList(this), GDSprite__new_1(jm_getJSONObject_1(l_jsonArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDDirection__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDDirection__clinit();
    this := jnew(jcid_GDDirection, jsize_GDDirection);
    GDDirection__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

