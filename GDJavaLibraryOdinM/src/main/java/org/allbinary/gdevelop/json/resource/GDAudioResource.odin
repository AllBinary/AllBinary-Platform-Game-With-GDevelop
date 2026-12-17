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

// jclass GDAudioResource extends GDResource
// jfield GDAudioResource preloadAsSound preloadAsMusic
GDAudioResource__sinit: i64 = 0;
GDAudioResource__clinit :: proc() -> i64 {
    if GDAudioResource__sinit != 0 { return 0; }
    GDAudioResource__sinit = 1;
    GDResource__clinit();
    return 0;
}
GDAudioResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDAudioResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDAudioResource__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDAudioResource__uset_preloadAsSound(this, jm_getBoolean_1(l_jsonObject, jgetf_PRELOAD_AS_SOUND(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDAudioResource__uset_preloadAsMusic(this, jm_getBoolean_1(l_jsonObject, jgetf_PRELOAD_AS_MUSIC(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDAudioResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDAudioResource__clinit();
    this := jnew(jcid_GDAudioResource, jsize_GDAudioResource);
    GDAudioResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

