# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion
    attr_accessor :bodies, :bounds, :surfaces, :ladders
    class Body
        attr_accessor :controls, :vx, :vy, :remainderX, :remainderY, :grounded, :footOrigin, :graceMillis, :remainingMillis, :initialStep, :paused, :canJump, :jump, :jumpHeld, :touchJumpHeld, :jumpSpeed, :customJumpSpeed, :evaluator, :customSustain, :gravity, :maxFall, :customGravity, :customMaxFall, :flightTime, :flightSpeed, :flightSustain, :sustainLeft, :sustainDuration, :diving, :requestDive, :dashHeld, :dashing, :dashReady, :facing, :dashTime, :dashInitial, :dashAcceleration, :dashMax, :dashGravity, :minDuration, :maxDuration, :diveSpeed, :diveGravity, :diveLimit, :move, :speedLimit, :maxSpeed, :ignoreControls, :jumpThrough, :climbing, :grabLadder, :climb

        def jfields_org_allbinary_game_canvas_GDPlatformMotion_Body
            @controls = Array.new(0, nil)
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @remainderX = 0.0 unless instance_variable_defined?(:@remainderX)
            @remainderY = 0.0 unless instance_variable_defined?(:@remainderY)
            @grounded = false unless instance_variable_defined?(:@grounded)
            @footOrigin = false unless instance_variable_defined?(:@footOrigin)
            @graceMillis = -1
            @remainingMillis = 0 unless instance_variable_defined?(:@remainingMillis)
            @initialStep = true
            @paused = false unless instance_variable_defined?(:@paused)
            @canJump = true
            @jump = false unless instance_variable_defined?(:@jump)
            @jumpHeld = false unless instance_variable_defined?(:@jumpHeld)
            @touchJumpHeld = false unless instance_variable_defined?(:@touchJumpHeld)
            @jumpSpeed = 0.0 unless instance_variable_defined?(:@jumpSpeed)
            @customJumpSpeed = false unless instance_variable_defined?(:@customJumpSpeed)
            @evaluator = false unless instance_variable_defined?(:@evaluator)
            @customSustain = false unless instance_variable_defined?(:@customSustain)
            @gravity = 1000.0
            @maxFall = 700.0
            @customGravity = false unless instance_variable_defined?(:@customGravity)
            @customMaxFall = false unless instance_variable_defined?(:@customMaxFall)
            @flightTime = 0.0 unless instance_variable_defined?(:@flightTime)
            @flightSpeed = 0.0 unless instance_variable_defined?(:@flightSpeed)
            @flightSustain = 0.0 unless instance_variable_defined?(:@flightSustain)
            @sustainLeft = 0.0 unless instance_variable_defined?(:@sustainLeft)
            @sustainDuration = 0.0 unless instance_variable_defined?(:@sustainDuration)
            @diving = false unless instance_variable_defined?(:@diving)
            @requestDive = false unless instance_variable_defined?(:@requestDive)
            @dashHeld = false unless instance_variable_defined?(:@dashHeld)
            @dashing = false unless instance_variable_defined?(:@dashing)
            @dashReady = true
            @facing = 1
            @dashTime = 0.0 unless instance_variable_defined?(:@dashTime)
            @dashInitial = 0.0 unless instance_variable_defined?(:@dashInitial)
            @dashAcceleration = 0.0 unless instance_variable_defined?(:@dashAcceleration)
            @dashMax = 0.0 unless instance_variable_defined?(:@dashMax)
            @dashGravity = 0.0 unless instance_variable_defined?(:@dashGravity)
            @minDuration = 0.0 unless instance_variable_defined?(:@minDuration)
            @maxDuration = 0.0 unless instance_variable_defined?(:@maxDuration)
            @diveSpeed = 0.0 unless instance_variable_defined?(:@diveSpeed)
            @diveGravity = 0.0 unless instance_variable_defined?(:@diveGravity)
            @diveLimit = 0.0 unless instance_variable_defined?(:@diveLimit)
            @move = 0 unless instance_variable_defined?(:@move)
            @speedLimit = (-1).to_f
            @maxSpeed = 0.0 unless instance_variable_defined?(:@maxSpeed)
            @ignoreControls = false unless instance_variable_defined?(:@ignoreControls)
            @jumpThrough = false unless instance_variable_defined?(:@jumpThrough)
            @climbing = false unless instance_variable_defined?(:@climbing)
            @grabLadder = false unless instance_variable_defined?(:@grabLadder)
            @climb = 0 unless instance_variable_defined?(:@climb)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDPlatformMotion_Body
        end
    end

    def jfields_org_allbinary_game_canvas_GDPlatformMotion
        @bodies = ::Java::Util::WeakHashMap.new()
        @bounds = ::Java::Util::IdentityHashMap.new()
        @surfaces = ::Java::Util::ArrayList.new()
        @ladders = ::Java::Util::ArrayList.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPlatformMotion
    end
    

    def body(layer)
        if !(@bodies.containsKey(layer))
            @bodies.put(layer, Body.new())
        end
        return @bodies.get(layer)
    end
    

    def reset()
        @surfaces.clear()
        @ladders.clear()
        @bodies.clear()
        @bounds.clear()
    end
    

    def beginFrame()
        @surfaces.clear()
        @ladders.clear()
    end
    

    def addLadders_j1(platforms)
        @ladders.add(platforms)
    end
    java_overload_classes(:addLadders_j1) { [::Org::Allbinary::Util::BasicArrayList] }
    

    def addLadders_j2(platforms, rectangles)
        self.addLadders(platforms)
        @bounds.put(platforms, rectangles)
    end
    java_overload_classes(:addLadders_j2) { [::Org::Allbinary::Util::BasicArrayList, nil] }

    def addLadders(*java_overload_args)
        return addLadders_j1(*java_overload_args) if java_overload_args.length == 1
        return addLadders_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method addLadders takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def addJumpThroughTiles(platforms, rectangles)
        self.addSurfaces(platforms, rectangles)
        i = 0
        while i < platforms.size()
            self.jumpThrough(platforms.get(i), true)
            i += 1
        end
    end
    

    def onLadder(layer)
        return self.body(layer).climbing
    end
    

    # throws Exception
    def nearLadder(layer)
        mid = layer.getXP() + (layer.gdObject.width).java_div(2)
        (@ladders).java_for_each do |list|
            i = 0
            while i < list.size()
                ladder = list.get(i)
                if ladder.isDestroyed()
                    i += 1; next
                end
                if @bounds.containsKey(list)
                    rectangles = @bounds.get(list)
                    r = 0
                    while r < rectangles.length
                        left = ladder.getXP() + rectangles[r]
                        top = ladder.getYP() + rectangles[r + 1]
                        if mid >= left && mid < ((((left + rectangles[r + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && layer.getY2() > top && layer.getYP() < ((((top + rectangles[r + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            return true
                        end
                        r = ((((r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    i += 1; next
                end
                if mid >= ladder.getXP() && mid < ladder.getX2() && layer.getY2() > ladder.getYP() && layer.getYP() < ladder.getY2()
                    return true
                end
                i += 1
            end
        end
        return false
    end
    

    def addSurfaces_j1(platforms)
        @surfaces.add(platforms)
    end
    java_overload_classes(:addSurfaces_j1) { [::Org::Allbinary::Util::BasicArrayList] }
    

    def contains(target, x, y)
        (@bounds.keySet()).java_for_each do |list|
            if !(list.contains(target))
                next
            end
            rectangles = @bounds.get(list)
            r = 0
            while r < rectangles.length
                left = target.getXP() + rectangles[r]
                top = target.getYP() + rectangles[r + 1]
                if x >= left && x < ((((left + rectangles[r + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y >= top && y < ((((top + rectangles[r + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    return true
                end
                r = ((((r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            return false
        end
        return x >= target.getXP() && x < target.getX2() && y >= target.getYP() && y < target.getY2()
    end
    

    def addSurfaces_j2(platforms, rectangles)
        self.addSurfaces(platforms)
        @bounds.put(platforms, rectangles)
    end
    java_overload_classes(:addSurfaces_j2) { [::Org::Allbinary::Util::BasicArrayList, nil] }

    def addSurfaces(*java_overload_args)
        return addSurfaces_j1(*java_overload_args) if java_overload_args.length == 1
        return addSurfaces_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method addSurfaces takes #{java_overload_args.length} arguments"
    end
    

    def falling(layer)
        return self.body(layer).vy > 0.0
    end
    

    def grounded(layer)
        return self.body(layer).grounded
    end
    

    def markFootOrigin(layer)
        self.body(layer).footOrigin = true
    end
    

    def canJump(layer)
        body = self.body(layer)
        return !(body.paused) && (body.canJump || body.remainingMillis > 0)
    end
    

    def allowJump(layer)
        self.body(layer).canJump = true
    end
    

    def jumpSpeed_j1(layer)
        return self.body(layer).jumpSpeed
    end
    java_overload_classes(:jumpSpeed_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    # throws Exception
    def configureEvaluator(characters, gravity, maxFall, maxSpeed, sustain, height)
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        maxSpeed = maxSpeed.to_f
        sustain = sustain.to_f
        height = height.to_f
        index = 0
        while index < characters.size()
            layer = characters.get(index)
            body = self.body(layer)
            if body.evaluator
                index += 1; next
            end
            body.evaluator = true
            body.gravity = gravity
            body.maxFall = maxFall
            body.maxSpeed = maxSpeed
            self.setJumpSustain(layer, sustain)
            self.jumpHeight(layer, height)
            index += 1
        end
    end
    

    def gravity_j1(layer)
        return self.body(layer).gravity
    end
    java_overload_classes(:gravity_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def maxFall_j1(layer)
        return self.body(layer).maxFall
    end
    java_overload_classes(:maxFall_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def sustain_j1(layer)
        return self.body(layer).sustainDuration
    end
    java_overload_classes(:sustain_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def gravity_j2(layer, value)
        value = value.to_f
        body = self.body(layer)
        body.gravity = (0).java_max(value)
        body.customGravity = true
    end
    java_overload_classes(:gravity_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def gravity(*java_overload_args)
        return gravity_j1(*java_overload_args) if java_overload_args.length == 1
        return gravity_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method gravity takes #{java_overload_args.length} arguments"
    end
    

    def maxFall_j2(layer, value)
        value = value.to_f
        body = self.body(layer)
        body.maxFall = (0).java_max(value)
        body.customMaxFall = true
    end
    java_overload_classes(:maxFall_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def maxFall(*java_overload_args)
        return maxFall_j1(*java_overload_args) if java_overload_args.length == 1
        return maxFall_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method maxFall takes #{java_overload_args.length} arguments"
    end
    

    def sustain_j2(layer, value)
        value = value.to_f
        body = self.body(layer)
        body.sustainDuration = (0).java_max(value)
        body.customSustain = true
    end
    java_overload_classes(:sustain_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def sustain(*java_overload_args)
        return sustain_j1(*java_overload_args) if java_overload_args.length == 1
        return sustain_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method sustain takes #{java_overload_args.length} arguments"
    end
    

    def jumpHeight(layer, height)
        height = height.to_f
        body = self.body(layer)
        self.jumpSpeed(layer, GDPlatformerTrajectory.speedForHeight(height, body.sustainDuration, body.gravity, body.maxFall))
    end
    

    def drawJump(layer, painter)
        body = self.body(layer)
        frequency = 30
        samples = ((((3 * frequency) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        x = (Array.new(samples, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        held = (Array.new(samples, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        released = (Array.new(samples, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        speed = self.maximumSpeed(layer)
        index = 0
        while index < samples
            time = (index).to_f / (frequency).to_f
            x[index] = (((((speed * time).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            held[index] = (((GDPlatformerTrajectory.jumpY(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
            released[index] = (((GDPlatformerTrajectory.jumpY(time, 0, body.jumpSpeed, body.gravity, body.maxFall)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
            index += 1
        end
        painter.drawBand(x, held, released)
    end
    

    def evaluateJump(layer, property, value, sustain)
        value = value.to_f
        sustain = sustain.to_f
        body = self.body(layer)
        speed = body.jumpSpeed
        if (property == "JumpY")
            return GDPlatformerTrajectory.jumpY(value, sustain, speed, body.gravity, body.maxFall)
        end
        if (property == "JumpPeakTime") || (property == "JumpPeakY")
            peak = GDPlatformerTrajectory.peakTime(sustain, speed, body.gravity, body.maxFall)
            return ((property == "JumpPeakTime") ? peak : GDPlatformerTrajectory.jumpY(peak, sustain, speed, body.gravity, body.maxFall))
        end
        return GDPlatformerTrajectory.crossingTime(value, (property == "JumpDownTime"), sustain, speed, body.gravity, body.maxFall)
    end
    

    def jumpSpeed_j2(layer, value)
        value = value.to_f
        body = self.body(layer)
        body.jumpSpeed = (0).java_max(value)
        body.customJumpSpeed = true
    end
    java_overload_classes(:jumpSpeed_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def jumpSpeed(*java_overload_args)
        return jumpSpeed_j1(*java_overload_args) if java_overload_args.length == 1
        return jumpSpeed_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method jumpSpeed takes #{java_overload_args.length} arguments"
    end
    

    def coyoteTime(layer, seconds)
        seconds = seconds.to_f
        body = self.body(layer)
        if body.initialStep
            body.canJump = false
        end
        body.graceMillis = [0, (seconds * 1000.0).java_round].max
    end
    

    def canCoyoteJump(layer)
        return self.body(layer).remainingMillis > 0
    end
    

    def jumping(layer)
        return !(self.onLadder(layer)) && self.body(layer).vy < 0.0
    end
    

    def hasBodies()
        return !(@bodies.isEmpty())
    end
    

    def usesLayerBounds(layer)
        return @bodies.containsKey(layer) && self.body(layer).maxSpeed > 0.0
    end
    

    def horizontalSpeed(layer)
        return self.body(layer).vx
    end
    

    def moving(layer)
        body = self.body(layer)
        return body.vx != 0.0 || body.vy != 0.0 || body.move != 0
    end
    

    def movingEvenALittle(layer)
        body = self.body(layer)
        return body.vx != 0.0 || body.vy != 0.0
    end
    

    def setMaximumSpeed(layer, value)
        value = value.to_f
        (java_oN75571 = self.body(layer); java_oN75571.speedLimit = (0).java_max(value))
    end
    

    def maximumSpeed(layer)
        body = self.body(layer)
        return (body.speedLimit >= 0.0 ? body.speedLimit : body.maxSpeed)
    end
    

    def ignoreControls(layer, ignore)
        self.body(layer).ignoreControls = ignore
    end
    

    def jumpThrough(layer, jumpThrough)
        self.body(layer).jumpThrough = jumpThrough
    end
    

    def active(layer, active)
        self.body(layer).paused = !(active)
    end
    

    def configureDive(layer, speed, gravity, limit)
        speed = speed.to_f
        gravity = gravity.to_f
        limit = limit.to_f
        body = self.body(layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
    end
    

    def configureDash(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime)
        initial = initial.to_f
        acceleration = acceleration.to_f
        maximum = maximum.to_f
        gravity = gravity.to_f
        minimumTime = minimumTime.to_f
        maximumTime = maximumTime.to_f
        body = self.body(layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
    end
    

    def dash(layer)
        self.body(layer).dashHeld = true
    end
    

    def dive(layer)
        body = self.body(layer)
        if !(body.paused) && !(body.grounded) && !(body.diving) && body.vy != 0.0
            body.requestDive = true
        end
    end
    

    def setJumpSustain(layer, seconds)
        seconds = seconds.to_f
        body = self.body(layer)
        if !(body.customSustain)
            body.sustainDuration = (0).java_max(seconds)
        end
    end
    

    def mapControls(layer, up, left, down, right, jump)
        self.body(layer).controls = [up, left, down, right, jump]
    end
    

    def remappedControls(layer, state, defaults)
        body = self.body(layer)
        if body.controls.length == 0
            if defaults
                self.defaultControls(layer, state)
            end
            return
        end
        if body.ignoreControls || body.paused
            return
        end
        if state.held(body.controls[0])
            self.control(layer, "Up")
        end
        if state.held(body.controls[1])
            self.control(layer, "Left")
        end
        if state.held(body.controls[2])
            self.control(layer, "Down")
        end
        if state.held(body.controls[3])
            self.control(layer, "Right")
        end
        body.jumpHeld = state.held(body.controls[4])
        if state.justPressed(body.controls[4])
            self.control(layer, "Jump")
        end
    end
    

    def defaultControls(layer, state)
        body = self.body(layer)
        if body.ignoreControls || body.paused
            return
        end
        if !(@ladders.isEmpty())
            if state.held("Up")
                self.control(layer, "Up")
            end
            if state.held("Down")
                self.control(layer, "Down")
            end
        end
        if state.held("Left")
            self.control(layer, "Left")
        end
        if state.held("Right")
            self.control(layer, "Right")
        end
        body.jumpHeld = state.held("Space") || state.held("Up") || state.held("LShift")
        if state.justPressed("Space") || state.justPressed("Up") || state.justPressed("LShift")
            self.control(layer, "Jump")
        end
    end
    

    def touchControls(layer, state, mapper, sticks, buttons)
        body = self.body(layer)
        if body.paused || !(state.enabled(layer, mapper))
            body.touchJumpHeld = false
            return
        end
        i = 0
        while i < sticks.size()
            stick = sticks.get(i)
            if state.joystick(stick, false) <= 0.2
                i += 1; next
            end
            direction = state.joystick(stick, true)
            angle = (direction).abs
            if angle < 67.5
                self.control(layer, "Right")
            end
            if angle > 112.5
                self.control(layer, "Left")
            end
            if !(@ladders.isEmpty()) && angle > 22.5 && angle < 157.5
                self.control(layer, (direction < 0.0 ? "Up" : "Down"))
            end
            break
            i += 1
        end
        pressed = state.pressingAny(buttons)
        if pressed && !(body.touchJumpHeld)
            self.control(layer, "Jump")
        end
        body.touchJumpHeld = pressed
        body.jumpHeld |= pressed
    end
    

    def control(layer, command)
        body = self.body(layer)
        if "Jump".casecmp?(command)
            body.jump = true
            body.jumpHeld = true
        end
        if "Ladder".casecmp?(command)
            body.grabLadder = true
        end
        if "Up".casecmp?(command)
            body.climb = -1
        end
        if "Down".casecmp?(command)
            body.climb = 1
        end
        if "Right".casecmp?(command)
            body.move = ((((body.move + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if "Left".casecmp?(command)
            body.move = ((((body.move - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    # throws Exception
    def step(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration)
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        jump = jump.to_f
        maxSpeed = maxSpeed.to_f
        acceleration = acceleration.to_f
        deceleration = deceleration.to_f
        if elapsed <= 0 || layer.isDestroyed()
            return
        end
        body = self.body(layer)
        if !(body.customJumpSpeed)
            body.jumpSpeed = jump
        end
        if !(body.customGravity)
            body.gravity = gravity
        end
        if !(body.customMaxFall)
            body.maxFall = maxFall
        end
        if body.paused
            return
        end
        body.maxSpeed = maxSpeed
        limit = self.maximumSpeed(layer)
        seconds = ([elapsed, 100].min).to_f / 1000.0
        if body.remainingMillis > 0
            body.remainingMillis = [0, ((jw = (body.remainingMillis - elapsed)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)].max
        end
        ladder = (!(@ladders.isEmpty()) && (body.climbing || body.grabLadder || body.climb != 0)) && self.nearLadder(layer)
        body.climbing = ladder && (!(body.jump) || body.climb != 0)
        body.grabLadder = false
        if body.climbing
            body.jump = false
            body.canJump = true
            body.sustainLeft = 0.0
        end
        takingOff = (body.canJump || body.remainingMillis > 0) && body.jump
        if takingOff
            body.remainingMillis = 0
            body.vy = -body.jumpSpeed
            if body.evaluator
                body.flightTime = 0.0
                body.flightSpeed = body.jumpSpeed
                body.flightSustain = body.sustainDuration
            end
            body.sustainLeft = body.sustainDuration
            body.canJump = false
        end
        body.jump = false
        if !(body.dashing) && body.move != 0
            body.facing = (body.move < 0 ? -1 : 1)
        end
        if body.dashHeld && body.dashReady && body.maxDuration > 0.0
            body.dashReady = false
            body.dashing = true
            body.dashTime = 0.0
            body.vx = (body.facing).to_f * body.dashInitial
            body.vy = 0.0
            body.remainderY = 0.0
        end
        if body.dashing && (body.requestDive || body.dashTime >= body.maxDuration || (!(body.dashHeld) && body.dashTime >= body.minDuration))
            body.dashing = false
        end
        if !(body.dashHeld) && body.grounded && !(body.dashing)
            body.dashReady = true
        end
        body.dashHeld = false
        if body.dashing
            body.dashTime += seconds
            body.vx = (body.facing).to_f * (body.dashMax).java_min((body.vx).abs + body.dashAcceleration * seconds)
        elsif body.move != 0
            body.vx = (-limit).java_max((limit).java_min(body.vx + Math.signum(body.move) * acceleration * seconds))
        else
            body.vx = Math.signum(body.vx) * (0).java_max((body.vx).abs - deceleration * seconds)
        end
        body.move = 0
        if body.requestDive && body.diveLimit > 0.0
            body.diving = true
            body.remainingMillis = 0
            body.canJump = false
            body.vy = body.diveSpeed
            body.remainderY = 0.0
        end
        body.requestDive = false
        if !(body.jumpHeld) && body.evaluator
            body.flightSustain = (body.flightTime).java_min(body.flightSustain)
        end
        if !(body.jumpHeld) || body.vy >= 0.0 || body.dashing || body.diving
            body.sustainLeft = 0.0
        end
        body.jumpHeld = false
        sustained = (seconds).java_min(body.sustainLeft)
        body.sustainLeft -= sustained
        body.remainderX += body.vx * seconds
        if body.evaluator && body.flightSpeed > 0.0 && !(body.diving) && !(body.dashing) && !(body.climbing)
            before = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.flightTime += seconds
            after = GDPlatformerTrajectory.jumpY(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.vy = (after - before) / seconds
            body.remainderY += after - before
        else
            body.flightSpeed = 0.0
            body.vy = (body.diving ? (body.diveLimit).java_min(body.vy + body.diveGravity * seconds) : (body.maxFall).java_min(body.vy + ((body.dashing ? body.dashGravity : body.gravity)) * (seconds - sustained)))
            if body.climbing
                body.vy = (body.climb).to_f * limit
            end
            body.remainderY += body.vy * seconds
        end
        body.climb = 0
        dx = (body.remainderX).java_d2i
        dy = (body.remainderY).java_d2i
        body.remainderX -= (dx).to_f
        body.remainderY -= (dy).to_f
        x = layer.getXP() + dx
        y = layer.getYP() + dy
        height = layer.getY2() - layer.getYP()
        wasGrounded = body.grounded
        body.grounded = false
        (@surfaces).java_for_each do |platforms|
            fixed = @bounds.getOrDefault(platforms, WHOLE_OBJECT)
            i = 0
            while i < platforms.size()
                platform = platforms.get(i)
                if platform == layer || platform.isDestroyed()
                    i += 1; next
                end
                field = platform.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
                grid = platform.grid != ::Org::Allbinary::Game::Layer::GDMutableGrid::EMPTY
                rectangles = (field ? platform.field.hitboxes() : (grid ? platform.grid.bounds : fixed))
                whole = rectangles.length == 0
                if (field || grid) && whole
                    i += 1; next
                end
                r = 0
                while r < [4, rectangles.length].max
                    left = ((field ? 0 : platform.getXP())) + ((whole ? 0 : rectangles[r]))
                    right = (whole ? platform.getX2() : ((((left + rectangles[r + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if x >= right || layer.getX2() + dx <= left
                        r = ((((r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                    end
                    top = ((field ? 0 : platform.getYP())) + ((whole ? 0 : rectangles[r + 1]))
                    bottom = (whole ? platform.getY2() : ((((top + rectangles[r + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    footAtTop = body.initialStep && body.footOrigin && layer.getYP() == top
                    startsOnFloor = (body.initialStep || grid) && !(self.body(platform).jumpThrough) && (footAtTop || layer.getYP() + (height).java_div(2) <= top) && layer.getY2() > top
                    if body.vy >= 0.0 && (layer.getY2() <= top || startsOnFloor) && ((((y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= top
                        y = ((((top - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        body.flightSpeed = 0.0
                        body.grounded = true
                        body.diving = false
                        body.canJump = true
                        body.vy = 0.0
                        body.remainderY = 0.0
                    elsif !(self.body(platform).jumpThrough) && body.vy < 0.0 && layer.getYP() >= bottom && y <= bottom
                        y = bottom
                        body.flightSpeed = 0.0
                        body.vy = 0.0
                        body.remainderY = 0.0
                    end
                    r = ((((r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                i += 1
            end
        end
        if body.grounded
            body.remainingMillis = 0
        elsif wasGrounded && !(takingOff) && body.graceMillis >= 0
            body.canJump = false
            body.remainingMillis = body.graceMillis
        end
        body.initialStep = false
        layer.setPosition(x, y, layer.getZP())
        layer.updateGDObject(elapsed)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:WHOLE_OBJECT, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:WHOLE_OBJECT].include?(name)
            GDPlatformMotion.java_static_fields
            return GDPlatformMotion.const_get(name, false) if GDPlatformMotion.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDMutableGrid, "org/allbinary/game/layer/GDMutableGrid" unless const_defined?(:GDMutableGrid, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDMarchingField, "org/allbinary/game/layer/GDMarchingField" unless const_defined?(:GDMarchingField, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDPlatformerTrajectory, "org/allbinary/game/canvas/GDPlatformerTrajectory" unless const_defined?(:GDPlatformerTrajectory, false)

begin
    GDPlatformMotion.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

