# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# A single optional animation binding per live layer. 
class GDSkeletalSprite
    attr_accessor :fractionalMillis, :horizontalAnchor, :verticalAnchor
    class Factory
        

        # throws Exception
        def create(width, height)
            return GDSkeletalSprite::EMPTY
        end
    end
    class Texture
        attr_accessor :width, :height, :pixels

        def jfields_org_allbinary_game_layer_GDSkeletalSprite_Texture
            @width = 0 unless instance_variable_defined?(:@width)
            @height = 0 unless instance_variable_defined?(:@height)
            @pixels = nil unless instance_variable_defined?(:@pixels)
        end
        

        def initialize(asset)
            jfields_org_allbinary_game_layer_GDSkeletalSprite_Texture
            source = GDWorldImage.load(asset)
            @width = source.getWidth()
            @height = source.getHeight()
            @pixels = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            source.getRGB(@pixels, 0, @width, 0, 0, @width, @height)
        end
    end

    def jfields_org_allbinary_game_layer_GDSkeletalSprite
        @fractionalMillis = 0.0 unless instance_variable_defined?(:@fractionalMillis)
        @horizontalAnchor = 0.0 unless instance_variable_defined?(:@horizontalAnchor)
        @verticalAnchor = 0.0 unless instance_variable_defined?(:@verticalAnchor)
    end

    def initialize
        jfields_org_allbinary_game_layer_GDSkeletalSprite
    end
    

    def offsetX(width)
        return ((width).to_f * @horizontalAnchor).java_round_i
    end
    

    def offsetY(height)
        return ((height).to_f * @verticalAnchor).java_round_i
    end
    

    def scaledMillis(elapsed, speed)
        speed = speed.to_f
        if elapsed <= 0 || speed == 0.0
            return 0
        end
        scaled = @fractionalMillis + (elapsed).to_f * (speed).abs
        whole = (scaled).java_d2l
        @fractionalMillis = scaled - (whole).to_f
        return whole
    end
    

    def self.register(key, factory)
        FACTORIES.put(key, factory)
    end
    

    # throws Exception
    def self.update(layer, key, millis)
        if layer.skeleton == GDSkeletalSprite::EMPTY
            factory = FACTORIES.get(key)
            if factory == nil
                raise ::Java::Lang::IllegalStateException.new("Missing skeletal sprite factory " + (key).java_text)
            end
            width = layer.gdObject.width
            height = layer.gdObject.height
            if width <= 0 || height <= 0
                return
            end
            layer.skeleton = factory.create(width, height)
        end
        clip = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration)
        pixels = layer.skeleton.advance(clip, (layer.animationPaused ? 0 : layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)))
        if pixels.length != 0
            if layer.worldImage.length == 0
                first = ::Javax::Microedition::Lcdui::Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true)
                layer.worldImage = [GDWorldImage.new(first)]
            end
            layer.worldImage[0].setFrame(pixels)
        end
    end
    

    def setMixDuration(seconds)
        seconds = seconds.to_f
    end
    

    # throws Exception
    def advance(clip, millis)
        return (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDSkeletalSprite.new())
            const_set(:FACTORIES, ::Java::Util::HashMap.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY, :FACTORIES].include?(name)
            GDSkeletalSprite.java_static_fields
            return GDSkeletalSprite.const_get(name, false) if GDSkeletalSprite.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDSkeletalSprite.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

