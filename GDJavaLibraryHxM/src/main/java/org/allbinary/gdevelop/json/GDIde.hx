/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

class GDIde {
    public var major : Int = 0;
    public var minor : Int = 0;
    public var build : Int = 0;
    public var revision : Int = 0;
    public var author : String = StringUtil.getInstance().EMPTY_STRING;
    public var packageName : String = StringUtil.getInstance().EMPTY_STRING;
    public var orientation : String = StringUtil.getInstance().EMPTY_STRING;
    public var folderProject : Bool = false;
    public var latestCompilationDirectory : String = StringUtil.getInstance().EMPTY_STRING;
    public var platformSpecificAssets : JSONObject = JSONObject.NULL_JSONOBJECT;
    public var loadingScreen : JSONObject = JSONObject.NULL_JSONOBJECT;
    public var extensionProperties : JSONArray = JSONArray.NULL_JSONARRAY;
    public var currentPlatformName : String = StringUtil.getInstance().EMPTY_STRING;
    public var platforms : JSONArray = JSONArray.NULL_JSONARRAY;
    public var objectsGroups : JSONArray = JSONArray.NULL_JSONARRAY;
    public var externalEvents : JSONArray = JSONArray.NULL_JSONARRAY;
    public var eventsFunctionsExtensions : JSONArray = JSONArray.NULL_JSONARRAY;
    // throws JSONException
    public function load(gameAsConfiguration : JSONObject) : Void {
        final gdProjectStrings : GDProjectStrings = GDProjectStrings.getInstance();
        final versionJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION);
        this.major = versionJSONObject.getInt(gdProjectStrings.MAJOR);
        this.minor = versionJSONObject.getInt(gdProjectStrings.MINOR);
        this.build = versionJSONObject.getInt(gdProjectStrings.BUILD);
        this.revision = versionJSONObject.getInt(gdProjectStrings.REVISION);
        final propertiesJSONObject : JSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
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

    public function new() {
    }
}

