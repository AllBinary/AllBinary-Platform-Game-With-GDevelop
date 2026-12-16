# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.GameKeyFactory
# java-import org.allbinary.game.layer.GDAnimationBehaviorBase
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent

# extends GDAnimationBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDItemAnimationBehavior <: JObject
    gameKeyFactory::Any
    hasFocus::Bool
    GDItemAnimationBehavior() = new(nothing, false)
end


function initFieldsGDItemAnimationBehavior(this::GDItemAnimationBehavior)
    this.gameKeyFactory = AllBinary.getInstance(GameKeyFactory)
    
    nothing
end

function initGDItemAnimationBehavior(this::GDItemAnimationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDItemAnimationBehavior(this)
end

function newGDItemAnimationBehavior()
    this = GDItemAnimationBehavior()
    initGDItemAnimationBehavior(this)
    this
end


function select(this::GDItemAnimationBehavior, gameKey::jOverloadType(:GameKey), keyCode)
        return (0 % Int32)
end


function onMotionGestureEvent(this::GDItemAnimationBehavior, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function keyPressed(this::GDItemAnimationBehavior, keyCode)
        nothing
        nothing
end


function isFocusable(this::GDItemAnimationBehavior)
        return true
end


function setFocus(this::GDItemAnimationBehavior, hasFocus)
        this.hasFocus = hasFocus
        nothing
end


function hasFocus(this::GDItemAnimationBehavior)
        return this.hasFocus
end


function traverse(this::GDItemAnimationBehavior, gameKeyCode, top, bottom, action)
        return (0 % Int32)
end

