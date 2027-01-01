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
    if GDAudioResource__sinit != 0 { return jr_classInitAgain(GDAudioResource__sinit, "org.allbinary.gdevelop.json.resource.GDAudioResource"); }
    GDAudioResource__sinit = 1;
    GDResource__clinit();
    if jexc != 0 { GDAudioResource__sinit = 2; }
    return 0;
}
GDAudioResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDAudioResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
    jfm := jr_enter();
    jbody: {
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDAudioResource__initFields(this);
        jr_tpop(jfm);
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDAudioResource__uset_preloadAsSound(this, jb(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_PRELOAD_AS_SOUND(l_gdProjectStrings)) or_break jbody))) or_break jbody)) && jt((jx(jm_getBoolean_1(l_jsonObject, (jx(jgetf_PRELOAD_AS_SOUND(l_gdProjectStrings)) or_break jbody))) or_break jbody))));
        jr_tpop(jfm);
        GDAudioResource__uset_preloadAsMusic(this, jb(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_PRELOAD_AS_MUSIC(l_gdProjectStrings)) or_break jbody))) or_break jbody)) && jt((jx(jm_getBoolean_1(l_jsonObject, (jx(jgetf_PRELOAD_AS_MUSIC(l_gdProjectStrings)) or_break jbody))) or_break jbody))));
        jr_tpop(jfm);
    }
    return 0;
}
GDAudioResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    if GDAudioResource__sinit != 1 { GDAudioResource__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAudioResource, jsize_GDAudioResource);
    GDAudioResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

