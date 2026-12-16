#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDInstructionMetadata <: JObject
    parameterFactory_pGDInstructionMetadata::Any
    commonSeps_pGDInstructionMetadata::Any
    stringUtil_pGDInstructionMetadata::Any
    name::Any
    fullname::Any
    description::Any
    sentence::Any
    group::Any
    icon::Any
    smallIcon::Any
    extensionNamespace::Any
    helpPath::Any
    canHaveSubInstructions::Bool
    isPrivate::Bool
    objectInstruction::Bool
    behaviorInstruction::Bool
    codeExtraInformation::Any
    parameterList::Any
    hidden::Bool
    usageComplexity::Int32
    GDInstructionMetadata() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, false, false, false, nothing, nothing, false, Int32(0))
end

const GDInstructionMetadata__PARAMValue = Ref{Any}(nothing)
const GDInstructionMetadata__PARAMSet = Ref(false)
function staticGet__PARAM(::Type{GDInstructionMetadata})
    if !GDInstructionMetadata__PARAMSet[]
        GDInstructionMetadata__PARAMSet[] = true
        GDInstructionMetadata__PARAMValue[] = "_PARAM"
    end
    GDInstructionMetadata__PARAMValue[]
end
function staticSet__PARAM(::Type{GDInstructionMetadata}, value)
    GDInstructionMetadata__PARAMSet[] = true
    GDInstructionMetadata__PARAMValue[] = value
end
const GDInstructionMetadata__OF_PARAM0_Value = Ref{Any}(nothing)
const GDInstructionMetadata__OF_PARAM0_Set = Ref(false)
function staticGet__OF_PARAM0_(::Type{GDInstructionMetadata})
    if !GDInstructionMetadata__OF_PARAM0_Set[]
        GDInstructionMetadata__OF_PARAM0_Set[] = true
        GDInstructionMetadata__OF_PARAM0_Value[] = " of _PARAM0_ "
    end
    GDInstructionMetadata__OF_PARAM0_Value[]
end
function staticSet__OF_PARAM0_(::Type{GDInstructionMetadata}, value)
    GDInstructionMetadata__OF_PARAM0_Set[] = true
    GDInstructionMetadata__OF_PARAM0_Value[] = value
end

function initFieldsGDInstructionMetadata(this::GDInstructionMetadata)
    this.parameterFactory_pGDInstructionMetadata = AllBinary.getInstance(GDParameterFactory)
    this.commonSeps_pGDInstructionMetadata = AllBinary.getInstance(CommonSeps)
    this.stringUtil_pGDInstructionMetadata = AllBinary.getInstance(StringUtil)
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.codeExtraInformation = AllBinary.newGDExtraInformation()
    this.parameterList = AllBinary.newBasicArrayListD()
    
    this.usageComplexity = (5 % Int32)
    nothing
end


function initGDInstructionMetadata(this::GDInstructionMetadata, extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
        initFieldsGDInstructionMetadata(this)
        this.extensionNamespace = extensionNamespace
        this.name = name
        this.fullname = fullname
        this.description = description
        this.sentence = sentence
        this.group = group
        this.icon = icon
        this.smallIcon = smallIcon
        this.helpPath = this.stringUtil_pGDInstructionMetadata.EMPTY_STRING
        this.canHaveSubInstructions = false
        this.hidden = false
        this.isPrivate = false
        this.objectInstruction = false
        this.behaviorInstruction = false
        nothing
end

function newGDInstructionMetadata(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
    initializeJavaClass(GDInstructionMetadata)
    this = GDInstructionMetadata()
    initGDInstructionMetadata(this, extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
    this
end


function addParameter(this::GDInstructionMetadata, type_, description, optionalObjectType, parameterIsOptional)
        local supplementaryInformation = ((AllBinary.isObject(this.parameterFactory_pGDInstructionMetadata, type_) || AllBinary.isBehavior(this.parameterFactory_pGDInstructionMetadata, type_)) ? ((Base.isempty(optionalObjectType) ? this.stringUtil_pGDInstructionMetadata.EMPTY_STRING : jstr(this.extensionNamespace) * jstr(optionalObjectType))) : optionalObjectType)
        local parameterMetadata = AllBinary.newGDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, false)
        AllBinary.add(this.parameterList, parameterMetadata)
        return this
end


function addCodeOnlyParameter(this::GDInstructionMetadata, type_, supplementaryInformation)
        local parameterMetadata = AllBinary.newGDParameterMetadata(type_, supplementaryInformation, false, this.stringUtil_pGDInstructionMetadata.EMPTY_STRING, false)
        AllBinary.add(this.parameterList, parameterMetadata)
        return this
end


function useStandardRelationalOperatorParameters(this::GDInstructionMetadata, type_)
        AllBinary.setManipulatedType(this.codeExtraInformation, type_)
        AllBinary.addParameter(this, this.parameterFactory_pGDInstructionMetadata.RELATIONAL_OPERATOR, "Sign of the test", AllBinary.getInstance(StringUtil).NULL_STRING, false)
        AllBinary.addParameter(this, (type_ == this.parameterFactory_pGDInstructionMetadata.NUMBER ? this.parameterFactory_pGDInstructionMetadata.EXPRESSION : type_), "Value to compare", AllBinary.getInstance(StringUtil).NULL_STRING, false)
        local operatorParamIndex::Int32 = AllBinary.size(this.parameterList) - (2 % Int32)
        local valueParamIndex::Int32 = AllBinary.size(this.parameterList) - (1 % Int32)
        if this.objectInstruction || this.behaviorInstruction
            stringBuilder = AllBinary.newStringBuilder()
            AllBinary.append(stringBuilder, this.sentence)
            AllBinary.append(stringBuilder, staticGet__OF_PARAM0_(GDInstructionMetadata))
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, operatorParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.SPACE)
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, valueParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            this.sentence = AllBinary.toString(stringBuilder)
        else
            local stringBuilder = AllBinary.newStringBuilder()
            AllBinary.append(stringBuilder, this.sentence)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.SPACE)
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, operatorParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.SPACE)
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, valueParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            this.sentence = AllBinary.toString(stringBuilder)
        end
        return this
end


function setParameterLongDescription(this::GDInstructionMetadata, longDescription)
        if AllBinary.size(this.parameterList) > (0 % Int32)
            local gdParameterMetadata = (AllBinary.get(this.parameterList, AllBinary.size(this.parameterList) - (1 % Int32)))
            AllBinary.setLongDescription(gdParameterMetadata, longDescription)
        end
        return this
end


function setDefaultValue(this::GDInstructionMetadata, defaultValue)
        if AllBinary.size(this.parameterList) > (0 % Int32)
            local gdParameterMetadata = (AllBinary.get(this.parameterList, AllBinary.size(this.parameterList) - (1 % Int32)))
            AllBinary.setDefaultValue(gdParameterMetadata, defaultValue)
        end
        return this
end


function setHidden(this::GDInstructionMetadata)
        this.hidden = true
        return this
end


function useStandardOperatorParameters(this::GDInstructionMetadata, type_)
        AllBinary.setManipulatedType(this.codeExtraInformation, type_)
        AllBinary.addParameter(this, this.parameterFactory_pGDInstructionMetadata.OPERATOR, "Modification's sign", AllBinary.getInstance(StringUtil).NULL_STRING, false)
        AllBinary.addParameter(this, (type_ == this.parameterFactory_pGDInstructionMetadata.NUMBER ? this.parameterFactory_pGDInstructionMetadata.EXPRESSION : type_), "Value", AllBinary.getInstance(StringUtil).NULL_STRING, false)
        local operatorParamIndex::Int32 = AllBinary.size(this.parameterList) - (2 % Int32)
        local valueParamIndex::Int32 = AllBinary.size(this.parameterList) - (1 % Int32)
        if this.objectInstruction || this.behaviorInstruction
            stringBuilder = AllBinary.newStringBuilder()
            AllBinary.append(stringBuilder, "Change ")
            AllBinary.append(stringBuilder, this.sentence)
            AllBinary.append(stringBuilder, " of _PARAM0_: ")
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, operatorParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.SPACE)
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, valueParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            this.sentence = AllBinary.toString(stringBuilder)
        else
            local stringBuilder = AllBinary.newStringBuilder()
            AllBinary.append(stringBuilder, "Change ")
            AllBinary.append(stringBuilder, this.sentence)
            AllBinary.append(stringBuilder, ": ")
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, operatorParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.SPACE)
            AllBinary.append(stringBuilder, staticGet__PARAM(GDInstructionMetadata))
            AllBinary.append(stringBuilder, valueParamIndex)
            AllBinary.append(stringBuilder, this.commonSeps_pGDInstructionMetadata.UNDERSCORE)
            this.sentence = AllBinary.toString(stringBuilder)
        end
        return this
end


function markAsSimple(this::GDInstructionMetadata)
        this.usageComplexity = (2 % Int32)
        return this
end


function markAsAdvanced(this::GDInstructionMetadata)
        this.usageComplexity = (7 % Int32)
        return this
end


function markAsComplex(this::GDInstructionMetadata)
        this.usageComplexity = (9 % Int32)
        return this
end

