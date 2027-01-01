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
# package org.allbinary.game.layout
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDWorldImage
# java-import org.allbinary.game.layer.behavior.GDBehavior
# java-import org.allbinary.game.layer.behavior.GDBehaviorUtil
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.GraphicsStrings
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.NoDecimalTrigTable
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonLabels

mutable struct GDObject <: JObject
    logUtil::Any
    noDecimalTrigTable_pGDObject::Any
    initialVariables::Any
    name::Any
    type_::Any
    behaviorArray::Any
    isBehaviorEnabledArray::Any
    hasBehaviorArray::Any
    offsetBehavior_pGDObject::Any
    xP::Int32
    yP::Int32
    zOrder::Int32
    placementDepthBase::Int32
    gdLayerName::Any
    sharedFrame::Any
    rotationP::Float32
    rotationZP::Float32
    angleP::Int16
    movement_angle::Int32
    scaleX::Float32
    scaleY::Float32
    initScaleX::Float32
    initScaleY::Float32
    customScale::Float32
    maskAnchorX::Float64
    maskAnchorY::Float64
    animation::Int32
    video::Any
    turrets_pGDObject::Any
    timeScale::Float32
    animationMixingDuration::Float32
    opacity::Float32
    basicColor::Any
    widthAtInitialScale::Int32
    heightAtInitialScale::Int32
    width::Int32
    height::Int32
    halfWidth_pGDObject::Int32
    halfHeight_pGDObject::Int32
    updateSinceSetAngle::Bool
    forceAngle::Int32
    remainderX_pGDObject::Float64
    remainderY_pGDObject::Float64
    centeredParts::Any
    animationParts::Any
    orbitSurface::Bool
    boxOriginX::Float64
    boxOriginY::Float64
    centerAtOrigin_pGDObject::Bool
    offsetX_pGDObject::Float32
    offsetY_pGDObject::Float32
    GDObject() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, 0.0f0, 0.0f0, Int16(0), Int32(0), 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0, 0.0, Int32(0), nothing, nothing, 0.0f0, 0.0f0, 0.0f0, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, Int32(0), 0.0, 0.0, nothing, nothing, false, 0.0, 0.0, false, 0.0f0, 0.0f0)
end

const GDObject_NO_SHARED_FRAMEValue = Ref{Any}(nothing)
const GDObject_NO_SHARED_FRAMESet = Ref(false)
function staticGet_NO_SHARED_FRAME(::Type{GDObject})
    if !GDObject_NO_SHARED_FRAMESet[]
        GDObject_NO_SHARED_FRAMESet[] = true
        GDObject_NO_SHARED_FRAMEValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDObject_NO_SHARED_FRAMEValue[]
end
function staticSet_NO_SHARED_FRAME(::Type{GDObject}, value)
    GDObject_NO_SHARED_FRAMESet[] = true
    GDObject_NO_SHARED_FRAMEValue[] = value
end
const GDObject_NO_TURRETSValue = Ref{Any}(nothing)
const GDObject_NO_TURRETSSet = Ref(false)
function staticGet_NO_TURRETS(::Type{GDObject})
    if !GDObject_NO_TURRETSSet[]
        GDObject_NO_TURRETSSet[] = true
        GDObject_NO_TURRETSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDObject_NO_TURRETSValue[]
end
function staticSet_NO_TURRETS(::Type{GDObject}, value)
    GDObject_NO_TURRETSSet[] = true
    GDObject_NO_TURRETSValue[] = value
end
const GDObject_NO_PARTSValue = Ref{Any}(nothing)
const GDObject_NO_PARTSSet = Ref(false)
function staticGet_NO_PARTS(::Type{GDObject})
    if !GDObject_NO_PARTSSet[]
        GDObject_NO_PARTSSet[] = true
        GDObject_NO_PARTSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDObject_NO_PARTSValue[]
end
function staticSet_NO_PARTS(::Type{GDObject}, value)
    GDObject_NO_PARTSSet[] = true
    GDObject_NO_PARTSValue[] = value
end
const GDObject_NO_ANIMATION_PARTSValue = Ref{Any}(nothing)
const GDObject_NO_ANIMATION_PARTSSet = Ref(false)
function staticGet_NO_ANIMATION_PARTS(::Type{GDObject})
    if !GDObject_NO_ANIMATION_PARTSSet[]
        GDObject_NO_ANIMATION_PARTSSet[] = true
        GDObject_NO_ANIMATION_PARTSValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDObject_NO_ANIMATION_PARTSValue[]
end
function staticSet_NO_ANIMATION_PARTS(::Type{GDObject}, value)
    GDObject_NO_ANIMATION_PARTSSet[] = true
    GDObject_NO_ANIMATION_PARTSValue[] = value
end

function initFieldsGDObject(this::GDObject)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.noDecimalTrigTable_pGDObject = AllBinary.getInstance(NoDecimalTrigTable)
    this.initialVariables = AllBinary.getInstance(GDInitialVariables)
    
    
    this.behaviorArray = jNewArray(Any, AllBinary.getInstance(GDBehaviorUtil).MAX, nothing)
    this.isBehaviorEnabledArray = jNewArray(Bool, (10 % Int32), false)
    this.hasBehaviorArray = jNewArray(Bool, (10 % Int32), false)
    
    
    
    
    
    this.gdLayerName = ""
    this.sharedFrame = staticGet_NO_SHARED_FRAME(GDObject)
    
    
    
    
    this.scaleX = 1.0f0
    this.scaleY = 1.0f0
    this.initScaleX = 1.0f0
    this.initScaleY = 1.0f0
    this.customScale = 1.0f0
    
    
    
    this.video = staticGet_EMPTY(GDVideoTimeline)
    this.turrets_pGDObject = staticGet_NO_TURRETS(GDObject)
    this.timeScale = 1.0f0
    
    this.opacity = 255.0f0
    this.basicColor = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    
    
    
    
    
    
    
    this.forceAngle = (0 % Int32)
    
    
    this.centeredParts = staticGet_NO_PARTS(GDObject)
    this.animationParts = staticGet_NO_ANIMATION_PARTS(GDObject)
    
    
    
    
    this.offsetX_pGDObject = AllBinary.getInverseScale(AllBinary.getInstance(GDConfig))
    this.offsetY_pGDObject = 1.00f0
    nothing
end


function configureTurret(this::GDObject, name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        minimum = jAs(Float64, minimum)
        maximum = jAs(Float64, maximum)
        speedMax = jAs(Float64, speedMax)
        acceleration = jAs(Float64, acceleration)
        deceleration = jAs(Float64, deceleration)
        local configured = jNewArray(Any, jArrayLength(this.turrets_pGDObject) + (1 % Int32), nothing)
        jArraycopy(this.turrets_pGDObject, (0 % Int32), configured, (0 % Int32), jArrayLength(this.turrets_pGDObject))
        let jA = configured, jI = jArrayLength(this.turrets_pGDObject); jA[jI + 1] = AllBinary.newGDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate); end
        this.turrets_pGDObject = configured
        nothing
end


function turret(this::GDObject, name)
        for turret in jIterable(this.turrets_pGDObject)
            if AllBinary.equals(turret.name, name)
                return turret
            end
        end
        throw(jNewException("IllegalArgumentException", jstr("Unknown turret ") * jstr(name)))
end


function configureClip(this::GDObject, frames, strip, rate, loop, volume)
        frames = jAs(Int32, frames)
        strip = jAs(Int32, strip)
        rate = jAs(Float64, rate)
        volume = jAs(Float64, volume)
        this.video = AllBinary.newGDVideoTimeline(frames, strip, rate, loop, volume)
        nothing
end


function initGDObject(this::GDObject, width, height, name, type_)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        initFieldsGDObject(this)
        this.name = name
        this.type_ = type_
        AllBinary.updateSize(this, width, height)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D)
            this.offsetBehavior_pGDObject = AllBinary.getInstance(BaseOffsetBehavior)
        else
            this.offsetBehavior_pGDObject = AllBinary.getInstance(OffsetBehavior)
        end
        nothing
end

function newGDObject(width, height, name, type_)
    initializeJavaClass(GDObject)
    this = GDObject()
    initGDObject(this, width, height, name, type_)
    this
end


function set(this::GDObject, unknown::Union{Nothing,AbstractString}, x::AbstractFloat, y::AbstractFloat, zOrder::Union{Signed,UInt16})
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        zOrder = jAs(Int32, zOrder)
        AllBinary.set(this, unknown, (jToInt32(x) % Int32), (jToInt32(y) % Int32), zOrder)
        nothing
end


function set(this::GDObject, unknown::Union{Nothing,AbstractString}, x::Union{Signed,UInt16}, y::Union{Signed,UInt16}, zOrder::Union{Signed,UInt16})
        this.xP = x
        this.yP = y
        this.remainderX_pGDObject = 0.0
        this.remainderY_pGDObject = 0.0
        this.zOrder = zOrder
        this.placementDepthBase = (0 % Int32)
        nothing
end


function updateScale(this::GDObject, scaleX, scaleY)
        scaleX = jAs(Float32, scaleX)
        scaleY = jAs(Float32, scaleY)
        this.initScaleX = scaleX
        this.initScaleY = scaleY
        AllBinary.updateSize(this, (jToInt32((Float32(this.width) * scaleX)) % Int32), (jToInt32((Float32(this.height) * scaleY)) % Int32))
        nothing
end


function updateSize(this::GDObject, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        this.width = width
        this.height = height
        this.halfWidth_pGDObject = jDivide(width, (2 % Int32))
        this.halfHeight_pGDObject = jDivide(height, (2 % Int32))
        nothing
end


function hasEffect(this::GDObject, name)
        return false
end


function usesMultipleDirections(this::GDObject)
        return false
end


function Direction(this::GDObject)
        return AllBinary.directionOrAngle(this)
end


function Animation(this::GDObject)
        return this.animation
end


function directionOrAngle(this::GDObject)
        local angle::Int32 = jNarrow(Int32, AllBinary.Angle(this))
        if AllBinary.usesMultipleDirections(this)
            local normalized::Int32 = ((angle % (360 % Int32)) + (360 % Int32)) % (360 % Int32)
            return (jDivide((normalized + (22 % Int32)), (45 % Int32))) % (8 % Int32)
        end
        return angle
end


function ForceAngle(this::GDObject)
        return this.forceAngle
end


function animationFrameCount(this::GDObject)
        return (0 % Int32)
end


function setAnimationByIndex(this::GDObject, index)
        index = jAs(Int32, index)
        return AllBinary.setAnimation(this, AllBinary.getAnimationFromIndex(this, index))
end


function getAnimationFromIndex(this::GDObject, index)
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end


function getAnimation(this::GDObject, animationName)
        throw(jNewException("RuntimeException"))
end


function setAnimation(this::GDObject, animationName)
        return false
end


function Width(this::GDObject, graphicsCanBeNull::jOverloadType(:Graphics))
        return this.width
end


function Height(this::GDObject, graphicsCanBeNull::jOverloadType(:Graphics))
        return this.height
end


function addX(this::GDObject, change)
        change = jAs(Float64, change)
        this.remainderX_pGDObject += change
        local delta::Int32 = jNarrow(Int32, jMath_round(this.remainderX_pGDObject))
        this.remainderX_pGDObject -= Float64(delta)
        this.xP += delta
        nothing
end


function setX(this::GDObject, x::AbstractFloat)
        x = jAs(Float64, x)
        AllBinary.setX(this, (jToInt32(x) % Int32))
        nothing
end


function setX(this::GDObject, x::Union{Signed,UInt16})
        this.xP = x
        nothing
end


function addY(this::GDObject, change)
        change = jAs(Float64, change)
        this.remainderY_pGDObject += change
        local delta::Int32 = jNarrow(Int32, jMath_round(this.remainderY_pGDObject))
        this.remainderY_pGDObject -= Float64(delta)
        this.yP += delta
        nothing
end


function setY(this::GDObject, y::AbstractFloat)
        y = jAs(Float64, y)
        AllBinary.setY(this, (jToInt32(y) % Int32))
        nothing
end


function setY(this::GDObject, y::Union{Signed,UInt16})
        this.yP = y
        nothing
end


function X(this::GDObject)
        return this.xP
end


function Y(this::GDObject)
        return this.yP
end


function AngleToObject(this::GDObject, other::jOverloadType(:GDObject))
        return AllBinary.AngleToPosition(this, AllBinary.CenterX(other), AllBinary.CenterY(other))
end


function AngleToPosition(this::GDObject, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        return jNarrow(Int32, jMath_round(jMath_toDegrees(jMath_atan2(y - AllBinary.CenterY(this), x - AllBinary.CenterX(this)))))
end


function BoundingBoxLeft(this::GDObject)
        return AllBinary.X(this)
end


function BoundingBoxBottom(this::GDObject)
        return AllBinary.Y2(this)
end


function BoundingBoxTop(this::GDObject)
        return AllBinary.Y(this)
end


function XFromAngleAndDistance(this::GDObject, degrees, distance)
        degrees = jAs(Float64, degrees)
        distance = jAs(Float64, distance)
        return Float64(AllBinary.CenterX(this)) + distance * jMath_cos(jMath_toRadians(degrees))
end


function YFromAngleAndDistance(this::GDObject, degrees, distance)
        degrees = jAs(Float64, degrees)
        distance = jAs(Float64, distance)
        return Float64(AllBinary.CenterY(this)) + distance * jMath_sin(jMath_toRadians(degrees))
end


function BoundingBoxCenterX(this::GDObject)
        return AllBinary.CenterX(this)
end


function BoundingBoxCenterY(this::GDObject)
        return AllBinary.CenterY(this)
end


function BoundingBoxRight(this::GDObject)
        return AllBinary.X2(this)
end


function ScaleX(this::GDObject)
        return this.scaleX
end


function ScaleY(this::GDObject)
        return this.scaleY
end


function collisionParts(this::GDObject)
        return (this.animation >= (0 % Int32) && this.animation < jArrayLength(this.animationParts) ? this.animationParts[this.animation + 1] : this.centeredParts)
end


function intersectsCenteredParts(this::GDObject, box::jOverloadType(:GDObject))
        if this.scaleX == 0.0f0 || this.scaleY == 0.0f0
            return false
        end
        local cx::Float64 = jDivide((jSub(jSub(jAdd(AllBinary.X(box), jMul(box.width, 0.5)), jMul(box.boxOriginX, Base.abs(box.scaleX))), AllBinary.X(this))), this.scaleX)
        local cy::Float64 = jDivide((jSub(jSub(jAdd(AllBinary.Y(box), jMul(box.height, 0.5)), jMul(box.boxOriginY, Base.abs(box.scaleY))), AllBinary.Y(this))), this.scaleY)
        local halfWidth::Float64 = Base.abs(jDivide(jMul(box.width, 0.5), this.scaleX))
        local halfHeight::Float64 = Base.abs(jDivide(jMul(box.height, 0.5), this.scaleY))
        for vertices in jIterable(AllBinary.collisionParts(this))
            local separated::Bool = false
            let
                local edge::Int32 = -(4 % Int32)
                while edge < jArrayLength(vertices)
                local next::Int32 = (edge + (2 % Int32) == jArrayLength(vertices) ? (0 % Int32) : edge + (2 % Int32))
                local nx::Float64 = (edge < (0 % Int32) ? Float64(((edge == -(4 % Int32) ? (1 % Int32) : (0 % Int32)))) : vertices[next + (1 % Int32) + 1] - vertices[edge + (1 % Int32) + 1])
                local ny::Float64 = (edge < (0 % Int32) ? Float64(((edge == -(2 % Int32) ? (1 % Int32) : (0 % Int32)))) : vertices[edge + 1] - vertices[next + 1])
                if nx == 0.0 && ny == 0.0
                    @goto jNext3
                end
                local radius::Float64 = jAdd(jMul(halfWidth, Base.abs(nx)), jMul(halfHeight, Base.abs(ny)))
                local min::Float64 = staticGet_POSITIVE_INFINITY(Double)
                local max::Float64 = staticGet_NEGATIVE_INFINITY(Double)
                let
                    local point::Int32 = (0 % Int32)
                    while point < jArrayLength(vertices)
                    local distance::Float64 = (vertices[point + 1] - cx) * nx + (vertices[point + (1 % Int32) + 1] - cy) * ny
                    min = Base.min(min, distance)
                    max = Base.max(max, distance)
                        point += (2 % Int32)
                    end
                end
                if min > radius || max < -radius
                    separated = true
                    break
                end
                    @label jNext3
                    edge += (2 % Int32)
                end
            end
            if !separated
                return true
            end
        end
        return false
end


function rotateAboutOrigin(this::GDObject, originX, originY)
        originX = jAs(Float64, originX)
        originY = jAs(Float64, originY)
        this.centerAtOrigin_pGDObject = true
        local radians::Float64 = jMath_toRadians(AllBinary.Angle(this))
        local cosine::Float64 = jMath_cos(radians)
        local sine::Float64 = jMath_sin(radians)
        local x::Float64 = Float64(this.width) * 0.5 - originX
        local y::Float64 = Float64(this.height) * 0.5 - originY
        this.boxOriginX = Float64(this.width) * 0.5 - (x * cosine - y * sine)
        this.boxOriginY = Float64(this.height) * 0.5 - (x * sine + y * cosine)
        nothing
end


function CenterX(this::GDObject)
        return (this.centerAtOrigin_pGDObject ? AllBinary.X(this) : AllBinary.X(this) + jDivide(this.width, (2 % Int32)) - (jToInt32((Float64(this.width) * this.maskAnchorX)) % Int32))
end


function CenterY(this::GDObject)
        return (this.centerAtOrigin_pGDObject ? AllBinary.Y(this) : AllBinary.Y(this) + jDivide(this.height, (2 % Int32)) - (jToInt32((Float64(this.height) * this.maskAnchorY)) % Int32))
end


function X2(this::GDObject)
        return this.xP + this.width
end


function Y2(this::GDObject)
        return this.yP + this.height
end


function PointX(this::GDObject, point::jOverloadType(:GPoint))
        local adjustedAngle::Int32 = jNarrow(Int32, this.angleP)
        while adjustedAngle > (359 % Int32)
            adjustedAngle -= (360 % Int32)
        end
        while adjustedAngle < (0 % Int32)
            adjustedAngle += (360 % Int32)
        end
        local x::Int32 = jDivide(jNarrow(Int32, (jMul(AllBinary.cos(this.noDecimalTrigTable_pGDObject, adjustedAngle), (jSub(jSub(AllBinary.getX(point), this.halfWidth_pGDObject), (jDivide(this.halfWidth_pGDObject, (2 % Int32)))))))), this.noDecimalTrigTable_pGDObject.SCALE)
        return jNarrow(Int32, (jAdd(Float32(this.xP) + (Float32(x) * this.offsetX_pGDObject), AllBinary.PointX(this.offsetBehavior_pGDObject, this.halfWidth_pGDObject))))
end


function PointY(this::GDObject, point::jOverloadType(:GPoint))
        local adjustedAngle::Int32 = jNarrow(Int32, this.angleP)
        while adjustedAngle > (359 % Int32)
            adjustedAngle -= (360 % Int32)
        end
        while adjustedAngle < (0 % Int32)
            adjustedAngle += (360 % Int32)
        end
        if AllBinary.getX(point) > this.halfWidth_pGDObject
            y = jAs(Int32, jDivide(jNarrow(Int32, (jMul(AllBinary.sin(this.noDecimalTrigTable_pGDObject, adjustedAngle), (jSub(AllBinary.getY(point), (jDivide(this.halfHeight_pGDObject, (2 % Int32)))))))), this.noDecimalTrigTable_pGDObject.SCALE))
            return jNarrow(Int32, (jAdd(Float32(this.yP) + (Float32(y) * this.offsetY_pGDObject), AllBinary.PointY(this.offsetBehavior_pGDObject, this.halfHeight_pGDObject))))
        else
            local y::Int32 = jDivide(jNarrow(Int32, (jMul(AllBinary.sin(this.noDecimalTrigTable_pGDObject, adjustedAngle), jNeg((jSub(AllBinary.getY(point), (jDivide(this.halfHeight_pGDObject, (2 % Int32))))))))), this.noDecimalTrigTable_pGDObject.SCALE)
            return jNarrow(Int32, (jAdd(Float32(this.yP) + (Float32(y) * this.offsetY_pGDObject), AllBinary.PointY(this.offsetBehavior_pGDObject, this.halfHeight_pGDObject))))
        end
end


function setAngle(this::GDObject, angle::Int16)
        this.angleP = angle
        nothing
end


function setAngle(this::GDObject, angle::Int16, gameLayer::jOverloadType(:GDGameLayer))
        this.updateSinceSetAngle = false
        local adjustedAngle::Int16 = angle
        while jNarrow(Int32, adjustedAngle) > (359 % Int32)
            adjustedAngle = jCompound(jSub, adjustedAngle, (360 % Int32))
        end
        while jNarrow(Int32, adjustedAngle) < (0 % Int32)
            adjustedAngle = jCompound(jAdd, adjustedAngle, (360 % Int32))
        end
        local change::Int16 = jNarrow(Int16, (Int32(adjustedAngle) - Int32(this.angleP)))
        this.angleP = adjustedAngle
        AllBinary.setRotation(gameLayer, change)
        nothing
end


function Angle(this::GDObject, gameLayer::jOverloadType(:GDGameLayer))
        return this.angleP
end


function Angle(this::GDObject)
        return this.angleP
end


function Variable(this::GDObject, value::Union{Signed,UInt16})
        value = jAs(Int32, value)
        return value
end


function Variable(this::GDObject, value::Float32)
        value = jAs(Float32, value)
        return value
end


function VariableChildCount(this::GDObject, array::Union{Nothing,AbstractVector{Int32}})
        return jArrayLength(array)
end


function VariableChildCount(this::GDObject, array::Union{Nothing,AbstractVector})
        return jArrayLength(array)
end


function ObjectName(this::GDObject)
        return this.name
end


function reset(this::GDObject)
        nothing
        nothing
end


function getBehavior(this::GDObject, index)
        return (this.behaviorArray[index + 1])
end


function toShortString(this::GDObject)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local gdObjectStrings = AllBinary.getInstance(GDObjectStrings)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        local stringBuilder = AllBinary.newStringMaker()
        return AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(stringBuilder, gdObjectStrings.GDOBJECT), AllBinary.getInstance(CommonSeps).COLON), this.name), commonSeps.SPACE), positionStrings.X_LABEL), this.xP), positionStrings.Y_LABEL), this.yP), commonLabels.WIDTH_LABEL), this.width), commonLabels.HEIGHT_LABEL), this.height))
end


function toString(this::GDObject)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local graphicsStrings = AllBinary.getInstance(GraphicsStrings)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        local gdObjectStrings = AllBinary.getInstance(GDObjectStrings)
        local stringBuilder = AllBinary.newStringMaker()
        return AllBinary.toString(AllBinary.appendfloat(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendfloat(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.append(stringBuilder, gdObjectStrings.GDOBJECT), AllBinary.getInstance(CommonSeps).COLON), this.name), AllBinary.hashCode(this)), commonSeps.SPACE), positionStrings.X_LABEL), this.xP), positionStrings.Y_LABEL), this.yP), commonSeps.SPACE), positionStrings.Z_LABEL), this.zOrder), commonSeps.SPACE), commonLabels.WIDTH_LABEL), this.width), commonSeps.SPACE), commonLabels.HEIGHT_LABEL), this.height), commonSeps.SPACE), commonLabels.WIDTH_LABEL), this.halfWidth_pGDObject), commonSeps.SPACE), commonLabels.HEIGHT_LABEL), this.halfHeight_pGDObject), commonSeps.SPACE), graphicsStrings.ANIMATION), this.animation), commonSeps.SPACE), graphicsStrings.ANGLE), commonSeps.COLON), jNarrow(Int32, this.angleP)), commonSeps.SPACE), graphicsStrings.MOVEMENT_ANGLE), commonSeps.COLON), this.movement_angle), commonSeps.SPACE), graphicsStrings.ROTATION), commonSeps.COLON), this.rotationP), commonSeps.SPACE), graphicsStrings.OPACITY), commonSeps.COLON), this.opacity))
end

