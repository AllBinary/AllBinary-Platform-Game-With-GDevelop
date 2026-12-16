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
# java-import org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.resource.ResourceInitialization

# extends ResourceInitialization: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization <: JObject
    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization() = new()
end


function initFieldsGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(this::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)
    nothing
end


function initGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(this::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)
        jInitBase(:ResourceInitialization, this)
        initFieldsGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(this)
        nothing
        nothing
end

function newGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization()
    initializeJavaClass(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)
    this = GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization()
    initGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(this)
    this
end


function init(this::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)
        local featuredAnimationInterfaceFactoryInterfaceFactory = AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory)
        AllBinary.add(featuredAnimationInterfaceFactoryInterfaceFactory, AllBinary.newGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
        AllBinary.add(featuredAnimationInterfaceFactoryInterfaceFactory, AllBinary.newGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
        nothing
end

