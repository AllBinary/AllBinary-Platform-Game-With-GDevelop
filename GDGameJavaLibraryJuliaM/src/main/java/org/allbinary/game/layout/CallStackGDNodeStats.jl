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
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonSeps

mutable struct CallStackGDNodeStats <: JObject
    logUtil::Any
    SIZE_pCallStackGDNodeStats::Int32
    callStack_pCallStackGDNodeStats::Any
    total_pCallStackGDNodeStats::Int32
    CallStackGDNodeStats() = new(nothing, Int32(0), nothing, Int32(0))
end


function initFieldsCallStackGDNodeStats(this::CallStackGDNodeStats)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.SIZE_pCallStackGDNodeStats = (16 % Int32)
    this.callStack_pCallStackGDNodeStats = jNewArrayOf(Vector{Int32}, this.SIZE_pCallStackGDNodeStats, () -> jNewArray(Int32, (6000 % Int32), Int32(0)))
    this.total_pCallStackGDNodeStats = (0 % Int32)
    nothing
end

function initCallStackGDNodeStats(this::CallStackGDNodeStats)
    initFieldsCallStackGDNodeStats(this)
end

function newCallStackGDNodeStats()
    this = CallStackGDNodeStats()
    initCallStackGDNodeStats(this)
    this
end


function reset(this::CallStackGDNodeStats)
        let
            local index2::Int32 = (0 % Int32)
            while index2 < this.SIZE_pCallStackGDNodeStats
            try
            let
                local index::Int32 = (0 % Int32)
                while index < this.total_pCallStackGDNodeStats
                try
                this.callStack_pCallStackGDNodeStats[index2 + 1][index + 1] = (0 % Int32)
                finally
                    index += Int32(1)
                end
                end
            end
            finally
                index2 += Int32(1)
            end
            end
        end
        this.total_pCallStackGDNodeStats = (0 % Int32)
        nothing
end


function push(this::CallStackGDNodeStats, index, name)
        this.callStack_pCallStackGDNodeStats[index + 1][(let old = this.total_pCallStackGDNodeStats; this.total_pCallStackGDNodeStats += Int32(1); old end) + 1] = name
        nothing
end


function log(this::CallStackGDNodeStats, stringBuilder::jOverloadType(:StringMaker), anyType)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        AllBinary.delete(stringBuilder, (0 % Int32), AllBinary.length(stringBuilder))
        let
            local index2::Int32 = (0 % Int32)
            while index2 < this.total_pCallStackGDNodeStats
            try
            let
                local index::Int32 = (0 % Int32)
                while index < this.SIZE_pCallStackGDNodeStats
                try
                if this.callStack_pCallStackGDNodeStats[index + 1][index2 + 1] != (0 % Int32)
                    AllBinary.appendint(stringBuilder, index2)
                    AllBinary.append(stringBuilder, commonSeps.COLON)
                    AllBinary.appendint(stringBuilder, index)
                    AllBinary.append(stringBuilder, commonSeps.COLON)
                    AllBinary.appendint(stringBuilder, jNarrow(Int32, this.callStack_pCallStackGDNodeStats[index + 1][index2 + 1]))
                    AllBinary.append(stringBuilder, commonSeps.SEMICOLON)
                    if AllBinary.length(stringBuilder) > (256 % Int32)
                        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuilder), anyType, commonStrings.PROCESS)
                        AllBinary.delete(stringBuilder, (0 % Int32), AllBinary.length(stringBuilder))
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
            finally
                index2 += Int32(1)
            end
            end
        end
        if AllBinary.length(stringBuilder) > (0 % Int32)
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuilder), anyType, commonStrings.PROCESS)
        end
        nothing
end

