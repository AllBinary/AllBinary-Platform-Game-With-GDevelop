#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
# java-import org.allbinary.gdevelop.extensions.GDPlatformExtension
# java-import org.allbinary.gdevelop.project.GDProjectBehavior
# java-import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.ABHashMap
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDBehaviorMetadata <: JObject
    commonSeps_pGDBehaviorMetadata::Any
    parameterFactory_pGDBehaviorMetadata::Any
    extensionNamespace::Any
    aname::Any
    fullname::Any
    defaultName::Any
    description::Any
    group::Any
    icon24x24::Any
    className::Any
    behavior::Any
    behaviorsSharedData::Any
    conditionInstructionMetadataList::Any
    actionInstructionMetadataList::Any
    nameToConditionInstructionMetadataMap_pGDBehaviorMetadata::Any
    nameToActionInstructionMetadataMap_pGDBehaviorMetadata::Any
    nameToExpressionMetadataMap_pGDBehaviorMetadata::Any
    nameToStrExpressionMetadataMap_pGDBehaviorMetadata::Any
    GDBehaviorMetadata() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDBehaviorMetadata_RETURN_Value = Ref{Any}(nothing)
const GDBehaviorMetadata_RETURN_Set = Ref(false)
function staticGet_RETURN_(::Type{GDBehaviorMetadata})
    if !GDBehaviorMetadata_RETURN_Set[]
        GDBehaviorMetadata_RETURN_Set[] = true
        GDBehaviorMetadata_RETURN_Value[] = "Return "
    end
    GDBehaviorMetadata_RETURN_Value[]
end
function staticSet_RETURN_(::Type{GDBehaviorMetadata}, value)
    GDBehaviorMetadata_RETURN_Set[] = true
    GDBehaviorMetadata_RETURN_Value[] = value
end
const GDBehaviorMetadata_COMPARE_Value = Ref{Any}(nothing)
const GDBehaviorMetadata_COMPARE_Set = Ref(false)
function staticGet_COMPARE_(::Type{GDBehaviorMetadata})
    if !GDBehaviorMetadata_COMPARE_Set[]
        GDBehaviorMetadata_COMPARE_Set[] = true
        GDBehaviorMetadata_COMPARE_Value[] = "Compare "
    end
    GDBehaviorMetadata_COMPARE_Value[]
end
function staticSet_COMPARE_(::Type{GDBehaviorMetadata}, value)
    GDBehaviorMetadata_COMPARE_Set[] = true
    GDBehaviorMetadata_COMPARE_Value[] = value
end

function initFieldsGDBehaviorMetadata(this::GDBehaviorMetadata)
    this.commonSeps_pGDBehaviorMetadata = AllBinary.getInstance(CommonSeps)
    this.parameterFactory_pGDBehaviorMetadata = AllBinary.getInstance(GDParameterFactory)
    
    
    
    
    
    
    
    
    
    
    this.conditionInstructionMetadataList = AllBinary.newBasicArrayListD()
    this.actionInstructionMetadataList = AllBinary.newBasicArrayListD()
    this.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata = AllBinary.newABHashMap()
    this.nameToActionInstructionMetadataMap_pGDBehaviorMetadata = AllBinary.newABHashMap()
    this.nameToExpressionMetadataMap_pGDBehaviorMetadata = AllBinary.newABHashMap()
    this.nameToStrExpressionMetadataMap_pGDBehaviorMetadata = AllBinary.newABHashMap()
    nothing
end


function initGDBehaviorMetadata(this::GDBehaviorMetadata, extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior::jOverloadType(:GDProjectBehavior), behaviorsSharedData::jOverloadType(:GDProjectBehaviorsSharedData))
        initFieldsGDBehaviorMetadata(this)
        this.extensionNamespace = extensionNamespace
        this.aname = name
        this.fullname = fullname
        this.defaultName = defaultName
        this.description = description
        this.group = group
        this.icon24x24 = icon24x24
        this.className = className
        this.behavior = behavior
        this.behaviorsSharedData = behaviorsSharedData
        nothing
end

function newGDBehaviorMetadata(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior::jOverloadType(:GDProjectBehavior), behaviorsSharedData::jOverloadType(:GDProjectBehaviorsSharedData))
    initializeJavaClass(GDBehaviorMetadata)
    this = GDBehaviorMetadata()
    initGDBehaviorMetadata(this, extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData)
    this
end


function addCondition(this::GDBehaviorMetadata, name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = (Base.isempty(this.extensionNamespace) ? name : jstr(this.extensionNamespace) * jstr(name))
        local instructionMetadata = AllBinary.newGDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        AllBinary.add(this.conditionInstructionMetadataList, instructionMetadata)
        return instructionMetadata
end


function addAction(this::GDBehaviorMetadata, name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = (Base.isempty(this.extensionNamespace) ? name : jstr(this.extensionNamespace) * jstr(name))
        local instructionMetadata = AllBinary.newGDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        AllBinary.add(this.actionInstructionMetadataList, instructionMetadata)
        return instructionMetadata
end


function addScopedCondition(this::GDBehaviorMetadata, name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), AllBinary.getName(this)), AllBinary.getInstance(GDPlatformExtension).NAMESPACE_SEP), name))
        local instructionMetadata = AllBinary.newGDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        AllBinary.put(this.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata, nameWithNamespace, instructionMetadata)
        return instructionMetadata
end


function addScopedAction(this::GDBehaviorMetadata, name, fullname, description, sentence, group, icon, smallicon)
        local nameWithNamespace = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), AllBinary.getName(this)), AllBinary.getInstance(GDPlatformExtension).NAMESPACE_SEP), name))
        local instructionMetadata = AllBinary.newGDInstructionMetadata(this.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        AllBinary.put(this.nameToActionInstructionMetadataMap_pGDBehaviorMetadata, nameWithNamespace, instructionMetadata)
        return instructionMetadata
end


function addExpression(this::GDBehaviorMetadata, name, fullname, description, group, smallicon)
        local expressionMetadata = AllBinary.newGDExpressionMetadata(this.parameterFactory_pGDBehaviorMetadata.NUMBER, this.extensionNamespace, name, fullname, description, group, smallicon)
        AllBinary.put(this.nameToExpressionMetadataMap_pGDBehaviorMetadata, name, expressionMetadata)
        return expressionMetadata
end


function addStrExpression(this::GDBehaviorMetadata, name, fullname, description, group, smallicon)
        local expressionMetadata = AllBinary.newGDExpressionMetadata(this.parameterFactory_pGDBehaviorMetadata.STRING, this.extensionNamespace, name, fullname, description, group, smallicon)
        AllBinary.put(this.nameToStrExpressionMetadataMap_pGDBehaviorMetadata, name, expressionMetadata)
        return expressionMetadata
end


function addExpressionAndConditionAndAction(this::GDBehaviorMetadata, type_, name, fullname, descriptionSubject, sentenceName, group, icon)
        local expression = ((type_ == this.parameterFactory_pGDBehaviorMetadata.NUMBER) ? AllBinary.addExpression(this, name, fullname, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), staticGet_RETURN_(GDBehaviorMetadata)), descriptionSubject), this.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon) : AllBinary.addStrExpression(this, name, fullname, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), staticGet_RETURN_(GDBehaviorMetadata)), descriptionSubject), this.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon))
        local conditionInstructionMetadata = AllBinary.addScopedCondition(this, name, fullname, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), staticGet_COMPARE_(GDBehaviorMetadata)), descriptionSubject), this.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
        local actionInstructionMetadata = AllBinary.addScopedAction(this, jstr("Set") * jstr(name), fullname, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringBuilder(), staticGet_COMPARE_(GDBehaviorMetadata)), descriptionSubject), this.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
        return AllBinary.newGDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata)
end


function getName(this::GDBehaviorMetadata)
        return this.behavior.type_
end

