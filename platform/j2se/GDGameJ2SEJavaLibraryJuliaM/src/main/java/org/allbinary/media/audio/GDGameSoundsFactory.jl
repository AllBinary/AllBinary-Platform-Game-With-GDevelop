#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.media.audio
# java-import org.allbinary.media.audio.SoundsFactoryInterface

mutable struct GDGameSoundsFactory <: JObject
    GDGameSoundsFactory() = new()
end

const GDGameSoundsFactory_STATICValue = Ref{Any}(nothing)
const GDGameSoundsFactory_STATICSet = Ref(false)
function staticGet_STATIC(::Type{GDGameSoundsFactory})
    if !GDGameSoundsFactory_STATICSet[]
        GDGameSoundsFactory_STATICSet[] = true
        GDGameSoundsFactory_STATICValue[] = AllBinary.newGDGameSounds()
    end
    GDGameSoundsFactory_STATICValue[]
end
function staticSet_STATIC(::Type{GDGameSoundsFactory}, value)
    GDGameSoundsFactory_STATICSet[] = true
    GDGameSoundsFactory_STATICValue[] = value
end

function initFieldsGDGameSoundsFactory(this::GDGameSoundsFactory)
    nothing
end

function initGDGameSoundsFactory(this::GDGameSoundsFactory)
    initFieldsGDGameSoundsFactory(this)
end

function newGDGameSoundsFactory()
    this = GDGameSoundsFactory()
    initGDGameSoundsFactory(this)
    this
end


function getInstance(::Type{GDGameSoundsFactory})
        return staticGet_STATIC(GDGameSoundsFactory)
end

