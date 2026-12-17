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
GDProject__sinit: i64 = 0;
GDProject__clinit :: proc() -> i64 {
    if GDProject__sinit != 0 { return 0; }
    GDProject__sinit = 1;
    Object__clinit();
    return 0;
}
GDProject__initFields :: proc(this: i64) -> i64 {
    GDProject__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDProject__uset_LOAD(this, jr_str("load"));
    if jexc != 0 { return 0; }
    GDProject__uset_OBJECTS(this, jr_str("GDObjects: "));
    if jexc != 0 { return 0; }
    GDProject__uset_VARIABLES(this, jr_str("GDVariables: "));
    if jexc != 0 { return 0; }
    GDProject__uset_LAYOUTS(this, jr_str("GDLayouts: "));
    if jexc != 0 { return 0; }
    GDProject__uset_EXTERNAL_LAYOUT(this, jr_str("GDExternalLayouts: "));
    if jexc != 0 { return 0; }
    GDProject__uset_gdIde(this, GDIde__new_0());
    if jexc != 0 { return 0; }
    GDProject__uset_packageName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_name(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_version(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_gameResolutionSize(this, RectangleFactory__sget_SINGLETON());
    if jexc != 0 { return 0; }
    GDProject__uset_scaleMode(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_sizeOnStartupMode(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_projectUuid(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDProject__uset_resourcesManager(this, GDResourcesManager__sget_NULL_GDRESOURCEMANAGER());
    if jexc != 0 { return 0; }
    GDProject__uset_objectList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDProject__uset_variableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDProject__uset_layoutList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDProject__uset_externalLayoutList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDProject__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDProject__initFields(this);
}
GDProject__new_0 :: proc() -> i64 {
    GDProject__clinit();
    this := jnew(jcid_GDProject, jsize_GDProject);
    GDProject__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDProject__m_load_1 :: proc(this: i64, p_gameAsConfiguration: i64) -> i64 {
    l_gameAsConfiguration: i64 = p_gameAsConfiguration;
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_load_1(GDProject__uget_gdIde(this), l_gameAsConfiguration);
        if jexc != 0 { return 0; }
        l_properties: i64 = jm_getJSONObject_1(l_gameAsConfiguration, jgetf_PROPERTIES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDProject__uset_packageName(this, jm_getString_1(l_properties, jgetf_PACKAGE_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_name(this, jm_getString_1(l_properties, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_version(this, jm_getString_1(l_properties, jgetf_VERSION(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_width: i64 = jm_getInt_1(l_properties, jgetf_WINDOW_WIDTH(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_height: i64 = jm_getInt_1(l_properties, jgetf_WINDOW_HEIGHT(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDProject__uset_gameResolutionSize(this, Rectangle__new_3(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0()), l_width, l_height));
        if jexc != 0 { return 0; }
        GDProject__uset_maxFPS(this, jm_getInt_1(l_properties, jgetf_MAX_FPS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_minFPS(this, jm_getInt_1(l_properties, jgetf_MIN_FPS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_verticalSyncActivatedByDefault(this, jm_getBoolean_1(l_properties, jgetf_VERTICAL_SYNC(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_scaleMode(this, jm_getString_1(l_properties, jgetf_SCALE_MODE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_adaptGameResolutionAtRuntime(this, jm_getBoolean_1(l_properties, jgetf_ADAPT_GAME_RESOLUTION_AT_RUNTIME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_sizeOnStartupMode(this, jm_getString_1(l_properties, jgetf_SIZE_ON_STARTUP_MODE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDProject__uset_projectUuid(this, jm_getString_1(l_properties, jgetf_PROJECT_UUID(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_resourceJSONObject: i64 = jm_getJSONObject_1(l_gameAsConfiguration, jgetf_RESOURCES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDProject__uset_resourcesManager(this, GDResourcesManager__new_1(l_resourceJSONObject));
        if jexc != 0 { return 0; }
        l_objectFactory: i64 = GDObjectFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_objectJSONArray: i64 = jm_getJSONArray_1(l_gameAsConfiguration, jgetf_OBJECTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_objectJSONArray);
        if jexc != 0 { return 0; }
        l_objectJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68040 := true;
            for {
                if !jfirst_N68040 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68040 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_objectJSONObject = jm_getJSONObject_1(l_objectJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDProject__uget_objectList(this), jm_create_1(l_objectFactory, l_objectJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_OBJECTS(this), jr_strOfLong(jm_size_0(GDProject__uget_objectList(this)))), this, GDProject__uget_LOAD(this));
        if jexc != 0 { return 0; }
        l_variableJSONArray: i64 = jm_getJSONArray_1(l_gameAsConfiguration, jgetf_VARIABLES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_variableJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68388 := true;
            for {
                if !jfirst_N68388 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68388 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDProject__uget_variableList(this), GDVariable__new_1(jm_getJSONObject_1(l_variableJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_VARIABLES(this), jr_strOfLong(jm_size_0(GDProject__uget_variableList(this)))), this, GDProject__uget_LOAD(this));
        if jexc != 0 { return 0; }
        l_layoutsJSONArray: i64 = jm_getJSONArray_1(l_gameAsConfiguration, jgetf_LAYOUTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_layoutsJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68707 := true;
            for {
                if !jfirst_N68707 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68707 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_objectJSONObject = jm_getJSONObject_1(l_layoutsJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDProject__uget_layoutList(this), GDLayout__new_1(l_objectJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_LAYOUTS(this), jr_strOfLong(jm_size_0(GDProject__uget_layoutList(this)))), this, GDProject__uget_LOAD(this));
        if jexc != 0 { return 0; }
        l_externalLayoutsJSONArray: i64 = jm_getJSONArray_1(l_gameAsConfiguration, jgetf_EXTERNAL_LAYOUTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_externalLayoutsJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N69051 := true;
            for {
                if !jfirst_N69051 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69051 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_objectJSONObject = jm_getJSONObject_1(l_externalLayoutsJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDProject__uget_externalLayoutList(this), GDExternalLayout__new_1(l_objectJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_putF_3(GDProject__uget_logUtil(this), jr_concat(GDProject__uget_EXTERNAL_LAYOUT(this), jr_strOfLong(jm_size_0(GDProject__uget_externalLayoutList(this)))), this, GDProject__uget_LOAD(this));
        if jexc != 0 { return 0; }
    return 0;
}

