/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONArray
// jimport org.json.JSONException
// jimport org.json.JSONObject

// jclass GDIde extends Object
// jfield GDIde major minor build revision author packageName orientation folderProject latestCompilationDirectory platformSpecificAssets loadingScreen extensionProperties currentPlatformName platforms objectsGroups externalEvents eventsFunctionsExtensions
// jref GDIde author packageName orientation latestCompilationDirectory platformSpecificAssets loadingScreen extensionProperties currentPlatformName platforms objectsGroups externalEvents eventsFunctionsExtensions
GDIde__sinit: i64 = 0;
GDIde__clinit :: proc() -> i64 {
    if GDIde__sinit != 0 { return jr_classInitAgain(GDIde__sinit, "org.allbinary.gdevelop.json.GDIde"); }
    GDIde__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDIde__sinit = 2; }
    return 0;
}
GDIde__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDIde__uset_author(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_packageName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_orientation(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_latestCompilationDirectory(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_platformSpecificAssets(this, JSONObject__sget_NULL_JSONOBJECT());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_loadingScreen(this, JSONObject__sget_NULL_JSONOBJECT());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_extensionProperties(this, JSONArray__sget_NULL_JSONARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_currentPlatformName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_platforms(this, JSONArray__sget_NULL_JSONARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_objectsGroups(this, JSONArray__sget_NULL_JSONARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_externalEvents(this, JSONArray__sget_NULL_JSONARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDIde__uset_eventsFunctionsExtensions(this, JSONArray__sget_NULL_JSONARRAY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDIde__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDIde__initFields(this);
}
GDIde__new_0 :: proc() -> i64 {
    if GDIde__sinit != 1 { GDIde__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDIde, jsize_GDIde);
    GDIde__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIde__m_load_1 :: proc(this: i64, p_gameAsConfiguration: i64) -> i64 {
    l_gameAsConfiguration: i64 = p_gameAsConfiguration;
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_versionJSONObject: i64 = jr_own(jm_getJSONObject_1(l_gameAsConfiguration, (jx(jgetf_GD_VERSION(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_versionJSONObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDIde__uset_major(this, (jx(jm_getInt_1(l_versionJSONObject, (jx(jgetf_MAJOR(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_minor(this, (jx(jm_getInt_1(l_versionJSONObject, (jx(jgetf_MINOR(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_build(this, (jx(jm_getInt_1(l_versionJSONObject, (jx(jgetf_BUILD(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_revision(this, (jx(jm_getInt_1(l_versionJSONObject, (jx(jgetf_REVISION(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        l_propertiesJSONObject: i64 = jr_own(jm_getJSONObject_1(l_gameAsConfiguration, (jx(jgetf_PROPERTIES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_propertiesJSONObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDIde__uset_author(this, (jx(jm_getString_1(l_propertiesJSONObject, (jx(jgetf_AUTHOR(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_packageName(this, (jx(jm_getString_1(l_propertiesJSONObject, (jx(jgetf_PACKAGE_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_orientation(this, (jx(jm_getString_1(l_propertiesJSONObject, (jx(jgetf_ORIENTATION(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_folderProject(this, (jx(jm_getBoolean_1(l_propertiesJSONObject, (jx(jgetf_FOLDER_PROJECT(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_latestCompilationDirectory(this, (jx(jm_getString_1(l_propertiesJSONObject, (jx(jgetf_LATEST_COMPILATION_DIRECTORY(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_platformSpecificAssets(this, (jx(jm_getJSONObject_1(l_propertiesJSONObject, (jx(jgetf_PLATFORM_SPECIFIC_ASSETS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_loadingScreen(this, (jx(jm_getJSONObject_1(l_propertiesJSONObject, (jx(jgetf_LOADING_SCREEN(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_extensionProperties(this, ((jx(jm_getJSONArray_1(l_propertiesJSONObject, (jx(jgetf_EXTENSION_PROPERTIES(l_gdProjectStrings)) or_break jbody))) or_break jbody) if jt((jx(jm_has_1(l_propertiesJSONObject, (jx(jgetf_EXTENSION_PROPERTIES(l_gdProjectStrings)) or_break jbody))) or_break jbody)) else (jx(JSONArray__sget_NULL_JSONARRAY()) or_break jbody)));
        jr_tpop(jfm);
        GDIde__uset_currentPlatformName(this, (jx(jm_getString_1(l_propertiesJSONObject, (jx(jgetf_CURRENT_PLATFORM(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_platforms(this, (jx(jm_getJSONArray_1(l_propertiesJSONObject, (jx(jgetf_PLATFORMS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_objectsGroups(this, (jx(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_OBJECT_GROUPS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_externalEvents(this, (jx(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_EXTERNAL_EVENTS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDIde__uset_eventsFunctionsExtensions(this, (jx(jm_getJSONArray_1(l_gameAsConfiguration, (jx(jgetf_EVENTS_FUNCTIONS_EXTENSIONS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}

