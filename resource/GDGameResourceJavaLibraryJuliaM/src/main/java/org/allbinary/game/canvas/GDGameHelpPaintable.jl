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
# package org.allbinary.game.canvas
# java-import org.allbinary.game.paint.help.HelpPaintable
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends HelpPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameHelpPaintable <: JObject
    GDGameHelpPaintable() = new()
end

const GDGameHelpPaintable_SINGLETONValue = Ref{Any}(nothing)
const GDGameHelpPaintable_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{GDGameHelpPaintable})
    if !GDGameHelpPaintable_SINGLETONSet[]
        GDGameHelpPaintable_SINGLETONSet[] = true
        GDGameHelpPaintable_SINGLETONValue[] = AllBinary.newGDGameHelpPaintable()
    end
    GDGameHelpPaintable_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{GDGameHelpPaintable}, value)
    GDGameHelpPaintable_SINGLETONSet[] = true
    GDGameHelpPaintable_SINGLETONValue[] = value
end

function initFieldsGDGameHelpPaintable(this::GDGameHelpPaintable)
    nothing
end


function getInstance(::Type{GDGameHelpPaintable})
        return staticGet_SINGLETON(GDGameHelpPaintable)
end


function initGDGameHelpPaintable(this::GDGameHelpPaintable)
        jInitBase(:HelpPaintable, this, "Help Screen", AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).RED)
        AllBinary.setInputInfoP(this, Any["Line 1", "Line 2"])
        nothing
end

function newGDGameHelpPaintable()
    initializeJavaClass(GDGameHelpPaintable)
    this = GDGameHelpPaintable()
    initGDGameHelpPaintable(this)
    this
end

