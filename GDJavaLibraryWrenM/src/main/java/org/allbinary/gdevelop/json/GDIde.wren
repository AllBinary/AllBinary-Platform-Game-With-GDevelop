/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDIde is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDIde" }

  major { _major }
  major=(value) { _major = value }
  minor { _minor }
  minor=(value) { _minor = value }
  build { _build }
  build=(value) { _build = value }
  revision { _revision }
  revision=(value) { _revision = value }
  author { _author }
  author=(value) { _author = value }
  packageName { _packageName }
  packageName=(value) { _packageName = value }
  orientation { _orientation }
  orientation=(value) { _orientation = value }
  folderProject { _folderProject }
  folderProject=(value) { _folderProject = value }
  latestCompilationDirectory { _latestCompilationDirectory }
  latestCompilationDirectory=(value) { _latestCompilationDirectory = value }
  platformSpecificAssets { _platformSpecificAssets }
  platformSpecificAssets=(value) { _platformSpecificAssets = value }
  loadingScreen { _loadingScreen }
  loadingScreen=(value) { _loadingScreen = value }
  extensionProperties { _extensionProperties }
  extensionProperties=(value) { _extensionProperties = value }
  currentPlatformName { _currentPlatformName }
  currentPlatformName=(value) { _currentPlatformName = value }
  platforms { _platforms }
  platforms=(value) { _platforms = value }
  objectsGroups { _objectsGroups }
  objectsGroups=(value) { _objectsGroups = value }
  externalEvents { _externalEvents }
  externalEvents=(value) { _externalEvents = value }
  eventsFunctionsExtensions { _eventsFunctionsExtensions }
  eventsFunctionsExtensions=(value) { _eventsFunctionsExtensions = value }

  initZeroes_GDIde() {
    _major = 0
    _minor = 0
    _build = 0
    _revision = 0
    _author = null
    _packageName = null
    _orientation = null
    _folderProject = false
    _latestCompilationDirectory = null
    _platformSpecificAssets = null
    _loadingScreen = null
    _extensionProperties = null
    _currentPlatformName = null
    _platforms = null
    _objectsGroups = null
    _externalEvents = null
    _eventsFunctionsExtensions = null
  }
  initFields_GDIde() {
        
        
        
        
        _author = StringUtil.getInstance().EMPTY_STRING
        _packageName = StringUtil.getInstance().EMPTY_STRING
        _orientation = StringUtil.getInstance().EMPTY_STRING
        
        _latestCompilationDirectory = StringUtil.getInstance().EMPTY_STRING
        _platformSpecificAssets = JSONObject.NULL_JSONOBJECT
        _loadingScreen = JSONObject.NULL_JSONOBJECT
        _extensionProperties = JSONArray.NULL_JSONARRAY
        _currentPlatformName = StringUtil.getInstance().EMPTY_STRING
        _platforms = JSONArray.NULL_JSONARRAY
        _objectsGroups = JSONArray.NULL_JSONARRAY
        _externalEvents = JSONArray.NULL_JSONARRAY
        _eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY
  }

  construct new() {
    initZeroes_GDIde()
    super()
    initFields_GDIde()
  }
    

    load(gameAsConfiguration) {
        var gdProjectStrings = GDProjectStrings.getInstance()
        var versionJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.GD_VERSION)
        _major = versionJSONObject.getInt(gdProjectStrings.MAJOR)
        _minor = versionJSONObject.getInt(gdProjectStrings.MINOR)
        _build = versionJSONObject.getInt(gdProjectStrings.BUILD)
        _revision = versionJSONObject.getInt(gdProjectStrings.REVISION)
        var propertiesJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        _author = propertiesJSONObject.getString(gdProjectStrings.AUTHOR)
        _packageName = propertiesJSONObject.getString(gdProjectStrings.PACKAGE_NAME)
        _orientation = propertiesJSONObject.getString(gdProjectStrings.ORIENTATION)
        _folderProject = propertiesJSONObject.getBoolean(gdProjectStrings.FOLDER_PROJECT)
        _latestCompilationDirectory = propertiesJSONObject.getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        _platformSpecificAssets = propertiesJSONObject.getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        _loadingScreen = propertiesJSONObject.getJSONObject(gdProjectStrings.LOADING_SCREEN)
        _extensionProperties = (propertiesJSONObject.has(gdProjectStrings.EXTENSION_PROPERTIES) ? propertiesJSONObject.getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) : JSONArray.NULL_JSONARRAY)
        _currentPlatformName = propertiesJSONObject.getString(gdProjectStrings.CURRENT_PLATFORM)
        _platforms = propertiesJSONObject.getJSONArray(gdProjectStrings.PLATFORMS)
        _objectsGroups = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        _externalEvents = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        _eventsFunctionsExtensions = gameAsConfiguration.getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
    }
}

import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/json/JSONArray" for JSONArray
import "../../../../org/json/JSONObject" for JSONObject
import "./GDProjectStrings" for GDProjectStrings

