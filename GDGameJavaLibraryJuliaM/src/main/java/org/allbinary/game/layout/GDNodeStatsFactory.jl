#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import org.allbinary.logic.string.StringMaker

# extends BaseGDNodeStats: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDNodeStatsFactory <: JObject
    callCountGDNodeStats_pGDNodeStatsFactory::Any
    callStackGDNodeStats_pGDNodeStatsFactory::Any
    GDNodeStatsFactory() = new(nothing, nothing)
end

const GDNodeStatsFactory_instanceValue = Ref{Any}(nothing)
const GDNodeStatsFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDNodeStatsFactory})
    if !GDNodeStatsFactory_instanceSet[]
        GDNodeStatsFactory_instanceSet[] = true
        GDNodeStatsFactory_instanceValue[] = AllBinary.newBaseGDNodeStats()
    end
    GDNodeStatsFactory_instanceValue[]
end
function staticSet_instance(::Type{GDNodeStatsFactory}, value)
    GDNodeStatsFactory_instanceSet[] = true
    GDNodeStatsFactory_instanceValue[] = value
end

function initFieldsGDNodeStatsFactory(this::GDNodeStatsFactory)
    this.callCountGDNodeStats_pGDNodeStatsFactory = AllBinary.newCallCountGDNodeStats()
    this.callStackGDNodeStats_pGDNodeStatsFactory = AllBinary.newCallStackGDNodeStats()
    nothing
end

function initGDNodeStatsFactory(this::GDNodeStatsFactory)
    jInitBase(:BaseGDNodeStats, this)
    initFieldsGDNodeStatsFactory(this)
end

function newGDNodeStatsFactory()
    this = GDNodeStatsFactory()
    initGDNodeStatsFactory(this)
    this
end


function getInstance(::Type{GDNodeStatsFactory})
        return staticGet_instance(GDNodeStatsFactory)
end


function reset(this::GDNodeStatsFactory)
        AllBinary.reset(this.callCountGDNodeStats_pGDNodeStatsFactory)
        AllBinary.reset(this.callStackGDNodeStats_pGDNodeStatsFactory)
        nothing
end


function push(this::GDNodeStatsFactory, index, name)
        AllBinary.push(this.callCountGDNodeStats_pGDNodeStatsFactory, index, name)
        AllBinary.push(this.callStackGDNodeStats_pGDNodeStatsFactory, index, name)
        nothing
end


function log(this::GDNodeStatsFactory, stringBuilder::jOverloadType(:StringMaker), anyType)
        AllBinary.log(this.callCountGDNodeStats_pGDNodeStatsFactory, stringBuilder)
        AllBinary.log(this.callStackGDNodeStats_pGDNodeStatsFactory, stringBuilder, anyType)
        nothing
end

