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
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.util.BasicArrayListUtil

# extends GDGameLayerFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullGDGameLayerFactory <: JObject
    NullGDGameLayerFactory() = new()
end

const NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYValue = Ref{Any}(nothing)
const NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYSet = Ref(false)
function staticGet_NULL_GD_GAME_LAYER_FACTORY(::Type{NullGDGameLayerFactory})
    if !NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYSet[]
        NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYSet[] = true
        NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYValue[] = AllBinary.newNullGDGameLayerFactory()
    end
    NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYValue[]
end
function staticSet_NULL_GD_GAME_LAYER_FACTORY(::Type{NullGDGameLayerFactory}, value)
    NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYSet[] = true
    NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORYValue[] = value
end

function initFieldsNullGDGameLayerFactory(this::NullGDGameLayerFactory)
    nothing
end


function initNullGDGameLayerFactory(this::NullGDGameLayerFactory)
        jInitBase(:GDGameLayerFactory, this, AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)), AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)), AllBinary.getInstance(GroupFactory).NULL_GROUP_ARRAY, AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)), Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)], Any[AllBinary.getFactoryInstance(NullRotationAnimationFactory)], staticGet_SINGLETON(RectangleFactory), staticGet_ARRAY_OF_ARRAYS(RectangleFactory), AllBinary.getInstance(GDRotationBehaviorFactory), false)
        nothing
end

function newNullGDGameLayerFactory()
    initializeJavaClass(NullGDGameLayerFactory)
    this = NullGDGameLayerFactory()
    initNullGDGameLayerFactory(this)
    this
end


function create(this::NullGDGameLayerFactory, gdObject::jOverloadType(:GDObject))
        throw(jNewException("RuntimeException", ""))
end

