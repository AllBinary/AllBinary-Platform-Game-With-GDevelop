# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class GDCameraProjection
    

    def self.getInstance()
        return @@instance
    end
    

    def self.install(projection)
        @@instance = projection
    end
    

    def prepareSprite(animation)
    end
    

    def beginOpacity(graphics, fraction)
        fraction = fraction.to_f
        return 1.0
    end
    

    def endOpacity(graphics, previous)
        previous = previous.to_f
    end
    

    # throws Exception
    def textBackdrop(layer, resource)
    end
    

    def labelButtons(buttons)
    end
    

    def beginLighting(graphics)
        return graphics
    end
    

    def finishLighting(screen, scene)
    end
    

    def publishFrame(scene)
    end
    

    def readFrame(graphics, pixels, width, height)
        return false
    end
    

    def clipViewport(graphics, x, y, width, height)
        graphics.clipRect(x, y, width, height)
        return 0
    end
    

    def restoreViewport(graphics, saved, x, y, width, height)
        graphics.setClip(x, y, width, height)
    end
    

    def viewport(graphics, x, y, scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        return false
    end
    

    def supportsSliderRotation()
        return false
    end
    

    def rotateSlider(graphics, zoom, angle, centerX, centerY)
        zoom = zoom.to_f
    end
    

    def supportsWidthScale()
        return false
    end
    

    def scaleWidth(graphics, widthScale, originX)
        widthScale = widthScale.to_f
        return graphics
    end
    

    def reflect(graphics, zoom, y, height)
        zoom = zoom.to_f
        self.transform(graphics, zoom)
    end
    

    def transform(graphics, zoom)
        zoom = zoom.to_f
    end

    def self.instance()
        GDCameraProjection.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        GDCameraProjection.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = GDCameraProjection.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDCameraProjection.java_static_fields
            return GDCameraProjection.const_get(name, false) if GDCameraProjection.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    GDCameraProjection.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

