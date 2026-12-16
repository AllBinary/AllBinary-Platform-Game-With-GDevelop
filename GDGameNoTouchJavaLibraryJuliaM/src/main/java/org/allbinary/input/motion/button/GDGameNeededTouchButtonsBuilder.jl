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
mutable struct GDGameNeededTouchButtonsBuilder <: JObject
    logUtil::Any
    GDGameNeededTouchButtonsBuilder() = new(nothing)
end

const GDGameNeededTouchButtonsBuilder_instanceValue = Ref{Any}(nothing)
const GDGameNeededTouchButtonsBuilder_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGameNeededTouchButtonsBuilder})
    if !GDGameNeededTouchButtonsBuilder_instanceSet[]
        GDGameNeededTouchButtonsBuilder_instanceSet[] = true
        GDGameNeededTouchButtonsBuilder_instanceValue[] = AllBinary.newGDGameNeededTouchButtonsBuilder()
    end
    GDGameNeededTouchButtonsBuilder_instanceValue[]
end
function staticSet_instance(::Type{GDGameNeededTouchButtonsBuilder}, value)
    GDGameNeededTouchButtonsBuilder_instanceSet[] = true
    GDGameNeededTouchButtonsBuilder_instanceValue[] = value
end

function initFieldsGDGameNeededTouchButtonsBuilder(this::GDGameNeededTouchButtonsBuilder)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGDGameNeededTouchButtonsBuilder(this::GDGameNeededTouchButtonsBuilder)
    jInitBase(:BaseTouchInput, this)
    initFieldsGDGameNeededTouchButtonsBuilder(this)
end

function newGDGameNeededTouchButtonsBuilder()
    this = GDGameNeededTouchButtonsBuilder()
    initGDGameNeededTouchButtonsBuilder(this)
    this
end


function getInstance(::Type{GDGameNeededTouchButtonsBuilder}, sensorGameUpdateProcessor::jOverloadType(:SensorGameUpdateProcessor))
        return staticGet_instance(GDGameNeededTouchButtonsBuilder)
end


function build(this::GDGameNeededTouchButtonsBuilder)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "build")
        nothing
end

