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

mutable struct GDGameNeededTouchButtonsBuilder <: JObject
    GDGameNeededTouchButtonsBuilder() = new()
end


function initFieldsGDGameNeededTouchButtonsBuilder(this::GDGameNeededTouchButtonsBuilder)
    nothing
end

function initGDGameNeededTouchButtonsBuilder(this::GDGameNeededTouchButtonsBuilder)
    initFieldsGDGameNeededTouchButtonsBuilder(this)
end

function newGDGameNeededTouchButtonsBuilder()
    this = GDGameNeededTouchButtonsBuilder()
    initGDGameNeededTouchButtonsBuilder(this)
    this
end


function getInstance(::Type{GDGameNeededTouchButtonsBuilder}, sensorGameUpdateProcessor::jOverloadType(:SensorGameUpdateProcessor))
        if AllBinary.isAnySensor(sensorGameUpdateProcessor)
            return AllBinary.newGDGameNeededWithSensorTouchButtonsBuilder()
        elseif AllBinary.isMultiTouch(AllBinary.getInstance(TouchScreenFactory))
            return AllBinary.newGDGameNeededMultiTouchButtonsBuilder()
        else
            return AllBinary.newGDGameNeededMultiTouchButtonsBuilder()
        end
end

