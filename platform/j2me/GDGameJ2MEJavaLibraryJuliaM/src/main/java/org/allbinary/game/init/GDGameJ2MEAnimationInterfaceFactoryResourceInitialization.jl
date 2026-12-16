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
# package org.allbinary.game.init
# java-import org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.resource.ResourceInitialization
# java-import org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory

# extends ResourceInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameJ2MEAnimationInterfaceFactoryResourceInitialization <: JObject
    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() = new()
end


function initFieldsGDGameJ2MEAnimationInterfaceFactoryResourceInitialization(this::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization)
    nothing
end


function initGDGameJ2MEAnimationInterfaceFactoryResourceInitialization(this::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization)
        jInitBase(:ResourceInitialization, this)
        initFieldsGDGameJ2MEAnimationInterfaceFactoryResourceInitialization(this)
        nothing
        nothing
end

function newGDGameJ2MEAnimationInterfaceFactoryResourceInitialization()
    initializeJavaClass(GDGameJ2MEAnimationInterfaceFactoryResourceInitialization)
    this = GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()
    initGDGameJ2MEAnimationInterfaceFactoryResourceInitialization(this)
    this
end


function init(this::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization)
        AllBinary.add(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.createFactory(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory))
        AllBinary.add(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.newGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
        AllBinary.add(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.newTouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory())
        AllBinary.add(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.newGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
        nothing
end

