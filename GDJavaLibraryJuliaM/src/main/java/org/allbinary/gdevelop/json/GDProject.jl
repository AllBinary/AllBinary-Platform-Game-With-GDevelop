#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONException
# java-import org.json.JSONObject

mutable struct GDProject <: JObject
    logUtil::Any
    LOAD_pGDProject::Any
    OBJECTS_pGDProject::Any
    VARIABLES_pGDProject::Any
    LAYOUTS_pGDProject::Any
    EXTERNAL_LAYOUT_pGDProject::Any
    gdIde::Any
    packageName::Any
    name::Any
    version::Any
    gameResolutionSize::Any
    maxFPS::Int32
    minFPS::Int32
    verticalSyncActivatedByDefault::Bool
    scaleMode::Any
    adaptGameResolutionAtRuntime::Bool
    sizeOnStartupMode::Any
    projectUuid::Any
    resourcesManager::Any
    objectList::Any
    variableList::Any
    layoutList::Any
    externalLayoutList::Any
    GDProject() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), false, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDProject(this::GDProject)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.LOAD_pGDProject = "load"
    this.OBJECTS_pGDProject = "GDObjects: "
    this.VARIABLES_pGDProject = "GDVariables: "
    this.LAYOUTS_pGDProject = "GDLayouts: "
    this.EXTERNAL_LAYOUT_pGDProject = "GDExternalLayouts: "
    this.gdIde = AllBinary.newGDIde()
    this.packageName = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.name = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.version = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.gameResolutionSize = staticGet_SINGLETON(RectangleFactory)
    
    
    
    this.scaleMode = AllBinary.getInstance(StringUtil).EMPTY_STRING
    
    this.sizeOnStartupMode = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.projectUuid = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.resourcesManager = staticGet_NULL_GDRESOURCEMANAGER(GDResourcesManager)
    this.objectList = AllBinary.newBasicArrayListD()
    this.variableList = AllBinary.newBasicArrayListD()
    this.layoutList = AllBinary.newBasicArrayListD()
    this.externalLayoutList = AllBinary.newBasicArrayListD()
    nothing
end

function initGDProject(this::GDProject)
    initFieldsGDProject(this)
end

function newGDProject()
    this = GDProject()
    initGDProject(this)
    this
end


function load(this::GDProject, gameAsConfiguration::jOverloadType(:JSONObject))
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        AllBinary.load(this.gdIde, gameAsConfiguration)
        local properties = AllBinary.getJSONObject(gameAsConfiguration, gdProjectStrings.PROPERTIES)
        this.packageName = AllBinary.getString(properties, gdProjectStrings.PACKAGE_NAME)
        this.name = AllBinary.getString(properties, gdProjectStrings.NAME)
        this.version = AllBinary.getString(properties, gdProjectStrings.VERSION)
        local width::Int32 = AllBinary.getInt(properties, gdProjectStrings.WINDOW_WIDTH)
        local height::Int32 = AllBinary.getInt(properties, gdProjectStrings.WINDOW_HEIGHT)
        this.gameResolutionSize = AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, width, height)
        this.maxFPS = AllBinary.getInt(properties, gdProjectStrings.MAX_FPS)
        this.minFPS = AllBinary.getInt(properties, gdProjectStrings.MIN_FPS)
        this.verticalSyncActivatedByDefault = AllBinary.getBoolean(properties, gdProjectStrings.VERTICAL_SYNC)
        this.scaleMode = AllBinary.getString(properties, gdProjectStrings.SCALE_MODE)
        this.adaptGameResolutionAtRuntime = AllBinary.getBoolean(properties, gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        this.sizeOnStartupMode = AllBinary.getString(properties, gdProjectStrings.SIZE_ON_STARTUP_MODE)
        this.projectUuid = AllBinary.getString(properties, gdProjectStrings.PROJECT_UUID)
        local resourceJSONObject = AllBinary.getJSONObject(gameAsConfiguration, gdProjectStrings.RESOURCES)
        this.resourcesManager = AllBinary.newGDResourcesManager(resourceJSONObject)
        local objectFactory = AllBinary.getInstance(GDObjectFactory)
        local objectJSONArray = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.OBJECTS)
        local size::Int32 = AllBinary.length(objectJSONArray)
        local objectJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            objectJSONObject = AllBinary.getJSONObject(objectJSONArray, index)
            AllBinary.add(this.objectList, AllBinary.create(objectFactory, objectJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, jstr(this.OBJECTS_pGDProject) * jstr(AllBinary.size(this.objectList)), this, this.LOAD_pGDProject)
        local variableJSONArray = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.VARIABLES)
        size = AllBinary.length(variableJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.variableList, AllBinary.newGDVariable(AllBinary.getJSONObject(variableJSONArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, jstr(this.VARIABLES_pGDProject) * jstr(AllBinary.size(this.variableList)), this, this.LOAD_pGDProject)
        local layoutsJSONArray = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.LAYOUTS)
        size = AllBinary.length(layoutsJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            objectJSONObject = AllBinary.getJSONObject(layoutsJSONArray, index)
            AllBinary.add(this.layoutList, AllBinary.newGDLayout(objectJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, jstr(this.LAYOUTS_pGDProject) * jstr(AllBinary.size(this.layoutList)), this, this.LOAD_pGDProject)
        local externalLayoutsJSONArray = AllBinary.getJSONArray(gameAsConfiguration, gdProjectStrings.EXTERNAL_LAYOUTS)
        size = AllBinary.length(externalLayoutsJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            objectJSONObject = AllBinary.getJSONObject(externalLayoutsJSONArray, index)
            AllBinary.add(this.externalLayoutList, AllBinary.newGDExternalLayout(objectJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, jstr(this.EXTERNAL_LAYOUT_pGDProject) * jstr(AllBinary.size(this.externalLayoutList)), this, this.LOAD_pGDProject)
        nothing
end

