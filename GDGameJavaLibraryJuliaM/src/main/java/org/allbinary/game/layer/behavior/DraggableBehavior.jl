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
# package org.allbinary.game.layer.behavior
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.util.BasicArrayList

# extends GDBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DraggableBehavior <: JObject
    DraggableBehavior() = new()
end

const DraggableBehavior_instanceValue = Ref{Any}(nothing)
const DraggableBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{DraggableBehavior})
    if !DraggableBehavior_instanceSet[]
        DraggableBehavior_instanceSet[] = true
        DraggableBehavior_instanceValue[] = AllBinary.newDraggableBehavior()
    end
    DraggableBehavior_instanceValue[]
end
function staticSet_instance(::Type{DraggableBehavior}, value)
    DraggableBehavior_instanceSet[] = true
    DraggableBehavior_instanceValue[] = value
end

function initFieldsDraggableBehavior(this::DraggableBehavior)
    nothing
end


function getInstance(::Type{DraggableBehavior})
        return staticGet_instance(DraggableBehavior)
end


function initDraggableBehavior(this::DraggableBehavior)
        jInitBase(:GDBehavior, this)
        initFieldsDraggableBehavior(this)
        nothing
        nothing
end

function newDraggableBehavior()
    initializeJavaClass(DraggableBehavior)
    this = DraggableBehavior()
    initDraggableBehavior(this)
    this
end


function process(this::DraggableBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics))
        return false
end

