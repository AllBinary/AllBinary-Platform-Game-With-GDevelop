#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite
# java-import org.allbinary.gdevelop.json.GDObject
# java-import org.allbinary.gdevelop.json.GDProjectStrings
# java-import org.json.JSONObject

# extends GDObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDParticleSystemParticleEmitterObject <: JObject
    GDParticleSystemParticleEmitterObject() = new()
end


function initFieldsGDParticleSystemParticleEmitterObject(this::GDParticleSystemParticleEmitterObject)
    nothing
end


function initGDParticleSystemParticleEmitterObject(this::GDParticleSystemParticleEmitterObject, type_, jsonObject::jOverloadType(:JSONObject))
        jInitBase(:GDObject, this, type_, jsonObject)
        local projectStrings = AllBinary.getInstance(GDProjectStrings)
        nothing
end

function newGDParticleSystemParticleEmitterObject(type_, jsonObject::jOverloadType(:JSONObject))
    initializeJavaClass(GDParticleSystemParticleEmitterObject)
    this = GDParticleSystemParticleEmitterObject()
    initGDParticleSystemParticleEmitterObject(this, type_, jsonObject)
    this
end

