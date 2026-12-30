#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory"

module ::Org; module Allbinary; module Animation; module Image

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory < ::Org::Allbinary::Animation::Resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory
    

    def initialize(name)
        super(name, ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable(), ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable())
    end
    

    # throws Exception
    def init(level)
        self.initImageCache(::Org::Allbinary::Image::ImageCacheFactory.getInstance(), level)
    end
    java_overload :init, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def initImageCache(imageCache, level)
        if self.isInitialized()
            return
        end
        portion = 120
        loadingString = (self.to_s).java_text + " Loading: "
        index = 0
        progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
        progressCanvas.addNormalPortion(portion, (loadingString).java_text + ((jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)).to_s)
        self.addRectangles()
        progressCanvas.addNormalPortion(portion, (loadingString).java_text + ((jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)).to_s)
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:init, 1).bind(self).call(level)
    end
    java_overload :initImageCache, 2, -> { [::Org::Allbinary::Image::ImageCache, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Image::ImageCache)) && java_overload_args[1].is_a?(::Integer) end
    

    def isLoadingLevel(level)
        if level > 0 && level < ((((2147483647 - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return true
        else
            return GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.superclass.java_super_method(:isLoadingLevel, 1).bind(self).call(level)
        end
    end
    java_overload :isLoadingLevel, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def isFeature()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(::Org::Allbinary::Game::Configuration::Feature::GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !(features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL))
            return true
        else
            return false
        end
    end
    java_overload :isFeature, 0
    

    # throws Exception
    def addRectangles()
    end
    java_overload :addRectangles, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DEFAULT_IMAGE_ANIMATIONS, "Image Animations")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DEFAULT_IMAGE_ANIMATIONS].include?(name)
            GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.java_static_fields
            return GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.const_get(name, false) if GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GraphicsFeatureFactory, "org/allbinary/game/configuration/feature/GraphicsFeatureFactory" unless const_defined?(:GraphicsFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvas, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" unless const_defined?(:ProgressCanvas, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end

begin
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

