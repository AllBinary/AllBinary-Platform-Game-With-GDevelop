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
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-interfaces GDTextInputAnimationBehavior GDGameLayerItemStateListener

# extends GDItemAnimationBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDTextInputAnimationBehavior <: JObject
    GDTextInputAnimationBehavior() = new()
end


function initFieldsGDTextInputAnimationBehavior(this::GDTextInputAnimationBehavior)
    nothing
end


function initGDTextInputAnimationBehavior(this::GDTextInputAnimationBehavior)
        jInitBase(:GDItemAnimationBehavior, this)
        initFieldsGDTextInputAnimationBehavior(this)
        nothing
        nothing
end

function newGDTextInputAnimationBehavior()
    initializeJavaClass(GDTextInputAnimationBehavior)
    this = GDTextInputAnimationBehavior()
    initGDTextInputAnimationBehavior(this)
    this
end


function init(this::GDTextInputAnimationBehavior, gdObject::jOverloadType(:GDObject), animationInterfaceFactoryInterfaceArray)
        throw(jNewException("RuntimeException", ""))
end


function setAnimationArray(this::GDTextInputAnimationBehavior, animationArray)
        nothing
        nothing
end


function add(this::GDTextInputAnimationBehavior, gameLayer::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function itemStateChanged(this::GDTextInputAnimationBehavior, gameLayerAsItem::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function onMotionGestureEvent(this::GDTextInputAnimationBehavior, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function keyPressed(this::GDTextInputAnimationBehavior, keyCode)
        nothing
        nothing
end


function setFocus(this::GDTextInputAnimationBehavior, hasFocus)
        nothing
        nothing
end

