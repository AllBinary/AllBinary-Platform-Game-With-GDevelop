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
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDPolygon2d extends Object
// jfield GDPolygon2d pointList
GDPolygon2d__sinit: i64 = 0;
GDPolygon2d__clinit :: proc() -> i64 {
    if GDPolygon2d__sinit != 0 { return 0; }
    GDPolygon2d__sinit = 1;
    Object__clinit();
    return 0;
}
GDPolygon2d__initFields :: proc(this: i64) -> i64 {
    GDPolygon2d__uset_pointList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDPolygon2d__init_1 :: proc(this: i64, p_jsonArray: i64) -> i64 {
    l_jsonArray: i64 = p_jsonArray;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDPolygon2d__initFields(this);
        l_pointFactory: i64 = PointFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        l_jsonObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N65969 := true;
            for {
                if !jfirst_N65969 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N65969 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_jsonObject = jm_getJSONObject_1(l_jsonArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDPolygon2d__uget_pointList(this), jm_createXY_2(l_pointFactory, jm_getInt_1(l_jsonObject, jgetf_X(l_projectStrings)), jm_getInt_1(l_jsonObject, jgetf_Y(l_projectStrings))));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDPolygon2d__new_1 :: proc(p_jsonArray: i64) -> i64 {
    GDPolygon2d__clinit();
    this := jnew(jcid_GDPolygon2d, jsize_GDPolygon2d);
    GDPolygon2d__init_1(this, p_jsonArray);
    if jexc != 0 { return 0; }
    return this;
}

