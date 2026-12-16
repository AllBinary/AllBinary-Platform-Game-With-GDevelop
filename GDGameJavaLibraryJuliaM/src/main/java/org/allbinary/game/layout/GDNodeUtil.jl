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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDNodeUtil <: JObject
    NULL_GDNODE::Any
    gdNodesList::Any
    GDNodeUtil() = new(nothing, nothing)
end

const GDNodeUtil_instanceValue = Ref{Any}(nothing)
const GDNodeUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GDNodeUtil})
    if !GDNodeUtil_instanceSet[]
        GDNodeUtil_instanceSet[] = true
        GDNodeUtil_instanceValue[] = AllBinary.newGDNodeUtil()
    end
    GDNodeUtil_instanceValue[]
end
function staticSet_instance(::Type{GDNodeUtil}, value)
    GDNodeUtil_instanceSet[] = true
    GDNodeUtil_instanceValue[] = value
end

function initFieldsGDNodeUtil(this::GDNodeUtil)
    this.NULL_GDNODE = AllBinary.newGDNode(staticGet_MIN_VALUE(Integer))
    this.gdNodesList = AllBinary.newBasicArrayListD()
    nothing
end

function initGDNodeUtil(this::GDNodeUtil)
    initFieldsGDNodeUtil(this)
end

function newGDNodeUtil()
    this = GDNodeUtil()
    initGDNodeUtil(this)
    this
end


function getInstance(::Type{GDNodeUtil})
        return staticGet_instance(GDNodeUtil)
end


function getOrCreateInstance(this::GDNodeUtil, index)
        while index > AllBinary.size(this.gdNodesList) - (1 % Int32)
            AllBinary.add(this.gdNodesList, AllBinary.newGDNodes())
        end
        return (AllBinary.get(this.gdNodesList, index))
end

