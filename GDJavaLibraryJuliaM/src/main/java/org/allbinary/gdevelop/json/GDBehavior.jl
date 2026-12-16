#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.json.JSONObject

mutable struct GDBehavior <: JObject
    name::Any
    type_::Any
    jsonObject::Any
    GDBehavior() = new(nothing, nothing, nothing)
end


function initFieldsGDBehavior(this::GDBehavior)
    
    
    
    nothing
end


function initGDBehavior(this::GDBehavior, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDBehavior(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.type_ = AllBinary.getString(jsonObject, gdProjectStrings.TYPE)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.jsonObject = jsonObject
        nothing
end

function newGDBehavior(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDBehavior)
    this = GDBehavior()
    initGDBehavior(this, jsonObject)
    this
end

