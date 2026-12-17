/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.resource
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.json.JSONObject

// jclass GDFontResource extends GDResource
GDFontResource__sinit: i64 = 0;
GDFontResource__clinit :: proc() -> i64 {
    if GDFontResource__sinit != 0 { return 0; }
    GDFontResource__sinit = 1;
    GDResource__clinit();
    return 0;
}
GDFontResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDFontResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDFontResource__initFields(this);
    return 0;
}
GDFontResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDFontResource__clinit();
    this := jnew(jcid_GDFontResource, jsize_GDFontResource);
    GDFontResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

