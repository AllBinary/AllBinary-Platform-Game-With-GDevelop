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
GDIde__sinit: i64 = 0;
GDIde__clinit :: proc() -> i64 {
    if GDIde__sinit != 0 { return 0; }
    GDIde__sinit = 1;
    Object__clinit();
    return 0;
}
GDIde__initFields :: proc(this: i64) -> i64 {
    GDIde__uset_author(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDIde__uset_packageName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDIde__uset_orientation(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDIde__uset_latestCompilationDirectory(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDIde__uset_platformSpecificAssets(this, JSONObject__sget_NULL_JSONOBJECT());
    if jexc != 0 { return 0; }
    GDIde__uset_loadingScreen(this, JSONObject__sget_NULL_JSONOBJECT());
    if jexc != 0 { return 0; }
    GDIde__uset_extensionProperties(this, JSONArray__sget_NULL_JSONARRAY());
    if jexc != 0 { return 0; }
    GDIde__uset_currentPlatformName(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDIde__uset_platforms(this, JSONArray__sget_NULL_JSONARRAY());
    if jexc != 0 { return 0; }
    GDIde__uset_objectsGroups(this, JSONArray__sget_NULL_JSONARRAY());
    if jexc != 0 { return 0; }
    GDIde__uset_externalEvents(this, JSONArray__sget_NULL_JSONARRAY());
    if jexc != 0 { return 0; }
    GDIde__uset_eventsFunctionsExtensions(this, JSONArray__sget_NULL_JSONARRAY());
    if jexc != 0 { return 0; }
    return 0;
}
GDIde__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDIde__initFields(this);
}
GDIde__new_0 :: proc() -> i64 {
    GDIde__clinit();
    this := jnew(jcid_GDIde, jsize_GDIde);
    GDIde__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIde__m_load_1 :: proc(this: i64, p_gameAsConfiguration: i64) -> i64 {
    l_gameAsConfiguration: i64 = p_gameAsConfiguration;
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_versionJSONObject: i64 = jm_getJSONObject_1(l_gameAsConfiguration, jgetf_GD_VERSION(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDIde__uset_major(this, jm_getInt_1(l_versionJSONObject, jgetf_MAJOR(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_minor(this, jm_getInt_1(l_versionJSONObject, jgetf_MINOR(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_build(this, jm_getInt_1(l_versionJSONObject, jgetf_BUILD(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_revision(this, jm_getInt_1(l_versionJSONObject, jgetf_REVISION(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_propertiesJSONObject: i64 = jm_getJSONObject_1(l_gameAsConfiguration, jgetf_PROPERTIES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDIde__uset_author(this, jm_getString_1(l_propertiesJSONObject, jgetf_AUTHOR(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_packageName(this, jm_getString_1(l_propertiesJSONObject, jgetf_PACKAGE_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_orientation(this, jm_getString_1(l_propertiesJSONObject, jgetf_ORIENTATION(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_folderProject(this, jm_getBoolean_1(l_propertiesJSONObject, jgetf_FOLDER_PROJECT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_latestCompilationDirectory(this, jm_getString_1(l_propertiesJSONObject, jgetf_LATEST_COMPILATION_DIRECTORY(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_platformSpecificAssets(this, jm_getJSONObject_1(l_propertiesJSONObject, jgetf_PLATFORM_SPECIFIC_ASSETS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_loadingScreen(this, jm_getJSONObject_1(l_propertiesJSONObject, jgetf_LOADING_SCREEN(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_extensionProperties(this, jm_getJSONArray_1(l_propertiesJSONObject, jgetf_EXTENSION_PROPERTIES(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_currentPlatformName(this, jm_getString_1(l_propertiesJSONObject, jgetf_CURRENT_PLATFORM(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_platforms(this, jm_getJSONArray_1(l_propertiesJSONObject, jgetf_PLATFORMS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_objectsGroups(this, jm_getJSONArray_1(l_gameAsConfiguration, jgetf_OBJECT_GROUPS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_externalEvents(this, jm_getJSONArray_1(l_gameAsConfiguration, jgetf_EXTERNAL_EVENTS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDIde__uset_eventsFunctionsExtensions(this, jm_getJSONArray_1(l_gameAsConfiguration, jgetf_EVENTS_FUNCTIONS_EXTENSIONS(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}

