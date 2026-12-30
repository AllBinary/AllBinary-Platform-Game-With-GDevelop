# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
class GDTopDownMotion
    attr_accessor :motions, :bounds
    class Motion
        attr_accessor :vx, :vy, :remainderX, :remainderY, :remainderAngle, :movementAngle, :speedSetting, :decelerationSetting, :defaultControls, :controls, :cellSize, :offsetX, :offsetY, :brakingX, :brakingY, :pixelIsometric, :navigationCollision, :targetX, :targetY, :barriers

        def jfields_org_allbinary_game_canvas_GDTopDownMotion_Motion
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @remainderX = 0.0 unless instance_variable_defined?(:@remainderX)
            @remainderY = 0.0 unless instance_variable_defined?(:@remainderY)
            @remainderAngle = 0.0 unless instance_variable_defined?(:@remainderAngle)
            @movementAngle = 0.0 unless instance_variable_defined?(:@movementAngle)
            @speedSetting = (-1).to_f
            @decelerationSetting = (-1).to_f
            @defaultControls = -1
            @controls = 0 unless instance_variable_defined?(:@controls)
            @cellSize = 0 unless instance_variable_defined?(:@cellSize)
            @offsetX = 0 unless instance_variable_defined?(:@offsetX)
            @offsetY = 0 unless instance_variable_defined?(:@offsetY)
            @brakingX = false unless instance_variable_defined?(:@brakingX)
            @brakingY = false unless instance_variable_defined?(:@brakingY)
            @pixelIsometric = false unless instance_variable_defined?(:@pixelIsometric)
            @navigationCollision = false unless instance_variable_defined?(:@navigationCollision)
            @targetX = 0 unless instance_variable_defined?(:@targetX)
            @targetY = 0 unless instance_variable_defined?(:@targetY)
            @barriers = ::Java::Util::ArrayList.new()
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDTopDownMotion_Motion
        end
    end

    def jfields_org_allbinary_game_canvas_GDTopDownMotion
        @motions = ::Java::Util::WeakHashMap.new()
        @bounds = ::Java::Util::HashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDTopDownMotion
    end
    

    def reset()
        @motions.clear()
        @bounds.clear()
    end
    

    def grid(layer, cellSize, offsetX, offsetY)
        motion = self.motion(layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
    end
    

    def usesGrid(layer)
        return @motions.containsKey(layer) && @motions.get(layer).cellSize > 0
    end
    

    def velocity(layer, horizontal)
        motion = self.motion(layer)
        return (horizontal ? motion.vx : motion.vy)
    end
    

    def angle(layer)
        return self.motion(layer).movementAngle
    end
    

    def self.stoppingCell(position, speed, deceleration, cellSize, offset)
        speed = speed.to_f
        deceleration = deceleration.to_f
        distance = (deceleration > 0.0 ? speed * (speed).abs / (2.0 * deceleration) : 0)
        index = ((((((position - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f + distance) / (cellSize).to_f
        return ((((offset + cellSize * (((speed < 0.0 ? (index).floor : (index).ceil))).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def self.arrivalVelocity(distance, limit, deceleration, dt)
        limit = limit.to_f
        deceleration = deceleration.to_f
        dt = dt.to_f
        if dt <= 0.0
            return 0.0
        end
        speed = (deceleration > 0.0 ? (limit).java_min(Math.sqrt(2.0 * deceleration * ((distance).abs).to_f)) : limit)
        return Math.copySign((speed).java_min(((distance).abs).to_f / dt), distance)
    end
    

    # throws Exception
    def animateDirection(layer, prefix, directions, offset)
        offset = offset.to_f
        body = self.motion(layer)
        if directions < 1 || !(self.moving(layer))
            return
        end
        degrees = ((Math.atan2(body.vy, body.vx)) * 180 / Math::PI) - offset
        heading = Math.floorMod((((((degrees * (directions).to_f / 360.0).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), directions)
        animation = layer.gdObject.getAnimation((prefix).java_text + (heading).to_s)
        if layer.gdObject.setAnimation(animation)
            layer.resetAnimation()
        end
    end
    

    def active(layer, state, behavior)
        if state.enabled(layer, behavior)
            return true
        end
        body = self.motion(layer)
        body.controls = 0
        body.vx = 0.0
        body.vy = 0.0
        body.remainderX = 0.0
        body.remainderY = 0.0
        body.brakingX = false
        body.brakingY = false
        body.barriers.clear()
        return false
    end
    

    def usePixelIsometry(layer)
        self.motion(layer).pixelIsometric = true
    end
    

    def needsBounds()
        return @bounds.isEmpty()
    end
    

    def registerBounds(name, animation, originX, originY, polygons)
        originX = originX.to_f
        originY = originY.to_f
        rectangles = ::Java::Util::ArrayList.new()
        jfaN69139 = polygons
        jfiN69139 = 0
        while jfiN69139 < jfaN69139.length
            points = jfaN69139[jfiN69139]
            jfiN69139 += 1
            if points.length < 6
                next
            end
            left = points[0]
            right = left
            top = points[1]
            bottom = top
            i = 2
            while i < points.length
                left = (left).java_min(points[i])
                right = (right).java_max(points[i])
                top = (top).java_min(points[i + 1])
                bottom = (bottom).java_max(points[i + 1])
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if right > left && bottom > top
                rectangles.add([((left - originX).floor).java_d2i, ((top - originY).floor).java_d2i, ((right - originX).ceil).java_d2i, ((bottom - originY).ceil).java_d2i])
            end
        end
        @bounds.put((name).java_text + "/" + (animation).to_s, rectangles.toArray(Array.new(0, nil)))
    end
    

    def motion(layer)
        if !(@motions.containsKey(layer))
            @motions.put(layer, Motion.new())
        end
        return @motions.get(layer)
    end
    

    def movingAround(layer, center, tolerance)
        center = center.to_f
        tolerance = tolerance.to_f
        if !(self.moving(layer))
            return false
        end
        body = self.motion(layer)
        delta = ((Math.atan2(body.vy, body.vx)) * 180 / Math::PI) - center
        return (Math.IEEEremainder(delta, 360.0)).abs <= tolerance
    end
    

    def moving(layer)
        body = @motions.get(layer)
        return body != nil && (body.vx != 0.0 || body.vy != 0.0)
    end
    

    def remappedControls(layer, state, behavior, up, left, down, right)
        if !(state.enabled(layer, behavior))
            return
        end
        if !(up.empty?) && state.held(up)
            self.control(layer, "Up")
        end
        if !(left.isEmpty()) && state.held(left)
            self.control(layer, "Left")
        end
        if !(down.empty?) && state.held(down)
            self.control(layer, "Down")
        end
        if !(right.isEmpty()) && state.held(right)
            self.control(layer, "Right")
        end
    end
    

    def control(layer, name)
        body = self.motion(layer)
        if "Left".casecmp?(name)
            body.controls |= 1
        end
        if "Right".casecmp?(name)
            body.controls |= 2
        end
        if "Up".casecmp?(name)
            body.controls |= 4
        end
        if "Down".casecmp?(name)
            body.controls |= 8
        end
    end
    

    def useNavigationCollision(layer)
        self.motion(layer).navigationCollision = true
    end
    

    def separate(layer, obstacle)
        body = self.motion(layer)
        if !(body.barriers.contains(obstacle))
            body.barriers.add(obstacle)
        end
        self.pushOut(layer, obstacle, body)
    end
    

    def pushOut(layer, obstacle, body)
        surfaces = obstacle.tileSurfaces
        if !(surfaces).equal?(::Org::Allbinary::Game::Layer::GDGameLayer::NO_TILE_SURFACES)
            i = 0
            while i < surfaces.length
                self.separateRectangle(layer, body, obstacle.getXP() + surfaces[i], obstacle.getYP() + surfaces[i + 1], obstacle.getXP() + surfaces[i + 2], obstacle.getYP() + surfaces[i + 3])
                i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            return
        end
        key = (obstacle.gdObject.name).java_text + "/" + (obstacle.gdObject.animation).java_text
        if @bounds.containsKey(key)
            (@bounds.get(key)).java_for_each do |rectangle|
                self.separateRectangle(layer, body, obstacle.getXP() + rectangle[0], obstacle.getYP() + rectangle[1], obstacle.getXP() + rectangle[2], obstacle.getYP() + rectangle[3])
            end
        else
            self.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.gdObject.width, obstacle.getYP() + obstacle.gdObject.height)
        end
    end
    

    def separateRectangle(layer, body, minX, minY, maxX, maxY)
        x = layer.getXP()
        y = layer.getYP()
        key = (layer.gdObject.name).java_text + "/" + (layer.gdObject.animation).java_text
        shapes = @bounds.get(key)
        if !(shapes).equal?(nil)
            jfaN73878 = shapes
            jfiN73878 = 0
            while jfiN73878 < jfaN73878.length
                shape = jfaN73878[jfiN73878]
                jfiN73878 += 1
                self.resolveOverlap(layer, body, layer.getXP() + shape[2] - minX, maxX - layer.getXP() - shape[0], layer.getYP() + shape[3] - minY, maxY - layer.getYP() - shape[1])
            end
        else
            self.resolveOverlap(layer, body, x + layer.gdObject.width - minX, ((((maxX - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y + layer.gdObject.height - minY, ((((maxY - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
    end
    

    def resolveOverlap(layer, body, left, right, top, bottom)
        x = layer.getXP()
        y = layer.getYP()
        if left <= 0 || right <= 0 || top <= 0 || bottom <= 0
            return
        end
        if [left, right].min < [top, bottom].min
            layer.setPosition(((((x + ((left < right ? ((((-left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : right))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, layer.getZP())
            body.vx = 0.0
            body.remainderX = 0.0
        else
            layer.setPosition(x, ((((y + ((top < bottom ? ((((-top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : bottom))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            body.vy = 0.0
            body.remainderY = 0.0
        end
        layer.updateGDObject(0)
    end
    

    def ignoreDefaultControls(layer, ignore)
        self.motion(layer).defaultControls = (ignore ? 0 : 1)
    end
    

    def setting(layer, speed, initial)
        initial = initial.to_f
        motion = self.motion(layer)
        setting = (speed ? motion.speedSetting : motion.decelerationSetting)
        return (setting < 0.0 ? initial : setting)
    end
    

    def configure(layer, speed, value)
        value = value.to_f
        if speed
            (java_oN75607 = self.motion(layer); java_oN75607.speedSetting = (0).java_max(value))
        else
            (java_oN75530 = self.motion(layer); java_oN75530.decelerationSetting = (0).java_max(value))
        end
    end
    

    # throws Exception
    def step(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset)
        defaultSpeed = defaultSpeed.to_f
        acceleration = acceleration.to_f
        defaultDeceleration = defaultDeceleration.to_f
        turnRate = turnRate.to_f
        offset = offset.to_f
        movementOffset = movementOffset.to_f
        body = self.motion(layer)
        speed = (body.speedSetting < 0.0 ? defaultSpeed : body.speedSetting)
        defaults = (body.defaultControls < 0 ? initialControls : body.defaultControls == 1)
        deceleration = (body.decelerationSetting < 0.0 ? defaultDeceleration : body.decelerationSetting)
        dt = ([0, elapsed].max).to_f * 0.001
        keys = body.controls
        body.controls = 0
        x = (((((((keys & 2) != 0 || defaults && state.held("Right") ? 1 : 0)) - (((keys & 1) != 0 || defaults && state.held("Left") ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = (!(diagonals) && x != 0 ? 0 : (((((((keys & 8) != 0 || defaults && state.held("Down") ? 1 : 0)) - (((keys & 4) != 0 || defaults && state.held("Up") ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        grid = body.cellSize > 0 && movementOffset == 0.0
        brakeX = grid && x == 0 && (body.vx).abs > 0.00001
        brakeY = grid && y == 0 && (body.vy).abs > 0.00001
        if brakeX && !(body.brakingX)
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        end
        if brakeY && !(body.brakingY)
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        end
        body.brakingX = brakeX
        body.brakingY = brakeY
        active = x != 0 || y != 0
        heading = Math.atan2(y, x) + ((movementOffset) * Math::PI / 180)
        goalX = (active ? speed * Math.cos(heading) : 0)
        goalY = (active ? speed * Math.sin(heading) : 0)
        difference = Math.hypot(goalX - body.vx, goalY - body.vy)
        limit = dt * ((active ? acceleration : deceleration))
        if difference <= limit
            body.vx = goalX
            body.vy = goalY
        else
            body.vx += (goalX - body.vx) * limit / difference
            body.vy += (goalY - body.vy) * limit / difference
        end
        if brakeX
            body.vx = GDTopDownMotion.arrivalVelocity(body.targetX - layer.getXP(), speed, deceleration, dt)
            if !(diagonals)
                body.vy = 0.0
            end
        end
        if brakeY
            body.vy = GDTopDownMotion.arrivalVelocity(body.targetY - layer.getYP(), speed, deceleration, dt)
            if !(diagonals)
                body.vx = 0.0
            end
        end
        if !(self.moving(layer))
            body.barriers.clear()
            return
        end
        body.movementAngle = ((Math.atan2(body.vy, body.vx)) * 180 / Math::PI)
        if body.pixelIsometric
            projected = Math.sqrt(0.5) * dt
            body.remainderX += (body.vx - body.vy) * projected
            body.remainderY += (body.vx + body.vy) * projected * 0.5
        else
            body.remainderX += body.vx * dt
            body.remainderY += body.vy * dt
        end
        dx = (body.remainderX).java_d2i
        dy = (body.remainderY).java_d2i
        body.remainderX -= (dx).to_f
        body.remainderY -= (dy).to_f
        if rotate
            diff = Math.IEEEremainder(((Math.atan2(body.vy, body.vx)) * 180 / Math::PI) + offset - layer.gdObject.Angle(), 360)
            body.remainderAngle += (-turnRate * dt).java_max((diff).java_min(turnRate * dt))
            change = (body.remainderAngle).java_d2i
            body.remainderAngle -= (change).to_f
            if change != 0
                layer.gdObject.setAngle((((((layer.gdObject.Angle() + change)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768), layer)
            end
        end
        if brakeX && layer.getXP() + dx == body.targetX
            body.vx = 0.0
            body.remainderX = 0.0
        end
        if brakeY && layer.getYP() + dy == body.targetY
            body.vy = 0.0
            body.remainderY = 0.0
        end
        nextX = layer.getXP() + dx
        nextY = layer.getYP() + dy
        if body.navigationCollision && !(state.navigation.traversable(nextX, nextY))
            if state.navigation.traversable(nextX, layer.getYP())
                nextY = layer.getYP()
            elsif state.navigation.traversable(layer.getXP(), nextY)
                nextX = layer.getXP()
            else
                nextX = layer.getXP()
                nextY = layer.getYP()
            end
        end
        body.navigationCollision = false
        layer.setPosition(nextX, nextY, layer.getZP())
        layer.updateGDObject(elapsed)
        (body.barriers).java_for_each do |barrier|
            if !(barrier.isDestroyed())
                self.pushOut(layer, barrier, body)
            end
        end
        body.barriers.clear()
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

