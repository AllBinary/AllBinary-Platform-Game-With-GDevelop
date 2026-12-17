/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.json.JSONObject

// jclass GDCamera extends Object
// jfield GDCamera defaultSize defaultViewport x1 y1 x2 y2 width height
GDCamera__sinit: i64 = 0;
GDCamera__clinit :: proc() -> i64 {
    if GDCamera__sinit != 0 { return 0; }
    GDCamera__sinit = 1;
    Object__clinit();
    return 0;
}
GDCamera__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDCamera__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDCamera__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDCamera__uset_defaultSize(this, jm_getBoolean_1(l_jsonObject, jgetf_DEFAULT_SIZE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_defaultViewport(this, jm_getBoolean_1(l_jsonObject, jgetf_DEFAULT_VIEWPORT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_width(this, jm_getDouble_1(l_jsonObject, jgetf_WIDTH(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_height(this, jm_getDouble_1(l_jsonObject, jgetf_HEIGHT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_x1(this, jm_getDouble_1(l_jsonObject, jgetf_VIEWPORT_LEFT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_y1(this, jm_getDouble_1(l_jsonObject, jgetf_VIEWPORT_TOP(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_x2(this, jm_getDouble_1(l_jsonObject, jgetf_VIEWPORT_RIGHT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCamera__uset_y2(this, jm_getDouble_1(l_jsonObject, jgetf_VIEWPORT_BOTTOM(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDCamera__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDCamera__clinit();
    this := jnew(jcid_GDCamera, jsize_GDCamera);
    GDCamera__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

