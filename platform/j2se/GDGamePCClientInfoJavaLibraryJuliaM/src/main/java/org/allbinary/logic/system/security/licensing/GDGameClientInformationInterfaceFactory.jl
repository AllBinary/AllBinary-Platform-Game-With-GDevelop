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
# package org.allbinary.logic.system.security.licensing

# extends ClientInformationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameClientInformationInterfaceFactory <: JObject
    GDGameClientInformationInterfaceFactory() = new()
end

const GDGameClientInformationInterfaceFactory_instanceValue = Ref{Any}(nothing)
const GDGameClientInformationInterfaceFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGameClientInformationInterfaceFactory})
    if !GDGameClientInformationInterfaceFactory_instanceSet[]
        GDGameClientInformationInterfaceFactory_instanceSet[] = true
        GDGameClientInformationInterfaceFactory_instanceValue[] = AllBinary.newGDGameClientInformationInterfaceFactory()
    end
    GDGameClientInformationInterfaceFactory_instanceValue[]
end
function staticSet_instance(::Type{GDGameClientInformationInterfaceFactory}, value)
    GDGameClientInformationInterfaceFactory_instanceSet[] = true
    GDGameClientInformationInterfaceFactory_instanceValue[] = value
end

function initFieldsGDGameClientInformationInterfaceFactory(this::GDGameClientInformationInterfaceFactory)
    nothing
end

function initGDGameClientInformationInterfaceFactory(this::GDGameClientInformationInterfaceFactory)
    jInitBase(:ClientInformationFactory, this)
    initFieldsGDGameClientInformationInterfaceFactory(this)
end

function newGDGameClientInformationInterfaceFactory()
    this = GDGameClientInformationInterfaceFactory()
    initGDGameClientInformationInterfaceFactory(this)
    this
end


function getFactoryInstance(::Type{GDGameClientInformationInterfaceFactory})
        return staticGet_instance(GDGameClientInformationInterfaceFactory)
end


function getInstance(this::GDGameClientInformationInterfaceFactory)
        return staticGet_instance(GDGamePCClientInformation)
end

