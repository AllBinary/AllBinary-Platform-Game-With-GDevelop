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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.util.BasicArrayList

# extends GDBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingBehavior <: JObject
    PathFindingBehavior() = new()
end

const PathFindingBehavior_instanceValue = Ref{Any}(nothing)
const PathFindingBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{PathFindingBehavior})
    if !PathFindingBehavior_instanceSet[]
        PathFindingBehavior_instanceSet[] = true
        PathFindingBehavior_instanceValue[] = AllBinary.newPathFindingBehavior()
    end
    PathFindingBehavior_instanceValue[]
end
function staticSet_instance(::Type{PathFindingBehavior}, value)
    PathFindingBehavior_instanceSet[] = true
    PathFindingBehavior_instanceValue[] = value
end

function initFieldsPathFindingBehavior(this::PathFindingBehavior)
    nothing
end


function getInstance(::Type{PathFindingBehavior})
        return staticGet_instance(PathFindingBehavior)
end


function initPathFindingBehavior(this::PathFindingBehavior)
        jInitBase(:GDBehavior, this)
        initFieldsPathFindingBehavior(this)
        nothing
        nothing
end

function newPathFindingBehavior()
    initializeJavaClass(PathFindingBehavior)
    this = PathFindingBehavior()
    initPathFindingBehavior(this)
    this
end


function process(this::PathFindingBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics))
        local gameLayer = (AllBinary.get(gameLayerList, index))
        local gdObject = gameLayer.gdObject
        if gdObject === nothing
            return false
        end
        return false
end


function setTarget(this::PathFindingBehavior, sourceGameLayer::jOverloadType(:GDGameLayer), targetGameLayer::jOverloadType(:GDGameLayer), x, y)
        AllBinary.setAllBinaryGameLayerManager(targetGameLayer, sourceGameLayer.allBinaryGameLayerManagerP)
        local pathFindingLayerInterface = ((sourceGameLayer))
        AllBinary.setTarget(pathFindingLayerInterface, (targetGameLayer))
        nothing
end

