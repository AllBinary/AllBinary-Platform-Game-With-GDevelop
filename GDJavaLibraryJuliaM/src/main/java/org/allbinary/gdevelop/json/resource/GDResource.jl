#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.logic.string.StringUtil
# java-import org.json.JSONObject

mutable struct GDResource <: JObject
    kind::Any
    name::Any
    metadata::Any
    originName::Any
    originIdentifier::Any
    userAdded::Bool
    fileAsString::Any
    GDResource() = new(nothing, nothing, nothing, nothing, nothing, false, nothing)
end


function initFieldsGDResource(this::GDResource)
    
    
    
    
    
    
    
    nothing
end


function initGDResource(this::GDResource, kind, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDResource(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.kind = kind
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.metadata = AllBinary.getString(jsonObject, gdProjectStrings.METADATA)
        this.userAdded = AllBinary.getBoolean(jsonObject, gdProjectStrings.USER_ADDED)
        if AllBinary.has(jsonObject, gdProjectStrings.ORIGIN)
            local originJSONObject = AllBinary.getJSONObject(jsonObject, gdProjectStrings.ORIGIN)
            this.originName = AllBinary.getString(originJSONObject, gdProjectStrings.NAME)
            this.originIdentifier = AllBinary.getString(originJSONObject, gdProjectStrings.IDENTIFIER)
        else
            this.originName = AllBinary.getInstance(StringUtil).NULL_STRING
            this.originIdentifier = AllBinary.getInstance(StringUtil).NULL_STRING
        end
        this.fileAsString = AllBinary.getString(jsonObject, gdProjectStrings.FILE)
        nothing
end

function newGDResource(kind, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDResource)
    this = GDResource()
    initGDResource(this, kind, jsonObject)
    this
end

