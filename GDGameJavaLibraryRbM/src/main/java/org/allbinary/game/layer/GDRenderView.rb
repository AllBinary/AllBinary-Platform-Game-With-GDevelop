# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView
    attr_accessor :layers, :left, :top, :width, :height, :excluded

    def jfields_org_allbinary_game_layer_GDRenderView
        @layers = AllBinaryGameLayerManager.getNullInstance()
        @left = 0 unless instance_variable_defined?(:@left)
        @top = 0 unless instance_variable_defined?(:@top)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @excluded = ""
    end

    def initialize
        jfields_org_allbinary_game_layer_GDRenderView
    end
    

    def capture(layers, left, top, width, height, excluded)
        @layers = layers
        @left = left
        @top = top
        @width = width
        @height = height
        @excluded = excluded
    end
    

    # throws Exception
    def paint(graphics, x, y, width, height)
        if @width <= 0 || @height <= 0 || width <= 0 || height <= 0
            return false
        end
        clipX = graphics.getClipX()
        clipY = graphics.getClipY()
        clipW = graphics.getClipWidth()
        clipH = graphics.getClipHeight()
        if x >= ((((clipX + clipW) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || y >= ((((clipY + clipH) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || ((((x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipX || ((((y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= clipY
            return true
        end
        projection = GDCameraProjection.getInstance()
        saved = projection.clipViewport(graphics, x, y, width, height)
        mapped = false
        begin
            mapped = projection.viewport(graphics, x, y, (width).to_f / (@width).to_f, (height).to_f / (@height).to_f)
            if !(mapped)
                return false
            end
            i = @layers.getSize() - 1
            while i >= 0
                if !(@layers.getLayerAt(i).is_a?(GDGameLayer))
                    i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                item = @layers.getLayerAt(i)
                if !(item.isVisible()) || item.isDestroyed() || item.renderView != GDRenderView::EMPTY || (@excluded == item.gdObject.name)
                    i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                item.paintView(graphics, @left, @top, true)
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        ensure
            if mapped
                projection.transform(graphics, 1.0)
            end
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        end
        return true
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDRenderView.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDRenderView.java_static_fields
            return GDRenderView.const_get(name, false) if GDRenderView.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false)
autoload :GDCameraProjection, "org/allbinary/game/layer/GDCameraProjection" unless const_defined?(:GDCameraProjection, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    GDRenderView.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

