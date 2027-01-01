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
# java-import java.util.Date
# java-import org.allbinary.game.canvas.GDSceneGlobals
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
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
    adaptResolution_pGDUtil::Bool
    resizeMode_pGDUtil::Any
    resolutionWidth_pGDUtil::Int32
    resolutionHeight_pGDUtil::Int32
    currentSceneName_pGDUtil::Any
    fStringMaker_pGDUtil::Any
    GDUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, Int32(0), Int32(0), nothing, nothing)
end

const GDUtil_instanceValue = Ref{Any}(nothing)
const GDUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GDUtil})
    initializeJavaClass(GDUtil)
    if !GDUtil_instanceSet[]
        GDUtil_instanceSet[] = true
        GDUtil_instanceValue[] = AllBinary.newGDUtil()
    end
    GDUtil_instanceValue[]
end
function staticSet_instance(::Type{GDUtil}, value)
    initializeJavaClass(GDUtil)
    GDUtil_instanceSet[] = true
    GDUtil_instanceValue[] = value
end
const GDUtil_javaInit = JClassInit()
function initializeJavaClass(::Type{GDUtil})
    GDUtil_javaInit.state[] == 2 && return nothing
    jInitialize!(GDUtil_javaInit, GDUtil) do
        GDUtil_instanceValue[] = nothing
        GDUtil_instanceSet[] = true
        GDUtil_instanceValue[] = AllBinary.newGDUtil()
    end
    nothing
end


function initFieldsGDUtil(this::GDUtil)
    this.commonSeps_pGDUtil = AllBinary.getInstance(CommonSeps)
    this.smallIntegerSingletonFactory_pGDUtil = AllBinary.getInstance(SmallIntegerSingletonFactory)
    this.randomFactory_pGDUtil = AllBinary.getInstance(MyRandomFactory)
    this.gameGlobalsFactory_pGDUtil = AllBinary.getInstance(GameGlobalsFactory)
    this.gameTickDisplayInfoSingleton_pGDUtil = AllBinary.getInstance(GameTickDisplayInfoSingleton)
    this.globalsGameTickTimeDelayHelper = AllBinary.newGameTickTimeDelayHelper(jCurrentTimeMillis())
    
    this.resizeMode_pGDUtil = ""
    
    
    this.currentSceneName_pGDUtil = ""
    this.fStringMaker_pGDUtil = AllBinary.newStringMaker()
    nothing
end

function initGDUtil(this::GDUtil)
    initFieldsGDUtil(this)
end

function newGDUtil()
    initializeJavaClass(GDUtil)
    this = GDUtil()
    initGDUtil(this)
    this
end


function getInstance(::Type{GDUtil})
        initializeJavaClass(GDUtil)
        return staticGet_instance(GDUtil)
end


function TimeDelta(this::GDUtil)
        return jAs(Float64, jMul(this.globalsGameTickTimeDelayHelper.timeDelta, .001))
end


function setAdaptResolution(this::GDUtil, enabled, projectWidth, projectHeight)
        projectWidth = jAs(Int32, projectWidth)
        projectHeight = jAs(Int32, projectHeight)
        if enabled && this.resolutionWidth_pGDUtil == (0 % Int32)
            AllBinary.setResolution(this, projectWidth, projectHeight)
        end
        this.adaptResolution_pGDUtil = enabled
        nothing
end


function setResizeMode(this::GDUtil, mode)
        this.resizeMode_pGDUtil = mode
        nothing
end


function mouseInsideCanvas(this::GDUtil)
        local x::Int32 = AllBinary.MouseX(this)
        local y::Int32 = AllBinary.MouseY(this)
        return x >= (0 % Int32) && y >= (0 % Int32) && x < AllBinary.ScreenWidth(this) && y < AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pGDUtil)
end


function setResolution(this::GDUtil, width, height)
        if width > (0 % Int32) && height > (0 % Int32)
            this.resolutionWidth_pGDUtil = width
            this.resolutionHeight_pGDUtil = height
        end
        nothing
end


function resetResolution(this::GDUtil)
        this.adaptResolution_pGDUtil = false
        this.resizeMode_pGDUtil = ""
        this.resolutionWidth_pGDUtil = (0 % Int32)
        this.resolutionHeight_pGDUtil = (0 % Int32)
        nothing
end


function ScreenWidth(this::GDUtil)
        return jAs(Int32, AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pGDUtil))
end


function setCurrentSceneName(this::GDUtil, name)
        this.currentSceneName_pGDUtil = name
        nothing
end


function CurrentSceneName(this::GDUtil)
        return this.currentSceneName_pGDUtil
end


function SceneWindowWidth(this::GDUtil)
        local physical::Int32 = AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pGDUtil)
        local other::Int32 = AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pGDUtil)
        if this.adaptResolution_pGDUtil && this.resolutionHeight_pGDUtil > (0 % Int32) && physical > (0 % Int32) && other > (0 % Int32) && (("adaptWidth" == this.resizeMode_pGDUtil) || (("scaleOuter" == this.resizeMode_pGDUtil) && jNarrow(Int64, physical) * jNarrow(Int64, this.resolutionHeight_pGDUtil) > jNarrow(Int64, other) * jNarrow(Int64, this.resolutionWidth_pGDUtil)))
            return jNarrow(Int32, (jDivide(jNarrow(Int64, this.resolutionHeight_pGDUtil) * jNarrow(Int64, physical), jNarrow(Int64, other))))
        end
        return (this.resolutionWidth_pGDUtil > (0 % Int32) ? this.resolutionWidth_pGDUtil : physical)
end


function getWindowHeightScale(this::GDUtil, designHeight)
        designHeight = jAs(Int32, designHeight)
        local height::Int32 = AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pGDUtil)
        return (height > (0 % Int32) ? jDivide((Float32(height)), Float32(designHeight)) : 1.0f0)
end


function SceneWindowHeight(this::GDUtil)
        local physical::Int32 = AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pGDUtil)
        local other::Int32 = AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pGDUtil)
        if this.adaptResolution_pGDUtil && this.resolutionWidth_pGDUtil > (0 % Int32) && physical > (0 % Int32) && other > (0 % Int32) && (("adaptHeight" == this.resizeMode_pGDUtil) || (("scaleOuter" == this.resizeMode_pGDUtil) && jNarrow(Int64, physical) * jNarrow(Int64, this.resolutionWidth_pGDUtil) > jNarrow(Int64, other) * jNarrow(Int64, this.resolutionHeight_pGDUtil)))
            return jNarrow(Int32, (jDivide(jNarrow(Int64, this.resolutionWidth_pGDUtil) * jNarrow(Int64, physical), jNarrow(Int64, other))))
        end
        return (this.resolutionHeight_pGDUtil > (0 % Int32) ? this.resolutionHeight_pGDUtil : physical)
end


function createTint(this::GDUtil, argb)
        argb = jAs(Int32, argb)
        return AllBinary.createInstanceA(AllBinary.getInstance(BasicColorFactory), argb & (0xff000000 % Int32), argb & (0xffffff % Int32))
end


function RandomInRange(this::GDUtil, a, b)
        a = jAs(Int32, a)
        b = jAs(Int32, b)
        return jAs(Int32, jAdd(Base.min(a, b), AllBinary.Random(this, Base.abs(b - a))))
end


function CameraBorderLeft(this::GDUtil)
        return AllBinary.CameraX(this, "", (0 % Int32)) - jDivide(AllBinary.SceneWindowWidth(this), (2 % Int32))
end


function CameraBorderLeft(this::GDUtil, layer)
        return AllBinary.CameraBorderLeft(this, layer, (0 % Int32))
end


function CameraBorderTop(this::GDUtil, layer)
        return AllBinary.CameraBorderTop(this, layer, (0 % Int32))
end


function CameraBorderBottom(this::GDUtil, layer)
        return AllBinary.CameraBorderBottom(this, layer, (0 % Int32))
end


function CameraZoom(this::GDUtil, layer, camera)
        return jAs(Float64, (AllBinary.hasCurrent(GDSceneGlobals) ? AllBinary.cameraZoom(AllBinary.current(GDSceneGlobals).instructions, layer) : 1.0))
end


function CameraBorderLeft(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraX(this, layer, camera) - jDivide(AllBinary.SceneWindowWidth(this), (2 % Int32))
end


function CameraBorderTop(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraY(this, layer, camera) - jDivide(AllBinary.SceneWindowHeight(this), (2 % Int32))
end


function CameraBorderRight(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraBorderLeft(this, layer, camera) + AllBinary.SceneWindowWidth(this)
end


function CameraBorderBottom(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraBorderTop(this, layer, camera) + AllBinary.SceneWindowHeight(this)
end


function CameraBorderTop(this::GDUtil)
        return AllBinary.CameraY(this, "", (0 % Int32)) - jDivide(AllBinary.SceneWindowHeight(this), (2 % Int32))
end


function CameraBorderRight(this::GDUtil)
        return AllBinary.CameraBorderLeft(this) + AllBinary.SceneWindowWidth(this)
end


function CameraBorderRight(this::GDUtil, layer)
        local width::Int32 = AllBinary.SceneWindowWidth(this)
        return AllBinary.CameraX(this, layer, (0 % Int32)) - jDivide(width, (2 % Int32)) + width
end


function CameraBorderBottom(this::GDUtil)
        return AllBinary.CameraBorderTop(this) + AllBinary.SceneWindowHeight(this)
end


function CursorX(this::GDUtil)
        return AllBinary.MouseX(this) + AllBinary.CameraBorderLeft(this)
end


function CursorY(this::GDUtil)
        return AllBinary.MouseY(this) + AllBinary.CameraBorderTop(this)
end


function CursorX(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.MouseX(this) + AllBinary.CameraBorderLeft(this, layer, camera)
end


function CursorY(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.MouseY(this) + AllBinary.CameraBorderTop(this, layer, camera)
end


function Random(this::GDUtil, range::Union{Signed,UInt16})
        range = jAs(Int32, range)
        return jAs(Int32, AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, range + (1 % Int32)))
end


function DistanceBetweenPositions(this::GDUtil, x, y, otherX, otherY)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        otherX = jAs(Float64, otherX)
        otherY = jAs(Float64, otherY)
        local dx::Float64 = otherX - x
        local dy::Float64 = otherY - y
        return jMath_sqrt(dx * dx + dy * dy)
end


function lerp(this::GDUtil, start, end_, fraction)
        start = jAs(Int32, start)
        end_ = jAs(Int32, end_)
        fraction = jAs(Float64, fraction)
        return jNarrow(Int32, jMath_round(Float64(start) + (Float64(end_) - Float64(start)) * fraction))
end


function RandomWithStep(this::GDUtil, min::AbstractFloat, max::AbstractFloat, step::AbstractFloat)
        min = jAs(Float64, min)
        max = jAs(Float64, max)
        step = jAs(Float64, step)
        if max <= min || step <= 0.0
            return min
        end
        local intervals::Float64 = jDivide((max - min), step)
        local choices::Float64 = jMath_floor(jAdd(intervals, jMath_ulp(intervals))) + 1.0
        return jAs(Float64, Base.min(max, min + jMath_floor(jMath_random() * choices) * step))
end


function RandomWithStep(this::GDUtil, min::Union{Signed,UInt16}, max::Union{Signed,UInt16}, step::Union{Signed,UInt16})
        min = jAs(Int32, min)
        max = jAs(Int32, max)
        step = jAs(Int32, step)
        if max <= min
            return min
        end
        local stride::Int64 = Base.max((1 % Int32), step)
        local choices::Int64 = jDivide((jNarrow(Int64, max) - jNarrow(Int64, min)), stride) + Int64(1)
        if choices <= jNarrow(Int64, staticGet_MAX_VALUE(Integer))
            return jNarrow(Int32, (jAdd(min, jMul(AllBinary.Random(this, jNarrow(Int32, choices) - (1 % Int32)), stride))))
        end
        return jNarrow(Int32, (jNarrow(Int64, min) + jToInt64((jMath_random() * Float64(choices))) * stride))
end


function RandomFloat(this::GDUtil, range)
        range = jAs(Float64, range)
        if range <= 0.0
            return 0.0f0
        end
        return jAs(Float32, AllBinary.Random(this, range))
end


function Random(this::GDUtil, range::AbstractFloat)
        range = jAs(Float64, range)
        return jDivide((Float32(AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, (jToInt32((range * 1000.0)) % Int32)))), 1000.0f0)
end


function RandomFloatInRange(this::GDUtil, min::AbstractFloat, max::AbstractFloat)
        min = jAs(Float64, min)
        max = jAs(Float64, max)
        local next::Float64 = (max - min)
        local nextF::Float32 = Float32(next) * 1000.0f0
        local nextI::Int32 = jMath_round(nextF)
        local random::Int32 = AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, nextI)
        local randomF::Float32 = Float32(random)
        local result::Float32 = Float32(min) + (jDivide(randomF, 1000.0f0))
        return result
end


function RandomFloatInRange(this::GDUtil, min::Float32, max::Float32)
        min = jAs(Float32, min)
        max = jAs(Float32, max)
        local nextF::Float32 = (max - min) * 1000.0f0
        local nextI::Int32 = jMath_round(nextF)
        local random::Int32 = AllBinary.getAbsoluteNextInt(this.randomFactory_pGDUtil, nextI)
        local randomF::Float32 = Float32(random)
        local result::Float32 = min + (jDivide(randomF, 1000.0f0))
        return result
end


function Variable(this::GDUtil, value::Union{Signed,UInt16})
        value = jAs(Int32, value)
        return value
end


function Variable(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        return value
end


function Variable(this::GDUtil, value::AbstractFloat)
        value = jAs(Float64, value)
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


function VariableString(this::GDUtil, value::Union{Signed,UInt16})
        value = jAs(Int32, value)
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
        value = jAs(Float32, value)
        return value
end


function GlobalVariable(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return value
end


function GlobalVariable(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return value
end


function GlobalVariableString(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return jstr(value)
end


function GlobalVariableString(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return jstr(value)
end


function GlobalVariableString(this::GDUtil, value::Union{Nothing,AbstractString})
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


function GlobalVarToJSON(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return jstr(value)
end


function GlobalVarToJSON(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return jstr(value)
end


function ToJSONType(this::GDUtil, value::jOverloadType(:GDStructure))
        return jAs(Int32, AllBinary.getJSONType(value))
end


function ToJSON(this::GDUtil, value::jOverloadType(:GDStructure))
        return AllBinary.toJSONAsString(value)
end


function ToJSON(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function ToJSON(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return jstr(value)
end


function ToJSON(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return jstr(value)
end


function SceneInstancesCount(this::GDUtil, size)
        size = jAs(Int32, size)
        return size
end


function MouseX(this::GDUtil)
        return jAs(Int32, AllBinary.getX(this.gameGlobalsFactory_pGDUtil.point))
end


function MouseY(this::GDUtil)
        return jAs(Int32, AllBinary.getY(this.gameGlobalsFactory_pGDUtil.point))
end


function MouseX(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        local zoom::Float64 = (AllBinary.hasCurrent(GDSceneGlobals) ? AllBinary.cameraZoom(AllBinary.current(GDSceneGlobals).instructions, layer) : 1.0)
        local offset::Int32 = AllBinary.MouseX(this) - jDivide(AllBinary.SceneWindowWidth(this), (2 % Int32))
        return AllBinary.CameraX(this, layer, camera) + jNarrow(Int32, jMath_round(jDivide(Float64(offset), zoom)))
end


function MouseY(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        local zoom::Float64 = (AllBinary.hasCurrent(GDSceneGlobals) ? AllBinary.cameraZoom(AllBinary.current(GDSceneGlobals).instructions, layer) : 1.0)
        local offset::Int32 = AllBinary.MouseY(this) - jDivide(AllBinary.SceneWindowHeight(this), (2 % Int32))
        return AllBinary.CameraY(this, layer, camera) + jNarrow(Int32, jMath_round(jDivide(Float64(offset), zoom)))
end


function CameraCenterX(this::GDUtil)
        return AllBinary.CameraX(this, "", (0 % Int32))
end


function CameraCenterY(this::GDUtil)
        return AllBinary.CameraY(this, "", (0 % Int32))
end


function CameraCenterX(this::GDUtil, layer)
        return AllBinary.CameraX(this, layer, (0 % Int32))
end


function CameraCenterY(this::GDUtil, layer)
        return AllBinary.CameraY(this, layer, (0 % Int32))
end


function CameraCenterX(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraX(this, layer, camera)
end


function CameraCenterY(this::GDUtil, layer, camera)
        camera = jAs(Int32, camera)
        return AllBinary.CameraY(this, layer, camera)
end


function CameraX(this::GDUtil)
        return AllBinary.CameraX(this, "", (0 % Int32))
end


function CameraX(this::GDUtil, layer, camera)
        return jAs(Int32, jAdd(((AllBinary.hasCurrent(GDSceneGlobals) ? AllBinary.cameraLeft(AllBinary.current(GDSceneGlobals).instructions, layer) : (0 % Int32))), jDivide(AllBinary.SceneWindowWidth(this), (2 % Int32))))
end


function CameraY(this::GDUtil, layer, camera)
        return jAs(Int32, jAdd(((AllBinary.hasCurrent(GDSceneGlobals) ? AllBinary.cameraTop(AllBinary.current(GDSceneGlobals).instructions, layer) : (0 % Int32))), jDivide(AllBinary.SceneWindowHeight(this), (2 % Int32))))
end


function CameraWidth(this::GDUtil)
        return AllBinary.CameraWidth(this, "", (0 % Int32))
end


function CameraHeight(this::GDUtil)
        return AllBinary.CameraHeight(this, "", (0 % Int32))
end


function CameraWidth(this::GDUtil, layer, camera)
        return AllBinary.SceneWindowWidth(this)
end


function CameraHeight(this::GDUtil, layer, camera)
        return AllBinary.SceneWindowHeight(this)
end


function TimerElapsedTime(this::GDUtil, timeDelayHelper::jOverloadType(:TimeDelayHelper))
        return jAs(Int64, jDivide(AllBinary.getElapsed(timeDelayHelper, this.globalsGameTickTimeDelayHelper.lastStartTime), (1000 % Int32)))
end


function GetArgumentAsNumber(this::GDUtil, value)
        value = jAs(Int32, value)
        return value
end


function trunc(this::GDUtil, value)
        value = jAs(Float64, value)
        return (jToInt32(value) % Int32)
end


function floor(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return value
end


function floor(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return Float32(value)
end


function floor(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        return Float32(jMath_floor(Float64(value)))
end


function floor(this::GDUtil, value::AbstractFloat)
        value = jAs(Float64, value)
        return (jToInt32(jMath_floor(value)) % Int32)
end


function mod(this::GDUtil, value::AbstractFloat, mod::AbstractFloat)
        value = jAs(Float64, value)
        mod = jAs(Float64, mod)
        return Float32((value % mod))
end


function mod(this::GDUtil, value::Union{Signed,UInt16}, mod::Union{Signed,UInt16})
        value = jAs(Int32, value)
        mod = jAs(Int32, mod)
        return value % mod
end


function XFromAngleAndDistance(this::GDUtil, degrees, distance)
        degrees = jAs(Float64, degrees)
        distance = jAs(Float64, distance)
        return distance * jMath_cos(jMath_toRadians(degrees))
end


function YFromAngleAndDistance(this::GDUtil, degrees, distance)
        degrees = jAs(Float64, degrees)
        distance = jAs(Float64, distance)
        return distance * jMath_sin(jMath_toRadians(degrees))
end


function AngleDifference(this::GDUtil, first, second)
        first = jAs(Float64, first)
        second = jAs(Float64, second)
        return jAs(Float64, jMath_IEEEremainder(first - second, 360.0))
end


function AngleBetweenPositions(this::GDUtil, x1, y1, x2, y2)
        x1 = jAs(Float64, x1)
        y1 = jAs(Float64, y1)
        x2 = jAs(Float64, x2)
        y2 = jAs(Float64, y2)
        return jMath_toDegrees(jMath_atan2(y2 - y1, x2 - x1))
end


function clamp(this::GDUtil, value, minimum, maximum)
        value = jAs(Int32, value)
        minimum = jAs(Int32, minimum)
        maximum = jAs(Int32, maximum)
        return jAs(Int32, Base.min(maximum, Base.max(minimum, value)))
end


function round(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        return value
end


function round(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return value
end


function round(this::GDUtil, value::AbstractFloat)
        value = jAs(Float64, value)
        return jAs(Int64, jMath_round(value))
end


function round(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        return Float32(jMath_round(value))
end


function abs(this::GDUtil, value::Union{Signed,UInt16})
        value = jAs(Int32, value)
        return jAs(Int32, Base.abs(value))
end


function abs(this::GDUtil, value::AbstractFloat)
        value = jAs(Float64, value)
        return jAs(Float64, Base.abs(value))
end


function abs(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        return jAs(Float32, Base.abs(value))
end


function log2(this::GDUtil, value)
        value = jAs(Int32, value)
        return jMath_log(Float64(value))
end


function sqrt(this::GDUtil, value)
        value = jAs(Float64, value)
        return jMath_sqrt(value)
end


function sin(this::GDUtil, angle)
        angle = jAs(Float64, angle)
        return jMath_sin(angle)
end


function cos(this::GDUtil, angle)
        angle = jAs(Float64, angle)
        return jMath_cos(angle)
end


function min(this::GDUtil, first::AbstractFloat, second::AbstractFloat)
        first = jAs(Float64, first)
        second = jAs(Float64, second)
        return jAs(Float64, Base.min(first, second))
end


function max(this::GDUtil, first::AbstractFloat, second::AbstractFloat)
        first = jAs(Float64, first)
        second = jAs(Float64, second)
        return jAs(Float64, Base.max(first, second))
end


function min(this::GDUtil, min::Union{Signed,UInt16}, max::Union{Signed,UInt16})
        min = jAs(Int32, min)
        max = jAs(Int32, max)
        return jAs(Int32, Base.min(min, max))
end


function max(this::GDUtil, min::Union{Signed,UInt16}, max::Union{Signed,UInt16})
        min = jAs(Int32, min)
        max = jAs(Int32, max)
        return jAs(Int32, Base.max(min, max))
end


function ceil(this::GDUtil, value)
        value = jAs(Float64, value)
        return (jToInt32(jMath_ceil(value)) % Int32)
end


function ToRad(this::GDUtil, angdeg)
        angdeg = jAs(Float64, angdeg)
        return angdeg
end


function Time(this::GDUtil, field)
        local now = AllBinary.newDate()
        let selector = field
            if selector == "timestamp"
                return jAs(Int64, AllBinary.getTime(now))
            elseif selector == "hour"
                return jAs(Int64, AllBinary.getHours(now))
            elseif selector == "min"
                return jAs(Int64, AllBinary.getMinutes(now))
            elseif selector == "sec"
                return jAs(Int64, AllBinary.getSeconds(now))
            elseif selector == "mday"
                return jAs(Int64, AllBinary.getDate(now))
            elseif selector == "mon"
                return jAs(Int64, AllBinary.getMonth(now))
            elseif selector == "year"
                return jAs(Int64, AllBinary.getYear(now))
            elseif selector == "wday"
                return jAs(Int64, AllBinary.getDay(now))
            elseif selector == "yday"
                return jAs(Int64, jDivide((jSub(AllBinary.getTime(now), AllBinary.getTime(AllBinary.newDate(AllBinary.getYear(now), (0 % Int32), (0 % Int32))))), (86400000 % Int64)))
            else
                return Int64(0)
            end
        end
end


function TimeFromStart(this::GDUtil)
        return jAs(Int64, jDivide(AllBinary.getTimeFromStart(this.globalsGameTickTimeDelayHelper), (100 % Int32)))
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


function StartedTouchCount(this::GDUtil)
        return jAs(Int32, AllBinary.startedTouches(AllBinary.current(GDSceneGlobals).instructions))
end


function StartedTouchId(this::GDUtil, index)
        index = jAs(Int32, index)
        return jAs(Int32, AllBinary.startedId(AllBinary.current(GDSceneGlobals).instructions, index))
end


function TouchX(this::GDUtil, touchId)
        touchId = jAs(Int32, touchId)
        return jAs(Int32, AllBinary.touchCoordinate(AllBinary.current(GDSceneGlobals).instructions, touchId, true))
end


function TouchY(this::GDUtil, touchId)
        touchId = jAs(Int32, touchId)
        return jAs(Int32, AllBinary.touchCoordinate(AllBinary.current(GDSceneGlobals).instructions, touchId, false))
end


function TouchX(this::GDUtil, touchId, name, unknown)
        touchId = jAs(Int32, touchId)
        return jAs(Int32, jAdd(AllBinary.TouchX(this, touchId), AllBinary.cameraLeft(AllBinary.current(GDSceneGlobals).instructions, name)))
end


function TouchY(this::GDUtil, touchId, name, unknown)
        touchId = jAs(Int32, touchId)
        return jAs(Int32, jAdd(AllBinary.TouchY(this, touchId), AllBinary.cameraTop(AllBinary.current(GDSceneGlobals).instructions, name)))
end


function ToNumber(this::GDUtil, string)
        return jAs(Float32, Base.parse(Float32, string))
end


function StrLength(this::GDUtil, string)
        return jLength(string)
end


function StrFind(this::GDUtil, string, key)
        return jAs(Int32, jIndexOf(string, key))
end


function StrReplaceAll(this::GDUtil, string, find, replace)
        return jReplace(string, find, replace)
end


function SubStr(this::GDUtil, string, startIndex, endIndex)
        startIndex = jAs(Int32, startIndex)
        endIndex = jAs(Int32, endIndex)
        return jSubstring(string, startIndex, endIndex)
end


function ToString(this::GDUtil, value::Union{Nothing,AbstractString})
        return value
end


function ToString(this::GDUtil, value::Union{Int8,Int16,Int32,UInt16})
        value = jAs(Int32, value)
        if AllBinary.abs(this, value) > (499 % Int32)
            return jstr(value)
        else
            return AllBinary.getString(this.smallIntegerSingletonFactory_pGDUtil, value)
        end
end


function ToString(this::GDUtil, value::Int64)
        value = jAs(Int64, value)
        return jstr(value)
end


function LargeNumberToString(this::GDUtil, value::Union{Signed,UInt16})
        value = jAs(Int64, value)
        return jstr(value)
end


function LargeNumberToString(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        return jstr(jToInt64(value))
end


function ToString(this::GDUtil, value::Float32)
        value = jAs(Float32, value)
        AllBinary.delete(this.fStringMaker_pGDUtil, (0 % Int32), AllBinary.length(this.fStringMaker_pGDUtil))
        return AllBinary.toString(AllBinary.appendfloat(this.fStringMaker_pGDUtil, value))
end


function ToNotString(this::GDUtil, value)
        value = jAs(Int32, value)
        return value
end

