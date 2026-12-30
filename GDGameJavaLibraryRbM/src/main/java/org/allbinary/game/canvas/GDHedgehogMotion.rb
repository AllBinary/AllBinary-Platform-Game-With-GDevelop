# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion
    attr_accessor :bodies
    class Body
        attr_accessor :x, :y, :vx, :vy, :grounded, :placed, :left, :right, :jump, :previousJump

        def jfields_org_allbinary_game_canvas_GDHedgehogMotion_Body
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @grounded = false unless instance_variable_defined?(:@grounded)
            @placed = false unless instance_variable_defined?(:@placed)
            @left = false unless instance_variable_defined?(:@left)
            @right = false unless instance_variable_defined?(:@right)
            @jump = false unless instance_variable_defined?(:@jump)
            @previousJump = false unless instance_variable_defined?(:@previousJump)
        end
        

        def initialize(layer)
            jfields_org_allbinary_game_canvas_GDHedgehogMotion_Body
            @x = layer.getXP()
            @y = layer.getYP()
        end
    end
    class Profile
        attr_accessor :edges

        def jfields_org_allbinary_game_canvas_GDHedgehogMotion_Profile
            @edges = ::Java::Util::ArrayList.new()
        end
        

        def initialize(encoded)
            jfields_org_allbinary_game_canvas_GDHedgehogMotion_Profile
            index = 0
            while index < encoded.length
                edge = (Array.new(4, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                i = 0
                while i < edge.length
                    end_ = encoded.indexOf(",", index)
                    edge[i] = JavaSemanticsText.parse_int(encoded[index...end_], 10, 32)
                    index = ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    i += 1
                end
                @edges.add(edge)
            end
        end
        

        def support(x, bottom, above, below)
            x = x.to_f
            bottom = bottom.to_f
            above = above.to_f
            below = below.to_f
            nearest = Float::INFINITY
            i = 0
            while i < @edges.size()
                edge = @edges.get(i)
                if x < (edge[0]).to_f || x >= (edge[2]).to_f
                    i += 1; next
                end
                y = (edge[1]).to_f + (x - (edge[0]).to_f) * ((((((edge[3] - edge[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / ((((((edge[2] - edge[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f
                if bottom - above <= y && y <= bottom + below
                    nearest = (nearest).java_min(y)
                end
                i += 1
            end
            return nearest
        end
    end

    def jfields_org_allbinary_game_canvas_GDHedgehogMotion
        @bodies = ::Java::Util::IdentityHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDHedgehogMotion
    end
    

    def body(layer)
        if !(@bodies.containsKey(layer))
            @bodies.put(layer, Body.new(layer))
        end
        return @bodies.get(layer)
    end
    

    def reset()
        @bodies.clear()
    end
    

    def control(layer, control)
        body = self.body(layer)
        if ("Left" == control)
            body.left = true
        elsif ("Right" == control)
            body.right = true
        elsif ("Jump" == control)
            body.jump = true
        end
    end
    

    def self.approach(value, target, change)
        value = value.to_f
        target = target.to_f
        change = change.to_f
        return (value < target ? (target).java_min(value + change) : (target).java_max(value - change))
    end
    

    # throws Exception
    def step(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor)
        gravity = gravity.to_f
        jump = jump.to_f
        maxSpeed = maxSpeed.to_f
        fallLimit = fallLimit.to_f
        acceleration = acceleration.to_f
        airAcceleration = airAcceleration.to_f
        friction = friction.to_f
        braking = braking.to_f
        jumpReducer = jumpReducer.to_f
        originToFoot = originToFoot.to_f
        sensor = sensor.to_f
        body = self.body(layer)
        anyType = layer.gdObject
        foot = anyType.height
        if controls
            body.left |= state.held("Left")
            body.right |= state.held("Right")
            body.jump |= state.held("Space")
        end
        if (body.x).java_round != layer.getXP() || (body.y).java_round != layer.getYP()
            body.x = layer.getXP()
            body.y = layer.getYP()
            body.grounded = false
        end
        if !(body.placed)
            body.y -= foot - originToFoot
            body.placed = true
        end
        direction = ((((((body.right ? 1 : 0)) - ((body.left ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if !(body.jump) && body.previousJump && body.vy < -jump * jumpReducer
            body.vy = -jump * jumpReducer
        end
        steps = [1, ((([100, milliseconds].min).to_f / 8.0).ceil).java_d2i].max
        dt = ([100, milliseconds].min).to_f * 0.001 / (steps).to_f
        i = 0
        while i < steps
            bottom = body.y + foot
            rate = (body.grounded ? ((direction == 0 ? friction : ((body.vx * (direction).to_f < 0.0 ? braking : acceleration)))) : airAcceleration)
            if direction != 0 || body.grounded
                body.vx = GDHedgehogMotion.approach(body.vx, (direction).to_f * maxSpeed, rate * dt)
            end
            if body.grounded && body.jump && !(body.previousJump)
                body.vy = -jump
                body.grounded = false
            end
            dx = body.vx * dt
            body.x += dx
            body.vy = (fallLimit).java_min(body.vy + gravity * dt)
            dy = body.vy * dt
            snap = (body.grounded ? (3).java_max((dx).abs + 1.0) : 1)
            surface = profile.support(body.x + sensor, bottom, snap, (snap).java_max(dy))
            if body.vy >= 0.0 && Double.isFinite(surface)
                body.y = surface - foot
                body.vy = 0.0
                body.grounded = true
            else
                body.grounded = false
                body.y += dy
            end
            i += 1
        end
        anyType.setX((((((body.x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        anyType.setY((((((body.y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.updatePosition()
        prefix = "__behavior." + (name).java_text + "."
        state.variables.set(anyType, (prefix).java_text + "GroundSpeed", body.vx)
        state.variables.set(anyType, (prefix).java_text + "SpeedX", body.vx)
        state.variables.set(anyType, (prefix).java_text + "SpeedY", body.vy)
        state.variables.set(anyType, (prefix).java_text + "IsOnFloor", body.grounded)
        state.variables.set(anyType, (prefix).java_text + "IsJumping", !(body.grounded) && body.vy < 0.0)
        state.variables.set(anyType, (prefix).java_text + "IsLeftKeyPressed", body.left)
        state.variables.set(anyType, (prefix).java_text + "IsRightKeyPressed", body.right)
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

