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

mutable struct GDObjectFactory <: JObject
    GDObjectFactory() = new()
end


function initFieldsGDObjectFactory(this::GDObjectFactory)
    nothing
end

function initGDObjectFactory(this::GDObjectFactory)
    initFieldsGDObjectFactory(this)
end

function newGDObjectFactory()
    this = GDObjectFactory()
    initGDObjectFactory(this)
    this
end


function get(this::GDObjectFactory, width, height, name)
        throw(jNewException("RuntimeException", ""))
end

