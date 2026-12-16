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
# java-import org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization

# extends BasicBuildGameInitializerFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameStaticInitializerFactory <: JObject
    GDGameStaticInitializerFactory() = new()
end

const GDGameStaticInitializerFactory_STATICValue = Ref{Any}(nothing)
const GDGameStaticInitializerFactory_STATICSet = Ref(false)
function staticGet_STATIC(::Type{GDGameStaticInitializerFactory})
    if !GDGameStaticInitializerFactory_STATICSet[]
        GDGameStaticInitializerFactory_STATICSet[] = true
        GDGameStaticInitializerFactory_STATICValue[] = AllBinary.newJ2MEGDGameStaticInitializer(Any[AllBinary.newGDGameJ2MEEarlyResourceInitialization(), AllBinary.newGDGameResourceInitialization(), AllBinary.newGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), AllBinary.newGDGameJ2MEAnimationInterfaceFactoryResourceInitialization()], (15 % Int32))
    end
    GDGameStaticInitializerFactory_STATICValue[]
end
function staticSet_STATIC(::Type{GDGameStaticInitializerFactory}, value)
    GDGameStaticInitializerFactory_STATICSet[] = true
    GDGameStaticInitializerFactory_STATICValue[] = value
end

function initFieldsGDGameStaticInitializerFactory(this::GDGameStaticInitializerFactory)
    nothing
end

function initGDGameStaticInitializerFactory(this::GDGameStaticInitializerFactory)
    jInitBase(:BasicBuildGameInitializerFactory, this)
    initFieldsGDGameStaticInitializerFactory(this)
end

function newGDGameStaticInitializerFactory()
    this = GDGameStaticInitializerFactory()
    initGDGameStaticInitializerFactory(this)
    this
end


function getInstance(this::GDGameStaticInitializerFactory)
        return staticGet_STATIC(GDGameStaticInitializerFactory)
end

