# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDCameraProjection"
require "org/microemu/device/swt/SwtDisplayGraphics"

module ::Org; module Allbinary; module Game; module Init

class GDSwtCameraProjection < ::Org::Allbinary::Game::Layer::GDCameraProjection
    class WidthGraphics < ::Org::Microemu::Device::Swt::SwtDisplayGraphics
        attr_accessor :scale, :origin

        def jfields_org_allbinary_game_init_GDSwtCameraProjection_WidthGraphics
            @scale = 0.0 unless instance_variable_defined?(:@scale)
            @origin = 0 unless instance_variable_defined?(:@origin)
        end
        

        def initialize(graphics, scale, origin)
            scale = scale.to_f
            super(graphics.g, graphics.getImage())
            jfields_org_allbinary_game_init_GDSwtCameraProjection_WidthGraphics
            @scale = scale
            @origin = origin
        end
        

        def drawImage(image, x, y, anchor)
            sourceWidth = image.getWidth()
            height = image.getHeight()
            width = ((sourceWidth).to_f * @scale).java_round_i
            if width <= 0
                return
            end
            left = ((((@origin + (((((((x - @origin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * @scale).java_round_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dx = ((anchor & ::Javax::Microedition::Lcdui::Graphics::RIGHT) != 0 ? width : ((anchor & ::Javax::Microedition::Lcdui::Graphics::HCENTER) != 0 ? (width).java_div(2) : 0))
            dy = ((anchor & ::Javax::Microedition::Lcdui::Graphics::BOTTOM) != 0 ? height : ((anchor & ::Javax::Microedition::Lcdui::Graphics::VCENTER) != 0 ? (height).java_div(2) : 0))
            @g.drawImage(image.getImage(), 0, 0, sourceWidth, height, ((((left - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height)
        end
        java_overload :drawImage, 4, -> { [::Javax::Microedition::Lcdui::Image, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Image)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    end
    

    def readFrame(graphics, pixels, width, height)
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return false
        end
        display = graphics
        if !(display.getImage().is_a?(::Org::Microemu::Device::Swt::SwtMutableImage))
            return false
        end
        image = display.getImage()
        if image.getWidth() < width || image.getHeight() < height
            return false
        end
        data = (image.getImage()).getImageData()
        if !(data.palette.isDirect)
            return false
        end
        y = 0
        while y < height
            data.getPixels(0, y, width, pixels, ((((y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            y += 1
        end
        red = data.palette.redMask
        green = data.palette.greenMask
        blue = data.palette.blueMask
        if red != 0xff0000 || green != 0xff00 || blue != 0xff
            r = Integer.numberOfTrailingZeros(red)
            g = Integer.numberOfTrailingZeros(green)
            b = Integer.numberOfTrailingZeros(blue)
            i = 0
            while i < ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                pixel = pixels[i]
                pixels[i] = (((((((((((pixel & red)) & 0xFFFFFFFF) >> ((r) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((((((((pixel & green)) & 0xFFFFFFFF) >> ((g) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((((pixel & blue)) & 0xFFFFFFFF) >> ((b) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                i += 1
            end
        end
        return true
    end
    java_overload :readFrame, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def viewport(graphics, x, y, scaleX, scaleY)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return false
        end
        transform = ::Org::Eclipse::Swt::Graphics::Transform.new(::Org::Eclipse::Swt::Widgets::Display.getDefault())
        begin
            transform.setElements(scaleX, 0, 0, scaleY, x, y)
            (graphics).g.setTransform(transform)
        ensure
            transform.dispose()
        end
        return true
    end
    java_overload :viewport, 5, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Numeric) && java_overload_args[4].is_a?(::Numeric) end
    

    def supportsSliderRotation()
        return true
    end
    java_overload :supportsSliderRotation, 0
    

    def rotateSlider(graphics, zoom, angle, centerX, centerY)
        zoom = zoom.to_f
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return
        end
        matrix = ::Org::Eclipse::Swt::Graphics::Transform.new(::Org::Eclipse::Swt::Widgets::Display.getDefault())
        begin
            swt = graphics
            util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            scale = zoom
            matrix.setElements(scale, 0, 0, scale, (util.SceneWindowWidth() * (1.0 - scale)).java_div(2), (util.SceneWindowHeight() * (1.0 - scale)).java_div(2))
            matrix.translate(centerX, centerY)
            matrix.rotate(angle)
            matrix.translate(((((-centerX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((-centerY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            swt.g.setTransform(matrix)
        ensure
            matrix.dispose()
        end
    end
    java_overload :rotateSlider, 5, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    def supportsWidthScale()
        return true
    end
    java_overload :supportsWidthScale, 0
    

    def scaleWidth(graphics, widthScale, originX)
        widthScale = widthScale.to_f
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return graphics
        end
        return WidthGraphics.new(graphics, widthScale, originX)
    end
    java_overload :scaleWidth, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Integer) end
    

    def reflect(graphics, zoom, y, height)
        zoom = zoom.to_f
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return
        end
        matrix = ::Org::Eclipse::Swt::Graphics::Transform.new(::Org::Eclipse::Swt::Widgets::Display.getDefault())
        begin
            util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            scale = zoom
            matrix.setElements(scale, 0, 0, -scale, (util.SceneWindowWidth() * (1.0 - scale)).java_div(2), (util.SceneWindowHeight() * (1.0 - scale)).java_div(2) + ((((((2 * y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * scale)
            (graphics).g.setTransform(matrix)
        ensure
            matrix.dispose()
        end
    end
    java_overload :reflect, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def transform(graphics, zoom)
        zoom = zoom.to_f
        if !(graphics.is_a?(::Org::Microemu::Device::Swt::SwtDisplayGraphics))
            return
        end
        matrix = ::Org::Eclipse::Swt::Graphics::Transform.new(::Org::Eclipse::Swt::Widgets::Display.getDefault())
        begin
            util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
            scale = zoom
            matrix.setElements(scale, 0, 0, scale, (util.SceneWindowWidth() * (1.0 - scale)).java_div(2), (util.SceneWindowHeight() * (1.0 - scale)).java_div(2))
            (graphics).g.setTransform(matrix)
        ensure
            matrix.dispose()
        end
    end
    java_overload :transform, 2, -> { [::Javax::Microedition::Lcdui::Graphics, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Numeric) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :Transform, "org/eclipse/swt/graphics/Transform" unless const_defined?(:Transform, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :ImageData, "org/eclipse/swt/graphics/ImageData" unless const_defined?(:ImageData, false); end; end; end; end
module ::Org; module Microemu; module Device; module Swt; autoload :SwtMutableImage, "org/microemu/device/swt/SwtMutableImage" unless const_defined?(:SwtMutableImage, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Widgets; autoload :Display, "org/eclipse/swt/widgets/Display" unless const_defined?(:Display, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :Image, "org/eclipse/swt/graphics/Image" unless const_defined?(:Image, false); end; end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :Image, "org/eclipse/swt/graphics/Image" unless const_defined?(:Image, false); end; end; end; end

end; end; end; end

