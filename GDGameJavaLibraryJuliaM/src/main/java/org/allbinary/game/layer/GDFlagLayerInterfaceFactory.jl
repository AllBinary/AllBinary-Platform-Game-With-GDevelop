#=
  
  To change this template, choose Tools | Templates 
  and open the template in the editor.  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.LayerInterfaceFactoryInterface
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces GDFlagLayerInterfaceFactory LayerInterfaceFactoryInterface

mutable struct GDFlagLayerInterfaceFactory <: JObject
    logUtil::Any
    index_pGDFlagLayerInterfaceFactory::Int32
    GDFlagLayerInterfaceFactory() = new(nothing, Int32(0))
end

const GDFlagLayerInterfaceFactory_instanceValue = Ref{Any}(nothing)
const GDFlagLayerInterfaceFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDFlagLayerInterfaceFactory})
    if !GDFlagLayerInterfaceFactory_instanceSet[]
        GDFlagLayerInterfaceFactory_instanceSet[] = true
        GDFlagLayerInterfaceFactory_instanceValue[] = AllBinary.newGDFlagLayerInterfaceFactory()
    end
    GDFlagLayerInterfaceFactory_instanceValue[]
end
function staticSet_instance(::Type{GDFlagLayerInterfaceFactory}, value)
    GDFlagLayerInterfaceFactory_instanceSet[] = true
    GDFlagLayerInterfaceFactory_instanceValue[] = value
end
const GDFlagLayerInterfaceFactory_NAMEValue = Ref{Any}(nothing)
const GDFlagLayerInterfaceFactory_NAMESet = Ref(false)
function staticGet_NAME(::Type{GDFlagLayerInterfaceFactory})
    if !GDFlagLayerInterfaceFactory_NAMESet[]
        GDFlagLayerInterfaceFactory_NAMESet[] = true
        GDFlagLayerInterfaceFactory_NAMEValue[] = "GDFlagLayerInterfaceFactory"
    end
    GDFlagLayerInterfaceFactory_NAMEValue[]
end
function staticSet_NAME(::Type{GDFlagLayerInterfaceFactory}, value)
    GDFlagLayerInterfaceFactory_NAMESet[] = true
    GDFlagLayerInterfaceFactory_NAMEValue[] = value
end

function initFieldsGDFlagLayerInterfaceFactory(this::GDFlagLayerInterfaceFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.index_pGDFlagLayerInterfaceFactory = (0 % Int32)
    nothing
end


function getInstance(::Type{GDFlagLayerInterfaceFactory})
        return staticGet_instance(GDFlagLayerInterfaceFactory)
end


function initGDFlagLayerInterfaceFactory(this::GDFlagLayerInterfaceFactory)
        initFieldsGDFlagLayerInterfaceFactory(this)
        nothing
        nothing
end

function newGDFlagLayerInterfaceFactory()
    initializeJavaClass(GDFlagLayerInterfaceFactory)
    this = GDFlagLayerInterfaceFactory()
    initGDFlagLayerInterfaceFactory(this)
    this
end


function getNextInstance(this::GDFlagLayerInterfaceFactory, hashtable::jOverloadType(:ABHashtable), x, y, z)
        local gameLayerList = AllBinary.newBasicArrayListD()
        local gameLayerDestroyedList = AllBinary.newBasicArrayListD()
        local behaviorList = AllBinary.newBasicArrayListD()
        local groupInterface = Any[]
        local animationInterfaceFactoryInterfaceArray = Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)]
        local proceduralAnimationInterfaceFactoryInterfaceArray = Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)]
        local layerInfo = staticGet_SINGLETON(RectangleFactory)
        local rectangleArrayOfArrays = staticGet_ARRAY_OF_ARRAYS(RectangleFactory)
        local gameLayerFactory = AllBinary.newGDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, AllBinary.getInstance(GDRotationBehaviorFactory), false)
        local gdObject = AllBinary.newGDObject((0 % Int32), (0 % Int32), staticGet_NAME(GDFlagLayerInterfaceFactory), AllBinary.getInstance(StringUtil).EMPTY_STRING)
        AllBinary.set(gdObject, AllBinary.getInstance(StringUtil).EMPTY_STRING, x, y, z)
        local layer = AllBinary.create(gameLayerFactory, -(1 % Int32), staticGet_NAME(GDFlagLayerInterfaceFactory), gdObject, 0.0f0, 0.0f0, AllBinary.newGDConditionWithGroupActions())
        AllBinary.setAllBinaryGameLayerManager(layer, (AllBinary.get(hashtable, staticGet_ID(AllBinaryGameLayerManager))))
        return layer
end

