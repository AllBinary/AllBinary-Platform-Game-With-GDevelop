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
# package org.allbinary.animation.compound
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.media.ScaleProperties

# extends CompoundAnimationInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollBarAnimationInterfaceFactory <: JObject
    width_pScrollBarAnimationInterfaceFactory::Int32
    height_pScrollBarAnimationInterfaceFactory::Int32
    scaleProperties::Any
    ScrollBarAnimationInterfaceFactory() = new(Int32(0), Int32(0), nothing)
end


function initFieldsScrollBarAnimationInterfaceFactory(this::ScrollBarAnimationInterfaceFactory)
    
    
    this.scaleProperties = staticGet_instance(ScaleProperties)
    nothing
end


function initScrollBarAnimationInterfaceFactory(this::ScrollBarAnimationInterfaceFactory, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:CompoundAnimationInterfaceFactory, this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        initFieldsScrollBarAnimationInterfaceFactory(this)
        this.width_pScrollBarAnimationInterfaceFactory = width
        this.height_pScrollBarAnimationInterfaceFactory = height
        nothing
end

function newScrollBarAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(ScrollBarAnimationInterfaceFactory)
    this = ScrollBarAnimationInterfaceFactory()
    initScrollBarAnimationInterfaceFactory(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory)
    this
end


function createArray(this::ScrollBarAnimationInterfaceFactory, size)
        return jNewArray(Any, size, nothing)
end


function createAnimation(this::ScrollBarAnimationInterfaceFactory, animationInterfaceArray)
        return AllBinary.newScrollBarAnimation((animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
end


function setInitialScale(this::ScrollBarAnimationInterfaceFactory, scaleProperties::jOverloadType(:ScaleProperties))
        this.scaleProperties = scaleProperties
        nothing
end

