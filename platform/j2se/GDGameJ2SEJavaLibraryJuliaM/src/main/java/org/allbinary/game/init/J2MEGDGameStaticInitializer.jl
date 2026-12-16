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
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.resource.ResourceInitialization
# java-import org.allbinary.game.init.GDGameStaticInitializer

# extends GDGameStaticInitializer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct J2MEGDGameStaticInitializer <: JObject
    J2MEGDGameStaticInitializer() = new()
end


function initFieldsJ2MEGDGameStaticInitializer(this::J2MEGDGameStaticInitializer)
    nothing
end


function initJ2MEGDGameStaticInitializer(this::J2MEGDGameStaticInitializer, resourceInitializationArray, portion)
        jInitBase(:GDGameStaticInitializer, this, resourceInitializationArray, portion)
        nothing
end

function newJ2MEGDGameStaticInitializer(resourceInitializationArray, portion)
    initializeJavaClass(J2MEGDGameStaticInitializer)
    this = J2MEGDGameStaticInitializer()
    initJ2MEGDGameStaticInitializer(this, resourceInitializationArray, portion)
    this
end


function initFeatureResources(this::J2MEGDGameStaticInitializer)
        AllBinary.add(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.newGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(staticGet_DEFAULT_IMAGE_ANIMATIONS(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)))
        nothing
end

