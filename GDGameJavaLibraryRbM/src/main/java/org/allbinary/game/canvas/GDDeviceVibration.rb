# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration
    attr_accessor :pattern, :index, :remaining, :pulseCount, :lastPulse
    class Output
        

        def vibrate(milliseconds)
        end
    end

    def jfields_org_allbinary_game_canvas_GDDeviceVibration
        @pattern = EMPTY
        @index = 0 unless instance_variable_defined?(:@index)
        @remaining = 0 unless instance_variable_defined?(:@remaining)
        @pulseCount = 0 unless instance_variable_defined?(:@pulseCount)
        @lastPulse = 0 unless instance_variable_defined?(:@lastPulse)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDDeviceVibration
    end
    

    def self.installPlatform(output)
        GDDeviceVibration.output = output
        @@platformInstalled = true
    end
    

    def self.installDisplay(output)
        if !(@@platformInstalled)
            GDDeviceVibration.output = output
        end
    end
    

    def pulseCount()
        return @pulseCount
    end
    

    def lastPulse()
        return @lastPulse
    end
    

    def active()
        return @index < @pattern.length
    end
    

    def stop()
        if self.active()
            GDDeviceVibration.output.vibrate(0)
        end
        @pattern = EMPTY
        @index = 0
        @remaining = 0
    end
    

    def start(duration)
        self.stop()
        if duration > 0
            self.play([duration])
        end
    end
    

    def startPattern(text)
        parts = text.java_split(",", -1)
        values = (Array.new(parts.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        i = 0
        while i < parts.length
            begin
                values[i] = [0, JavaSemanticsText.parse_int(parts[i].trim(), 10, 32)].max
            rescue ::Java::Lang::NumberFormatException => invalid
                return
            end
            i += 1
        end
        self.stop()
        self.play(values)
    end
    

    def play(values)
        @pattern = values
        @remaining = values[0]
        self.advance(0, true)
    end
    

    def advance_j1(elapsed)
        if elapsed > 0
            self.advance(elapsed, false)
        end
    end
    

    def advance_j2(elapsed, starting)
        if !(self.active())
            return
        end
        previous = @index
        delta = [0, elapsed].max
        while self.active() && delta >= @remaining
            delta = ((jw = (delta - @remaining)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            @index = ((((@index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if self.active()
                @remaining = @pattern[@index]
            end
        end
        if !(self.active())
            return
        end
        @remaining = ((((@remaining - ((((delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (@index & 1) == 0 && (previous != @index || starting)
            @pulseCount = ((((@pulseCount + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @lastPulse = @pattern[@index]
            GDDeviceVibration.output.vibrate(@remaining)
        end
    end

    def advance(*java_overload_args)
        return advance_j1(*java_overload_args) if java_overload_args.length == 1
        return advance_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method advance takes #{java_overload_args.length} arguments"
    end

    def self.output()
        GDDeviceVibration.java_static_fields unless @java_static_fields_started
        return defined?(@@output) ? @@output : nil
    end

    def self.output=(value)
        GDDeviceVibration.java_static_fields unless @java_static_fields_started
        @@output = value
    end

    def self.platformInstalled()
        GDDeviceVibration.java_static_fields unless @java_static_fields_started
        return defined?(@@platformInstalled) ? @@platformInstalled : nil
    end

    def self.platformInstalled=(value)
        GDDeviceVibration.java_static_fields unless @java_static_fields_started
        @@platformInstalled = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@output = Output.new()
            @@platformInstalled = false
            const_set(:EMPTY, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDDeviceVibration.java_static_fields
            return GDDeviceVibration.const_get(name, false) if GDDeviceVibration.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDDeviceVibration.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

