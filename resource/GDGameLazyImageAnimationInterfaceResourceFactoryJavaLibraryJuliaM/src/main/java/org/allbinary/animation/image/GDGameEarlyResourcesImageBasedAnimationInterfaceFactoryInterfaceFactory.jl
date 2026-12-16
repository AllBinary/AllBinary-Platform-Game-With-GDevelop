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
# package org.allbinary.animation.image
# java-import org.allbinary.game.resource.ResourceLoadingLevelFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.logic.StdUtil

# extends BaseResourceAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory <: JObject
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() = new()
end

const GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSValue = Ref{Any}(nothing)
const GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSSet = Ref(false)
function staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS(::Type{GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory})
    if !GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSSet[]
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSSet[] = true
        GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSValue[] = "Early Image Animations"
    end
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSValue[]
end
function staticSet_DEFAULT_EARLY_IMAGE_ANIMATIONS(::Type{GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory}, value)
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSSet[] = true
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONSValue[] = value
end

function initFieldsGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    nothing
end


function initGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, name)
        jInitBase(:BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, name, AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)))
        nothing
end

function newGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(name)
    initializeJavaClass(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this, name)
    this
end


function init(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        AllBinary.initImageCache(this, AllBinary.getInstance(ImageCacheFactory), level)
        nothing
end


function initImageCache(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        if AllBinary.isInitialized(this)
            return
        end
        jSuperInvoke(AllBinary.init, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        nothing
end


function isFeature(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) && AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) && !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end


function isLoadingLevel(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        if level == AllBinary.getLevel(AllBinary.getInstance(ResourceLoadingLevelFactory).LOAD_EARLY)
            return true
        else
            return jSuperInvoke(AllBinary.isLoadingLevel, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        end
end


function addRectangles(this::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
        nothing
        nothing
end

