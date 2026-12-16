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
# package org.allbinary.game.gd.input
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.input.mapping.GameInputMapping

mutable struct GDGameGameInputMappingFactory <: JObject
    gameInputMappingArray_pGDGameGameInputMappingFactory::Any
    GDGameGameInputMappingFactory() = new(nothing)
end

const GDGameGameInputMappingFactory_SINGLETONValue = Ref{Any}(nothing)
const GDGameGameInputMappingFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{GDGameGameInputMappingFactory})
    if !GDGameGameInputMappingFactory_SINGLETONSet[]
        GDGameGameInputMappingFactory_SINGLETONSet[] = true
        GDGameGameInputMappingFactory_SINGLETONValue[] = AllBinary.newGDGameGameInputMappingFactory()
    end
    GDGameGameInputMappingFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{GDGameGameInputMappingFactory}, value)
    GDGameGameInputMappingFactory_SINGLETONSet[] = true
    GDGameGameInputMappingFactory_SINGLETONValue[] = value
end

function initFieldsGDGameGameInputMappingFactory(this::GDGameGameInputMappingFactory)
    this.gameInputMappingArray_pGDGameGameInputMappingFactory = jNewArray(Any, (7 % Int32), nothing)
    nothing
end


function getInstance(::Type{GDGameGameInputMappingFactory})
        return staticGet_SINGLETON(GDGameGameInputMappingFactory)
end


function initGDGameGameInputMappingFactory(this::GDGameGameInputMappingFactory)
        initFieldsGDGameGameInputMappingFactory(this)
        local gameKeyFactory = AllBinary.getInstance(GameKeyFactory)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(0 % Int32) + 1] = AllBinary.newGameInputMapping("Fire", gameKeyFactory.KEY_NUM1)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(1 % Int32) + 1] = AllBinary.newGameInputMapping("Up", gameKeyFactory.UP)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(2 % Int32) + 1] = AllBinary.newGameInputMapping("Left", gameKeyFactory.LEFT)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(3 % Int32) + 1] = AllBinary.newGameInputMapping("Right", gameKeyFactory.RIGHT)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(4 % Int32) + 1] = AllBinary.newGameInputMapping("Down", gameKeyFactory.DOWN)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(5 % Int32) + 1] = AllBinary.newGameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3)
        this.gameInputMappingArray_pGDGameGameInputMappingFactory[(6 % Int32) + 1] = AllBinary.newGameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0)
        nothing
end

function newGDGameGameInputMappingFactory()
    initializeJavaClass(GDGameGameInputMappingFactory)
    this = GDGameGameInputMappingFactory()
    initGDGameGameInputMappingFactory(this)
    this
end


function get(this::GDGameGameInputMappingFactory)
        return this.gameInputMappingArray_pGDGameGameInputMappingFactory
end

