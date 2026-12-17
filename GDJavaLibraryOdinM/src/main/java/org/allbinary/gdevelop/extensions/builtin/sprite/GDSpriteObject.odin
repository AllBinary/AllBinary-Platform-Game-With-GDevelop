/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.sprite
// jimport org.allbinary.gdevelop.json.GDObject
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDSpriteObject extends GDObject
// jfield GDSpriteObject animationList
GDSpriteObject__sinit: i64 = 0;
GDSpriteObject__clinit :: proc() -> i64 {
    if GDSpriteObject__sinit != 0 { return 0; }
    GDSpriteObject__sinit = 1;
    GDObject__clinit();
    return 0;
}
GDSpriteObject__initFields :: proc(this: i64) -> i64 {
    GDSpriteObject__uset_animationList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDSpriteObject__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDObject__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDSpriteObject__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_jsonArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_ANIMATIONS(l_projectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66001 := true;
            for {
                if !jfirst_N66001 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66001 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDSpriteObject__uget_animationList(this), GDAnimation__new_1(jm_getJSONObject_1(l_jsonArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDSpriteObject__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDSpriteObject__clinit();
    this := jnew(jcid_GDSpriteObject, jsize_GDSpriteObject);
    GDSpriteObject__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

