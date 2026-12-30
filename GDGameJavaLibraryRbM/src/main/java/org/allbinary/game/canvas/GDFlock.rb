# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Integrates one flock per object collection. All steering uses the same pre-step positions. 
class GDFlock
    attr_accessor :flock, :stepped, :birds
    class Bird
        attr_accessor :x, :y, :vx, :vy, :ax, :ay, :requestX, :requestY, :speed, :acceleration, :cohesion, :separation, :alignment, :cohesionRadius, :separationRadius, :alignmentRadius, :rotate, :configured, :changed

        def jfields_org_allbinary_game_canvas_GDFlock_Bird
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @ax = 0.0 unless instance_variable_defined?(:@ax)
            @ay = 0.0 unless instance_variable_defined?(:@ay)
            @requestX = 0.0 unless instance_variable_defined?(:@requestX)
            @requestY = 0.0 unless instance_variable_defined?(:@requestY)
            @speed = 360.0
            @acceleration = 360.0
            @cohesion = 1.0
            @separation = 10.0
            @alignment = 1.0
            @cohesionRadius = 64.0
            @separationRadius = 32.0
            @alignmentRadius = 48.0
            @rotate = true
            @configured = false unless instance_variable_defined?(:@configured)
            @changed = 0 unless instance_variable_defined?(:@changed)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDFlock_Bird
        end
        

        def point(dx, dy, weight)
            dx = dx.to_f
            dy = dy.to_f
            weight = weight.to_f
            length = Math.hypot(dx, dy)
            if length > 0.0
                @requestX += weight * dx / length
                @requestY += weight * dy / length
            end
        end
        

        def steer(neighbors, size)
            separateX = 0.0
            separateY = 0.0
            alignX = 0.0
            alignY = 0.0
            gatherX = 0.0
            gatherY = 0.0
            close = @separationRadius * @separationRadius
            parallel = @alignmentRadius * @alignmentRadius
            gather = @cohesionRadius * @cohesionRadius
            i = 0
            while i < size
                other = neighbors[i]
                if (other).equal?(self)
                    i += 1; next
                end
                dx = other.x - @x
                dy = other.y - @y
                distance = dx * dx + dy * dy
                if distance < close && distance > 0.0
                    separateX -= dx / distance
                    separateY -= dy / distance
                end
                if distance < parallel
                    alignX += other.vx
                    alignY += other.vy
                end
                if distance < gather
                    gatherX += dx
                    gatherY += dy
                end
                i += 1
            end
            self.point(separateX, separateY, @separation)
            self.point(alignX, alignY, @alignment)
            self.point(gatherX, gatherY, @cohesion)
            desired = Math.hypot(@requestX, @requestY)
            factor = (desired > 0.0 ? @speed / desired : 0)
            @ax = @requestX * factor - @vx
            @ay = @requestY * factor - @vy
            length = Math.hypot(@ax, @ay)
            if length > @acceleration
                @ax *= @acceleration / length
                @ay *= @acceleration / length
            end
            @requestX = 0.0
            @requestY = 0.0
        end
        

        # throws Exception
        def move(layer, seconds)
            seconds = seconds.to_f
            oldX = @vx
            oldY = @vy
            @vx += @ax * seconds
            @vy += @ay * seconds
            length = Math.hypot(@vx, @vy)
            if length > @speed
                @vx *= @speed / length
                @vy *= @speed / length
            end
            @x += (oldX + @vx) * seconds * 0.5
            @y += (oldY + @vy) * seconds * 0.5
            anyType = layer.gdObject
            anyType.setX((((((@x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            anyType.setY((((((@y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if @rotate && length > 0.0
                heading = ((((Math.floorMod((((((((Math.atan2(@vy, @vx)) * 180 / Math::PI)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 360)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768)
                if layer.worldImage.length > 0
                    anyType.setAngle(heading)
                else
                    anyType.setAngle(heading, layer)
                end
            end
            layer.updatePosition()
        end
    end

    def jfields_org_allbinary_game_canvas_GDFlock
        @flock = ::Java::Util::WeakHashMap.new()
        @stepped = ::Java::Util::IdentityHashMap.new()
        @birds = Array.new(0, nil)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDFlock
    end
    

    def bird(layer)
        if !(@flock.containsKey(layer))
            bird = Bird.new()
            bird.x = layer.getXP()
            bird.y = layer.getYP()
            @flock.put(layer, bird)
        end
        return @flock.get(layer)
    end
    

    def set(layer, key, value)
        value = value.to_f
        bird = self.bird(layer)
        bird.changed |= GDFlock.settingMask(key)
        GDFlock.apply(bird, key, value)
    end
    

    def self.settingMask(key)
        case key
        when "MaxSpeed"
                return 1
        when "MaxAcceleration"
                return 2
        when "AlignmentWeight"
                return 4
        when "SeparationWeight"
                return 8
        when "CohesionWeight"
                return 16
        when "AlignmentRadius"
                return 32
        when "SeparationRadius"
                return 64
        when "CohesionRadius"
                return 128
        else
                return 0
        end
    end
    

    def needsConfiguration(layer)
        return !(self.bird(layer).configured)
    end
    

    def initial(layer, key, value)
        value = value.to_f
        bird = self.bird(layer)
        if (bird.changed & GDFlock.settingMask(key)) == 0
            GDFlock.apply(bird, key, value)
        end
    end
    

    def self.apply(bird, key, value)
        value = value.to_f
        case key
        when "MaxSpeed"
                bird.speed = (0).java_max(value)
                
        when "MaxAcceleration"
                bird.acceleration = (0).java_max(value)
                
        when "AlignmentWeight"
                bird.alignment = value
                
        when "SeparationWeight"
                bird.separation = value
                
        when "CohesionWeight"
                bird.cohesion = value
                
        when "AlignmentRadius"
                bird.alignmentRadius = (0).java_max(value)
                
        when "SeparationRadius"
                bird.separationRadius = (0).java_max(value)
                
        when "CohesionRadius"
                bird.cohesionRadius = (0).java_max(value)
                
        end
    end
    

    def seek_j3(layer, target, weight)
        weight = weight.to_f
        self.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight)
    end
    java_overload_classes(:seek_j3) { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer, nil] }
    

    def seek_j4(layer, x, y, weight)
        x = x.to_f
        y = y.to_f
        weight = weight.to_f
        self.bird(layer).point(x - layer.gdObject.CenterX(), y - layer.gdObject.CenterY(), weight)
    end
    java_overload_classes(:seek_j4) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil, nil] }

    def seek(*java_overload_args)
        return seek_j3(*java_overload_args) if java_overload_args.length == 3
        return seek_j4(*java_overload_args) if java_overload_args.length == 4
        raise ArgumentError, "No method seek takes #{java_overload_args.length} arguments"
    end
    

    def avoid(layer, x, y, radius, weight)
        x = x.to_f
        y = y.to_f
        radius = radius.to_f
        weight = weight.to_f
        bird = self.bird(layer)
        speed = Math.hypot(bird.vx, bird.vy)
        if speed == 0.0 || radius <= 0.0
            return
        end
        dx = x - layer.gdObject.CenterX()
        dy = y - layer.gdObject.CenterY()
        distance = (bird.vy * dx - bird.vx * dy) / speed
        if distance > 0.0 && distance < radius
            bird.point(-dy, dx, weight)
        elsif distance < 0.0 && distance > -radius
            bird.point(dy, -dx, weight)
        end
    end
    

    # throws Exception
    def step(layers, frame, elapsed, rotate)
        if @stepped.containsKey(layers) && @stepped.get(layers) == frame
            return
        end
        @stepped.put(layers, frame)
        size = layers.size()
        if @birds.length < size
            @birds = Array.new(size, nil)
        end
        i = 0
        while i < size
            layer = layers.get(i)
            bird = self.bird(layer)
            if layer.getXP() != (bird.x).java_round
                bird.x = layer.getXP()
            end
            if layer.getYP() != (bird.y).java_round
                bird.y = layer.getYP()
            end
            bird.rotate = rotate
            bird.configured = true
            @birds[i] = bird
            i += 1
        end
        i = 0
        while i < size
            @birds[i].steer(@birds, size)
            i += 1
        end
        seconds = ([0, elapsed].max).to_f * 0.001
        i = 0
        while i < size
            @birds[i].move(layers.get(i), seconds)
            i += 1
        end
    end
    

    def remove(layer)
        @flock.remove(layer)
    end
    

    def clear()
        @flock.clear()
        @stepped.clear()
        @birds = Array.new(0, nil)
    end
end

module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end

