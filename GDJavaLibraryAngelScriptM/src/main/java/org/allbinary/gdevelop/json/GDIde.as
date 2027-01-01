/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

class GDIde : JObjectBase
{
    int major;
    int minor;
    int build;
    int revision;
    string author;
    string packageName;
    string orientation;
    bool folderProject;
    string latestCompilationDirectory;
    JSONObject@ platformSpecificAssets;
    JSONObject@ loadingScreen;
    JSONArray@ extensionProperties;
    string currentPlatformName;
    JSONArray@ platforms;
    JSONArray@ objectsGroups;
    JSONArray@ externalEvents;
    JSONArray@ eventsFunctionsExtensions;

    // Java field initializers run after the super constructor
    void jfields_GDIde()
    {
    
    
    
    
    this.author = StringUtil::getInstance().EMPTY_STRING;
    this.packageName = StringUtil::getInstance().EMPTY_STRING;
    this.orientation = StringUtil::getInstance().EMPTY_STRING;
    
    this.latestCompilationDirectory = StringUtil::getInstance().EMPTY_STRING;
    @this.platformSpecificAssets = JSONObject::NULL_JSONOBJECT;
    @this.loadingScreen = JSONObject::NULL_JSONOBJECT;
    @this.extensionProperties = JSONArray::NULL_JSONARRAY;
    this.currentPlatformName = StringUtil::getInstance().EMPTY_STRING;
    @this.platforms = JSONArray::NULL_JSONARRAY;
    @this.objectsGroups = JSONArray::NULL_JSONARRAY;
    @this.externalEvents = JSONArray::NULL_JSONARRAY;
    @this.eventsFunctionsExtensions = JSONArray::NULL_JSONARRAY;
    }

    GDIde@ jinit_GDIde()
    {
        this.jfields_GDIde();
        return this;
    }
    

    void load(JSONObject@ gameAsConfiguration)
    {
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        JSONObject@ versionJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION);
        this.major = versionJSONObject.getInt(gdProjectStrings.MAJOR);
        this.minor = versionJSONObject.getInt(gdProjectStrings.MINOR);
        this.build = versionJSONObject.getInt(gdProjectStrings.BUILD);
        this.revision = versionJSONObject.getInt(gdProjectStrings.REVISION);
        JSONObject@ propertiesJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        this.author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR);
        this.packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME);
        this.orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION);
        this.folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT);
        this.latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY);
        @this.platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS);
        @this.loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN);
        @this.extensionProperties = (propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) ? propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) : JSONArray::NULL_JSONARRAY);
        this.currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM);
        @this.platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS);
        @this.objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
        @this.externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS);
        @this.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS);
    }
}

