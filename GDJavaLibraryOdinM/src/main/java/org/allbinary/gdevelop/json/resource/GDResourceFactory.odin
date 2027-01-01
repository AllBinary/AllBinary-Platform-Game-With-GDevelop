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
// jfield GDResourceFactory logUtil KIND IMAGE AUDIO ATLAS SPINE MODEL_3D FONT VIDEO JSON BITMAP_FONT TILE_MAP TILE_SET
// jref GDResourceFactory logUtil KIND IMAGE AUDIO ATLAS SPINE MODEL_3D FONT VIDEO JSON BITMAP_FONT TILE_MAP TILE_SET
GDResourceFactory__sinit: i64 = 0;
GDResourceFactory__sv_instance: i64 = 0;
GDResourceFactory__sget_instance :: proc() -> i64 { if GDResourceFactory__sinit != 1 { GDResourceFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDResourceFactory__sv_instance); }
GDResourceFactory__sset_instance :: proc(v: i64) -> i64 { if GDResourceFactory__sinit != 1 { GDResourceFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDResourceFactory__sv_instance, v); return v; }
GDResourceFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDResourceFactory__sv_instance, GDResourceFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDResourceFactory__clinit :: proc() -> i64 {
    if GDResourceFactory__sinit != 0 { return jr_classInitAgain(GDResourceFactory__sinit, "org.allbinary.gdevelop.json.resource.GDResourceFactory"); }
    GDResourceFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDResourceFactory__sinit = 2; return 0; }
    GDResourceFactory__sbody();
    if jexc != 0 { GDResourceFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDResourceFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDResourceFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDResourceFactory__uset_KIND(this, jr_str("kind"));
    jr_tpop(jfm);
    GDResourceFactory__uset_IMAGE(this, jr_str("image"));
    jr_tpop(jfm);
    GDResourceFactory__uset_AUDIO(this, jr_str("audio"));
    jr_tpop(jfm);
    GDResourceFactory__uset_ATLAS(this, jr_str("atlas"));
    jr_tpop(jfm);
    GDResourceFactory__uset_SPINE(this, jr_str("spine"));
    jr_tpop(jfm);
    GDResourceFactory__uset_MODEL_3D(this, jr_str("model3D"));
    jr_tpop(jfm);
    GDResourceFactory__uset_FONT(this, jr_str("font"));
    jr_tpop(jfm);
    GDResourceFactory__uset_VIDEO(this, jr_str("video"));
    jr_tpop(jfm);
    GDResourceFactory__uset_JSON(this, jr_str("json"));
    jr_tpop(jfm);
    GDResourceFactory__uset_BITMAP_FONT(this, jr_str("bitmapFont"));
    jr_tpop(jfm);
    GDResourceFactory__uset_TILE_MAP(this, jr_str("tilemap"));
    jr_tpop(jfm);
    GDResourceFactory__uset_TILE_SET(this, jr_str("tileset"));
    jr_tpop(jfm);
    return 0;
}
GDResourceFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDResourceFactory__initFields(this);
}
GDResourceFactory__new_0 :: proc() -> i64 {
    if GDResourceFactory__sinit != 1 { GDResourceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDResourceFactory, jsize_GDResourceFactory);
    GDResourceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDResourceFactory__s_getInstance_0 :: proc() -> i64 {
    if GDResourceFactory__sinit != 1 { GDResourceFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDResourceFactory__sget_instance(), jfm); }
    return 0;
}
GDResourceFactory__m_get_1 :: proc(this: i64, p_kind: i64) -> i64 {
    l_kind: i64 = p_kind;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(GDResourceFactory__uget_ATLAS(this), l_kind)) or_break jbody)), jfm) {
            { return jr_ret(GDResourceFactory__uget_ATLAS(this), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDResourceFactory__uget_SPINE(this), l_kind)) or_break jbody)), jfm) {
            { return jr_ret(GDResourceFactory__uget_SPINE(this), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(GDResourceFactory__uget_MODEL_3D(this), l_kind)) or_break jbody)), jfm) {
            { return jr_ret(GDResourceFactory__uget_MODEL_3D(this), jfm); }
        }
        if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_IMAGE(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_IMAGE(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_AUDIO(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_AUDIO(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_FONT(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_FONT(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_VIDEO(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_VIDEO(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_JSON(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_JSON(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_TILE_MAP(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_TILE_MAP(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_TILE_SET(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_TILE_SET(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_kind, GDResourceFactory__uget_BITMAP_FONT(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDResourceFactory__uget_BITMAP_FONT(this), jfm); }
        } else {
            l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putF_3(GDResourceFactory__uget_logUtil(this), l_kind, this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_kind));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDResourceFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    jfm := jr_enter();
    jbody: {
        l_kind: i64 = jr_own(jm_get_1(this, (jx(jm_getString_1(l_jsonObject, GDResourceFactory__uget_KIND(this))) or_break jbody))); defer jr_ldrop(&l_kind);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_kind == GDResourceFactory__uget_ATLAS(this))) || jt(jb(l_kind == GDResourceFactory__uget_SPINE(this))))) || jt(jb(l_kind == GDResourceFactory__uget_MODEL_3D(this))))), jfm) {
            { return jr_ret(GDResource__new_2(l_kind, l_jsonObject), jfm); }
        }
        if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_IMAGE(this))), jfm) {
            { return jr_ret(GDImageResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_AUDIO(this))), jfm) {
            { return jr_ret(GDAudioResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_FONT(this))), jfm) {
            { return jr_ret(GDFontResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_VIDEO(this))), jfm) {
            { return jr_ret(GDVideoResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_JSON(this))), jfm) {
            { return jr_ret(GDJsonResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_TILE_MAP(this))), jfm) {
            { return jr_ret(GDJsonResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_TILE_SET(this))), jfm) {
            { return jr_ret(GDJsonResource__new_2(l_kind, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_kind == GDResourceFactory__uget_BITMAP_FONT(this))), jfm) {
            { return jr_ret(GDBitmapFontResource__new_2(l_kind, l_jsonObject), jfm); }
        } else {
            jthrow(RuntimeException__new_1(l_kind));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

