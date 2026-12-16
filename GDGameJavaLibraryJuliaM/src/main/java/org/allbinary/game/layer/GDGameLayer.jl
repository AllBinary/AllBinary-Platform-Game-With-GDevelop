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
# package org.allbinary.game.layer
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullGraphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.NullIndexedAnimationFactory
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.animation.text.TextChangeListener
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.combat.CombatBaseBehavior
# java-import org.allbinary.game.combat.damage.DamageableBaseBehavior
# java-import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.game.physics.velocity.DragVelocityBehavior
# java-import org.allbinary.game.physics.velocity.VelocityBehaviorBase
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.math.ScaleFactorFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.FrameUtil
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.animation.text.TextInterface
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends MultiPlayerGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameLayer <: JObject
    stringUtil::Any
    frameUtil::Any
    scaleFactorFactory_pGDGameLayer::Any
    SCALE_FACTOR::Int32
    SCALE_FACTOR2::Int32
    quarterWidth::Int32
    quarterHeight::Int32
    combatBaseBehaviorP::Any
    initIndexedAnimationInterfaceArrayP::Any
    indexedAnimationInterfaceArrayP::Any
    resetAnimationBehavior_pGDGameLayer::Any
    velocityInterface::Any
    realX::Int64
    realY::Int64
    dimensionalBehavior_pGDGameLayer::Any
    gameLayerList::Any
    gameLayerDestroyedList::Any
    behaviorList::Any
    rectangleArrayOfArrays::Any
    linkedGDGameLayerList::Any
    gdObject::Any
    primitiveDrawing::Any
    scalableProcessor::Any
    moveProcessor::Any
    processor::Any
    velocityBehavior::Any
    textChangeListener_pGDGameLayer::Any
    GDGameLayer() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, Int64(0), Int64(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDGameLayer_HACK_ANIMATION_NAMEValue = Ref{Any}(nothing)
const GDGameLayer_HACK_ANIMATION_NAMESet = Ref(false)
function staticGet_HACK_ANIMATION_NAME(::Type{GDGameLayer})
    if !GDGameLayer_HACK_ANIMATION_NAMESet[]
        GDGameLayer_HACK_ANIMATION_NAMESet[] = true
        GDGameLayer_HACK_ANIMATION_NAMEValue[] = "ttack"
    end
    GDGameLayer_HACK_ANIMATION_NAMEValue[]
end
function staticSet_HACK_ANIMATION_NAME(::Type{GDGameLayer}, value)
    GDGameLayer_HACK_ANIMATION_NAMESet[] = true
    GDGameLayer_HACK_ANIMATION_NAMEValue[] = value
end

function initFieldsGDGameLayer(this::GDGameLayer)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.frameUtil = AllBinary.getInstance(FrameUtil)
    this.scaleFactorFactory_pGDGameLayer = AllBinary.getInstance(ScaleFactorFactory)
    this.SCALE_FACTOR = this.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_FACTOR
    this.SCALE_FACTOR2 = this.SCALE_FACTOR * (2 % Int32)
    this.quarterWidth = (AllBinary.getHalfWidth(this) >> (1 % Int32)) - (1 % Int32)
    this.quarterHeight = (AllBinary.getHalfHeight(this) >> (1 % Int32)) - (1 % Int32)
    
    
    this.indexedAnimationInterfaceArrayP = staticGet_NULL_INDEXED_ANIMATION_ARRAY(NullIndexedAnimationFactory)
    
    
    
    
    
    
    
    
    
    this.linkedGDGameLayerList = AllBinary.newBasicArrayListD()
    
    
    this.scalableProcessor = AllBinary.getInstance(ScalableBaseProcessor)
    this.moveProcessor = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newMoveProcessor, this)
    this.processor = this.moveProcessor
    this.velocityBehavior = staticGet_instance(DragVelocityBehavior)
    this.textChangeListener_pGDGameLayer = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newGDTextChangeListener, this)
    nothing
end


function initGDGameLayer(this::GDGameLayer, primitiveDrawing::jOverloadType(:Animation), gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), behaviorList::jOverloadType(:BasicArrayList), velocityInterface::jOverloadType(:VelocityProperties), remoteInfo::jOverloadType(:RemoteInfo), groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, viewPosition::jOverloadType(:ViewPosition), gdObject::jOverloadType(:GDObject), animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAdjustment)
        jInitBase(:MultiPlayerGameLayer, this, remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        initFieldsGDGameLayer(this)
        this.primitiveDrawing = primitiveDrawing
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.behaviorList = behaviorList
        this.gdObject = gdObject
        this.velocityInterface = velocityInterface
        AllBinary.initPositionXYZ(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        AllBinary.initPosition(this)
        local size::Int32 = jArrayLength(animationInterfaceFactoryInterfaceArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local animationName = AllBinary.getAnimationFromIndex(this.gdObject, index)
            local scaleProperties = AllBinary.newScaleProperties()
            scaleProperties.scaleX = this.gdObject.initScaleX * this.gdObject.customScale
            scaleProperties.scaleY = this.gdObject.initScaleY * this.gdObject.customScale
            scaleProperties.scaleWidth = AllBinary.Width(this.gdObject, staticGet_NULL_GRAPHICS(NullGraphics))
            scaleProperties.scaleHeight = AllBinary.Height(this.gdObject, staticGet_NULL_GRAPHICS(NullGraphics))
            if animationName != AllBinary.getInstance(StringUtil).EMPTY_STRING && jIndexOf(animationName, staticGet_HACK_ANIMATION_NAME(GDGameLayer)) >= (0 % Int32)
                scaleProperties.shouldScale = true
            end
            AllBinary.setInitialScale(animationInterfaceFactoryInterfaceArray[index + 1], scaleProperties)
            finally
                index += Int32(1)
            end
            end
        end
        this.initIndexedAnimationInterfaceArrayP = AllBinary.init(animationBehavior, this.gdObject, animationInterfaceFactoryInterfaceArray)
        AllBinary.setIndexedAnimationInterfaceArray(this, this.initIndexedAnimationInterfaceArrayP)
        if AllBinary.getSize(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]) >= (90 % Int32) && rotationAdjustment
            this.resetAnimationBehavior_pGDGameLayer = AllBinary.getInstance(ResetRotationAnimationBehavior)
        else
            this.resetAnimationBehavior_pGDGameLayer = AllBinary.getInstance(ResetAnimationBehavior)
        end
        AllBinary.add(animationBehavior, this)
        local dimensionalBehavior = nothing
        if jArrayLength(this.initIndexedAnimationInterfaceArrayP) > (0 % Int32) && AllBinary.isThreed(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1])
            dimensionalBehavior = AllBinary.newGDThreedBehavior(animationBehavior, (this.initIndexedAnimationInterfaceArrayP))
        else
            dimensionalBehavior = AllBinary.newGDTwodBehavior(animationBehavior)
        end
        this.dimensionalBehavior_pGDGameLayer = dimensionalBehavior
        this.combatBaseBehaviorP = AllBinary.newCombatBaseBehavior(AllBinary.getInstance(DamageableBaseBehavior), AllBinary.newGDDestroyableSimpleBehavior(this))
        AllBinary.reset(this.dimensionalBehavior_pGDGameLayer, this, gdObject)
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
        nothing
end

function newGDGameLayer(primitiveDrawing::jOverloadType(:Animation), gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), behaviorList::jOverloadType(:BasicArrayList), velocityInterface::jOverloadType(:VelocityProperties), remoteInfo::jOverloadType(:RemoteInfo), groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, viewPosition::jOverloadType(:ViewPosition), gdObject::jOverloadType(:GDObject), animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAdjustment)
    initializeJavaClass(GDGameLayer)
    this = GDGameLayer()
    initGDGameLayer(this, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment)
    this
end


function hasCollisionMask(this::GDGameLayer)
        if this.rectangleArrayOfArrays !== nothing && jArrayLength(this.rectangleArrayOfArrays) > (0 % Int32) && jArrayLength(this.rectangleArrayOfArrays[(0 % Int32) + 1]) > (0 % Int32)
            return true
        else
            return false
        end
end


function setGDObject(this::GDGameLayer, gdObject::jOverloadType(:GDObject))
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.setFrame(this.initIndexedAnimationInterfaceArrayP[index + 1], AllBinary.getFrameForAngle(this.frameUtil, jNarrow(Int16, (0 % Int32)), (1 % Int32)))
            finally
                index += Int32(1)
            end
            end
        end
        gdObject.angleP = this.gdObject.angleP
        AllBinary.setAnimationArray(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.initIndexedAnimationInterfaceArrayP)
        AllBinary.setIndexedAnimationInterfaceArray(this, this.initIndexedAnimationInterfaceArrayP)
        AllBinary.reset(this.dimensionalBehavior_pGDGameLayer, this, gdObject)
        this.gdObject = gdObject
        AllBinary.initPositionXYZ(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        AllBinary.initPosition(this)
        AllBinary.setDestroyed(this, false)
        nothing
end


function set(this::GDGameLayer, gl::jOverloadType(:GL))
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        local openGLSurfaceChangedInterface = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            openGLSurfaceChangedInterface = (this.initIndexedAnimationInterfaceArrayP[index + 1])
            AllBinary.set(openGLSurfaceChangedInterface, gl)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getVelocityProperties(this::GDGameLayer)
        return this.velocityInterface
end


function setRotation(this::GDGameLayer, angleAdjustment::Int16)
        AllBinary.setRotation(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this, angleAdjustment)
        nothing
end


function getInitIndexedAnimationInterfaceArray(this::GDGameLayer)
        return this.initIndexedAnimationInterfaceArrayP
end


function setIndexedAnimationInterfaceArray(this::GDGameLayer, animationInterface)
        this.indexedAnimationInterfaceArrayP = animationInterface
        nothing
end


function getIndexedAnimationInterfaceArray(this::GDGameLayer)
        return this.indexedAnimationInterfaceArrayP
end


function getIndexedAnimationInterface(this::GDGameLayer)
        return this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1]
end


function getCombatBaseBehavior(this::GDGameLayer)
        return this.combatBaseBehaviorP
end


function damage(this::GDGameLayer, damage, damageType)
        AllBinary.damage(AllBinary.getDamageableBaseBehavior(this.combatBaseBehaviorP), damage, damageType)
        nothing
end


function getDamage(this::GDGameLayer, damageType)
        return AllBinary.getDamage(AllBinary.getDamageableBaseBehavior(this.combatBaseBehaviorP), damageType)
end


function isDestroyed(this::GDGameLayer)
        return AllBinary.isDestroyed(AllBinary.getDestroyableBaseBehavior(this.combatBaseBehaviorP))
end


function setDestroyed(this::GDGameLayer, destroyed)
        AllBinary.remove(this.gameLayerList, this)
        AllBinary.add(this.gameLayerDestroyedList, this)
        AllBinary.setDestroyed(AllBinary.getDestroyableBaseBehavior(this.combatBaseBehaviorP), destroyed)
        nothing
end


function move(this::GDGameLayer)
        local velocityX::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface))
        local velocityY::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface))
        this.realX = this.realX + velocityX
        this.realY = this.realY + velocityY
        local scaleFactorValue::Int32 = this.scaleFactorFactory_pGDGameLayer.DEFAULT_SCALE_VALUE
        local x::Int32 = jNarrow(Int32, (jDivide(this.realX, jNarrow(Int64, scaleFactorValue))))
        local y::Int32 = jNarrow(Int32, (jDivide(this.realY, jNarrow(Int64, scaleFactorValue))))
        jSuperInvoke(AllBinary.setPosition, MultiPlayerGameLayer, this, x, y, this.z)
        nothing
end


function isMovingX(this::GDGameLayer)
        return jNarrow(Int32, (jDivide(AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface)), this.SCALE_FACTOR)))
end


function isMovingY(this::GDGameLayer)
        return jNarrow(Int32, (jDivide(AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)), this.SCALE_FACTOR)))
end


function setPosition(this::GDGameLayer, x, y, z)
        jSuperInvoke(AllBinary.setPosition, MultiPlayerGameLayer, this, x, y, z)
        local scaleFactorValue::Int32 = AllBinary.getInstance(ScaleFactorFactory).DEFAULT_SCALE_VALUE
        this.realX = jNarrow(Int64, x * scaleFactorValue)
        this.realY = jNarrow(Int64, y * scaleFactorValue)
        nothing
end


function AddForceUsingPolarCoordinates(this::GDGameLayer, angle, length, clearing)
        local adjustedAngle::Int16 = (jToInt32(angle) % Int16)
        while jNarrow(Int32, adjustedAngle) > (359 % Int32)
            adjustedAngle = jNarrow(Int16, adjustedAngle - (360 % Int32))
        end
        while jNarrow(Int32, adjustedAngle) < (0 % Int32)
            adjustedAngle = jNarrow(Int16, adjustedAngle + (360 % Int32))
        end
        this.gdObject.forceAngle = jNarrow(Int32, adjustedAngle)
        AllBinary.setVelocityi(this.velocityInterface, jToInt64(length) * jNarrow(Int64, this.SCALE_FACTOR2), jNarrow(Int32, adjustedAngle), (0 % Int32))
        if clearing == 1.0f0
            if this.processor === this.moveProcessor
                this.processor = jNewInner(jEnclosing(this, GDGameLayer), AllBinary.newMoveAndUpdateProcessor, this)
            end
        end
        nothing
end


function StopForce(this::GDGameLayer)
        AllBinary.setVelocityi(this.velocityInterface, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end


function AddForce(this::GDGameLayer, x, y)
        AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface), x * this.SCALE_FACTOR2)
        AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface), y * this.SCALE_FACTOR2)
        nothing
end


function updatePosition(this::GDGameLayer)
        AllBinary.setPosition(this, this.gdObject.xP, this.gdObject.yP, this.gdObject.zOrder)
        nothing
end


function updateSize(this::GDGameLayer)
        AllBinary.setWidth(this, this.gdObject.width)
        AllBinary.setHeight(this, this.gdObject.height)
        nothing
end


function process(this::GDGameLayer, timeDelta)
        AllBinary.processt(this.processor, timeDelta)
        nothing
end


function updateGDObject(this::GDGameLayer, timeDelta)
        AllBinary.setX(this.gdObject, this.x)
        AllBinary.setY(this.gdObject, this.y)
        AllBinary.updateRotation(this, timeDelta)
        local opacity::Int32 = jNarrow(Int32, this.gdObject.opacity)
        if opacity < (0 % Int32)
            opacity = (0 % Int32)
        end
        local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.setAlpha(this.initIndexedAnimationInterfaceArrayP[index + 1], opacity)
            AllBinary.process(this.scalableProcessor, this, this.initIndexedAnimationInterfaceArrayP[index + 1])
            if this.gdObject.basicColor != AllBinary.getInstance(BasicColorFactory).NULL_COLOR
                AllBinary.changeBasicColor(this.initIndexedAnimationInterfaceArrayP[index + 1], this.gdObject.basicColor)
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function resetAnimation(this::GDGameLayer)
        AllBinary.resetAnimation(this.resetAnimationBehavior_pGDGameLayer, this.indexedAnimationInterfaceArrayP, this.gdObject.animation)
        nothing
end


function animate(this::GDGameLayer, timeDelta)
        AllBinary.reduce(this.velocityBehavior, this.velocityInterface, (30 % Int32), (100 % Int32))
        AllBinary.animate(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.gdObject, this.initIndexedAnimationInterfaceArrayP, timeDelta)
        AllBinary.nextFrame(this.primitiveDrawing)
        nothing
end


function updateRotation(this::GDGameLayer, timeDelta)
        AllBinary.updateRotation(this.dimensionalBehavior_pGDGameLayer, this, timeDelta)
        nothing
end


function setScalable(this::GDGameLayer)
        if this.scalableProcessor === AllBinary.getInstance(ScalableBaseProcessor)
            local size::Int32 = jArrayLength(this.initIndexedAnimationInterfaceArrayP)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                AllBinary.setMaxScale(this.initIndexedAnimationInterfaceArrayP[index + 1], 5.0f0, 5.0f0)
                finally
                    index += Int32(1)
                end
                end
            end
        end
        this.scalableProcessor = AllBinary.getInstance(ScalableProcessor)
        nothing
end


function isDestination(this::GDGameLayer, gdGameLayer::jOverloadType(:GDGameLayer))
        throw(jNewException("RuntimeException", ""))
end


function AnimationFrameCount(this::GDGameLayer)
        return AllBinary.getSize(AllBinary.getIndexedAnimationInterface(this))
end


function paint(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        try
            jSuperInvoke(AllBinary.paintFirst, MultiPlayerGameLayer, this, graphics)
            local viewPosition = AllBinary.getViewPosition(this)
            local x::Int32 = AllBinary.getX(viewPosition)
            local y::Int32 = AllBinary.getY(viewPosition)
            AllBinary.paintXY(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], graphics, x, y)
            AllBinary.paintXY(this.primitiveDrawing, graphics, x, y)
            AllBinary.paintDebug(this, graphics)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "paint", e)
        end
        nothing
end


function paintThreed(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        try
            local viewPosition = AllBinary.getViewPosition(this)
            local x::Int32 = AllBinary.getX(viewPosition)
            local y::Int32 = AllBinary.getY(viewPosition)
            local z::Int32 = AllBinary.getZ(viewPosition)
            AllBinary.paintThreedXYZ(this.indexedAnimationInterfaceArrayP[this.gdObject.animation + 1], graphics, x, y, z)
            AllBinary.paintThreedXYZ(this.primitiveDrawing, graphics, x, y, z)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "paintThreed", e)
        end
        nothing
end


function paintPoints(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function paintAngle(this::GDGameLayer, angle::Int16, graphics::jOverloadType(:Graphics))
        local adjustedAngle::Int32 = jNarrow(Int32, angle)
        nothing
end


function paintDebug(this::GDGameLayer, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintDebug, MultiPlayerGameLayer, this, graphics)
        AllBinary.paint(AllBinary.getCollidableInferface(this), this, graphics)
        nothing
end


function setBasicColor(this::GDGameLayer, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBasicColorP(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1], basicColor)
        nothing
end


function setBackgroundBasicColor(this::GDGameLayer, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBackgroundBasicColorP(this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1], basicColor)
        nothing
end


function setText(this::GDGameLayer, value::Signed)
        AllBinary.setText(this, jstr(value))
        nothing
end


function setText(this::GDGameLayer, text::Union{Nothing,AbstractString})
        local textInterface = ((this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]))
        if text == nothing
            AllBinary.setTextWithOnMeasure(textInterface, this.stringUtil.EMPTY_STRING, this.textChangeListener_pGDGameLayer)
        else
            AllBinary.setTextWithOnMeasure(textInterface, text, this.textChangeListener_pGDGameLayer)
        end
        nothing
end


function onMeasure(this::GDGameLayer)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function Text(this::GDGameLayer)
        local textInterface = ((this.initIndexedAnimationInterfaceArrayP[(0 % Int32) + 1]))
        return AllBinary.getText(textInterface)
end


function getDimensionalBehavior(this::GDGameLayer)
        return this.dimensionalBehavior_pGDGameLayer
end


function setValue(this::GDGameLayer, value)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function Value(this::GDGameLayer)
        throw(jNewException("RuntimeException", ""))
end


function toStringAppend(this::GDGameLayer, stringBuffer::jOverloadType(:StringMaker))
        jSuperInvoke(AllBinary.toStringAppend, MultiPlayerGameLayer, this, stringBuffer)
        if this.dimensionalBehavior_pGDGameLayer !== nothing
            AllBinary.toString(AllBinary.getAnimationBehavior(this.dimensionalBehavior_pGDGameLayer), this.gdObject, stringBuffer)
        end
        AllBinary.append(stringBuffer, AllBinary.toString(this.gdObject))
        nothing
end


function toString(this::GDGameLayer)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.toStringAppend(this, stringBuffer)
        return AllBinary.toString(stringBuffer)
end

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MoveProcessor <: JObject
    gameLayer_pMoveProcessor::Any
    jOuter::Any
    MoveProcessor() = new(nothing, jCurrentOuter())
end


function initFieldsMoveProcessor(this::MoveProcessor)
        
    nothing
end
    

function initMoveProcessor(this::MoveProcessor, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:Processor, this)
        initFieldsMoveProcessor(this)
            this.gameLayer_pMoveProcessor = gameLayer
        nothing
end

function newMoveProcessor(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(MoveProcessor)
    this = MoveProcessor()
    initMoveProcessor(this, gameLayer)
    this
end
    

function processt(this::MoveProcessor, timeDelta)
            AllBinary.move(this.gameLayer_pMoveProcessor)
        nothing
end

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MoveAndUpdateProcessor <: JObject
    gameLayer_pMoveAndUpdateProcessor::Any
    jOuter::Any
    MoveAndUpdateProcessor() = new(nothing, jCurrentOuter())
end


function initFieldsMoveAndUpdateProcessor(this::MoveAndUpdateProcessor)
        
    nothing
end
    

function initMoveAndUpdateProcessor(this::MoveAndUpdateProcessor, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:Processor, this)
        initFieldsMoveAndUpdateProcessor(this)
            this.gameLayer_pMoveAndUpdateProcessor = gameLayer
        nothing
end

function newMoveAndUpdateProcessor(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(MoveAndUpdateProcessor)
    this = MoveAndUpdateProcessor()
    initMoveAndUpdateProcessor(this, gameLayer)
    this
end
    

function processt(this::MoveAndUpdateProcessor, timeDelta)
            AllBinary.move(this.gameLayer_pMoveAndUpdateProcessor)
            AllBinary.updateGDObject(this.gameLayer_pMoveAndUpdateProcessor, timeDelta)
        nothing
end

#    private float lastScaleY = 1;
# extends TextChangeListener: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDTextChangeListener <: JObject
    gameLayer_pGDTextChangeListener::Any
    jOuter::Any
    GDTextChangeListener() = new(nothing, jCurrentOuter())
end


function initFieldsGDTextChangeListener(this::GDTextChangeListener)
        
    nothing
end
    

function initGDTextChangeListener(this::GDTextChangeListener, gameLayer::jOverloadType(:GDGameLayer))
        jInitBase(:TextChangeListener, this)
        initFieldsGDTextChangeListener(this)
            this.gameLayer_pGDTextChangeListener = gameLayer
        nothing
end

function newGDTextChangeListener(gameLayer::jOverloadType(:GDGameLayer))
    initializeJavaClass(GDTextChangeListener)
    this = GDTextChangeListener()
    initGDTextChangeListener(this, gameLayer)
    this
end
    

function onMeasure(this::GDTextChangeListener)
            AllBinary.onMeasure(this.gameLayer_pGDTextChangeListener)
        nothing
end

