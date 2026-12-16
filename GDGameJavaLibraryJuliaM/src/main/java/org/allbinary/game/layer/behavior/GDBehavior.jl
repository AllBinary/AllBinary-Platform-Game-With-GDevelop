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

mutable struct GDBehavior <: JObject
    GDBehavior() = new()
end


function initFieldsGDBehavior(this::GDBehavior)
    nothing
end

function initGDBehavior(this::GDBehavior)
    initFieldsGDBehavior(this)
end

function newGDBehavior()
    this = GDBehavior()
    initGDBehavior(this)
    this
end


function process(this::GDBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics))
        return false
end

