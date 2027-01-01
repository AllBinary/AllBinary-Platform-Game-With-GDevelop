#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
# java-import org.allbinary.game.layout.GDConfig
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

# extends GDAnimationBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSoftJoystickAnimationBehavior <: JObject
    touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior::Any
    initialX_pGDSoftJoystickAnimationBehavior::Int32
    initialY_pGDSoftJoystickAnimationBehavior::Int32
    GDSoftJoystickAnimationBehavior() = new(nothing, Int32(0), Int32(0))
end


function initFieldsGDSoftJoystickAnimationBehavior(this::GDSoftJoystickAnimationBehavior)
    this.touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior = AllBinary.getInstance(TouchMotionGestureFactory)
    
    
    nothing
end

function initGDSoftJoystickAnimationBehavior(this::GDSoftJoystickAnimationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDSoftJoystickAnimationBehavior(this)
end

function newGDSoftJoystickAnimationBehavior()
    this = GDSoftJoystickAnimationBehavior()
    initGDSoftJoystickAnimationBehavior(this)
    this
end


function init(this::GDSoftJoystickAnimationBehavior, gdObject::jOverloadType(:GDObject), animationInterfaceFactoryInterfaceArray)
        local indexedAnimationArray = jSuperInvoke(AllBinary.init, GDAnimationBehaviorBase, this, gdObject, animationInterfaceFactoryInterfaceArray)
        local simultaneousCompoundIndexedAnimation = (indexedAnimationArray[(0 % Int32) + 1])
        local animation = AllBinary.getAnimationInterfaceArray(simultaneousCompoundIndexedAnimation)[(1 % Int32) + 1]
        if AllBinary.isFingerControls(AllBinary.getInstance(GDConfig))
            AllBinary.setDx(animation, jShr(gdObject.width, (2 % Int32)))
            AllBinary.setDy(animation, jShr(gdObject.height, (2 % Int32)))
        end
        this.initialX_pGDSoftJoystickAnimationBehavior = AllBinary.getDx(animation)
        this.initialY_pGDSoftJoystickAnimationBehavior = AllBinary.getDy(animation)
        return indexedAnimationArray
end


function set(this::GDSoftJoystickAnimationBehavior, gameLayer::jOverloadType(:GDGameLayer), gdObject::jOverloadType(:GDObject))
        local simultaneousCompoundIndexedAnimation = (AllBinary.getIndexedAnimationInterfaceArray(gameLayer)[(0 % Int32) + 1])
        local animation = AllBinary.getAnimationInterfaceArray(simultaneousCompoundIndexedAnimation)[(1 % Int32) + 1]
        local softJoystickInterface = (gdObject)
        local point = AllBinary.getPoint(softJoystickInterface)
        if point === AllBinary.getInstance(PointFactory).ZERO_ZERO
            AllBinary.setDx(animation, this.initialX_pGDSoftJoystickAnimationBehavior)
            AllBinary.setDy(animation, this.initialY_pGDSoftJoystickAnimationBehavior)
        else
            AllBinary.setDx(animation, jSub(jSub(AllBinary.getX(point), AllBinary.getXP(gameLayer)), (jShr(AllBinary.getWidth(gameLayer), (2 % Int32)))))
            AllBinary.setDy(animation, jSub(jSub(AllBinary.getY(point), AllBinary.getYP(gameLayer)), (jShr(AllBinary.getHeight(gameLayer), (2 % Int32)))))
        end
        nothing
end

