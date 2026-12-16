#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDObject
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.json.JSONArray
# java-import org.json.JSONObject

# extends GDObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSpriteObject <: JObject
    animationList_pGDSpriteObject::Any
    GDSpriteObject() = new(nothing)
end


function initFieldsGDSpriteObject(this::GDSpriteObject)
    this.animationList_pGDSpriteObject = AllBinary.newBasicArrayListD()
    nothing
end


function initGDSpriteObject(this::GDSpriteObject, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDObject, this, type_, jsonObject)
        initFieldsGDSpriteObject(this)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        local jsonArray = AllBinary.getJSONArray(jsonObject, projectStrings.ANIMATIONS)
        local size::Int32 = AllBinary.length(jsonArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.add(this.animationList_pGDSpriteObject, AllBinary.newGDAnimation(AllBinary.getJSONObject(jsonArray, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newGDSpriteObject(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDSpriteObject)
    this = GDSpriteObject()
    initGDSpriteObject(this, type_, jsonObject)
    this
end

