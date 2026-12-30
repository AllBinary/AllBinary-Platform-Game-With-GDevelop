# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

# Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline
    attr_accessor :frames, :stripSize, :rate, :time, :playing, :loop, :muted, :toggleHeld, :playingAtToggle, :volume

    def jfields_org_allbinary_game_layout_GDVideoTimeline
        @frames = 0 unless instance_variable_defined?(:@frames)
        @stripSize = 0 unless instance_variable_defined?(:@stripSize)
        @rate = 0.0 unless instance_variable_defined?(:@rate)
        @time = 0.0 unless instance_variable_defined?(:@time)
        @playing = false unless instance_variable_defined?(:@playing)
        @loop = false unless instance_variable_defined?(:@loop)
        @muted = false unless instance_variable_defined?(:@muted)
        @toggleHeld = false unless instance_variable_defined?(:@toggleHeld)
        @playingAtToggle = false unless instance_variable_defined?(:@playingAtToggle)
        @volume = 0.0 unless instance_variable_defined?(:@volume)
    end
    

    def initialize(frames, stripSize, rate, loop, volume)
        rate = rate.to_f
        volume = volume.to_f
        jfields_org_allbinary_game_layout_GDVideoTimeline
        if frames < 0 || stripSize < 1 || !(rate > 0.0)
            raise ::Java::Lang::IllegalArgumentException.new("Invalid video dimensions")
        end
        @frames = frames
        @stripSize = stripSize
        @rate = rate
        @loop = loop
        @volume = (0).java_max((100).java_min(volume))
    end
    

    def toggleRequested(down)
        edge = down && !(@toggleHeld) && @frames > 0
        if edge
            @playingAtToggle = @playing
        end
        @toggleHeld = down && @frames > 0
        return edge
    end
    

    def play()
        if @frames == 0
            return
        end
        if @time >= self.duration()
            @time = 0.0
        end
        @playing = true
    end
    

    def pause()
        @playing = false
    end
    

    def playing()
        return @playing
    end
    

    def wasPlaying()
        return @playingAtToggle
    end
    

    def looping()
        return @loop
    end
    

    def muted()
        return @muted
    end
    

    def loop_j1(enabled)
        if @frames > 0
            @loop = enabled
        end
    end

    def loop(*java_overload_args)
        return loop_j1(*java_overload_args) if java_overload_args.length == 1
        return @loop if java_overload_args.empty?
        raise ArgumentError, "No method loop takes #{java_overload_args.length} arguments"
    end
    

    def mute(enabled)
        if @frames > 0
            @muted = enabled
        end
    end
    

    def volume_j1(value)
        value = value.to_f
        if @frames > 0
            @volume = (0).java_max((100).java_min(value))
        end
    end
    

    def volume_j0()
        return @volume
    end

    def volume(*java_overload_args)
        return volume_j1(*java_overload_args) if java_overload_args.length == 1
        return volume_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method volume takes #{java_overload_args.length} arguments"
    end
    

    def duration()
        return (@frames).to_f / @rate
    end
    

    def time()
        return @time
    end
    

    def seek(seconds)
        seconds = seconds.to_f
        if @frames > 0 && !((seconds).nan?)
            @time = (0).java_max((self.duration()).java_min(seconds))
        end
    end
    

    def advance(milliseconds)
        if !(@playing) || milliseconds <= 0
            return
        end
        @time += (milliseconds).to_f * 0.001
        if @time >= self.duration()
            if @loop
                @time = (@time).java_rem(self.duration())
            else
                @time = self.duration()
                @playing = false
            end
        end
    end
    

    def frame()
        return [0, [((((@frames - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((@time * @rate)).java_d2i].min].max
    end
    

    def strip()
        return (self.frame()).java_idiv(@stripSize)
    end
    

    def offset()
        return (self.frame()).java_rem(@stripSize)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDVideoTimeline.new(0, 1, 1, false, 0))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDVideoTimeline.java_static_fields
            return GDVideoTimeline.const_get(name, false) if GDVideoTimeline.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDVideoTimeline.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

