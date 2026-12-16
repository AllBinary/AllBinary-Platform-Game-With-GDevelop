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
# package org.allbinary.game.layer.special
# java-import org.allbinary.game.layer.CollidableCompositeLayer

mutable struct TempGameLayerUtil <: JObject
    gameLayerArray::Any
    TempGameLayerUtil() = new(nothing)
end

const TempGameLayerUtil_instanceValue = Ref{Any}(nothing)
const TempGameLayerUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{TempGameLayerUtil})
    if !TempGameLayerUtil_instanceSet[]
        TempGameLayerUtil_instanceSet[] = true
        TempGameLayerUtil_instanceValue[] = AllBinary.newTempGameLayerUtil()
    end
    TempGameLayerUtil_instanceValue[]
end
function staticSet_instance(::Type{TempGameLayerUtil}, value)
    TempGameLayerUtil_instanceSet[] = true
    TempGameLayerUtil_instanceValue[] = value
end

function initFieldsTempGameLayerUtil(this::TempGameLayerUtil)
    this.gameLayerArray = jNewArray(Any, (5 % Int32), nothing)
    nothing
end

function initTempGameLayerUtil(this::TempGameLayerUtil)
    initFieldsTempGameLayerUtil(this)
end

function newTempGameLayerUtil()
    this = TempGameLayerUtil()
    initTempGameLayerUtil(this)
    this
end


function getInstance(::Type{TempGameLayerUtil})
        return staticGet_instance(TempGameLayerUtil)
end


function clear(this::TempGameLayerUtil)
        let
            local index::Int32 = (0 % Int32)
            while index < (5 % Int32)
            try
            this.gameLayerArray[index + 1] = nothing
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function clear2(this::TempGameLayerUtil)
        AllBinary.clear(this)
        nothing
end

