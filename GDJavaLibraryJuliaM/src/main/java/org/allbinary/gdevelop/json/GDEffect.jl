#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.util.ABHashMap
# java-import org.json.JSONObject

mutable struct GDEffect <: JObject
    name::Any
    effectType::Any
    doubleParameterMap::Any
    stringParameterMap::Any
    booleanParameterMap::Any
    GDEffect() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDEffect(this::GDEffect)
    
    
    this.doubleParameterMap = AllBinary.newABHashMap()
    this.stringParameterMap = AllBinary.newABHashMap()
    this.booleanParameterMap = AllBinary.newABHashMap()
    nothing
end


function initGDEffect(this::GDEffect, jsonObject::jOverloadType(:JSONObject))
        initFieldsGDEffect(this)
        local gdProjectStrings = AllBinary.getInstance(GDProjectStrings)
        this.name = AllBinary.getString(jsonObject, gdProjectStrings.NAME)
        this.effectType = AllBinary.getString(jsonObject, gdProjectStrings.EFFECT_TYPE)
        nothing
end

function newGDEffect(jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDEffect)
    this = GDEffect()
    initGDEffect(this, jsonObject)
    this
end

