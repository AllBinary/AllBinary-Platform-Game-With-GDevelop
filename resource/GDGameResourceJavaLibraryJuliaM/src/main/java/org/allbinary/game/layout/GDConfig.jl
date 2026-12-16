#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.layer.SWTUtil
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory

mutable struct GDConfig <: JObject
    GDConfig() = new()
end

const GDConfig_instanceValue = Ref{Any}(nothing)
const GDConfig_instanceSet = Ref(false)
function staticGet_instance(::Type{GDConfig})
    if !GDConfig_instanceSet[]
        GDConfig_instanceSet[] = true
        GDConfig_instanceValue[] = AllBinary.newGDConfig()
    end
    GDConfig_instanceValue[]
end
function staticSet_instance(::Type{GDConfig}, value)
    GDConfig_instanceSet[] = true
    GDConfig_instanceValue[] = value
end

function initFieldsGDConfig(this::GDConfig)
    nothing
end

function initGDConfig(this::GDConfig)
    initFieldsGDConfig(this)
end

function newGDConfig()
    this = GDConfig()
    initGDConfig(this)
    this
end


function getInstance(::Type{GDConfig})
        return staticGet_instance(GDConfig)
end


function getScale(this::GDConfig)
        if AllBinary.isAndroid(AndroidUtil)
            return 0.75f0
        else
            return 1.0f0
        end
end


function getScale2(this::GDConfig)
        if AllBinary.isAndroid(AndroidUtil)
            return 0.75f0
        else
            return 2.0f0
        end
end


function getInverseScale(this::GDConfig)
        if AllBinary.isAndroid(AndroidUtil)
            return 1.0f0
        else
            return 0.75f0
        end
end


function getScaleHack(this::GDConfig)
        if staticGet_isSWT(SWTUtil) || AllBinary.isAndroid(AndroidUtil)
            return (2 % Int32)
        else
            return (3 % Int32)
        end
end


function getFontScale(this::GDConfig, fontSize)
        if AllBinary.isAndroid(AndroidUtil)
            return fontSize
        else
            return jDivide(fontSize, 2.0f0)
        end
end


function getGameScale(this::GDConfig, androidScale, htmlScale, j2seScale)
        if AllBinary.isAndroid(AndroidUtil)
            return androidScale
        else
            if AllBinary.isHTML(J2MEUtil)
                return htmlScale
            else
                return j2seScale
            end
        end
end


function getScaleThreed(this::GDConfig, layoutScale)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        local isThreed::Bool = false
        if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D)
            isThreed = true
        end
        if AllBinary.isAndroid(AndroidUtil) && isThreed
            return layoutScale
        else
            return 1.0f0
        end
end

