/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

::GDIde <- class(::JObject) {
    static jclassname = "GDIde";
    static jpackage = "org.allbinary.gdevelop.json";
    static jinterfaces = " ";
    major = 0;
    minor = 0;
    build = 0;
    revision = 0;
    author = null;
    packageName = null;
    orientation = null;
    folderProject = false;
    latestCompilationDirectory = null;
    platformSpecificAssets = null;
    loadingScreen = null;
    extensionProperties = null;
    currentPlatformName = null;
    platforms = null;
    objectsGroups = null;
    externalEvents = null;
    eventsFunctionsExtensions = null;

    function initFields_GDIde() {
        ;
        ;
        ;
        ;
        this.author = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.packageName = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.orientation = ::StringUtil.getInstance_0().EMPTY_STRING;
        ;
        this.latestCompilationDirectory = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.platformSpecificAssets = ::JSONObject.staticGet_NULL_JSONOBJECT();
        this.loadingScreen = ::JSONObject.staticGet_NULL_JSONOBJECT();
        this.extensionProperties = ::JSONArray.staticGet_NULL_JSONARRAY();
        this.currentPlatformName = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.platforms = ::JSONArray.staticGet_NULL_JSONARRAY();
        this.objectsGroups = ::JSONArray.staticGet_NULL_JSONARRAY();
        this.externalEvents = ::JSONArray.staticGet_NULL_JSONARRAY();
        this.eventsFunctionsExtensions = ::JSONArray.staticGet_NULL_JSONARRAY();
    }

    function jinit_GDIde_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDIde();
        return this;
    }
    

    function load_1(gameAsConfiguration) {
        local gdProjectStrings = ::GDProjectStrings.getInstance_0();
        local versionJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.GD_VERSION);
        this.major = versionJSONObject.getInt_1(gdProjectStrings.MAJOR);
        this.minor = versionJSONObject.getInt_1(gdProjectStrings.MINOR);
        this.build = versionJSONObject.getInt_1(gdProjectStrings.BUILD);
        this.revision = versionJSONObject.getInt_1(gdProjectStrings.REVISION);
        local propertiesJSONObject = gameAsConfiguration.getJSONObject_1(gdProjectStrings.PROPERTIES);
        this.author = propertiesJSONObject.getString_1(gdProjectStrings.AUTHOR);
        this.packageName = propertiesJSONObject.getString_1(gdProjectStrings.PACKAGE_NAME);
        this.orientation = propertiesJSONObject.getString_1(gdProjectStrings.ORIENTATION);
        this.folderProject = propertiesJSONObject.getBoolean_1(gdProjectStrings.FOLDER_PROJECT);
        this.latestCompilationDirectory = propertiesJSONObject.getString_1(gdProjectStrings.LATEST_COMPILATION_DIRECTORY);
        this.platformSpecificAssets = propertiesJSONObject.getJSONObject_1(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS);
        this.loadingScreen = propertiesJSONObject.getJSONObject_1(gdProjectStrings.LOADING_SCREEN);
        this.extensionProperties = (propertiesJSONObject.has_1(gdProjectStrings.EXTENSION_PROPERTIES) ? propertiesJSONObject.getJSONArray_1(gdProjectStrings.EXTENSION_PROPERTIES) : ::JSONArray.staticGet_NULL_JSONARRAY());
        this.currentPlatformName = propertiesJSONObject.getString_1(gdProjectStrings.CURRENT_PLATFORM);
        this.platforms = propertiesJSONObject.getJSONArray_1(gdProjectStrings.PLATFORMS);
        this.objectsGroups = gameAsConfiguration.getJSONArray_1(gdProjectStrings.OBJECT_GROUPS);
        this.externalEvents = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EXTERNAL_EVENTS);
        this.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray_1(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS);
    }
}


