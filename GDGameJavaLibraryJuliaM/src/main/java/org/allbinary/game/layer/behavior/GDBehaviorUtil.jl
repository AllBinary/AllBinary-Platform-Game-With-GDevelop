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
# package org.allbinary.game.layer.behavior

mutable struct GDBehaviorUtil <: JObject
    PATHFINDING_BEHAVIOR_INDEX::Int32
    DRAGGABLE_BEHAVIOR_INDEX::Int32
    PHYSICS2_BEHAVIOR_INDEX::Int32
    TOPDOWNMOVEMENT_BEHAVIOR_INDEX::Int32
    SPRITEPROJECTION_BEHAVIOR_INDEX::Int32
    MAX::Int32
    GDBehaviorUtil() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0))
end

const GDBehaviorUtil_instanceValue = Ref{Any}(nothing)
const GDBehaviorUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GDBehaviorUtil})
    initializeJavaClass(GDBehaviorUtil)
    if !GDBehaviorUtil_instanceSet[]
        GDBehaviorUtil_instanceSet[] = true
        GDBehaviorUtil_instanceValue[] = AllBinary.newGDBehaviorUtil()
    end
    GDBehaviorUtil_instanceValue[]
end
function staticSet_instance(::Type{GDBehaviorUtil}, value)
    initializeJavaClass(GDBehaviorUtil)
    GDBehaviorUtil_instanceSet[] = true
    GDBehaviorUtil_instanceValue[] = value
end
const GDBehaviorUtil_javaInit = JClassInit()
function initializeJavaClass(::Type{GDBehaviorUtil})
    GDBehaviorUtil_javaInit.state[] == 2 && return nothing
    jInitialize!(GDBehaviorUtil_javaInit, GDBehaviorUtil) do
        GDBehaviorUtil_instanceValue[] = nothing
        GDBehaviorUtil_instanceSet[] = true
        GDBehaviorUtil_instanceValue[] = AllBinary.newGDBehaviorUtil()
    end
    nothing
end


function initFieldsGDBehaviorUtil(this::GDBehaviorUtil)
    this.PATHFINDING_BEHAVIOR_INDEX = (0 % Int32)
    this.DRAGGABLE_BEHAVIOR_INDEX = (1 % Int32)
    this.PHYSICS2_BEHAVIOR_INDEX = (2 % Int32)
    this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = this.PHYSICS2_BEHAVIOR_INDEX + (1 % Int32)
    this.SPRITEPROJECTION_BEHAVIOR_INDEX = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + (1 % Int32)
    this.MAX = this.SPRITEPROJECTION_BEHAVIOR_INDEX + (1 % Int32)
    nothing
end

function initGDBehaviorUtil(this::GDBehaviorUtil)
    initFieldsGDBehaviorUtil(this)
end

function newGDBehaviorUtil()
    initializeJavaClass(GDBehaviorUtil)
    this = GDBehaviorUtil()
    initGDBehaviorUtil(this)
    this
end


function getInstance(::Type{GDBehaviorUtil})
        initializeJavaClass(GDBehaviorUtil)
        return staticGet_instance(GDBehaviorUtil)
end


function getInstance(this::GDBehaviorUtil, index)
        if index == this.PATHFINDING_BEHAVIOR_INDEX
            return AllBinary.getInstance(PathFindingBehavior)
        elseif index == this.DRAGGABLE_BEHAVIOR_INDEX
            return AllBinary.getInstance(DraggableBehavior)
        else
            throw(jNewException("RuntimeException"))
        end
end

