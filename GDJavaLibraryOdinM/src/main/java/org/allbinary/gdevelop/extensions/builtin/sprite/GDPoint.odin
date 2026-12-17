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
// jimport org.json.JSONObject

// jclass GDPoint extends Object
// jfield GDPoint logUtil name automatic x y
GDPoint__sinit: i64 = 0;
GDPoint__clinit :: proc() -> i64 {
    if GDPoint__sinit != 0 { return 0; }
    GDPoint__sinit = 1;
    Object__clinit();
    return 0;
}
GDPoint__initFields :: proc(this: i64) -> i64 {
    GDPoint__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDPoint__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDPoint__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDPoint__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_projectStrings)));
        if jexc != 0 { return 0; }
        l_automatic: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_AUTOMATIC(l_projectStrings))) {
            l_automatic = jm_getBoolean_1(l_jsonObject, jgetf_AUTOMATIC(l_projectStrings));
            if jexc != 0 { return 0; }
        }
        GDPoint__uset_automatic(this, l_automatic);
        GDPoint__uset_x(this, jm_getInt_1(l_jsonObject, jgetf_X(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDPoint__uset_y(this, jm_getInt_1(l_jsonObject, jgetf_Y(l_projectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDPoint__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDPoint__clinit();
    this := jnew(jcid_GDPoint, jsize_GDPoint);
    GDPoint__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

