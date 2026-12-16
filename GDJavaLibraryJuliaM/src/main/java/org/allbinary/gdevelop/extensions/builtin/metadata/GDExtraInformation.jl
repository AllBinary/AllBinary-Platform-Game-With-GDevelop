#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDExtraInformation <: JObject
    type_::Any
    GDExtraInformation() = new(nothing)
end


function initFieldsGDExtraInformation(this::GDExtraInformation)
    this.type_ = AllBinary.getInstance(StringUtil).NULL_STRING
    nothing
end

function initGDExtraInformation(this::GDExtraInformation)
    initFieldsGDExtraInformation(this)
end

function newGDExtraInformation()
    this = GDExtraInformation()
    initGDExtraInformation(this)
    this
end


function setManipulatedType(this::GDExtraInformation, type_)
        this.type_ = type_
        nothing
end

