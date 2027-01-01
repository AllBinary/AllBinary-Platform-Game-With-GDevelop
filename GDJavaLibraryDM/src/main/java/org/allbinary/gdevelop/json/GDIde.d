/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_GDIde;

import jall;
static import org_allbinary_logic_string_StringUtil;
static import org_json_JSONArray;
static import org_json_JSONException;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_GDProjectStrings;

class GDIde : JObjectBase
{
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONException = org_json_JSONException.JSONException;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    int major; alias major_jfield = major;
    int minor; alias minor_jfield = minor;
    int build; alias build_jfield = build;
    int revision; alias revision_jfield = revision;
    string author; alias author_jfield = author;
    string packageName; alias packageName_jfield = packageName;
    string orientation; alias orientation_jfield = orientation;
    bool folderProject; alias folderProject_jfield = folderProject;
    string latestCompilationDirectory; alias latestCompilationDirectory_jfield = latestCompilationDirectory;
    JSONObject platformSpecificAssets; alias platformSpecificAssets_jfield = platformSpecificAssets;
    JSONObject loadingScreen; alias loadingScreen_jfield = loadingScreen;
    JSONArray extensionProperties; alias extensionProperties_jfield = extensionProperties;
    string currentPlatformName; alias currentPlatformName_jfield = currentPlatformName;
    JSONArray platforms; alias platforms_jfield = platforms;
    JSONArray objectsGroups; alias objectsGroups_jfield = objectsGroups;
    JSONArray externalEvents; alias externalEvents_jfield = externalEvents;
    JSONArray eventsFunctionsExtensions; alias eventsFunctionsExtensions_jfield = eventsFunctionsExtensions;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDIde()
{
    this.author = StringUtil.getInstance().EMPTY_STRING;
    this.packageName = StringUtil.getInstance().EMPTY_STRING;
    this.orientation = StringUtil.getInstance().EMPTY_STRING;
    this.latestCompilationDirectory = StringUtil.getInstance().EMPTY_STRING;
    this.platformSpecificAssets = JSONObject.NULL_JSONOBJECT;
    this.loadingScreen = JSONObject.NULL_JSONOBJECT;
    this.extensionProperties = JSONArray.NULL_JSONARRAY;
    this.currentPlatformName = StringUtil.getInstance().EMPTY_STRING;
    this.platforms = JSONArray.NULL_JSONARRAY;
    this.objectsGroups = JSONArray.NULL_JSONARRAY;
    this.externalEvents = JSONArray.NULL_JSONARRAY;
    this.eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY;
}

this()
{
    this.jfields_GDIde();
}
    

    void load(JSONObject gameAsConfiguration)
    {
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        JSONObject versionJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION);
        this.major = versionJSONObject.getInt(gdProjectStrings.MAJOR);
        this.minor = versionJSONObject.getInt(gdProjectStrings.MINOR);
        this.build = versionJSONObject.getInt(gdProjectStrings.BUILD);
        this.revision = versionJSONObject.getInt(gdProjectStrings.REVISION);
        JSONObject propertiesJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR);
        this.packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME);
        this.orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION);
        this.folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT);
        this.latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY);
        this.platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS);
        this.loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN);
        this.extensionProperties = (propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) ? propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) : JSONArray.NULL_JSONARRAY);
        this.currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM);
        this.platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS);
        this.objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
        this.externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS);
        this.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS);
    }
}

