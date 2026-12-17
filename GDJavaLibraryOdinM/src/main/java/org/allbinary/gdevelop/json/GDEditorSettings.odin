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

// jclass GDEditorSettings extends Object
GDEditorSettings__sinit: i64 = 0;
GDEditorSettings__clinit :: proc() -> i64 {
    if GDEditorSettings__sinit != 0 { return 0; }
    GDEditorSettings__sinit = 1;
    Object__clinit();
    return 0;
}
GDEditorSettings__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDEditorSettings__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDEditorSettings__initFields(this);
    return 0;
}
GDEditorSettings__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDEditorSettings__clinit();
    this := jnew(jcid_GDEditorSettings, jsize_GDEditorSettings);
    GDEditorSettings__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

