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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.NullRunnable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDNodes <: JObject
    runnableList::Any
    GDNodes() = new(nothing)
end


function initFieldsGDNodes(this::GDNodes)
    this.runnableList = AllBinary.newBasicArrayListD()
    nothing
end

function initGDNodes(this::GDNodes)
    initFieldsGDNodes(this)
end

function newGDNodes()
    this = GDNodes()
    initGDNodes(this)
    this
end


function process(this::GDNodes)
        local gdNode = nothing
        local size2::Int32 = AllBinary.size(this.runnableList)
        let
            local index::Int32 = (0 % Int32)
            while index < size2
            try
            gdNode = (AllBinary.get(this.runnableList, index))
            AllBinary.run(gdNode.currentRunnable)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function clear(this::GDNodes)
        local gdNode = nothing
        local size2::Int32 = AllBinary.size(this.runnableList)
        let
            local index::Int32 = (0 % Int32)
            while index < size2
            try
            gdNode = (AllBinary.get(this.runnableList, index))
            gdNode.currentRunnable = AllBinary.getInstance(NullRunnable)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

