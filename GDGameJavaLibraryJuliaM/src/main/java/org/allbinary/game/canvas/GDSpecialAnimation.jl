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
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation

# extends SpecialAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSpecialAnimation <: JObject
    GDSpecialAnimation() = new()
end


function initFieldsGDSpecialAnimation(this::GDSpecialAnimation)
    nothing
end


function initGDSpecialAnimation(this::GDSpecialAnimation)
        jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
        nothing
end

function newGDSpecialAnimation()
    initializeJavaClass(GDSpecialAnimation)
    this = GDSpecialAnimation()
    initGDSpecialAnimation(this)
    this
end


function getGlobals(this::GDSpecialAnimation)
        throw(jNewException("RuntimeException", ""))
end

