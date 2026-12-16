#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDResourceFolder <: JObject
    logUtil::Any
    name::Any
    resourceList::Any
    GDResourceFolder() = new(nothing, nothing, nothing)
end

const GDResourceFolder_RESOURCESValue = Ref{Any}(nothing)
const GDResourceFolder_RESOURCESSet = Ref(false)
function staticGet_RESOURCES(::Type{GDResourceFolder})
    if !GDResourceFolder_RESOURCESSet[]
        GDResourceFolder_RESOURCESSet[] = true
        GDResourceFolder_RESOURCESValue[] = "Resources: "
    end
    GDResourceFolder_RESOURCESValue[]
end
function staticSet_RESOURCES(::Type{GDResourceFolder}, value)
    GDResourceFolder_RESOURCESSet[] = true
    GDResourceFolder_RESOURCESValue[] = value
end

function initFieldsGDResourceFolder(this::GDResourceFolder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    this.resourceList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDResourceFolder(this::GDResourceFolder, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDResourceFolder(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        local jsonArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.RESOURCES)
        local size::Int32 = AllBinary.length(jsonArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(jsonArray, index)
            AllBinary.add(this.resourceList, AllBinary.getString(nextJSONObject, gdProjectStrings.NAME))
            finally
                index += Int32(1)
            end
            end
        end
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, jAdd(staticGet_RESOURCES(GDResourceFolder), AllBinary.size(this.resourceList)), this, commonStrings.CONSTRUCTOR)
        nothing
end

function newGDResourceFolder(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDResourceFolder)
    this = GDResourceFolder()
    initGDResourceFolder(this, jsonObject)
    this
end

