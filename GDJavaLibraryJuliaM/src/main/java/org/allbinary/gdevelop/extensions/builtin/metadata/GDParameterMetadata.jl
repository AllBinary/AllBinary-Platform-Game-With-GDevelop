#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDParameterMetadata <: JObject
    type_::Any
    supplementaryInformation::Any
    optional::Bool
    description::Any
    codeOnly::Bool
    longDescription_pGDParameterMetadata::Any
    defaultValue_pGDParameterMetadata::Any
    name_pGDParameterMetadata::Any
    GDParameterMetadata() = new(nothing, nothing, false, nothing, false, nothing, nothing, nothing)
end


function initFieldsGDParameterMetadata(this::GDParameterMetadata)
    
    
    
    
    
    this.longDescription_pGDParameterMetadata = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.defaultValue_pGDParameterMetadata = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.name_pGDParameterMetadata = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initGDParameterMetadata(this::GDParameterMetadata, type_, supplementaryInformation, optional, description, codeOnly)
        initFieldsGDParameterMetadata(this)
        this.type_ = type_
        this.supplementaryInformation = supplementaryInformation
        this.optional = optional
        this.description = description
        this.codeOnly = codeOnly
        nothing
end

function newGDParameterMetadata(type_, supplementaryInformation, optional, description, codeOnly)
    initializeJavaClass(GDParameterMetadata)
    this = GDParameterMetadata()
    initGDParameterMetadata(this, type_, supplementaryInformation, optional, description, codeOnly)
    this
end


function setLongDescription(this::GDParameterMetadata, longDescription)
        this.longDescription_pGDParameterMetadata = longDescription
        return this
end


function setDefaultValue(this::GDParameterMetadata, defaultValue)
        this.defaultValue_pGDParameterMetadata = defaultValue
        return this
end

