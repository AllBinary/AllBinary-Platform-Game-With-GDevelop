/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDLayer extends Object
// jfield GDLayer name isVisible isLightingLayer followBaseLayerCamera ambientLightBasicColor cameraList effectsList
// jref GDLayer name ambientLightBasicColor cameraList effectsList
GDLayer__sinit: i64 = 0;
GDLayer__clinit :: proc() -> i64 {
    if GDLayer__sinit != 0 { return jr_classInitAgain(GDLayer__sinit, "org.allbinary.gdevelop.json.GDLayer"); }
    GDLayer__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDLayer__sinit = 2; }
    return 0;
}
GDLayer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDLayer__uset_cameraList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDLayer__uset_effectsList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDLayer__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLayer__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_name: i64 = 0; defer jr_ldrop(&l_name);
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            jr_lset(&l_name, jm_getString_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jr_lset(&l_name, Integer__s_toHexString_1((jx(jm_hashCode_0(this)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDLayer__uset_name(this, l_name);
        jr_tpop(jfm);
        l_isVisible: i64 = 0;
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_VISIBILITY(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_isVisible = jm_getBoolean_1(l_jsonObject, (jx(jgetf_VISIBILITY(l_gdProjectStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_isVisible = 0;
            jr_tpop(jfm);
        }
        GDLayer__uset_isVisible(this, l_isVisible);
        jr_tpop(jfm);
        l_isLightingLayer: i64 = 0;
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_IS_LIGHTING_LAYER(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_isLightingLayer = jm_getBoolean_1(l_jsonObject, (jx(jgetf_IS_LIGHTING_LAYER(l_gdProjectStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_isLightingLayer = 0;
            jr_tpop(jfm);
        }
        GDLayer__uset_isLightingLayer(this, l_isLightingLayer);
        jr_tpop(jfm);
        l_followBaseLayerCamera: i64 = 0;
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_FOLLOW_BASE_LAYER_CAMERA(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_followBaseLayerCamera = jm_getBoolean_1(l_jsonObject, (jx(jgetf_FOLLOW_BASE_LAYER_CAMERA(l_gdProjectStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_followBaseLayerCamera = 0;
            jr_tpop(jfm);
        }
        GDLayer__uset_followBaseLayerCamera(this, l_followBaseLayerCamera);
        jr_tpop(jfm);
        l_ambientLightBasicColor: i64 = 0; defer jr_ldrop(&l_ambientLightBasicColor);
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_AMBIENT_LIGHT_COLOR_R(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            jr_lset(&l_ambientLightBasicColor, jm_createInstanceARGB_5((jx(BasicColorFactory__s_getInstance_0()) or_break jbody), jgetf_ALPHA(BasicColorUtil__s_getInstance_0()), jm_getInt_1(l_jsonObject, (jx(jgetf_AMBIENT_LIGHT_COLOR_R(l_gdProjectStrings)) or_break jbody)), jm_getInt_1(l_jsonObject, (jx(jgetf_AMBIENT_LIGHT_COLOR_G(l_gdProjectStrings)) or_break jbody)), (jx(jm_getInt_1(l_jsonObject, (jx(jgetf_AMBIENT_LIGHT_COLOR_B(l_gdProjectStrings)) or_break jbody))) or_break jbody), GDLayer__uget_name(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jr_lset(&l_ambientLightBasicColor, jgetf_BLACK(BasicColorFactory__s_getInstance_0()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDLayer__uset_ambientLightBasicColor(this, l_ambientLightBasicColor);
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_CAMERAS(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_camerasJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_CAMERAS(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_camerasJSONArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_size: i64 = jm_length_0(l_camerasJSONArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_nextJSONObject: i64 = 0; defer jr_ldrop(&l_nextJSONObject);
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jr_lset(&l_nextJSONObject, jm_getJSONObject_1(l_camerasJSONArray, l_index));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDLayer__uget_cameraList(this), (jx(GDLayer__new_1(l_nextJSONObject)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
    }
    return 0;
}
GDLayer__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDLayer__sinit != 1 { GDLayer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDLayer, jsize_GDLayer);
    GDLayer__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

