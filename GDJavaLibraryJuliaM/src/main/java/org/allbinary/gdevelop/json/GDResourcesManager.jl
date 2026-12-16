#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.gdevelop.json.resource.GDResourceFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDResourcesManager <: JObject
    logUtil::Any
    RESOURCES_pGDResourcesManager::Any
    resourceList::Any
    GDResourcesManager() = new(nothing, nothing, nothing)
end

const GDResourcesManager_NULL_GDRESOURCEMANAGERValue = Ref{Any}(nothing)
const GDResourcesManager_NULL_GDRESOURCEMANAGERSet = Ref(false)
function staticGet_NULL_GDRESOURCEMANAGER(::Type{GDResourcesManager})
    if !GDResourcesManager_NULL_GDRESOURCEMANAGERSet[]
        GDResourcesManager_NULL_GDRESOURCEMANAGERSet[] = true
        GDResourcesManager_NULL_GDRESOURCEMANAGERValue[] = AllBinary.newGDResourcesManager(staticGet_NULL_JSONOBJECT(JSONObject))
    end
    GDResourcesManager_NULL_GDRESOURCEMANAGERValue[]
end
function staticSet_NULL_GDRESOURCEMANAGER(::Type{GDResourcesManager}, value)
    GDResourcesManager_NULL_GDRESOURCEMANAGERSet[] = true
    GDResourcesManager_NULL_GDRESOURCEMANAGERValue[] = value
end

function initFieldsGDResourcesManager(this::GDResourcesManager)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.RESOURCES_pGDResourcesManager = "GDResources: "
    this.resourceList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDResourcesManager(this::GDResourcesManager, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDResourcesManager(this)
        if jsonObject === staticGet_NULL_JSONOBJECT(JSONObject)
            nothing
        else
            local commonStrings = AllBinary.getInstance(CommonStrings)
            local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
            local resourceFactory = AllBinary.getInstance(GDResourceFactory)
            local conditionJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.RESOURCES)
            local size::Int32 = AllBinary.length(conditionJSONArray)
            local nextJSONObject = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                nextJSONObject = AllBinary.getJSONObject(conditionJSONArray, index)
                AllBinary.add(this.resourceList, AllBinary.create(resourceFactory, nextJSONObject))
                finally
                    index += Int32(1)
                end
                end
            end
            AllBinary.putF(this.logUtil, jstr(this.RESOURCES_pGDResourcesManager) * jstr(AllBinary.size(this.resourceList)), this, commonStrings.CONSTRUCTOR)
        end
        nothing
end

function newGDResourcesManager(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDResourcesManager)
    this = GDResourcesManager()
    initGDResourcesManager(this, jsonObject)
    this
end

