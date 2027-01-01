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
# package org.allbinary.game.canvas
# java-import org.allbinary.game.input.GameInputProcessor
# java-import org.allbinary.game.input.InputFactory

mutable struct GDSceneGlobals <: JObject
    instructions::Any
    anyKeyProcessorArray::Any
    inputProcessorArray::Any
    unmappedInputProcessorArray::Any
    GDSceneGlobals() = new(nothing, nothing, nothing, nothing)
end

const GDSceneGlobals_ACTIVEValue = Ref{Any}(nothing)
const GDSceneGlobals_ACTIVESet = Ref(false)
function staticGet_ACTIVE(::Type{GDSceneGlobals})
    initializeJavaClass(GDSceneGlobals)
    if !GDSceneGlobals_ACTIVESet[]
        GDSceneGlobals_ACTIVESet[] = true
        GDSceneGlobals_ACTIVEValue[] = AllBinary.newThreadLocal()
    end
    GDSceneGlobals_ACTIVEValue[]
end
function staticSet_ACTIVE(::Type{GDSceneGlobals}, value)
    initializeJavaClass(GDSceneGlobals)
    GDSceneGlobals_ACTIVESet[] = true
    GDSceneGlobals_ACTIVEValue[] = value
end
const GDSceneGlobals_javaInit = JClassInit()
function initializeJavaClass(::Type{GDSceneGlobals})
    GDSceneGlobals_javaInit.state[] == 2 && return nothing
    jInitialize!(GDSceneGlobals_javaInit, GDSceneGlobals) do
        GDSceneGlobals_ACTIVEValue[] = nothing
        GDSceneGlobals_ACTIVESet[] = true
        GDSceneGlobals_ACTIVEValue[] = AllBinary.newThreadLocal()
    end
    nothing
end


function initFieldsGDSceneGlobals(this::GDSceneGlobals)
    this.instructions = AllBinary.newGDInstructionState()
    this.anyKeyProcessorArray = jNewArray(Any, (1 % Int32), nothing)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.unmappedInputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    nothing
end

function initGDSceneGlobals(this::GDSceneGlobals)
    initFieldsGDSceneGlobals(this)
end

function newGDSceneGlobals()
    initializeJavaClass(GDSceneGlobals)
    this = GDSceneGlobals()
    initGDSceneGlobals(this)
    this
end


function hasCurrent(::Type{GDSceneGlobals})
        initializeJavaClass(GDSceneGlobals)
        return AllBinary.get(staticGet_ACTIVE(GDSceneGlobals)) !== nothing
end


function deactivate(this::GDSceneGlobals)
        if AllBinary.get(staticGet_ACTIVE(GDSceneGlobals)) == this
            AllBinary.remove(staticGet_ACTIVE(GDSceneGlobals))
        end
        nothing
end


function current(::Type{GDSceneGlobals})
        initializeJavaClass(GDSceneGlobals)
        local globals = AllBinary.get(staticGet_ACTIVE(GDSceneGlobals))
        if globals === nothing
            throw(jNewException("IllegalStateException", "No active GDevelop scene"))
        end
        return globals
end


function activate(this::GDSceneGlobals)
        AllBinary.set(staticGet_ACTIVE(GDSceneGlobals), this)
        nothing
end

# Public field names match the named children in a GDevelop coordinate array. 
mutable struct VariablePoint <: JObject
    X::Float64
    Y::Float64
    VariablePoint() = new(0.0, 0.0)
end


function initFieldsVariablePoint(this::VariablePoint)
        
        
    nothing
end
    

function initVariablePoint(this::VariablePoint, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        initFieldsVariablePoint(this)
            this.X = x
            this.Y = y
        nothing
end

function newVariablePoint(x, y)
    initializeJavaClass(VariablePoint)
    this = VariablePoint()
    initVariablePoint(this, x, y)
    this
end

