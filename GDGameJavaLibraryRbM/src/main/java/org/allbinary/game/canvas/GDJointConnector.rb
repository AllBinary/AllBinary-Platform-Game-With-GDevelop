# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector
    attr_accessor :joint, :distance, :frequency, :damping, :breakingForce, :motor, :speed, :torque, :limits, :lower, :upper

    def jfields_org_allbinary_game_canvas_GDJointConnector
        @joint = 0 unless instance_variable_defined?(:@joint)
        @distance = 0.0 unless instance_variable_defined?(:@distance)
        @frequency = 0.0 unless instance_variable_defined?(:@frequency)
        @damping = 0.0 unless instance_variable_defined?(:@damping)
        @breakingForce = 0.0 unless instance_variable_defined?(:@breakingForce)
        @motor = false unless instance_variable_defined?(:@motor)
        @speed = 0.0 unless instance_variable_defined?(:@speed)
        @torque = 0.0 unless instance_variable_defined?(:@torque)
        @limits = false unless instance_variable_defined?(:@limits)
        @lower = 0.0 unless instance_variable_defined?(:@lower)
        @upper = 0.0 unless instance_variable_defined?(:@upper)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDJointConnector
    end
    

    def configure(distance, frequency, damping, breakingForce, motor, speed, torque, limits, lower, upper)
        distance = distance.to_f
        frequency = frequency.to_f
        damping = damping.to_f
        breakingForce = breakingForce.to_f
        speed = speed.to_f
        torque = torque.to_f
        lower = lower.to_f
        upper = upper.to_f
        @distance = distance
        @frequency = frequency
        @damping = damping
        @breakingForce = breakingForce
        @motor = motor
        @speed = speed
        @torque = torque
        @limits = limits
        @lower = lower
        @upper = upper
    end
    

    def self.contains(area, point)
        angle = ((area.Angle()) * Math::PI / 180)
        cos = Math.cos(angle)
        sin = Math.sin(angle)
        dx = point.CenterX() - area.CenterX()
        dy = point.CenterY() - area.CenterY()
        return (dx * cos + dy * sin).abs <= area.width * 0.5 && (dy * cos - dx * sin).abs <= area.height * 0.5
    end
    

    def self.number(value)
        value = value.to_f
        return (value).java_text
    end
    

    # throws Exception
    def create(data, operation, marker, first, second, commonAnchor)
        a = (commonAnchor ? marker.gdObject : first.gdObject)
        b = (commonAnchor ? marker.gdObject : second.gdObject)
        x1 = (a.CenterX()).to_s
        y1 = (a.CenterY()).to_s
        x2 = (b.CenterX()).to_s
        y2 = (b.CenterY()).to_s
        angle = (second.gdObject.Angle() - first.gdObject.Angle()).to_s
        args = nil
        type = nil
        case operation
        when "CreateRevoluteJoints"
                type = "Physics2::AddRevoluteJointBetweenTwoBodies"
                args = ["", "", x1, y1, "", x2, y2, (@limits).java_text, angle, GDJointConnector.number(@lower), GDJointConnector.number(@upper), (@motor).java_text, GDJointConnector.number(@speed), GDJointConnector.number(@torque), "no", ""]
                
        when "CreateWeldJoints"
                type = "Physics2::AddWeldJoint"
                args = ["", "", x1, y1, "", x2, y2, angle, GDJointConnector.number(WELD_FREQUENCY), GDJointConnector.number(WELD_DAMPING), "no", ""]
                
        when "CreateDistanceJoints"
                type = "Physics2::AddDistanceJoint"
                args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(@distance), GDJointConnector.number(@frequency), GDJointConnector.number(@damping), "no", ""]
                
        when "CreateRopeJoints"
                type = "Physics2::AddRopeJoint"
                args = ["", "", x1, y1, "", x2, y2, GDJointConnector.number(@distance), "no", ""]
                
        else
                return 0
        end
        action = GDInstruction.new(data.scene, data.game, Array.new(0, nil), type, false, args)
        return data.state.physics().connect(type, first, second, action)
    end
    

    # throws Exception
    def connect(data, operation, marker, bodies)
        if @joint != 0 || marker.isDestroyed()
            return
        end
        common = (operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints")
        first = marker
        (bodies).java_for_each do |candidate|
            if candidate == first || candidate == marker || candidate.isDestroyed()
                next
            end
            if !((common ? GDJointConnector.contains(candidate.gdObject, marker.gdObject) : GDJointConnector.contains(marker.gdObject, candidate.gdObject)))
                next
            end
            if first == marker
                first = candidate
                GDInstruction.link(first, marker)
            else
                @joint = self.create(data, operation, marker, first, candidate, common)
                if @joint != 0
                    GDInstruction.link(candidate, marker)
                    data.variables.set(marker.gdObject, ID, @joint)
                end
                break
            end
        end
    end
    

    # throws Exception
    def update(data, operation)
        case operation
        when "SetBreakingForce"
                @breakingForce = data.n(2)
                
        when "SetEnableMotor", "SetMotorEnabled"
                @motor = GDPhysicsJoints.enabled(data.p(2))
                
        when "SetMotorStrength"
                @torque = data.n(2)
                
        when "SetMotorSpeed"
                @speed = data.n(2)
                
        when "SetEnableAngleLimits"
                @limits = GDPhysicsJoints.enabled(data.p(2))
                
        when "SetClockwiseAngleLimit"
                @upper = data.n(2)
                
        when "SetCounterClockwiseAngleLimit"
                @lower = data.n(2)
                
        when "SetFrequency"
                @frequency = data.n(2)
                
        when "SetDampingRatio"
                @damping = data.n(2)
                
        when "SetMaxDistance"
                @distance = data.n(2)
                
        when "BreakJointIfNeeded"
                if @joint > 0 && data.state.physics().reactionForce(@joint) >= @breakingForce
                    data.state.physics().remove(@joint)
                    @joint = -1
                end
                
        else
                return false
        end
        return true
    end
    

    # throws Exception
    def self.execute(data, type, picked, index)
        operation = type[type.lastIndexOf("::") + 2..]
        if operation.start_with?("Create")
            bodies = ::Java::Util::ArrayList.new()
            data.collect(data.p(1), bodies)
            data.collect(data.p(3), data.selection)
            (data.selection).java_for_each do |marker|
                data.state.jointConnector(marker).connect(data, operation, marker, bodies)
            end
            return true
        end
        data.collect(data.p(0), data.selection)
        if index >= 0
            return index < data.selection.size() && data.state.jointConnector(data.selection.get(index)).update(data, operation)
        end
        jfaN71813 = picked
        jfiN71813 = 0
        while jfiN71813 < jfaN71813.length
            marker = jfaN71813[jfiN71813]
            jfiN71813 += 1
            if marker != nil && data.selection.contains(marker)
                return data.state.jointConnector(marker).update(data, operation)
            end
        end
        (data.selection).java_for_each do |marker|
            if !(data.state.jointConnector(marker).update(data, operation))
                return false
            end
        end
        return true
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:ID, "JointID")
        const_set(:WELD_FREQUENCY, 30.0)
        const_set(:WELD_DAMPING, 1.0)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:ID, :WELD_FREQUENCY, :WELD_DAMPING].include?(name)
            GDJointConnector.java_static_fields
            return GDJointConnector.const_get(name, false) if GDJointConnector.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDPhysicsJoints, "org/allbinary/game/canvas/GDPhysicsJoints" unless const_defined?(:GDPhysicsJoints, false)

begin
    GDJointConnector.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

