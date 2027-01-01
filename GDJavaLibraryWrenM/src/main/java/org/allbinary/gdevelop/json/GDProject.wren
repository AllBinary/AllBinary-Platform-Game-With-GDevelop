/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

import "../../../../allbinary_java" for JObject, JException, JR

class GDProject is JObject {
  javaClassName { "org.allbinary.gdevelop.json.GDProject" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  LOAD { _LOAD }
  LOAD=(value) { _LOAD = value }
  OBJECTS { _OBJECTS }
  OBJECTS=(value) { _OBJECTS = value }
  VARIABLES { _VARIABLES }
  VARIABLES=(value) { _VARIABLES = value }
  LAYOUTS { _LAYOUTS }
  LAYOUTS=(value) { _LAYOUTS = value }
  EXTERNAL_LAYOUT { _EXTERNAL_LAYOUT }
  EXTERNAL_LAYOUT=(value) { _EXTERNAL_LAYOUT = value }
  gdIde { _gdIde }
  gdIde=(value) { _gdIde = value }
  packageName { _packageName }
  packageName=(value) { _packageName = value }
  name { _name }
  name=(value) { _name = value }
  version { _version }
  version=(value) { _version = value }
  gameResolutionSize { _gameResolutionSize }
  gameResolutionSize=(value) { _gameResolutionSize = value }
  maxFPS { _maxFPS }
  maxFPS=(value) { _maxFPS = value }
  minFPS { _minFPS }
  minFPS=(value) { _minFPS = value }
  verticalSyncActivatedByDefault { _verticalSyncActivatedByDefault }
  verticalSyncActivatedByDefault=(value) { _verticalSyncActivatedByDefault = value }
  scaleMode { _scaleMode }
  scaleMode=(value) { _scaleMode = value }
  adaptGameResolutionAtRuntime { _adaptGameResolutionAtRuntime }
  adaptGameResolutionAtRuntime=(value) { _adaptGameResolutionAtRuntime = value }
  sizeOnStartupMode { _sizeOnStartupMode }
  sizeOnStartupMode=(value) { _sizeOnStartupMode = value }
  projectUuid { _projectUuid }
  projectUuid=(value) { _projectUuid = value }
  resourcesManager { _resourcesManager }
  resourcesManager=(value) { _resourcesManager = value }
  objectList { _objectList }
  objectList=(value) { _objectList = value }
  variableList { _variableList }
  variableList=(value) { _variableList = value }
  layoutList { _layoutList }
  layoutList=(value) { _layoutList = value }
  externalLayoutList { _externalLayoutList }
  externalLayoutList=(value) { _externalLayoutList = value }

  initZeroes_GDProject() {
    _logUtil = null
    _LOAD = null
    _OBJECTS = null
    _VARIABLES = null
    _LAYOUTS = null
    _EXTERNAL_LAYOUT = null
    _gdIde = null
    _packageName = null
    _name = null
    _version = null
    _gameResolutionSize = null
    _maxFPS = 0
    _minFPS = 0
    _verticalSyncActivatedByDefault = false
    _scaleMode = null
    _adaptGameResolutionAtRuntime = false
    _sizeOnStartupMode = null
    _projectUuid = null
    _resourcesManager = null
    _objectList = null
    _variableList = null
    _layoutList = null
    _externalLayoutList = null
  }
  initFields_GDProject() {
        _logUtil = LogUtil.getInstance()
        _LOAD = "load"
        _OBJECTS = "GDObjects: "
        _VARIABLES = "GDVariables: "
        _LAYOUTS = "GDLayouts: "
        _EXTERNAL_LAYOUT = "GDExternalLayouts: "
        _gdIde = GDIde.new()
        _packageName = StringUtil.getInstance().EMPTY_STRING
        _name = StringUtil.getInstance().EMPTY_STRING
        _version = StringUtil.getInstance().EMPTY_STRING
        _gameResolutionSize = RectangleFactory.SINGLETON
        
        
        
        _scaleMode = StringUtil.getInstance().EMPTY_STRING
        
        _sizeOnStartupMode = StringUtil.getInstance().EMPTY_STRING
        _projectUuid = StringUtil.getInstance().EMPTY_STRING
        _resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER
        _objectList = BasicArrayListD.new()
        _variableList = BasicArrayListD.new()
        _layoutList = BasicArrayListD.new()
        _externalLayoutList = BasicArrayListD.new()
  }

  construct new() {
    initZeroes_GDProject()
    super()
    initFields_GDProject()
  }
    

    load(gameAsConfiguration) {
        var gdProjectStrings = GDProjectStrings.getInstance()
        _gdIde.load(gameAsConfiguration)
        var properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        _packageName = properties.getString(gdProjectStrings.PACKAGE_NAME)
        _name = properties.getString(gdProjectStrings.NAME)
        _version = properties.getString(gdProjectStrings.VERSION)
        var width = properties.getInt(gdProjectStrings.WINDOW_WIDTH)
        var height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT)
        _gameResolutionSize = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, width, height)
        _maxFPS = properties.getInt(gdProjectStrings.MAX_FPS)
        _minFPS = properties.getInt(gdProjectStrings.MIN_FPS)
        _verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC)
        _scaleMode = properties.getString(gdProjectStrings.SCALE_MODE)
        _adaptGameResolutionAtRuntime = (properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME))
        _sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        _projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : StringUtil.getInstance().EMPTY_STRING)
        var resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES)
        _resourcesManager = GDResourcesManager.new(resourceJSONObject)
        var objectFactory = GDObjectFactory.getInstance()
        var objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS)
        var size = JR.length(objectJSONArray)
        var objectJSONObject = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            objectJSONObject = objectJSONArray.getJSONObject(index)
            _objectList.add(objectFactory.create(objectJSONObject))
            }
        }
        _logUtil.putF(JR.str(_OBJECTS) + JR.str(_objectList.size()), this, _LOAD)
        var variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES)
        size = JR.length(variableJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _variableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            }
        }
        _logUtil.putF(JR.str(_VARIABLES) + JR.str(_variableList.size()), this, _LOAD)
        var layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS)
        size = JR.length(layoutsJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            objectJSONObject = layoutsJSONArray.getJSONObject(index)
            _layoutList.add(GDLayout.new(objectJSONObject))
            }
        }
        _logUtil.putF(JR.str(_LAYOUTS) + JR.str(_layoutList.size()), this, _LOAD)
        var externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size = JR.length(externalLayoutsJSONArray)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index)
            _externalLayoutList.add(GDExternalLayout.new(objectJSONObject))
            }
        }
        _logUtil.putF(JR.str(_EXTERNAL_LAYOUT) + JR.str(_externalLayoutList.size()), this, _LOAD)
    }
}

import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDIde" for GDIde
import "./GDResourcesManager" for GDResourcesManager
import "./GDProjectStrings" for GDProjectStrings
import "./GDObjectFactory" for GDObjectFactory
import "./GDVariable" for GDVariable
import "./GDLayout" for GDLayout
import "./GDExternalLayout" for GDExternalLayout

