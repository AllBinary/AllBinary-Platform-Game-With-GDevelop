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
# package org.allbinary.input.motion.button
# java-import org.allbinary.input.gyro.SensorGameUpdateProcessor

#
mutable struct GDGameTouchButtonsBuilder <: JObject
    GDGameTouchButtonsBuilder() = new()
end


function initFieldsGDGameTouchButtonsBuilder(this::GDGameTouchButtonsBuilder)
    nothing
end

function initGDGameTouchButtonsBuilder(this::GDGameTouchButtonsBuilder)
    initFieldsGDGameTouchButtonsBuilder(this)
end

function newGDGameTouchButtonsBuilder()
    this = GDGameTouchButtonsBuilder()
    initGDGameTouchButtonsBuilder(this)
    this
end


function getInstance(::Type{GDGameTouchButtonsBuilder}, sensorGameUpdateProcessor::jOverloadType(:SensorGameUpdateProcessor))
        if AllBinary.isAnySensor(sensorGameUpdateProcessor)
            return AllBinary.newGDGameWithSensorTouchButtonsBuilder()
        elseif AllBinary.isMultiTouch(AllBinary.getInstance(TouchScreenFactory))
            return AllBinary.newGDGameMultiTouchButtonsBuilder()
        else
            return AllBinary.newGDGameMultiTouchButtonsBuilder()
        end
end

