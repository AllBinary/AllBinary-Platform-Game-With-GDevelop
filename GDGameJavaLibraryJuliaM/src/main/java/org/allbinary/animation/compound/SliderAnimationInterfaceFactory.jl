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
mutable struct SliderAnimationInterfaceFactory <: JObject
    width_pSliderAnimationInterfaceFactory::Int32
    height_pSliderAnimationInterfaceFactory::Int32
    scaleProperties::Any
    SliderAnimationInterfaceFactory() = new(Int32(0), Int32(0), nothing)
end


function initFieldsSliderAnimationInterfaceFactory(this::SliderAnimationInterfaceFactory)
    
    
    this.scaleProperties = staticGet_instance(ScaleProperties)
    nothing
end


function initSliderAnimationInterfaceFactory(this::SliderAnimationInterfaceFactory, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:CompoundAnimationInterfaceFactory, this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        initFieldsSliderAnimationInterfaceFactory(this)
        this.width_pSliderAnimationInterfaceFactory = width
        this.height_pSliderAnimationInterfaceFactory = height
        nothing
end

function newSliderAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(SliderAnimationInterfaceFactory)
    this = SliderAnimationInterfaceFactory()
    initSliderAnimationInterfaceFactory(this, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory)
    this
end


function createArray(this::SliderAnimationInterfaceFactory, size)
        return jNewArray(Any, size, nothing)
end


function createAnimation(this::SliderAnimationInterfaceFactory, animationInterfaceArray)
        return AllBinary.newSliderAnimation((animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
end


function setInitialScale(this::SliderAnimationInterfaceFactory, scaleProperties::jOverloadType(:ScaleProperties))
        this.scaleProperties = scaleProperties
        nothing
end

