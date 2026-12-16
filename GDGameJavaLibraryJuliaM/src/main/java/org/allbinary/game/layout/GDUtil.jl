#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import org.allbinary.canvas.GameGlobalsFactory
# java-import org.allbinary.game.configuration.persistance.GDStructure
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.TimeDelayHelper

mutable struct GDUtil <: JObject
    commonSeps_pGDUtil::Any
    smallIntegerSingletonFactory_pGDUtil::Any
    randomFactory_pGDUtil::Any
    gameGlobalsFactory_pGDUtil::Any
    gameTickDisplayInfoSingleton_pGDUtil::Any
    globalsGameTickTimeDelayHelper::Any
    fStringMaker_pGDUtil::Any
    GDUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDUtil_instanceValue = Ref{Any}(nothing)
const GDUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GDUtil})
    if !GDUtil_instanceSet[]
        GDUtil_instanceSet[] = true
        GDUtil_instanceValue[] = AllBinary.newGDUtil()
    end
    GDUtil_instanceValue[]
end
function staticSet_instance(::Type{GDUtil}, value)
    GDUtil_instanceSet[] = true
    GDUtil_instanceValue[] = value
end

function initFieldsGDUtil(this::GDUtil)
    this.commonSeps_pGDUtil = AllBinary.getInstance(CommonSeps)
    this.smallIntegerSingletonFactory_pGDUtil = AllBinary.getInstance(SmallIntegerSingletonFactory)
    this.randomFactory_pGDUtil = AllBinary.getInstance(MyRandomFactory)
    this.gameGlobalsFactory_pGDUtil = AllBinary.getInstance(GameGlobalsFactory)
    this.gameTickDisplayInfoSingleton_pGDUtil = AllBinary.getInstance(GameTickDisplayInfoSingleton)
    this.globalsGameTickTimeDelayHelper = AllBinary.newGameTickTimeDelayHelper(jCurrentTimeMillis())
    this.fStringMaker_pGDUtil = AllBinary.newStringMaker()
    nothing
end

function initGDUtil(this::GDUtil)
    initFieldsGDUtil(this)
end

function newGDUtil()
    this = GDUtil()
    initGDUtil(this)
    this
end


function getInstance(::Type{GDUtil})
        return staticGet_instance(GDUtil)
end


function TimeDelta(this::GDUtil)
        return this.globalsGameTickTimeDelayHelper.timeDelta * .001
end


function SceneWindowWidth(this::GDUtil)
        return AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pGDUtil)
end


function SceneWindowHeight(this::GDUtil)
        return AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pGDUtil)
end


function Random(this::GDUtil, range::Signed)
        return AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, range + (1 % Int32))
end


function Random(this::GDUtil, range::AbstractFloat)
        return jDivide((Float32(AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, (jToInt32((range * 1000.0)) % Int32)))), 1000.0f0)
end


function RandomFloatInRange(this::GDUtil, min::AbstractFloat, max::AbstractFloat)
        local next::Float64 = (max - min)
        local nextF::Float32 = Float32(next) * 1000.0f0
        local nextI::Int32 = Base.round(nextF)
        local random::Int32 = AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, nextI)
        local randomF::Float32 = Float32(random)
        local result::Float32 = jAdd(Float32(min), (jDivide(randomF, 1000.0f0)))
        return result
end


function RandomFloatInRange(this::GDUtil, min::Float32, max::Float32)
        local nextF::Float32 = (max - min) * 1000.0f0
        local nextI::Int32 = Base.round(nextF)
        local random::Int32 = AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, nextI)
        local randomF::Float32 = Float32(random)
        local result::Float32 = jAdd(min, (jDivide(randomF, 1000.0f0)))
        return result
end


function Variable(this::GDUtil, value::Signed)
        return value
end


function Variable(this::GDUtil, value::Float32)
        return value
end


function Variable(this::GDUtil, value::AbstractFloat)
        return value
end


function Variable(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function VariableString(this::GDUtil, string::Union{Nothing,AbstractString})
        return string
end


function VariableString(this::GDUtil, anyType)
        return AllBinary.toString(anyType)
end


function VariableString(this::GDUtil, value::Signed)
        return value
end


function VariableChildCount(this::GDUtil, array::Union{Nothing,AbstractVector})
        return jArrayLength(array)
end


function VariableChildCount(this::GDUtil, array::Union{Nothing,AbstractVector{Int32}})
        return jArrayLength(array)
end


function GlobalVariable(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function GlobalVariable(this::GDUtil, value::Float32)
        return value
end


function GlobalVariable(this::GDUtil, value::Signed)
        return value
end


function GlobalVariable(this::GDUtil, value::Int32)
        return value
end


function GlobalVariableString(this::GDUtil, value)
        return value
end


function GlobalVariableChildCount(this::GDUtil, array::Union{Nothing,AbstractVector})
        return jArrayLength(array)
end


function GlobalVariableChildCount(this::GDUtil, array::Union{Nothing,AbstractVector{Int32}})
        return jArrayLength(array)
end


function GlobalVariableChildCount(this::GDUtil, array::Union{Nothing,AbstractVector{Int64}})
        return jArrayLength(array)
end


function GlobalVarToJSON(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function GlobalVarToJSON(this::GDUtil, value::Int32)
        return jstr(value)
end


function GlobalVarToJSON(this::GDUtil, value::Signed)
        return jstr(value)
end


function ToJSONType(this::GDUtil, value::jOverloadType(:GDStructure))
        return AllBinary.getJSONType(value)
end


function ToJSON(this::GDUtil, value::jOverloadType(:GDStructure))
        return AllBinary.toJSONAsString(value)
end


function ToJSON(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function ToJSON(this::GDUtil, value::Int32)
        return jstr(value)
end


function ToJSON(this::GDUtil, value::Signed)
        return jstr(value)
end


function SceneInstancesCount(this::GDUtil, size)
        return size
end


function MouseX(this::GDUtil)
        return AllBinary.getX(this.gameGlobalsFactory_pGDUtil.point)
end


function MouseY(this::GDUtil)
        return AllBinary.getY(this.gameGlobalsFactory_pGDUtil.point)
end


function MouseX(this::GDUtil, string, value)
        return AllBinary.getX(this.gameGlobalsFactory_pGDUtil.point)
end


function MouseY(this::GDUtil, string, value)
        return AllBinary.getY(this.gameGlobalsFactory_pGDUtil.point)
end


function CameraX(this::GDUtil, string, value)
        return (0 % Int32)
end


function CameraY(this::GDUtil, string, value)
        return (0 % Int32)
end


function CameraWidth(this::GDUtil, string, value)
        return AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pGDUtil)
end


function TimerElapsedTime(this::GDUtil, timeDelayHelper::jOverloadType(:TimeDelayHelper))
        return jDivide(AllBinary.getElapsed(timeDelayHelper, this.globalsGameTickTimeDelayHelper.lastStartTime), (1000 % Int32))
end


function floor(this::GDUtil, value::Int32)
        return value
end


function floor(this::GDUtil, value::Signed)
        return Float32(value)
end


function floor(this::GDUtil, value::Float32)
        return Float32(Base.floor(Float64(value)))
end


function mod(this::GDUtil, value, mod)
        return value % mod
end


function round(this::GDUtil, value::Int32)
        return value
end


function round(this::GDUtil, value::Signed)
        return value
end


function round(this::GDUtil, value::Float32)
        return Float32(Base.round(value))
end


function abs(this::GDUtil, value::Signed)
        return Base.abs(value)
end


function abs(this::GDUtil, value::Float32)
        return Base.abs(value)
end


function log2(this::GDUtil, value)
        return Base.log(Float64(value))
end


function sin(this::GDUtil, angle)
        return Base.sin(angle)
end


function cos(this::GDUtil, angle)
        return Base.cos(angle)
end


function min(this::GDUtil, min, max)
        return Base.min(min, max)
end


function max(this::GDUtil, min, max)
        return Base.max(min, max)
end


function ceil(this::GDUtil, value)
        return (jToInt32(Base.ceil(value)) % Int32)
end


function ToRad(this::GDUtil, angdeg)
        return angdeg
end


function TimeFromStart(this::GDUtil)
        return jDivide(AllBinary.getTimeFromStart(this.globalsGameTickTimeDelayHelper), (100 % Int32))
end


function NewLine(this::GDUtil)
        return this.commonSeps_pGDUtil.NEW_LINE
end


function LastTouchId(this::GDUtil)
        return (0 % Int32)
end


function LastEndedTouchId(this::GDUtil)
        return (0 % Int32)
end


function TouchX(this::GDUtil, touchId, name, unknown)
        return (0 % Int32)
end


function TouchY(this::GDUtil, touchId, name, unknown)
        return (0 % Int32)
end


function ToNumber(this::GDUtil, string)
        return Base.parse(Float32, string)
end


function StrLength(this::GDUtil, string)
        return jLength(string)
end


function StrFind(this::GDUtil, string, key)
        return jIndexOf(string, key)
end


function StrReplaceAll(this::GDUtil, string, find, replace)
        return jReplace(string, find, replace)
end


function SubStr(this::GDUtil, string, startIndex, endIndex)
        return jSubstring(string, startIndex, endIndex)
end


function ToString(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function ToString(this::GDUtil, value::Int32)
        if AllBinary.abs(this, value) > (499 % Int32)
            return jstr(value)
        else
            return AllBinary.getString(this.smallIntegerSingletonFactory_pGDUtil, value)
        end
end


function ToString(this::GDUtil, value::Signed)
        return jstr(value)
end


function LargeNumberToString(this::GDUtil, value::Signed)
        return jstr(value)
end


function LargeNumberToString(this::GDUtil, value::Float32)
        return jstr(jToInt64(value))
end


function ToString(this::GDUtil, value::Float32)
        AllBinary.delete(this.fStringMaker_pGDUtil, (0 % Int32), AllBinary.length(this.fStringMaker_pGDUtil))
        return AllBinary.toString(AllBinary.appendfloat(this.fStringMaker_pGDUtil, value))
end


function ToNotString(this::GDUtil, value)
        return value
end

