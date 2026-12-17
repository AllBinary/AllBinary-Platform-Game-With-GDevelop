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
GDLayer__sinit: i64 = 0;
GDLayer__clinit :: proc() -> i64 {
    if GDLayer__sinit != 0 { return 0; }
    GDLayer__sinit = 1;
    Object__clinit();
    return 0;
}
GDLayer__initFields :: proc(this: i64) -> i64 {
    GDLayer__uset_cameraList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDLayer__uset_effectsList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDLayer__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLayer__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_name: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings))) {
            l_name = jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings));
            if jexc != 0 { return 0; }
        } else {
            l_name = Integer__s_toHexString_1(jm_hashCode_0(this));
            if jexc != 0 { return 0; }
        }
        GDLayer__uset_name(this, l_name);
        l_isVisible: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_VISIBILITY(l_gdProjectStrings))) {
            l_isVisible = jm_getBoolean_1(l_jsonObject, jgetf_VISIBILITY(l_gdProjectStrings));
            if jexc != 0 { return 0; }
        } else {
            l_isVisible = 0;
        }
        GDLayer__uset_isVisible(this, l_isVisible);
        l_isLightingLayer: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_VISIBILITY(l_gdProjectStrings))) {
            l_isLightingLayer = jm_getBoolean_1(l_jsonObject, jgetf_IS_LIGHTING_LAYER(l_gdProjectStrings));
            if jexc != 0 { return 0; }
        } else {
            l_isLightingLayer = 0;
        }
        GDLayer__uset_isLightingLayer(this, l_isLightingLayer);
        l_followBaseLayerCamera: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_FOLLOW_BASE_LAYER_CAMERA(l_gdProjectStrings))) {
            l_followBaseLayerCamera = jm_getBoolean_1(l_jsonObject, jgetf_FOLLOW_BASE_LAYER_CAMERA(l_gdProjectStrings));
            if jexc != 0 { return 0; }
        } else {
            l_followBaseLayerCamera = 0;
        }
        GDLayer__uset_followBaseLayerCamera(this, l_followBaseLayerCamera);
        l_ambientLightBasicColor: i64 = 0;
        if jt(jm_has_1(l_jsonObject, jgetf_AMBIENT_LIGHT_COLOR_R(l_gdProjectStrings))) {
            l_ambientLightBasicColor = jm_createInstanceARGB_5(BasicColorFactory__s_getInstance_0(), jgetf_ALPHA(BasicColorUtil__s_getInstance_0()), jm_getInt_1(l_jsonObject, jgetf_AMBIENT_LIGHT_COLOR_R(l_gdProjectStrings)), jm_getInt_1(l_jsonObject, jgetf_AMBIENT_LIGHT_COLOR_G(l_gdProjectStrings)), jm_getInt_1(l_jsonObject, jgetf_AMBIENT_LIGHT_COLOR_B(l_gdProjectStrings)), GDLayer__uget_name(this));
            if jexc != 0 { return 0; }
        } else {
            l_ambientLightBasicColor = jgetf_BLACK(BasicColorFactory__s_getInstance_0());
            if jexc != 0 { return 0; }
        }
        GDLayer__uset_ambientLightBasicColor(this, l_ambientLightBasicColor);
        if jt(jm_has_1(l_jsonObject, jgetf_CAMERAS(l_gdProjectStrings))) {
            l_camerasJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_CAMERAS(l_gdProjectStrings));
            if jexc != 0 { return 0; }
            l_size: i64 = jm_length_0(l_camerasJSONArray);
            if jexc != 0 { return 0; }
            l_nextJSONObject: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N67331 := true;
                for {
                    if !jfirst_N67331 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N67331 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_nextJSONObject = jm_getJSONObject_1(l_camerasJSONArray, l_index);
                if jexc != 0 { break; }
                jm_add_1(GDLayer__uget_cameraList(this), GDLayer__new_1(l_nextJSONObject));
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDLayer__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDLayer__clinit();
    this := jnew(jcid_GDLayer, jsize_GDLayer);
    GDLayer__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

