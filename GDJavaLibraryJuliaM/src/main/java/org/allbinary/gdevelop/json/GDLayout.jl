#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.gdevelop.json.event.GDEvent
# java-import org.allbinary.gdevelop.json.event.builtin.GDEventFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDLayout <: JObject
    logUtil::Any
    name::Any
    basicColor::Any
    title::Any
    standardSortMethod::Bool
    stopSoundsOnStartup::Bool
    disableInputWhenNotFocused::Bool
    objectList::Any
    initialInstanceList::Any
    layerList::Any
    variableList_pGDLayout::Any
    behaviorContentList::Any
    eventList::Any
    GDLayout() = new(nothing, nothing, nothing, nothing, false, false, false, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDLayout(this::GDLayout)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    this.objectList = AllBinary.newBasicArrayListD()
    this.initialInstanceList = AllBinary.newBasicArrayListD()
    this.layerList = AllBinary.newBasicArrayListD()
    this.variableList_pGDLayout = AllBinary.newBasicArrayListD()
    this.behaviorContentList = AllBinary.newBasicArrayListD()
    this.eventList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDLayout(this::GDLayout, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDLayout(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.basicColor = AllBinary.createInstanceARGB(AllBinary.getInstance(BasicColorFactory), AllBinary.getInstance(BasicColorUtil).ALPHA, AllBinary.getInt(jsonObject, gdProjectStrings.R), AllBinary.getInt(jsonObject, gdProjectStrings.G_V), AllBinary.getInt(jsonObject, gdProjectStrings.B), this.name)
        if AllBinary.has(jsonObject, gdProjectStrings.TITLE)
            this.title = AllBinary.getString(jsonObject, gdProjectStrings.TITLE)
        else
            this.title = AllBinary.getInstance(StringUtil).EMPTY_STRING
        end
        this.standardSortMethod = AllBinary.getBoolean(jsonObject, gdProjectStrings.STANDARD_SORT_METHOD)
        this.stopSoundsOnStartup = AllBinary.getBoolean(jsonObject, gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        this.disableInputWhenNotFocused = AllBinary.getBoolean(jsonObject, gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        local objectFactory = AllBinary.getInstance(GDObjectFactory)
        local objectJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.OBJECTS)
        local size::Int32 = AllBinary.length(objectJSONArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(objectJSONArray, index)
            AllBinary.add(this.objectList, AllBinary.create(objectFactory, nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        local initialInstancesJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.INSTANCES)
        size = AllBinary.length(initialInstancesJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(initialInstancesJSONArray, index)
            AllBinary.add(this.initialInstanceList, AllBinary.newGDInitialInstance(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        local variableJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.VARIABLES)
        size = AllBinary.length(variableJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.variableList_pGDLayout, AllBinary.newGDVariable(AllBinary.getJSONObject(variableJSONArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        local layersJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.LAYERS)
        size = AllBinary.length(layersJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(layersJSONArray, index)
            AllBinary.add(this.layerList, AllBinary.newGDLayer(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        local behaviorsJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = AllBinary.length(behaviorsJSONArray)
        let
            index = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(behaviorsJSONArray, index)
            AllBinary.add(this.behaviorContentList, AllBinary.newGDBehavior(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        local eventFactory = AllBinary.getInstance(GDEventFactory)
        local eventJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.EVENTS)
        size = AllBinary.length(eventJSONArray)
        local event = nothing
        let
            index = (0 % Int32)
            while index < size
            try
            event = AllBinary.create(eventFactory, AllBinary.getJSONObject(eventJSONArray, index))
            if event !== staticGet_NULL_GDEVENT(GDEvent)
                AllBinary.add(this.eventList, event)
            else
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, jNewException("Exception", ""))
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDLayout(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDLayout)
    this = GDLayout()
    initGDLayout(this, jsonObject)
    this
end

