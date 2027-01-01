#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONArray
# java-import org.json.JSONException
# java-import org.json.JSONObject

mutable struct GDIde <: JObject
    major::Int32
    minor::Int32
    build::Int32
    revision::Int32
    author::Any
    packageName::Any
    orientation::Any
    folderProject::Bool
    latestCompilationDirectory::Any
    platformSpecificAssets::Any
    loadingScreen::Any
    extensionProperties::Any
    currentPlatformName::Any
    platforms::Any
    objectsGroups::Any
    externalEvents::Any
    eventsFunctionsExtensions::Any
    GDIde() = new(Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDIde(this::GDIde)
    
    
    
    
    this.author = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.packageName = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.orientation = AllBinary.getInstance(StringUtil).EMPTY_STRING
    
    this.latestCompilationDirectory = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.platformSpecificAssets = staticGet_NULL_JSONOBJECT(JSONObject)
    this.loadingScreen = staticGet_NULL_JSONOBJECT(JSONObject)
    this.extensionProperties = staticGet_NULL_JSONARRAY(JSONArray)
    this.currentPlatformName = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.platforms = staticGet_NULL_JSONARRAY(JSONArray)
    this.objectsGroups = staticGet_NULL_JSONARRAY(JSONArray)
    this.externalEvents = staticGet_NULL_JSONARRAY(JSONArray)
    this.eventsFunctionsExtensions = staticGet_NULL_JSONARRAY(JSONArray)
    nothing
end

function initGDIde(this::GDIde)
    initFieldsGDIde(this)
end

function newGDIde()
    this = GDIde()
    initGDIde(this)
    this
end


function load(this::GDIde, gameAsConfiguration::jOverloadType(:JSONObject))
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        local versionJSONObject = AllBinary.getJSONObject(gameAsConfiguration, gdProjectStrings.GD_VERSION)
        this.major = AllBinary.getInt(versionJSONObject, gdProjectStrings.MAJOR)
        this.minor = AllBinary.getInt(versionJSONObject, gdProjectStrings.MINOR)
        this.build = AllBinary.getInt(versionJSONObject, gdProjectStrings.BUILD)
        this.revision = AllBinary.getInt(versionJSONObject, gdProjectStrings.REVISION)
        local propertiesJSONObject = AllBinary.getJSONObject(gameAsConfiguration, gdProjectStrings.PROPERTIES)
        this.author = AllBinary.getString(propertiesJSONObject, gdProjectStrings.AUTHOR)
        this.packageName = AllBinary.getString(propertiesJSONObject, gdProjectStrings.PACKAGE_NAME)
        this.orientation = AllBinary.getString(propertiesJSONObject, gdProjectStrings.ORIENTATION)
        this.folderProject = AllBinary.getBoolean(propertiesJSONObject, gdProjectStrings.FOLDER_PROJECT)
        this.latestCompilationDirectory = AllBinary.getString(propertiesJSONObject, gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        this.platformSpecificAssets = AllBinary.getJSONObject(propertiesJSONObject, gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        this.loadingScreen = AllBinary.getJSONObject(propertiesJSONObject, gdProjectStrings.LOADING_SCREEN)
        this.extensionProperties = (AllBinary.has(propertiesJSONObject, gdProjectStrings.EXTENSION_PROPERTIES) ? AllBinary.getJSONArray(propertiesJSONObject, gdProjectStrings.EXTENSION_PROPERTIES) : staticGet_NULL_JSONARRAY(JSONArray))
        this.currentPlatformName = AllBinary.getString(propertiesJSONObject, gdProjectStrings.CURRENT_PLATFORM)
        this.platforms = AllBinary.getJSONArray(propertiesJSONObject, gdProjectStrings.PLATFORMS)
        this.objectsGroups = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.OBJECT_GROUPS)
        this.externalEvents = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.EXTERNAL_EVENTS)
        this.eventsFunctionsExtensions = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
        nothing
end

