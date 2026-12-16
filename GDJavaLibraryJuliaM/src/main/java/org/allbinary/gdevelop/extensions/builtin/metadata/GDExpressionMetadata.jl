#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDExpressionMetadata <: JObject
    stringUtil_pGDExpressionMetadata::Any
    parameterFactory_pGDExpressionMetadata::Any
    returnType::Any
    fullname::Any
    description::Any
    group::Any
    smallIconFilename::Any
    extensionNamespace::Any
    isPrivate::Bool
    parameterMetadataList::Any
    shown::Bool
    helpPath::Any
    GDExpressionMetadata() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, false, nothing)
end


function initFieldsGDExpressionMetadata(this::GDExpressionMetadata)
    this.stringUtil_pGDExpressionMetadata = AllBinary.getInstance(StringUtil)
    this.parameterFactory_pGDExpressionMetadata = AllBinary.getInstance(GDParameterFactory)
    
    
    
    
    
    
    
    this.parameterMetadataList = AllBinary.newBasicArrayListD()
    
    this.helpPath = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initGDExpressionMetadata(this::GDExpressionMetadata, returnType, extensionNamespace, name, fullname, description, group, smallicon)
        initFieldsGDExpressionMetadata(this)
        this.returnType = returnType
        this.extensionNamespace = extensionNamespace
        this.fullname = fullname
        this.description = description
        this.group = group
        this.shown = true
        this.smallIconFilename = smallicon
        this.isPrivate = false
        nothing
end

function newGDExpressionMetadata(returnType, extensionNamespace, name, fullname, description, group, smallicon)
    initializeJavaClass(GDExpressionMetadata)
    this = GDExpressionMetadata()
    initGDExpressionMetadata(this, returnType, extensionNamespace, name, fullname, description, group, smallicon)
    this
end


function addParameter(this::GDExpressionMetadata, type_, description, optionalObjectType, parameterIsOptional)
        local supplementaryInformation = ((AllBinary.isObject(this.parameterFactory_pGDExpressionMetadata, type_) || AllBinary.isBehavior(this.parameterFactory_pGDExpressionMetadata, type_)) ? ((Base.isempty(optionalObjectType) ? this.stringUtil_pGDExpressionMetadata.EMPTY_STRING : jstr(this.extensionNamespace) * jstr(optionalObjectType))) : optionalObjectType)
        local parameterMetadata = AllBinary.newGDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false)
        AllBinary.add(this.parameterMetadataList, parameterMetadata)
        return this
end


function addCodeOnlyParameter(this::GDExpressionMetadata, type_, supplementaryInformation)
        local parameterMetadata = AllBinary.newGDParameterMetadata(type_, supplementaryInformation, false, this.stringUtil_pGDExpressionMetadata.EMPTY_STRING, true)
        AllBinary.add(this.parameterMetadataList, parameterMetadata)
        return this
end


function setHidden(this::GDExpressionMetadata)
        this.shown = false
        return this
end

