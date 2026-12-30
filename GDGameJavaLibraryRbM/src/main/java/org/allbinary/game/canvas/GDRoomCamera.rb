# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# State for the RoomBasedCameraMovement extension in one scene. 
class GDRoomCamera
    attr_accessor :active, :centerX, :centerY, :changed, :moving, :zooming

    def jfields_org_allbinary_game_canvas_GDRoomCamera
        @active = ::Java::Util::ArrayList.new()
        @centerX = 0.0 unless instance_variable_defined?(:@centerX)
        @centerY = 0.0 unless instance_variable_defined?(:@centerY)
        @changed = false unless instance_variable_defined?(:@changed)
        @moving = false unless instance_variable_defined?(:@moving)
        @zooming = false unless instance_variable_defined?(:@zooming)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDRoomCamera
    end
    

    def reset()
        @active.clear()
        @changed = false
        @moving = false
        @zooming = false
    end
    

    def self.target(position, start, size, view, margin)
        position = position.to_f
        margin = margin.to_f
        if (size).to_f + 2.0 * margin <= (view).to_f
            return (start).to_f + (size).to_f * 0.5
        end
        return ((start).to_f - margin + (view).to_f * 0.5).java_max((position).java_min((((((start + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f + margin - (view).to_f * 0.5))
    end
    

    # throws Exception
    def follow(state, rooms, trigger, camera, speed, maxZoom, minZoom, margin, width, height)
        speed = speed.to_f
        maxZoom = maxZoom.to_f
        minZoom = minZoom.to_f
        margin = margin.to_f
        @changed = false
        @moving = false
        @zooming = false
        x = trigger.CenterX()
        y = trigger.CenterY()
        (rooms).java_for_each do |layer|
            room = layer.gdObject
            if layer.isDestroyed() || x < room.X() || x >= room.X() + room.width || y < room.Y() || y >= room.Y() + room.height
                next
            end
            if @active.isEmpty()
                @centerX = state.cameraLeft(camera) + (width).to_f * 0.5
                @centerY = state.cameraTop(camera) + (height).to_f * 0.5
            elsif @active.get(0) != layer
                @changed = true
            end
            @active.clear()
            @active.add(layer)
            goalX = GDRoomCamera.target(x, room.X(), room.width, width, margin)
            goalY = GDRoomCamera.target(y, room.Y(), room.height, height, margin)
            fit = ((width).java_div((room.width + 2.0 * margin))).java_min((height).java_div((room.height + 2.0 * margin)))
            goalZoom = (minZoom).java_max(((maxZoom > 0.0 ? maxZoom : 1)).java_min(fit))
            ratio = (speed > 0.0 ? speed : 0.1)
            zoom = state.cameraZoom(camera)
            nextZoom = ((zoom + (goalZoom - zoom) * ratio) * 1000.0).ceil / 1000.0
            nextX = ((@centerX + (goalX - @centerX) * ratio) * 100.0).ceil / 100.0
            nextY = ((@centerY + (goalY - @centerY) * ratio) * 100.0).ceil / 100.0
            @moving = nextX != @centerX || nextY != @centerY
            @zooming = nextZoom != zoom
            @centerX = nextX
            @centerY = nextY
            state.easeView(camera, nextX - (width).to_f * 0.5, nextY - (height).to_f * 0.5, nextZoom, 1)
            return
        end
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

