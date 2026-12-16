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
# package org.allbinary.game.resource
# java-import org.allbinary.game.init.GDGameResourceInitialization

# extends GDGameResourceInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameJ2MEResourceInitialization <: JObject
    GDGameJ2MEResourceInitialization() = new()
end


function initFieldsGDGameJ2MEResourceInitialization(this::GDGameJ2MEResourceInitialization)
    nothing
end

function initGDGameJ2MEResourceInitialization(this::GDGameJ2MEResourceInitialization)
    jInitBase(:GDGameResourceInitialization, this)
    initFieldsGDGameJ2MEResourceInitialization(this)
end

function newGDGameJ2MEResourceInitialization()
    this = GDGameJ2MEResourceInitialization()
    initGDGameJ2MEResourceInitialization(this)
    this
end


function init(this::GDGameJ2MEResourceInitialization)
        jSuperInvoke(AllBinary.init, GDGameResourceInitialization, this)
        nothing
end

