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
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.game.canvas.GDGameSoftwareInfo

# extends AbeClientInformation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGamePCClientInformation <: JObject
    GDGamePCClientInformation() = new()
end

const GDGamePCClientInformation_instanceValue = Ref{Any}(nothing)
const GDGamePCClientInformation_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGamePCClientInformation})
    if !GDGamePCClientInformation_instanceSet[]
        GDGamePCClientInformation_instanceSet[] = true
        GDGamePCClientInformation_instanceValue[] = AllBinary.newGDGamePCClientInformation()
    end
    GDGamePCClientInformation_instanceValue[]
end
function staticSet_instance(::Type{GDGamePCClientInformation}, value)
    GDGamePCClientInformation_instanceSet[] = true
    GDGamePCClientInformation_instanceValue[] = value
end
const GDGamePCClientInformation_PC_DESCValue = Ref{Any}(nothing)
const GDGamePCClientInformation_PC_DESCSet = Ref(false)
function staticGet_PC_DESC(::Type{GDGamePCClientInformation})
    if !GDGamePCClientInformation_PC_DESCSet[]
        GDGamePCClientInformation_PC_DESCSet[] = true
        GDGamePCClientInformation_PC_DESCValue[] = "PC"
    end
    GDGamePCClientInformation_PC_DESCValue[]
end
function staticSet_PC_DESC(::Type{GDGamePCClientInformation}, value)
    GDGamePCClientInformation_PC_DESCSet[] = true
    GDGamePCClientInformation_PC_DESCValue[] = value
end

function initFieldsGDGamePCClientInformation(this::GDGamePCClientInformation)
    nothing
end


function initGDGamePCClientInformation(this::GDGamePCClientInformation)
        jInitBase(:AbeClientInformation, this, jstr(AllBinary.getName(AllBinary.getInstance(GDGameSoftwareInfo))) * jstr(staticGet_PC_DESC(GDGamePCClientInformation)), AllBinary.getVersion(AllBinary.getInstance(GDGameSoftwareInfo)), jstr(jstr(jstr(AllBinary.getName(AllBinary.getInstance(GDGameSoftwareInfo))) * jstr(staticGet_PC_DESC(GDGamePCClientInformation))) * jstr(AllBinary.getInstance(CommonSeps).SPACE)) * jstr(AllBinary.getVersion(AllBinary.getInstance(GDGameSoftwareInfo))), AllBinary.toShortString(AllBinary.getInstance(GDGameSoftwareInfo)))
        nothing
end

function newGDGamePCClientInformation()
    initializeJavaClass(GDGamePCClientInformation)
    this = GDGamePCClientInformation()
    initGDGamePCClientInformation(this)
    this
end

