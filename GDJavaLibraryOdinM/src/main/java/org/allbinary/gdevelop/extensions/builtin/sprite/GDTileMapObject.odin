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
// jimport org.json.JSONObject

// jclass GDTileMapObject extends GDObject
// jfield GDTileMapObject content
GDTileMapObject__sinit: i64 = 0;
GDTileMapObject__clinit :: proc() -> i64 {
    if GDTileMapObject__sinit != 0 { return 0; }
    GDTileMapObject__sinit = 1;
    GDObject__clinit();
    return 0;
}
GDTileMapObject__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTileMapObject__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDObject__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDTileMapObject__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_contentJSONObject: i64 = jm_getJSONObject_1(l_jsonObject, jgetf_CONTENT(l_projectStrings));
        if jexc != 0 { return 0; }
        GDTileMapObject__uset_content(this, GDContent__new_1(l_contentJSONObject));
        if jexc != 0 { return 0; }
    return 0;
}
GDTileMapObject__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDTileMapObject__clinit();
    this := jnew(jcid_GDTileMapObject, jsize_GDTileMapObject);
    GDTileMapObject__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

