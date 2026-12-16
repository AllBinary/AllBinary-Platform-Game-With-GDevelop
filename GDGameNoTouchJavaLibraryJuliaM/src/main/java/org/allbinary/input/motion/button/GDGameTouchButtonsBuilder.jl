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
# java-import org.allbinary.input.motion.button.BaseTouchInput
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.input.gyro.SensorGameUpdateProcessor

# extends BaseTouchInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameTouchButtonsBuilder <: JObject
    logUtil::Any
    GDGameTouchButtonsBuilder() = new(nothing)
end

const GDGameTouchButtonsBuilder_instanceValue = Ref{Any}(nothing)
const GDGameTouchButtonsBuilder_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGameTouchButtonsBuilder})
    if !GDGameTouchButtonsBuilder_instanceSet[]
        GDGameTouchButtonsBuilder_instanceSet[] = true
        GDGameTouchButtonsBuilder_instanceValue[] = AllBinary.newGDGameTouchButtonsBuilder()
    end
    GDGameTouchButtonsBuilder_instanceValue[]
end
function staticSet_instance(::Type{GDGameTouchButtonsBuilder}, value)
    GDGameTouchButtonsBuilder_instanceSet[] = true
    GDGameTouchButtonsBuilder_instanceValue[] = value
end

function initFieldsGDGameTouchButtonsBuilder(this::GDGameTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGDGameTouchButtonsBuilder(this::GDGameTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsGDGameTouchButtonsBuilder(this)
end

function newGDGameTouchButtonsBuilder()
    this = GDGameTouchButtonsBuilder()
    initGDGameTouchButtonsBuilder(this)
    this
end


function getInstance(::Type{GDGameTouchButtonsBuilder}, sensorGameUpdateProcessor::jOverloadType(:SensorGameUpdateProcessor))
        return staticGet_instance(GDGameTouchButtonsBuilder)
end


function build(this::GDGameTouchButtonsBuilder)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "build")
        nothing
end

