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
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.json.JSONObject

// jclass GDResourceFactory extends Object
// jfield GDResourceFactory logUtil KIND IMAGE AUDIO FONT VIDEO JSON BITMAP_FONT TILE_MAP TILE_SET
GDResourceFactory__sinit: i64 = 0;
GDResourceFactory__sv_instance: i64 = 0;
GDResourceFactory__sget_instance :: proc() -> i64 { GDResourceFactory__clinit(); return GDResourceFactory__sv_instance; }
GDResourceFactory__sset_instance :: proc(v: i64) -> i64 { GDResourceFactory__clinit(); GDResourceFactory__sv_instance = v; return v; }
GDResourceFactory__clinit :: proc() -> i64 {
    if GDResourceFactory__sinit != 0 { return 0; }
    GDResourceFactory__sinit = 1;
    Object__clinit();
    GDResourceFactory__sv_instance = GDResourceFactory__new_0();
    return 0;
}
GDResourceFactory__initFields :: proc(this: i64) -> i64 {
    GDResourceFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_KIND(this, jr_str("kind"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_IMAGE(this, jr_str("image"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_AUDIO(this, jr_str("audio"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_FONT(this, jr_str("font"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_VIDEO(this, jr_str("video"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_JSON(this, jr_str("json"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_BITMAP_FONT(this, jr_str("bitmapFont"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_TILE_MAP(this, jr_str("tilemap"));
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_TILE_SET(this, jr_str("tileset"));
    if jexc != 0 { return 0; }
    return 0;
}
GDResourceFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDResourceFactory__initFields(this);
}
GDResourceFactory__new_0 :: proc() -> i64 {
    GDResourceFactory__clinit();
    this := jnew(jcid_GDResourceFactory, jsize_GDResourceFactory);
    GDResourceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDResourceFactory__s_getInstance_0 :: proc() -> i64 {
    GDResourceFactory__clinit();
        { return GDResourceFactory__sget_instance(); }
    return 0;
}
GDResourceFactory__m_get_1 :: proc(this: i64, p_kind: i64) -> i64 {
    l_kind: i64 = p_kind;
        if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_IMAGE(this)) == 0)) {
            { return GDResourceFactory__uget_IMAGE(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_AUDIO(this)) == 0)) {
            { return GDResourceFactory__uget_AUDIO(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_FONT(this)) == 0)) {
            { return GDResourceFactory__uget_FONT(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_VIDEO(this)) == 0)) {
            { return GDResourceFactory__uget_VIDEO(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_JSON(this)) == 0)) {
            { return GDResourceFactory__uget_JSON(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_TILE_MAP(this)) == 0)) {
            { return GDResourceFactory__uget_TILE_MAP(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_TILE_SET(this)) == 0)) {
            { return GDResourceFactory__uget_TILE_SET(this); }
        } else if jt(jb(jm_compareTo_1(l_kind, GDResourceFactory__uget_BITMAP_FONT(this)) == 0)) {
            { return GDResourceFactory__uget_BITMAP_FONT(this); }
        } else {
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_putF_3(GDResourceFactory__uget_logUtil(this), l_kind, this, jgetf_CONSTRUCTOR(l_commonStrings));
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_kind));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDResourceFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
        l_kind: i64 = jm_get_1(this, jm_getString_1(l_jsonObject, GDResourceFactory__uget_KIND(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_kind == GDResourceFactory__uget_IMAGE(this))) {
            { return GDImageResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_AUDIO(this))) {
            { return GDAudioResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_FONT(this))) {
            { return GDFontResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_VIDEO(this))) {
            { return GDVideoResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_JSON(this))) {
            { return GDJsonResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_TILE_MAP(this))) {
            { return GDJsonResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_TILE_SET(this))) {
            { return GDJsonResource__new_2(l_kind, l_jsonObject); }
        } else if jt(jb(l_kind == GDResourceFactory__uget_BITMAP_FONT(this))) {
            { return GDBitmapFontResource__new_2(l_kind, l_jsonObject); }
        } else {
            jthrow(RuntimeException__new_1(l_kind));
            if jexc != 0 { return 0; }
        }
    return 0;
}

