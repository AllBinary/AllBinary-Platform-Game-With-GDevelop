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
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.logic.StdUtil

# extends BaseResourceAnimationInterfaceFactoryInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory <: JObject
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory() = new()
end

const GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSValue = Ref{Any}(nothing)
const GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSSet = Ref(false)
function staticGet_DEFAULT_IMAGE_ANIMATIONS(::Type{GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory})
    if !GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSSet[]
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSSet[] = true
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSValue[] = "Image Animations"
    end
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSValue[]
end
function staticSet_DEFAULT_IMAGE_ANIMATIONS(::Type{GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory}, value)
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSSet[] = true
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONSValue[] = value
end

function initFieldsGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)
    nothing
end


function initGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, name)
        jInitBase(:BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, name, AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)), AllBinary.createHashtable(AllBinary.getInstance(StdUtil)))
        nothing
end

function newGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(name)
    initializeJavaClass(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)
    this = GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory()
    initGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(this, name)
    this
end


function init(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        AllBinary.initImageCache(this, AllBinary.getInstance(ImageCacheFactory), level)
        nothing
end


function initImageCache(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, imageCache::jOverloadType(:ImageCache), level)
        if AllBinary.isInitialized(this)
            return
        end
        local portion::Int32 = (120 % Int32)
        local loadingString = jstr(AllBinary.toString(this)) * jstr(" Loading: ")
        local index::Int32 = (0 % Int32)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.addNormalPortion(progressCanvas, portion, jstr(loadingString) * jstr((let old = index; index += Int32(1); old end)))
        AllBinary.addRectangles(this)
        AllBinary.addNormalPortion(progressCanvas, portion, jstr(loadingString) * jstr((let old = index; index += Int32(1); old end)))
        jSuperInvoke(AllBinary.init, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        nothing
end


function isLoadingLevel(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, level)
        if level > (0 % Int32) && level < staticGet_MAX_VALUE(Integer) - (100 % Int32)
            return true
        else
            return jSuperInvoke(AllBinary.isLoadingLevel, BaseResourceAnimationInterfaceFactoryInterfaceFactory, this, level)
        end
end


function isFeature(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_GRAPHICS) && AllBinary.isFeature(features, AllBinary.getInstance(GraphicsFeatureFactory).IMAGE_TO_ARRAY_GRAPHICS) && !AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            return true
        else
            return false
        end
end


function addRectangles(this::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)
        nothing
        nothing
end

