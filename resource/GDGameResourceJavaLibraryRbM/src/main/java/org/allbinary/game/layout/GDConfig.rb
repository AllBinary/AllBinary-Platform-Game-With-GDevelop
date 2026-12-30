# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDConfig
    attr_accessor :fingerControls, :exactText

    def jfields_org_allbinary_game_layout_GDConfig
        @fingerControls = false unless instance_variable_defined?(:@fingerControls)
        @exactText = false unless instance_variable_defined?(:@exactText)
    end

    def initialize
        jfields_org_allbinary_game_layout_GDConfig
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDConfig_instance
    end
    

    def getScale()
        if ::Org::Allbinary::AndroidUtil.isAndroid()
            return 0.75
        else
            return 1.0
        end
    end
    

    def getScale2()
        if ::Org::Allbinary::AndroidUtil.isAndroid()
            return 0.75
        else
            return 2.0
        end
    end
    

    def getInverseScale()
        if ::Org::Allbinary::AndroidUtil.isAndroid()
            return 1.0
        else
            return 0.75
        end
    end
    

    def getScaleHack()
        if ::Org::Allbinary::Game::Layer::SWTUtil.isSWT || ::Org::Allbinary::AndroidUtil.isAndroid()
            return 2
        else
            return 3
        end
    end
    

    def getFontScale(fontSize)
        fontSize = fontSize.to_f
        if ::Org::Allbinary::AndroidUtil.isAndroid()
            return fontSize
        else
            return fontSize / 2.0
        end
    end
    

    def getGameScale(androidScale, htmlScale, j2seScale)
        androidScale = androidScale.to_f
        htmlScale = htmlScale.to_f
        j2seScale = j2seScale.to_f
        if ::Org::Allbinary::AndroidUtil.isAndroid()
            return androidScale
        else
            if ::Org::Allbinary::J2MEUtil.isHTML()
                return htmlScale
            else
                return j2seScale
            end
        end
    end
    

    def setFingerControls(fingerControls)
        @fingerControls = fingerControls
    end
    

    def isFingerControls()
        return @fingerControls
    end
    

    def setExactText(exactText)
        @exactText = exactText
    end
    

    def getTextScale(layoutScale)
        layoutScale = layoutScale.to_f
        return (@exactText ? 1.0 : self.getScaleThreed(layoutScale))
    end
    

    def getScaleThreed(layoutScale)
        layoutScale = layoutScale.to_f
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        isThreed = false
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            isThreed = true
        end
        if ::Org::Allbinary::AndroidUtil.isAndroid() && isThreed
            return layoutScale
        else
            return 1.0
        end
    end

    def self.instance()
        GDConfig.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDConfig_instance) ? @@jfields_org_allbinary_game_layout_GDConfig_instance : nil
    end

    def self.instance=(value)
        GDConfig.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDConfig_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDConfig_instance = GDConfig.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDConfig.java_static_fields
            return GDConfig.const_get(name, false) if GDConfig.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; autoload :AndroidUtil, "org/allbinary/AndroidUtil" unless const_defined?(:AndroidUtil, false); end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end

begin
    GDConfig.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

