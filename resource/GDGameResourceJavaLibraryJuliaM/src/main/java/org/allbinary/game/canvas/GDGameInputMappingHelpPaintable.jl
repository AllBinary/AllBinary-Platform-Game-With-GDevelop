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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.gd.input.GDGameGameInputMappingFactory
# java-import org.allbinary.animation.AnimationInterface
# java-import org.allbinary.game.paint.help.HelpPaintable
# java-import org.allbinary.game.paint.help.InputMappingHelpPaintable
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-interfaces GDGameInputMappingHelpPaintable AnimationInterface

# extends InputMappingHelpPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameInputMappingHelpPaintable <: JObject
    GDGameInputMappingHelpPaintable() = new()
end

const GDGameInputMappingHelpPaintable_SINGLETONValue = Ref{Any}(nothing)
const GDGameInputMappingHelpPaintable_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{GDGameInputMappingHelpPaintable})
    if !GDGameInputMappingHelpPaintable_SINGLETONSet[]
        GDGameInputMappingHelpPaintable_SINGLETONSet[] = true
        GDGameInputMappingHelpPaintable_SINGLETONValue[] = AllBinary.newGDGameInputMappingHelpPaintable()
    end
    GDGameInputMappingHelpPaintable_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{GDGameInputMappingHelpPaintable}, value)
    GDGameInputMappingHelpPaintable_SINGLETONSet[] = true
    GDGameInputMappingHelpPaintable_SINGLETONValue[] = value
end

function initFieldsGDGameInputMappingHelpPaintable(this::GDGameInputMappingHelpPaintable)
    nothing
end


function getInstance(::Type{GDGameInputMappingHelpPaintable})
        return staticGet_SINGLETON(GDGameInputMappingHelpPaintable)
end


function initGDGameInputMappingHelpPaintable(this::GDGameInputMappingHelpPaintable)
        jInitBase(:InputMappingHelpPaintable, this, AllBinary.get(AllBinary.getInstance(GDGameGameInputMappingFactory)), AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).YELLOW)
        nothing
end

function newGDGameInputMappingHelpPaintable()
    initializeJavaClass(GDGameInputMappingHelpPaintable)
    this = GDGameInputMappingHelpPaintable()
    initGDGameInputMappingHelpPaintable(this)
    this
end


function paintXY(this::GDGameInputMappingHelpPaintable, graphics::jOverloadType(:Graphics), x, y)
        nothing
        nothing
end


function paintThreedXYZ(this::GDGameInputMappingHelpPaintable, graphics::jOverloadType(:Graphics), x, y, z)
        nothing
        nothing
end


function nextFrame(this::GDGameInputMappingHelpPaintable)
        nothing
        nothing
end

