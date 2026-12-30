# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Software particles in scene coordinates. Active particles occupy the start of the array. 
class GDParticleEmitter
    attr_accessor :particles, :random, :count, :remaining, :credit, :flow, :autoDestroy, :radius, :angle, :arc, :force, :forceRange, :lifetime, :lifeRange, :gravityX, :gravityY, :start, :end, :additive, :line, :width, :height, :initialSize, :sizeChange, :texture, :textureWidth, :textureHeight, :pixels, :disk, :minSpin, :spinRange
    alias_method :end_, :end
    alias_method :end_=, :end=
    class Particle
        attr_accessor :x, :y, :vx, :vy, :age, :life, :spin, :bearing

        def jfields_org_allbinary_game_layer_GDParticleEmitter_Particle
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @age = 0.0 unless instance_variable_defined?(:@age)
            @life = 0.0 unless instance_variable_defined?(:@life)
            @spin = 0.0 unless instance_variable_defined?(:@spin)
            @bearing = 0.0 unless instance_variable_defined?(:@bearing)
        end

        def initialize
            jfields_org_allbinary_game_layer_GDParticleEmitter_Particle
        end
    end

    def jfields_org_allbinary_game_layer_GDParticleEmitter
        @particles = nil unless instance_variable_defined?(:@particles)
        @random = ::Java::Util::Random.new()
        @count = 0 unless instance_variable_defined?(:@count)
        @remaining = 0 unless instance_variable_defined?(:@remaining)
        @credit = 0.0 unless instance_variable_defined?(:@credit)
        @flow = 0.0 unless instance_variable_defined?(:@flow)
        @autoDestroy = false unless instance_variable_defined?(:@autoDestroy)
        @radius = 0.0 unless instance_variable_defined?(:@radius)
        @angle = 0.0 unless instance_variable_defined?(:@angle)
        @arc = 0.0 unless instance_variable_defined?(:@arc)
        @force = 0.0 unless instance_variable_defined?(:@force)
        @forceRange = 0.0 unless instance_variable_defined?(:@forceRange)
        @lifetime = 0.0 unless instance_variable_defined?(:@lifetime)
        @lifeRange = 0.0 unless instance_variable_defined?(:@lifeRange)
        @gravityX = 0.0 unless instance_variable_defined?(:@gravityX)
        @gravityY = 0.0 unless instance_variable_defined?(:@gravityY)
        @start = nil unless instance_variable_defined?(:@start)
        @end = nil unless instance_variable_defined?(:@end)
        @additive = false unless instance_variable_defined?(:@additive)
        @line = false unless instance_variable_defined?(:@line)
        @width = 0.0 unless instance_variable_defined?(:@width)
        @height = 0.0 unless instance_variable_defined?(:@height)
        @initialSize = 0.0 unless instance_variable_defined?(:@initialSize)
        @sizeChange = 0.0 unless instance_variable_defined?(:@sizeChange)
        @texture = [-1]
        @textureWidth = 1
        @textureHeight = 1
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @disk = false unless instance_variable_defined?(:@disk)
        @minSpin = 0.0 unless instance_variable_defined?(:@minSpin)
        @spinRange = 0.0 unless instance_variable_defined?(:@spinRange)
    end
    

    def initialize(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
        flow = flow.to_f
        radius = radius.to_f
        fromAngle = fromAngle.to_f
        toAngle = toAngle.to_f
        minForce = minForce.to_f
        maxForce = maxForce.to_f
        minLife = minLife.to_f
        maxLife = maxLife.to_f
        gravityX = gravityX.to_f
        gravityY = gravityY.to_f
        width = width.to_f
        height = height.to_f
        initialSize = initialSize.to_f
        finalSize = finalSize.to_f
        jfields_org_allbinary_game_layer_GDParticleEmitter
        @particles = Array.new([1, capacity].max, nil)
        @flow = flow
        @autoDestroy = autoDestroy
        @radius = radius
        @angle = fromAngle
        @arc = toAngle - fromAngle
        @force = minForce
        @forceRange = maxForce - minForce
        @lifetime = minLife
        @lifeRange = maxLife - minLife
        @gravityX = gravityX
        @gravityY = gravityY
        @start = start
        @end = end_
        @additive = additive
        @line = line
        @width = width
        @height = height
        @initialSize = initialSize * 0.01
        @sizeChange = (finalSize - initialSize) * 0.01
        if !(line) && !(resource.empty?)
            image = GDWorldImage.load(resource)
            @textureWidth = image.getWidth()
            @textureHeight = image.getHeight()
            @texture = (Array.new(((((@textureWidth * @textureHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            image.getRGB(@texture, 0, @textureWidth, 0, 0, @textureWidth, @textureHeight)
        end
        @remaining = tank
    end
    

    def configureRendering(disk, minSpin, maxSpin)
        minSpin = minSpin.to_f
        maxSpin = maxSpin.to_f
        @disk = disk
        @minSpin = ((minSpin) * Math::PI / 180)
        @spinRange = ((maxSpin - minSpin) * Math::PI / 180)
    end
    

    def size()
        return @count
    end
    

    def emit()
        if @particles[@count] == nil
            @particles[@count] = Particle.new()
        end
        particle = @particles[(jp = @count; @count = ((((@count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
        direction = ((@angle + @arc * @random.nextDouble()) * Math::PI / 180)
        speed = @force + @forceRange * @random.nextDouble()
        distance = @radius * Math.sqrt(@random.nextDouble())
        bearing = @random.nextDouble() * 2.0 * Math::PI
        particle.x = distance * Math.cos(bearing)
        particle.y = distance * Math.sin(bearing)
        particle.vx = speed * Math.cos(direction)
        particle.vy = speed * Math.sin(direction)
        particle.age = 0.0
        particle.spin = @minSpin + @spinRange * @random.nextDouble()
        particle.bearing = direction
        particle.life = (0.001).java_max(@lifetime + @lifeRange * @random.nextDouble())
        if @remaining > 0
            @remaining = ((((@remaining - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def step(elapsed)
        seconds = (elapsed).to_f * 0.001
        i = ((((@count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            particle = @particles[i]
            particle.age += seconds
            if particle.age >= particle.life
                (java_aN69905 = @particles; java_iN69905 = i; java_aN69905[java_iN69905] = @particles[(@count = ((((@count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))])
                @particles[@count] = particle
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            particle.x += (particle.vx + @gravityX * seconds * 0.5) * seconds
            particle.y += (particle.vy + @gravityY * seconds * 0.5) * seconds
            particle.vx += @gravityX * seconds
            particle.vy += @gravityY * seconds
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        @credit += (@flow < 0.0 ? @particles.length : @flow * seconds)
        requested = (@credit).java_d2i
        @credit -= (requested).to_f
        i = 0
        while i < requested && @remaining != 0 && @count < @particles.length
            self.emit()
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return @autoDestroy && @remaining == 0 && @count == 0
    end
    

    def channel(index, t)
        t = t.to_f
        return [0, [255, (((@start[index]).to_f + ((((((@end[index] - @start[index]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * t)).java_d2i].min].max
    end
    

    def blend(index, alpha, red, green, blue)
        if alpha == 0
            return
        end
        previous = @pixels[index]
        weight = (@additive ? 255 : ((((255 - alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        a = [255, ((((alpha + ((((((((previous) & 0xFFFFFFFF) >> ((24) & 31)) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        r = [255, ((((((red * alpha + ((((previous) & 0xFFFFFFFF) >> ((16) & 31)) & 255) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(255)].min
        g = [255, ((((((green * alpha + ((((previous) & 0xFFFFFFFF) >> ((8) & 31)) & 255) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(255)].min
        b = [255, ((((((blue * alpha + (previous & 255) * weight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(255)].min
        @pixels[index] = (((((a) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((r) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((g) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | b
    end
    

    def paint(graphics, x, y)
        if @count == 0
            return
        end
        left = 2147483647
        top = 2147483647
        right = (-2147483648)
        bottom = (-2147483648)
        pad = ((((2 + (((@width + @height) * (@initialSize).java_max(@initialSize + @sizeChange)).ceil).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        i = 0
        while i < @count
            p = @particles[i]
            left = [left, (((((p.x).java_d2i - pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            right = [right, (((((p.x).java_d2i + pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            top = [top, (((((p.y).java_d2i - pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            bottom = [bottom, (((((p.y).java_d2i + pad) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            i += 1
        end
        left = (left).java_max(graphics.getClipX() - x)
        top = (top).java_max(graphics.getClipY() - y)
        right = (right).java_min(graphics.getClipX() + graphics.getClipWidth() - x)
        bottom = (bottom).java_min(graphics.getClipY() + graphics.getClipHeight() - y)
        stride = ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        rows = ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if stride <= 0 || rows <= 0
            return
        end
        length = ((((stride * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @pixels.length < length
            @pixels = (Array.new(((((length + (length).java_div(4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        Arrays.fill(@pixels, 0, length, 0)
        i = 0
        while i < @count
            p = @particles[i]
            t = p.age / p.life
            alpha = self.channel(3, t)
            red = self.channel(0, t)
            green = self.channel(1, t)
            blue = self.channel(2, t)
            scale = @initialSize + t * @sizeChange
            w = [1, (((((@width * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            h = [1, (((((@height * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            cx = (((((((((p.x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            cy = (((((((((p.y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if @disk
                dy = [((((-w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((-cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                while dy <= ([w, ((((rows - 1 - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min).to_f
                    extent = (Math.sqrt((w).to_f * (w).to_f - dy * dy)).java_d2i
                    dx = [((((-extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((-cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                    while dx <= ([extent, ((((stride - 1 - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min).to_f
                        self.blend(((cy).to_f + dy) * (stride).to_f + (cx).to_f + dx, alpha, red, green, blue)
                        dx += 1
                    end
                    dy += 1
                end
            elsif @line
                direction = (p.spin == 0.0 && (p.vx != 0.0 || p.vy != 0.0) ? Math.atan2(p.vy, p.vx) : p.bearing + p.age * p.spin)
                cos = Math.cos(direction)
                sin = Math.sin(direction)
                j = (((((-w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(2)
                while j < ((((w - (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    k = (((((-h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(2)
                    while k < ((((h - (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        px = ((((cx + (((((cos * (j).to_f - sin * (k).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        py = ((((cy + (((((sin * (j).to_f + cos * (k).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if px >= 0 && py >= 0 && px < stride && py < rows
                            self.blend(((((py * stride + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), alpha, red, green, blue)
                        end
                        k += 1
                    end
                    j += 1
                end
            elsif p.spin != 0.0
                cos = Math.cos(p.age * p.spin)
                sin = Math.sin(p.age * p.spin)
                radius = (((Math.hypot(w, h)).java_div(2)).ceil).java_d2i
                py = [0, ((((cy - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                while py < [rows, ((((cy + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    px = [0, ((((cx - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                    while px < [stride, ((((cx + radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                        dx = (((((px - cx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f + 0.5
                        dy = (((((py - cy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f + 0.5
                        sx = (((0.5 + (dx * cos + dy * sin) / (w).to_f) * (@textureWidth).to_f).floor).java_d2i
                        sy = (((0.5 + (dy * cos - dx * sin) / (h).to_f) * (@textureHeight).to_f).floor).java_d2i
                        if sx < 0 || sy < 0 || sx >= @textureWidth || sy >= @textureHeight
                            px += 1; next
                        end
                        sample = @texture[sy * @textureWidth + sx]
                        self.blend(((((py * stride + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((alpha * (((sample) & 0xFFFFFFFF) >> ((24) & 31))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((red * ((((sample) & 0xFFFFFFFF) >> ((16) & 31)) & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((green * ((((sample) & 0xFFFFFFFF) >> ((8) & 31)) & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((blue * (sample & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255))
                        px += 1
                    end
                    py += 1
                end
            else
                ox = ((((cx - (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                oy = ((((cy - (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                py = [0, oy].max
                while py < [rows, ((((oy + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    sy = ((((((py - oy) * @textureHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(h)
                    px = [0, ox].max
                    while px < [stride, ((((ox + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                        sample = @texture[sy * @textureWidth + ((((((px - ox) * @textureWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(w)]
                        self.blend(((((py * stride + px) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((alpha * (((sample) & 0xFFFFFFFF) >> ((24) & 31))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((red * ((((sample) & 0xFFFFFFFF) >> ((16) & 31)) & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((green * ((((sample) & 0xFFFFFFFF) >> ((8) & 31)) & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255), (((((blue * (sample & 255)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255))
                        px += 1
                    end
                    py += 1
                end
            end
            i += 1
        end
        i = 0
        while i < length
            pixel = @pixels[i]
            alpha = ((pixel) & 0xFFFFFFFF) >> ((24) & 31)
            if alpha > 0 && alpha < 255
                @pixels[i] = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((((((((pixel) & 0xFFFFFFFF) >> ((16) & 31)) & 255) * 255).java_idiv(alpha))) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((((((((pixel) & 0xFFFFFFFF) >> ((8) & 31)) & 255) * 255).java_idiv(alpha))) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((pixel & 255) * 255).java_idiv(alpha))
            end
            i += 1
        end
        graphics.drawRGB(@pixels, 0, stride, ((((x + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), stride, rows, true)
    end
end

module ::Java; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

end; end; end; end

