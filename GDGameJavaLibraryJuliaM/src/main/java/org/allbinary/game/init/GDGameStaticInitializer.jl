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
# package org.allbinary.game.init
# java-import org.allbinary.game.resource.ResourceInitialization

# extends CommonGameInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameStaticInitializer <: JObject
    GDGameStaticInitializer() = new()
end


function initFieldsGDGameStaticInitializer(this::GDGameStaticInitializer)
    nothing
end


function initGDGameStaticInitializer(this::GDGameStaticInitializer, resourceInitializationArray, portion)
        jInitBase(:CommonGameInitialization, this, resourceInitializationArray, portion)
        nothing
end

function newGDGameStaticInitializer(resourceInitializationArray, portion)
    initializeJavaClass(GDGameStaticInitializer)
    this = GDGameStaticInitializer()
    initGDGameStaticInitializer(this, resourceInitializationArray, portion)
    this
end


function initGame(this::GDGameStaticInitializer)
        nothing
        nothing
end

