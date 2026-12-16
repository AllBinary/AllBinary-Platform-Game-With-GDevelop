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
# package org.allbinary.game.layer.form
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-interfaces GDSliderAnimationBehavior GDGameLayerItemStateListener

# extends GDItemAnimationBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSliderAnimationBehavior <: JObject
    GDSliderAnimationBehavior() = new()
end


function initFieldsGDSliderAnimationBehavior(this::GDSliderAnimationBehavior)
    nothing
end


function initGDSliderAnimationBehavior(this::GDSliderAnimationBehavior)
        jInitBase(:GDItemAnimationBehavior, this)
        initFieldsGDSliderAnimationBehavior(this)
        nothing
        nothing
end

function newGDSliderAnimationBehavior()
    initializeJavaClass(GDSliderAnimationBehavior)
    this = GDSliderAnimationBehavior()
    initGDSliderAnimationBehavior(this)
    this
end


function init(this::GDSliderAnimationBehavior, gdObject::jOverloadType(:GDObject), animationInterfaceFactoryInterfaceArray)
        throw(jNewException("RuntimeException", ""))
end


function setAnimationArray(this::GDSliderAnimationBehavior, animationArray)
        nothing
        nothing
end


function setValue(this::GDSliderAnimationBehavior, value)
        nothing
        nothing
end


function add(this::GDSliderAnimationBehavior, gameLayer::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function itemStateChanged(this::GDSliderAnimationBehavior, gameLayerAsItem::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function Value(this::GDSliderAnimationBehavior)
        throw(jNewException("RuntimeException", ""))
end

