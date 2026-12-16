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
# package org.allbinary.game.canvas
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ArrayUtil

mutable struct GDGlobals <: JObject
    nullUtil::Any
    arrayUtil::Any
    groupFactory::Any
    commonStrings::Any
    GDGlobals() = new(nothing, nothing, nothing, nothing)
end


function initFieldsGDGlobals(this::GDGlobals)
    this.nullUtil = AllBinary.getInstance(NullUtil)
    this.arrayUtil = AllBinary.getInstance(ArrayUtil)
    this.groupFactory = AllBinary.getInstance(GroupFactory)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initGDGlobals(this::GDGlobals)
    initFieldsGDGlobals(this)
end

function newGDGlobals()
    this = GDGlobals()
    initGDGlobals(this)
    this
end

