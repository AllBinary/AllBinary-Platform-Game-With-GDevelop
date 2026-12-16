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
    rotationP::Float32
    rotationZP::Float32
    angleP::Int16
    movement_angle::Int32
    scaleX::Float32
    scaleY::Float32
    initScaleX::Float32
    initScaleY::Float32
    customScale::Float32
    animation::Int32
    timeScale::Float32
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
    offsetX_pGDObject::Float32
    offsetY_pGDObject::Float32
    GDObject() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), 0.0f0, 0.0f0, Int16(0), Int32(0), 0.0f0, 0.0f0, 0.0f0, 0.0f0, 0.0f0, Int32(0), 0.0f0, 0.0f0, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, Int32(0), 0.0f0, 0.0f0)
end


function initFieldsGDObject(this::GDObject)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.noDecimalTrigTable_pGDObject = AllBinary.getInstance(NoDecimalTrigTable)
    this.initialVariables = AllBinary.getInstance(GDInitialVariables)
    
    
    this.behaviorArray = jNewArray(Any, AllBinary.getInstance(GDBehaviorUtil).MAX, nothing)
    this.isBehaviorEnabledArray = jNewArray(Bool, (10 % Int32), false)
    this.hasBehaviorArray = jNewArray(Bool, (10 % Int32), false)
    
    
    
    
    
    
    
    
    this.scaleX = 1.0f0
    this.scaleY = 1.0f0
    this.initScaleX = 1.0f0
    this.initScaleY = 1.0f0
    this.customScale = 1.0f0
    
    this.timeScale = 1.0f0
    this.opacity = 255.0f0
    this.basicColor = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    
    
    
    
    
    
    
    this.forceAngle = (0 % Int32)
    this.offsetX_pGDObject = AllBinary.getInverseScale(AllBinary.getInstance(GDConfig))
    this.offsetY_pGDObject = 1.00f0
    nothing
end


function initGDObject(this::GDObject, width, height, name, type_)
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


function set(this::GDObject, unknown, x, y, zOrder)
        this.xP = x
        this.yP = y
        this.zOrder = zOrder
        nothing
end


function updateScale(this::GDObject, scaleX, scaleY)
        this.initScaleX = scaleX
        this.initScaleY = scaleY
        AllBinary.updateSize(this, (jToInt32((Float32(this.width) * scaleX)) % Int32), (jToInt32((Float32(this.height) * scaleY)) % Int32))
        nothing
end


function updateSize(this::GDObject, width, height)
        this.width = width
        this.height = height
        this.halfWidth_pGDObject = jDivide(width, (2 % Int32))
        this.halfHeight_pGDObject = jDivide(height, (2 % Int32))
        nothing
end


function ForceAngle(this::GDObject)
        return this.forceAngle
end


function getAnimationFromIndex(this::GDObject, index)
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end


function getAnimation(this::GDObject, animationName)
        throw(jNewException("RuntimeException", ""))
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


function setX(this::GDObject, x::AbstractFloat)
        AllBinary.setX(this, (jToInt32(x) % Int32))
        nothing
end


function setX(this::GDObject, x::Signed)
        this.xP = x
        nothing
end


function setY(this::GDObject, y::AbstractFloat)
        AllBinary.setY(this, (jToInt32(y) % Int32))
        nothing
end


function setY(this::GDObject, y::Signed)
        this.yP = y
        nothing
end


function X(this::GDObject)
        return this.xP
end


function Y(this::GDObject)
        return this.yP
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
        local x::Int32 = jDivide(jNarrow(Int32, (AllBinary.cos(this.noDecimalTrigTable_pGDObject, adjustedAngle) * (AllBinary.getX(point) - this.halfWidth_pGDObject - (jDivide(this.halfWidth_pGDObject, (2 % Int32)))))), this.noDecimalTrigTable_pGDObject.SCALE)
        return jNarrow(Int32, (jAdd(jAdd(Float32(this.xP), (Float32(x) * this.offsetX_pGDObject)), AllBinary.PointX(this.offsetBehavior_pGDObject, this.halfWidth_pGDObject))))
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
            y = jDivide(jNarrow(Int32, (AllBinary.sin(this.noDecimalTrigTable_pGDObject, adjustedAngle) * (AllBinary.getY(point) - (jDivide(this.halfHeight_pGDObject, (2 % Int32)))))), this.noDecimalTrigTable_pGDObject.SCALE)
            return jNarrow(Int32, (jAdd(jAdd(Float32(this.yP), (Float32(y) * this.offsetY_pGDObject)), AllBinary.PointY(this.offsetBehavior_pGDObject, this.halfHeight_pGDObject))))
        else
            local y::Int32 = jDivide(jNarrow(Int32, (AllBinary.sin(this.noDecimalTrigTable_pGDObject, adjustedAngle) * -(AllBinary.getY(point) - (jDivide(this.halfHeight_pGDObject, (2 % Int32)))))), this.noDecimalTrigTable_pGDObject.SCALE)
            return jNarrow(Int32, (jAdd(jAdd(Float32(this.yP), (Float32(y) * this.offsetY_pGDObject)), AllBinary.PointY(this.offsetBehavior_pGDObject, this.halfHeight_pGDObject))))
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
            adjustedAngle = jNarrow(Int16, adjustedAngle - (360 % Int32))
        end
        while jNarrow(Int32, adjustedAngle) < (0 % Int32)
            adjustedAngle = jNarrow(Int16, adjustedAngle + (360 % Int32))
        end
        this.angleP = adjustedAngle
        AllBinary.setRotation(gameLayer, adjustedAngle)
        nothing
end


function Angle(this::GDObject, gameLayer::jOverloadType(:GDGameLayer))
        return this.angleP
end


function Angle(this::GDObject)
        return this.angleP
end


function Variable(this::GDObject, value::Signed)
        return value
end


function Variable(this::GDObject, value::Float32)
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

