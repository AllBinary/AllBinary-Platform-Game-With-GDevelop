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
# java-import org.allbinary.game.resource.ResourceInitialization

# extends ResourceInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameJ2MEEarlyResourceInitialization <: JObject
    GDGameJ2MEEarlyResourceInitialization() = new()
end


function initFieldsGDGameJ2MEEarlyResourceInitialization(this::GDGameJ2MEEarlyResourceInitialization)
    nothing
end

function initGDGameJ2MEEarlyResourceInitialization(this::GDGameJ2MEEarlyResourceInitialization)
    jInitBase(:ResourceInitialization, this)
    initFieldsGDGameJ2MEEarlyResourceInitialization(this)
end

function newGDGameJ2MEEarlyResourceInitialization()
    this = GDGameJ2MEEarlyResourceInitialization()
    initGDGameJ2MEEarlyResourceInitialization(this)
    this
end


function init(this::GDGameJ2MEEarlyResourceInitialization)
        jSuperInvoke(AllBinary.init, ResourceInitialization, this)
        nothing
end

