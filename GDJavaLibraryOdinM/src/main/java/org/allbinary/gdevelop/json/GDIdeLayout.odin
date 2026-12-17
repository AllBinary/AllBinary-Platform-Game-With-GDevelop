/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDIdeLayout extends Object
// jfield GDIdeLayout editorSettings objectsGroups
GDIdeLayout__sinit: i64 = 0;
GDIdeLayout__clinit :: proc() -> i64 {
    if GDIdeLayout__sinit != 0 { return 0; }
    GDIdeLayout__sinit = 1;
    Object__clinit();
    return 0;
}
GDIdeLayout__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDIdeLayout__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDIdeLayout__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDIdeLayout__uset_editorSettings(this, GDEditorSettings__new_1(jm_getJSONObject_1(l_jsonObject, jgetf_EDITOR_SETTINGS(l_gdProjectStrings))));
        if jexc != 0 { return 0; }
        GDIdeLayout__uset_objectsGroups(this, jm_getJSONArray_1(l_jsonObject, jgetf_OBJECT_GROUPS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDIdeLayout__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDIdeLayout__clinit();
    this := jnew(jcid_GDIdeLayout, jsize_GDIdeLayout);
    GDIdeLayout__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

