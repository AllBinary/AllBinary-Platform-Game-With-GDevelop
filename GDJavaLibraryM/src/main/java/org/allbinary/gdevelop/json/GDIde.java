/*
 * GDevelop to AllBinary Core
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
 * reserved. This project is released under the MIT License.
 */

package org.allbinary.gdevelop.json;

import org.allbinary.logic.string.StringUtil;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 *
 * @author User
 */
public class GDIde
{
    public int major;
    public int minor;
    public int build;
    public int revision;
    
    public String author = StringUtil.getInstance().EMPTY_STRING;
    public String packageName = StringUtil.getInstance().EMPTY_STRING;
    public String orientation = StringUtil.getInstance().EMPTY_STRING;
    public boolean folderProject;
    public String latestCompilationDirectory = StringUtil.getInstance().EMPTY_STRING;
    
    public JSONObject platformSpecificAssets = JSONObject.NULL_JSONOBJECT;
    public JSONObject loadingScreen = JSONObject.NULL_JSONOBJECT;

    //public boolean useExternalSourceFiles;
    
    public JSONArray extensionProperties = JSONArray.NULL_JSONARRAY;
    
    public String currentPlatformName = StringUtil.getInstance().EMPTY_STRING;
    
    public JSONArray platforms = JSONArray.NULL_JSONARRAY;
    
    public JSONArray objectsGroups = JSONArray.NULL_JSONARRAY;
    public JSONArray externalEvents = JSONArray.NULL_JSONARRAY;
    public JSONArray eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY;
    //public JSONArray externalSourceFiles;
    
    public void load(JSONObject gameAsConfiguration) throws JSONException {
        
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        
        final JSONObject versionJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION);
        
        this.major = versionJSONObject.getInt(gdProjectStrings.MAJOR);
        this.minor = versionJSONObject.getInt(gdProjectStrings.MINOR);
        this.build = versionJSONObject.getInt(gdProjectStrings.BUILD);
        this.revision = versionJSONObject.getInt(gdProjectStrings.REVISION);
        
        final JSONObject propertiesJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES);
        
        this.author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR);
        this.packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME);
        this.orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION);
        this.folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT);
        this.latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY);
        
        this.platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS);
        
        this.loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN);
        
        //this.useExternalSourceFiles = propertiesJSONObject.getBoolean(gdProjectStrings.USE_EXTERNAL_SOURCE_FILES);

        // Older projects predate extension properties.
        this.extensionProperties = propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES)
                ? propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES)
                : JSONArray.NULL_JSONARRAY;

        //useDeprecatedZeroAsDefaultZOrder
        //adMobAppId

        this.currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM);
        
        this.platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS);
        
        this.objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS);
        this.externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS);
    //gd::ExternalEvents& externalEvents = InsertNewExternalEvents(
        //externalEventElement.GetStringAttribute("name", this.stringUtil.EMPTY_STRING, "Name"),
        //GetExternalEventsCount());

        this.eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS);
        
        //this.externalSourceFiles = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_SOURCE_FILES);
    }
    
}
