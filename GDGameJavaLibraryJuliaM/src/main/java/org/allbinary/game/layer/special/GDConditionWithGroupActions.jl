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
# package org.allbinary.game.layer.special
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDConditionWithGroupActions <: JObject
    groupWithActionsList::Any
    actionForGroupsList::Any
    GDConditionWithGroupActions() = new(nothing, nothing)
end

const GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSValue = Ref{Any}(nothing)
const GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSSet = Ref(false)
function staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(::Type{GDConditionWithGroupActions})
    if !GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSSet[]
        GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSSet[] = true
        GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSValue[] = AllBinary.newGDConditionWithGroupActions()
    end
    GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSValue[]
end
function staticSet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(::Type{GDConditionWithGroupActions}, value)
    GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSSet[] = true
    GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONSValue[] = value
end

function initFieldsGDConditionWithGroupActions(this::GDConditionWithGroupActions)
    this.groupWithActionsList = AllBinary.newBasicArrayListD()
    this.actionForGroupsList = AllBinary.newBasicArrayListD()
    nothing
end


function initGDConditionWithGroupActions(this::GDConditionWithGroupActions)
        initFieldsGDConditionWithGroupActions(this)
        nothing
        nothing
end

function newGDConditionWithGroupActions()
    initializeJavaClass(GDConditionWithGroupActions)
    this = GDConditionWithGroupActions()
    initGDConditionWithGroupActions(this)
    this
end


function append(this::GDConditionWithGroupActions, stringBuilder::jOverloadType(:StringMaker))
        AllBinary.append(stringBuilder, "GDConditionWithGroupActions: ")
        local size::Int32 = AllBinary.size(this.groupWithActionsList)
        AllBinary.appendint(stringBuilder, size)
        AllBinary.append(stringBuilder, AllBinary.getInstance(CommonSeps).SPACE)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.append(stringBuilder, AllBinary.toString(AllBinary.get(this.groupWithActionsList, index)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

