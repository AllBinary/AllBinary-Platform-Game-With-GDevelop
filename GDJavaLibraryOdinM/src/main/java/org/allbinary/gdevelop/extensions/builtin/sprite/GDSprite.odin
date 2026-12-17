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
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDSprite extends Object
// jfield GDSprite hasCustomCollisionMask imageAsString pointList originPoint centerPoint polygon2dList
GDSprite__sinit: i64 = 0;
GDSprite__clinit :: proc() -> i64 {
    if GDSprite__sinit != 0 { return 0; }
    GDSprite__sinit = 1;
    Object__clinit();
    return 0;
}
GDSprite__initFields :: proc(this: i64) -> i64 {
    GDSprite__uset_pointList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDSprite__uset_polygon2dList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDSprite__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDSprite__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDSprite__uset_hasCustomCollisionMask(this, jm_getBoolean_1(l_jsonObject, jgetf_HAS_CUSTOM_COLLISION_MASK(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDSprite__uset_imageAsString(this, jm_getString_1(l_jsonObject, jgetf_IMAGE(l_projectStrings)));
        if jexc != 0 { return 0; }
        l_jsonArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_POINTS(l_projectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66224 := true;
            for {
                if !jfirst_N66224 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66224 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDSprite__uget_pointList(this), GDPoint__new_1(jm_getJSONObject_1(l_jsonArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        GDSprite__uset_originPoint(this, GDPoint__new_1(jm_getJSONObject_1(l_jsonObject, jgetf_ORIGIN_POINTS(l_projectStrings))));
        if jexc != 0 { return 0; }
        GDSprite__uset_centerPoint(this, GDPoint__new_1(jm_getJSONObject_1(l_jsonObject, jgetf_CENTER_POINTS(l_projectStrings))));
        if jexc != 0 { return 0; }
        l_polygon2dJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_CUSTOM_COLLISION_MASK(l_projectStrings));
        if jexc != 0 { return 0; }
        l_size2: i64 = jm_length_0(l_polygon2dJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66621 := true;
            for {
                if !jfirst_N66621 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66621 = false;
                if !jt(jb(l_index < l_size2)) { break; }
            jm_add_1(GDSprite__uget_polygon2dList(this), GDPolygon2d__new_1(jm_getJSONArray_1(l_polygon2dJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDSprite__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDSprite__clinit();
    this := jnew(jcid_GDSprite, jsize_GDSprite);
    GDSprite__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

