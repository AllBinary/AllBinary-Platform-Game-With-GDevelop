/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.RectangleFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONException
// jimport org.json.JSONObject

// jclass GDProject extends Object
// jfield GDProject logUtil LOAD OBJECTS VARIABLES LAYOUTS EXTERNAL_LAYOUT gdIde packageName name version gameResolutionSize maxFPS minFPS verticalSyncActivatedByDefault scaleMode adaptGameResolutionAtRuntime sizeOnStartupMode projectUuid resourcesManager objectList variableList layoutList externalLayoutList
// jref GDProject logUtil LOAD OBJECTS VARIABLES LAYOUTS EXTERNAL_LAYOUT gdIde packageName name version gameResolutionSize scaleMode sizeOnStartupMode projectUuid resourcesManager objectList variableList layoutList externalLayoutList
GDProject__sinit: i64 = 0;
GDProject__clinit :: proc() -> i64 {
    if GDProject__sinit != 0 { return jr_classInitAgain(GDProject__sinit, "org.allbinary.gdevelop.json.GDProject"); }
    GDProject__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDProject__sinit = 2; }
    return 0;
}
GDProject__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDProject__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_LOAD(this, jr_str("load"));
    jr_tpop(jfm);
    GDProject__uset_OBJECTS(this, jr_str("GDObjects: "));
    jr_tpop(jfm);
    GDProject__uset_VARIABLES(this, jr_str("GDVariables: "));
    jr_tpop(jfm);
    GDProject__uset_LAYOUTS(this, jr_str("GDLayouts: "));
    jr_tpop(jfm);
    GDProject__uset_EXTERNAL_LAYOUT(this, jr_str("GDExternalLayouts: "));
    jr_tpop(jfm);
    GDProject__uset_gdIde(this, GDIde__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_packageName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_name(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_version(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_gameResolutionSize(this, RectangleFactory__sget_SINGLETON());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_scaleMode(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_sizeOnStartupMode(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_projectUuid(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_resourcesManager(this, GDResourcesManager__sget_NULL_GDRESOURCEMANAGER());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_objectList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_variableList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_layoutList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDProject__uset_externalLayoutList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDProject__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDProject__initFields(this);
}
GDProject__new_0 :: proc() -> i64 {
    if GDProject__sinit != 1 { GDProject__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDProject, jsize_GDProject);
    GDProject__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDProject__m_load_1 :: proc(this: i64, p_gameAsConfiguration: i64) -> i64 {
    l_gameAsConfiguration: i64 = p_gameAsConfiguration;
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_load_1(GDProject__uget_gdIde(this), l_gameAsConfiguration);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_properties: i64 = jr_own(jm_getJSONObject_1(l_gameAsConfiguration, (jx(jgetf_PROPERTIES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_properties);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDProject__uset_packageName(this, (jx(jm_getString_1(l_properties, (jx(jgetf_PACKAGE_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_name(this, (jx(jm_getString_1(l_properties, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_version(this, (jx(jm_getString_1(l_properties, (jx(jgetf_VERSION(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        l_width: i64 = jm_getInt_1(l_properties, (jx(jgetf_WINDOW_WIDTH(l_gdProjectStrings)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jm_getInt_1(l_properties, (jx(jgetf_WINDOW_HEIGHT(l_gdProjectStrings)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDProject__uset_gameResolutionSize(this, (jx(Rectangle__new_3((jx(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0())) or_break jbody), l_width, l_height)) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_maxFPS(this, (jx(jm_getInt_1(l_properties, (jx(jgetf_MAX_FPS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_minFPS(this, (jx(jm_getInt_1(l_properties, (jx(jgetf_MIN_FPS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_verticalSyncActivatedByDefault(this, (jx(jm_getBoolean_1(l_properties, (jx(jgetf_VERTICAL_SYNC(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_scaleMode(this, (jx(jm_getString_1(l_properties, (jx(jgetf_SCALE_MODE(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_adaptGameResolutionAtRuntime(this, jb(jt((jx(jm_has_1(l_properties, (jx(jgetf_ADAPT_GAME_RESOLUTION_AT_RUNTIME(l_gdProjectStrings)) or_break jbody))) or_break jbody)) && jt((jx(jm_getBoolean_1(l_properties, (jx(jgetf_ADAPT_GAME_RESOLUTION_AT_RUNTIME(l_gdProjectStrings)) or_break jbody))) or_break jbody))));
        jr_tpop(jfm);
        GDProject__uset_sizeOnStartupMode(this, (jx(jm_getString_1(l_properties, (jx(jgetf_SIZE_ON_STARTUP_MODE(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDProject__uset_projectUuid(this, ((jx(jm_getString_1(l_properties, (jx(jgetf_PROJECT_UUID(l_gdProjectStrings)) or_break jbody))) or_break jbody) if jt((jx(jm_has_1(l_properties, (jx(jgetf_PROJECT_UUID(l_gdProjectStrings)) or_break jbody))) or_break jbody)) else (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody)));
        jr_tpop(jfm);
        l_resourceJSONObject: i64 = jr_own(jm_getJSONObject_1(l_gameAsConfiguration, (jx(jgetf_RESOURCES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_resourceJSONObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDProject__uset_resourcesManager(this, (jx(GDResourcesManager__new_1(l_resourceJSONObject)) or_break jbody));
        jr_tpop(jfm);
        l_objectFactory: i64 = jr_own(GDObjectFactory__s_getInstance_0()); defer jr_ldrop(&l_objectFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_objectJSONArray: i64 = jr_own(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_OBJECTS(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_objectJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_objectJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_objectJSONObject: i64 = 0; defer jr_ldrop(&l_objectJSONObject);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_objectJSONObject, jm_getJSONObject_1(l_objectJSONArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDProject__uget_objectList(this), (jx(jm_create_1(l_objectFactory, l_objectJSONObject)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_OBJECTS(this), jr_strOfLong((jx(jm_size_0(GDProject__uget_objectList(this))) or_break jbody))), this, GDProject__uget_LOAD(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_variableJSONArray: i64 = jr_own(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_VARIABLES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_add_1(GDProject__uget_variableList(this), (jx(GDVariable__new_1((jx(jm_getJSONObject_1(l_variableJSONArray, l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_VARIABLES(this), jr_strOfLong((jx(jm_size_0(GDProject__uget_variableList(this))) or_break jbody))), this, GDProject__uget_LOAD(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_layoutsJSONArray: i64 = jr_own(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_LAYOUTS(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_layoutsJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_layoutsJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_objectJSONObject, jm_getJSONObject_1(l_layoutsJSONArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDProject__uget_layoutList(this), (jx(GDLayout__new_1(l_objectJSONObject)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_LAYOUTS(this), jr_strOfLong((jx(jm_size_0(GDProject__uget_layoutList(this))) or_break jbody))), this, GDProject__uget_LOAD(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_externalLayoutsJSONArray: i64 = jr_own(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_EXTERNAL_LAYOUTS(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_externalLayoutsJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_externalLayoutsJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_objectJSONObject, jm_getJSONObject_1(l_externalLayoutsJSONArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDProject__uget_externalLayoutList(this), (jx(GDExternalLayout__new_1(l_objectJSONObject)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_EXTERNAL_LAYOUT(this), jr_strOfLong((jx(jm_size_0(GDProject__uget_externalLayoutList(this))) or_break jbody))), this, GDProject__uget_LOAD(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

