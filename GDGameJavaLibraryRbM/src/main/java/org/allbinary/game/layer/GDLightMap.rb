# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap
    attr_accessor :lights, :obstacles, :pixels, :colors, :width, :height, :ambient, :ready
    class Light
        attr_accessor :layer, :textured, :radius, :tint, :ray, :reach, :dx, :dy

        def jfields_org_allbinary_game_layer_GDLightMap_Light
            @layer = nil unless instance_variable_defined?(:@layer)
            @textured = false unless instance_variable_defined?(:@textured)
            @radius = 0 unless instance_variable_defined?(:@radius)
            @tint = nil unless instance_variable_defined?(:@tint)
            @ray = nil unless instance_variable_defined?(:@ray)
            @reach = (Array.new(GDLightMap::RAYS, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
            @dx = (Array.new(GDLightMap::RAYS, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
            @dy = (Array.new(GDLightMap::RAYS, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        end
        

        def initialize(layer, radius, red, green, blue, texture)
            jfields_org_allbinary_game_layer_GDLightMap_Light
            @layer = layer
            @textured = !(texture.empty?)
            @radius = radius
            side = ((((radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @tint = (Array.new(((((side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @ray = (Array.new(((((side * side) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :S) }
            width = 1
            height = 1
            source = [-1]
            if !(texture.empty?)
                image = GDWorldImage.load(texture)
                width = image.getWidth()
                height = image.getHeight()
                source = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                image.getRGB(source, 0, width, 0, 0, width, height)
            end
            i = 0
            while i < GDLightMap::RAYS
                @dx[i] = Math.cos((i).to_f * GDLightMap::ANGLE)
                @dy[i] = Math.sin((i).to_f * GDLightMap::ANGLE)
                i += 1
            end
            y = 0
            while y < side
                x = 0
                while x < side
                    index = ((((y * side + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    distance = Math.hypot(((((x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if distance >= (radius).to_f
                        x += 1; next
                    end
                    angle = Math.atan2(((((y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    @ray[index] = (((((((((angle / GDLightMap::ANGLE).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) & (((((GDLightMap::RAYS - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))).to_i + 32768) % 65536 - 32768)
                    pixel = source[((((((y * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(side)) * width + (((((x * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(side)]
                    strength = (1.0 - distance / (radius).to_f) * ((((pixel) & 0xFFFFFFFF) >> ((24) & 31))).to_f * ((pixel & 255)).to_f / 65025.0
                    @tint[index] = ((((((((red).to_f * strength)).java_d2i) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((((((green).to_f * strength)).java_d2i) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((blue).to_f * strength)).java_d2i
                    x += 1
                end
                y += 1
            end
        end
        

        def shadow(points)
            x = @layer.getXP()
            y = @layer.getYP()
            i = 0
            while i < points.length
                j = ((((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(points.length)
                ax = points[i] - (x).to_f
                ay = points[i + 1] - (y).to_f
                ex = points[j] - points[i]
                ey = points[j + 1] - points[i + 1]
                cross = ax * ey - ay * ex
                rayIndex = 0
                while rayIndex < GDLightMap::RAYS
                    determinant = @dx[rayIndex] * ey - @dy[rayIndex] * ex
                    if (determinant).abs < 0.000001
                        rayIndex += 1; next
                    end
                    distance = cross / determinant
                    if distance < 0.0 || distance * distance >= @reach[rayIndex]
                        rayIndex += 1; next
                    end
                    position = (ax * @dy[rayIndex] - ay * @dx[rayIndex]) / determinant
                    if position >= 0.0 && position <= 1.0
                        @reach[rayIndex] = distance * distance
                    end
                    rayIndex += 1
                end
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
    end
    class Obstacle
        attr_accessor :layer, :vertices, :world, :width, :height

        def jfields_org_allbinary_game_layer_GDLightMap_Obstacle
            @layer = nil unless instance_variable_defined?(:@layer)
            @vertices = nil unless instance_variable_defined?(:@vertices)
            @world = nil unless instance_variable_defined?(:@world)
            @width = 0.0 unless instance_variable_defined?(:@width)
            @height = 0.0 unless instance_variable_defined?(:@height)
        end
        

        def initialize(layer, width, height, vertices)
            width = width.to_f
            height = height.to_f
            jfields_org_allbinary_game_layer_GDLightMap_Obstacle
            @layer = layer
            @width = width
            @height = height
            @vertices = vertices
            @world = (Array.new(vertices.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        end
        

        def update()
            angle = ((@layer.gdObject.Angle()) * Math::PI / 180)
            cos = Math.cos(angle)
            sin = Math.sin(angle)
            w = @layer.gdObject.width
            h = @layer.gdObject.height
            i = 0
            while i < @vertices.length
                x = (@vertices[i] / @width - 0.5) * (w).to_f
                y = (@vertices[i + 1] / @height - 0.5) * (h).to_f
                @world[i] = @layer.getXP() + (w).to_f * 0.5 + cos * x - sin * y
                @world[i + 1] = @layer.getYP() + (h).to_f * 0.5 + sin * x + cos * y
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
    end

    def jfields_org_allbinary_game_layer_GDLightMap
        @lights = ::Java::Util::ArrayList.new()
        @obstacles = ::Java::Util::ArrayList.new()
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @colors = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @ambient = 0 unless instance_variable_defined?(:@ambient)
        @ready = false unless instance_variable_defined?(:@ready)
    end

    def initialize
        jfields_org_allbinary_game_layer_GDLightMap
    end
    

    def reset()
        java_monitor.synchronize do
        @ready = false
        @lights.clear()
        @obstacles.clear()
        @width = 0
        end
    end
    

    def initialized()
        return @width > 0
    end
    

    def begin_(width, height, red, green, blue)
        @width = width
        @height = height
        @ambient = (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
        @pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @colors = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    # throws Exception
    def addLight(layers, radius, red, green, blue, texture)
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if @lights.isEmpty()
                layer.lightMap = self
            end
            @lights.add(Light.new(layer, radius, red, green, blue, texture))
            i += 1
        end
    end
    

    def addObstacle(layers, width, height, points)
        width = width.to_f
        height = height.to_f
        i = 0
        while i < layers.size()
            @obstacles.add(Obstacle.new(layers.get(i), width, height, points))
            i += 1
        end
    end
    

    def finish()
        @ready = true
    end
    

    def paint(graphics)
        java_monitor.synchronize do
        if !(@ready) || @width == 0 || !(GDCameraProjection.getInstance().readFrame(graphics, @pixels, @width, @height))
            return
        end
        Arrays.fill(@colors, @ambient)
        (@obstacles).java_for_each do |obstacle|
            obstacle.update()
        end
        (@lights).java_for_each do |light|
            if !(light.layer.isVisible()) || !(light.layer.sceneLayerVisible)
                next
            end
            radius = light.radius
            Arrays.fill(light.reach, ((((radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            (@obstacles).java_for_each do |obstacle|
                if obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible
                    light.shadow(obstacle.world)
                end
            end
            cx = light.layer.getXP()
            cy = light.layer.getYP()
            angle = (light.textured ? light.layer.gdObject.Angle() : 0)
            cos = Math.cos(((angle) * Math::PI / 180))
            sin = Math.sin(((angle) * Math::PI / 180))
            right = [((((cx + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @width].min
            bottom = [((((cy + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @height].min
            left = [0, ((((cx - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            y = [0, ((((cy - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            while y < bottom
                dy = ((((y - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                index = ((((y * @width + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                sample = (((((dy + radius) * radius * 2 + left - cx + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x = left
                while x < right
                    dx = ((((x - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    rgb = 0
                    if angle == 0
                        rgb = light.tint[sample]
                    else
                        u = ((((radius + ((((((dx).to_f * cos + (dy).to_f * sin).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        v = ((((radius + ((((((dy).to_f * cos - (dx).to_f * sin).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if u < 0 || v < 0 || u >= ((((radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || v >= ((((radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            x += 1; index += 1; sample += 1; next
                        end
                        rgb = light.tint[v * radius * 2 + u]
                    end
                    if rgb == 0 || (((((dx * dx + dy * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f > light.reach[light.ray[sample]]
                        x += 1; index += 1; sample += 1; next
                    end
                    old = @colors[index]
                    @colors[index] = ((((([255, ((((((old) >> ((16) & 31)) + ((rgb) >> ((16) & 31))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((((([255, (((old) >> ((8) & 31)) & 255) + (((rgb) >> ((8) & 31)) & 255)].min) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | [255, (old & 255) + (rgb & 255)].min
                    x += 1
                    index += 1
                    sample += 1
                end
                y += 1
            end
        end
        index = 0
        while index < @pixels.length
            pixel = @pixels[index]
            color = @colors[index]
            @pixels[index] = (0xff000000 - 0x100000000) | (((((((((((((pixel) >> ((16) & 31) & 255) * ((color) >> ((16) & 31))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((((((pixel) >> ((8) & 31) & 255) * ((color) >> ((8) & 31) & 255)).java_div(255))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | ((pixel & 255) * (color & 255)).java_div(255)
            index += 1
        end
        graphics.drawRGB(@pixels, 0, @width, 0, 0, @width, @height, false)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RAYS, 1024)
        begin
            const_set(:NONE, GDLightMap.new())
            const_set(:ANGLE, (2 * Math::PI).java_div(RAYS))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE, :RAYS, :ANGLE].include?(name)
            GDLightMap.java_static_fields
            return GDLightMap.const_get(name, false) if GDLightMap.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDCameraProjection, "org/allbinary/game/layer/GDCameraProjection" unless const_defined?(:GDCameraProjection, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDLightMap.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

