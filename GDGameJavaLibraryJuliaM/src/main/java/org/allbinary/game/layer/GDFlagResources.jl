#=
  
  To change this template, choose Tools | Templates 
  and open the template in the editor.  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.game.layer.waypoint.FlagGameResources
# java-import org.allbinary.logic.NullUtil

# extends FlagGameResources: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDFlagResources <: JObject
    GDFlagResources() = new()
end

const GDFlagResources_instanceValue = Ref{Any}(nothing)
const GDFlagResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GDFlagResources})
    if !GDFlagResources_instanceSet[]
        GDFlagResources_instanceSet[] = true
        GDFlagResources_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GDFlagResources_instanceValue[]
end
function staticSet_instance(::Type{GDFlagResources}, value)
    GDFlagResources_instanceSet[] = true
    GDFlagResources_instanceValue[] = value
end

function initFieldsGDFlagResources(this::GDFlagResources)
    nothing
end


function getInstance(::Type{GDFlagResources})
        if staticGet_instance(GDFlagResources) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(GDFlagResources, AllBinary.newGDFlagResources())
        end
        return (staticGet_instance(GDFlagResources))
end


function initGDFlagResources(this::GDFlagResources)
        jInitBase(:FlagGameResources, this)
        initFieldsGDFlagResources(this)
        local ROOT = "/gd_flag"
        local SMALL = "_64_by_64.png"
        local MEDIUM = SMALL
        local SIZE_FOUR = SMALL
        local SIZE_FIVE = SMALL
        local SIZE_SIX = SMALL
        local SIZE = Any[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        jSuperInvoke(AllBinary.init, FlagGameResources, this, ROOT, SIZE)
        this.NAME = "Player Waypoint"
        nothing
end

function newGDFlagResources()
    initializeJavaClass(GDFlagResources)
    this = GDFlagResources()
    initGDFlagResources(this)
    this
end

