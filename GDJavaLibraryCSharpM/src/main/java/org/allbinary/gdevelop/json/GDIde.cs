/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using JSONArray = org.json.JSONArray;
using JSONException = org.json.JSONException;
using JSONObject = org.json.JSONObject;

namespace org.allbinary.gdevelop.json;

public class GDIde
{
    public int major = 0;
    public int minor = 0;
    public int build = 0;
    public int revision = 0;
    public string author = StringUtil.getInstance().EMPTY_STRING;
    public string packageName = StringUtil.getInstance().EMPTY_STRING;
    public string orientation = StringUtil.getInstance().EMPTY_STRING;
    public bool folderProject = false;
    public string latestCompilationDirectory = StringUtil.getInstance().EMPTY_STRING;
    public JSONObject platformSpecificAssets = JSONObject.NULL_JSONOBJECT;
    public JSONObject loadingScreen = JSONObject.NULL_JSONOBJECT;
    public JSONArray extensionProperties = JSONArray.NULL_JSONARRAY;
    public string currentPlatformName = StringUtil.getInstance().EMPTY_STRING;
    public JSONArray platforms = JSONArray.NULL_JSONARRAY;
    public JSONArray objectsGroups = JSONArray.NULL_JSONARRAY;
    public JSONArray externalEvents = JSONArray.NULL_JSONARRAY;
    public JSONArray eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY;
    // throws JSONException
    public virtual void load(JSONObject gameAsConfiguration)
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

