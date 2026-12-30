# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer
    attr_accessor :active, :contact, :releaseWithContact, :contactId, :x, :y, :sampled, :dx, :dy, :touchSpeed

    def jfields_org_allbinary_game_canvas_GDRelativePointer
        @active = false unless instance_variable_defined?(:@active)
        @contact = false unless instance_variable_defined?(:@contact)
        @releaseWithContact = false unless instance_variable_defined?(:@releaseWithContact)
        @contactId = 0 unless instance_variable_defined?(:@contactId)
        @x = 0 unless instance_variable_defined?(:@x)
        @y = 0 unless instance_variable_defined?(:@y)
        @sampled = false unless instance_variable_defined?(:@sampled)
        @dx = 0.0 unless instance_variable_defined?(:@dx)
        @dy = 0.0 unless instance_variable_defined?(:@dy)
        @touchSpeed = DEFAULT_TOUCH_SPEED
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDRelativePointer
    end
    

    def active()
        return @active
    end
    

    def request(mouseX, mouseY)
        if @active
            return
        end
        @active = true
        @releaseWithContact = @contact
        if !(@contact)
            @x = mouseX
            @y = mouseY
        end
        @sampled = true
        @dx = 0.0
        @dy = 0.0
    end
    

    def exit()
        @active = false
        @releaseWithContact = false
        @dx = 0.0
        @dy = 0.0
    end
    

    def reset()
        self.exit()
        @contact = false
        @sampled = false
        @touchSpeed = DEFAULT_TOUCH_SPEED
    end
    

    def pressed(id, point)
        if @contact && @contactId != id
            return
        end
        @contact = true
        @contactId = id
        @x = point.getX()
        @y = point.getY()
        @sampled = true
    end
    

    def moved(id, point, ended)
        if !(@contact) || id != @contactId
            return
        end
        if @active
            @dx += (point.getX() - @x) * @touchSpeed
            @dy += (point.getY() - @y) * @touchSpeed
        end
        @x = point.getX()
        @y = point.getY()
        @sampled = true
        if ended
            @contact = false
            if @releaseWithContact
                self.exit()
            end
        end
    end
    

    def hover(mouseX, mouseY)
        if !(@active) || @contact || @sampled
            return
        end
        @dx += (((((mouseX - @x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
        @dy += (((((mouseY - @y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
        @x = mouseX
        @y = mouseY
        @sampled = true
    end
    

    def finishFrame()
        @sampled = false
        @dx = 0.0
        @dy = 0.0
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DEFAULT_TOUCH_SPEED, 2.0)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DEFAULT_TOUCH_SPEED].include?(name)
            GDRelativePointer.java_static_fields
            return GDRelativePointer.const_get(name, false) if GDRelativePointer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end

begin
    GDRelativePointer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

