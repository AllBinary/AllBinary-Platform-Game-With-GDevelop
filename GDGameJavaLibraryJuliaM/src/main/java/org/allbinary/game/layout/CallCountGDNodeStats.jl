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

mutable struct CallCountGDNodeStats <: JObject
    logUtil::Any
    TOTAL_CALLS_pCallCountGDNodeStats::Any
    SIZE_pCallCountGDNodeStats::Int32
    totalCalls_pCallCountGDNodeStats::Any
    CallCountGDNodeStats() = new(nothing, nothing, Int32(0), nothing)
end


function initFieldsCallCountGDNodeStats(this::CallCountGDNodeStats)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.TOTAL_CALLS_pCallCountGDNodeStats = "total calls: "
    this.SIZE_pCallCountGDNodeStats = (16 % Int32)
    this.totalCalls_pCallCountGDNodeStats = jNewArrayOf(Vector{Int64}, this.SIZE_pCallCountGDNodeStats, () -> jNewArray(Int64, (15000 % Int32), Int64(0)))
    nothing
end

function initCallCountGDNodeStats(this::CallCountGDNodeStats)
    initFieldsCallCountGDNodeStats(this)
end

function newCallCountGDNodeStats()
    this = CallCountGDNodeStats()
    initCallCountGDNodeStats(this)
    this
end


function reset(this::CallCountGDNodeStats)
        let
            local index2::Int32 = (0 % Int32)
            while index2 < this.SIZE_pCallCountGDNodeStats
            try
            let
                local index::Int32 = (0 % Int32)
                while index < (15000 % Int32)
                try
                this.totalCalls_pCallCountGDNodeStats[index2 + 1][index + 1] = (0 % Int32)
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
        nothing
end


function push(this::CallCountGDNodeStats, index, name)
        this.totalCalls_pCallCountGDNodeStats[index + 1][name + 1] += 1
        nothing
end


function log(this::CallCountGDNodeStats, stringBuilder::jOverloadType(:StringMaker))
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        AllBinary.delete(stringBuilder, (0 % Int32), AllBinary.length(stringBuilder))
        AllBinary.append(stringBuilder, this.TOTAL_CALLS_pCallCountGDNodeStats)
        let
            local index::Int32 = (0 % Int32)
            while index < this.SIZE_pCallCountGDNodeStats
            try
            let
                local index2::Int32 = (0 % Int32)
                while index2 < (15000 % Int32)
                try
                if this.totalCalls_pCallCountGDNodeStats[index + 1][index2 + 1] > (20 % Int32)
                    AllBinary.appendint(stringBuilder, index)
                    AllBinary.append(stringBuilder, commonSeps.COLON)
                    AllBinary.appendint(stringBuilder, index2)
                    AllBinary.append(stringBuilder, commonSeps.COLON)
                    AllBinary.appendlong(stringBuilder, jNarrow(Int64, this.totalCalls_pCallCountGDNodeStats[index + 1][index2 + 1]))
                end
                finally
                    index2 += Int32(1)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.append(stringBuilder, commonSeps.NEW_LINE)
        if AllBinary.length(stringBuilder) > jLength(this.TOTAL_CALLS_pCallCountGDNodeStats) + (1 % Int32)
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuilder), this, commonStrings.PROCESS)
        end
        nothing
end

