/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.resource
// jimport org.json.JSONObject

// jclass GDBitmapFontResource extends GDResource
GDBitmapFontResource__sinit: i64 = 0;
GDBitmapFontResource__clinit :: proc() -> i64 {
    if GDBitmapFontResource__sinit != 0 { return 0; }
    GDBitmapFontResource__sinit = 1;
    GDResource__clinit();
    return 0;
}
GDBitmapFontResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDBitmapFontResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDBitmapFontResource__initFields(this);
    return 0;
}
GDBitmapFontResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDBitmapFontResource__clinit();
    this := jnew(jcid_GDBitmapFontResource, jsize_GDBitmapFontResource);
    GDBitmapFontResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

