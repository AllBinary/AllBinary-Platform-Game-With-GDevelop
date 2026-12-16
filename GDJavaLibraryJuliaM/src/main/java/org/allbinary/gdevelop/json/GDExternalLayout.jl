#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

mutable struct GDExternalLayout <: JObject
    name::Any
    initialInstanceList::Any
    associatedLayout::Any
    GDExternalLayout() = new(nothing, nothing, nothing)
end


function initFieldsGDExternalLayout(this::GDExternalLayout)
    
    this.initialInstanceList = AllBinary.newBasicArrayListD()
    
    nothing
end


function initGDExternalLayout(this::GDExternalLayout, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDExternalLayout(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        local initialInstancesJSONArray = AllBinary.getJSONArray(jsonObject, gdProjectStrings.INSTANCES)
        local size::Int32 = AllBinary.length(initialInstancesJSONArray)
        local nextJSONObject = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextJSONObject = AllBinary.getJSONObject(initialInstancesJSONArray, index)
            AllBinary.add(this.initialInstanceList, AllBinary.newGDInitialInstance(nextJSONObject))
            finally
                index += Int32(1)
            end
            end
        end
        this.associatedLayout = AllBinary.getString(jsonObject, gdProjectStrings.ASSOCIATED_LAYOUT)
        nothing
end

function newGDExternalLayout(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDExternalLayout)
    this = GDExternalLayout()
    initGDExternalLayout(this, jsonObject)
    this
end

