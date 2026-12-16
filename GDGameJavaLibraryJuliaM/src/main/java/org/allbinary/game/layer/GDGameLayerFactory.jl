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
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.view.ViewPosition

mutable struct GDGameLayerFactory <: JObject
    logUtil::Any
    behaviorList::Any
    groupInterface::Any
    animationInterfaceFactoryInterfaceArray::Any
    proceduralAnimationInterfaceFactoryInterfaceArray::Any
    layerInfo::Any
    rectangleArrayOfArrays::Any
    animationBehaviorFactory::Any
    gameLayerList::Any
    gameLayerDestroyedList::Any
    resetAnimationBehavior::Bool
    GDGameLayerFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false)
end


function initFieldsGDGameLayerFactory(this::GDGameLayerFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    
    
    
    
    nothing
end


function initGDGameLayerFactory(this::GDGameLayerFactory, gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), groupInterface, behaviorList::jOverloadType(:BasicArrayList), animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, animationBehaviorFactory::jOverloadType(:GDAnimationBehaviorBaseFactory), resetAnimationBehavior)
        initFieldsGDGameLayerFactory(this)
        this.groupInterface = groupInterface
        this.behaviorList = behaviorList
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        this.layerInfo = layerInfo
        this.rectangleArrayOfArrays = rectangleArrayOfArrays
        this.animationBehaviorFactory = animationBehaviorFactory
        this.gameLayerList = gameLayerList
        this.gameLayerDestroyedList = gameLayerDestroyedList
        this.resetAnimationBehavior = resetAnimationBehavior
        nothing
end

function newGDGameLayerFactory(gameLayerList::jOverloadType(:BasicArrayList), gameLayerDestroyedList::jOverloadType(:BasicArrayList), groupInterface, behaviorList::jOverloadType(:BasicArrayList), animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo::jOverloadType(:Rectangle), rectangleArrayOfArrays, animationBehaviorFactory::jOverloadType(:GDAnimationBehaviorBaseFactory), resetAnimationBehavior)
    initializeJavaClass(GDGameLayerFactory)
    this = GDGameLayerFactory()
    initGDGameLayerFactory(this, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior)
    this
end


function create(this::GDGameLayerFactory, layoutIndex, name, gdObject::jOverloadType(:GDObject), scaleX, scaleY, collidableBehavior::jOverloadType(:GDConditionWithGroupActions))
        if !jStartsWith(name, gdObject.name)
            local animationName = (jArrayLength(this.animationInterfaceFactoryInterfaceArray) > (0 % Int32) ? AllBinary.toString(this.animationInterfaceFactoryInterfaceArray[(0 % Int32) + 1]) : "empty")
            AllBinary.put(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), name), " GDObject name: "), gdObject.name), " animationInterfaceFactoryInterfaceArray size: "), jArrayLength(this.animationInterfaceFactoryInterfaceArray)), " animationInterfaceFactoryInterfaceArray[0]: "), animationName)), this, "create", jNewException("Exception", ""))
        end
        local rectangle = AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, jNarrow(Int32, (AllBinary.getWidth(this.layerInfo) * scaleX)), jNarrow(Int32, (AllBinary.getHeight(this.layerInfo) * scaleY)))
        AllBinary.updateScale(gdObject, scaleX, scaleY)
        local gameLayer = AllBinary.newGDGameLayer(AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32)), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, AllBinary.newVelocityProperties((9600 % Int32), (9600 % Int32)), staticGet_REMOTE_INFO(RemoteInfo), this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, AllBinary.getInstanceD(ViewPosition), gdObject, AllBinary.create(this.animationBehaviorFactory), this.resetAnimationBehavior)
        return gameLayer
end

