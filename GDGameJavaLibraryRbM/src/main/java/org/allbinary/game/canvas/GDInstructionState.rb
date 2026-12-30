# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "java/net/HttpURLConnection"
# require "java/net/URL"

module ::Org; module Allbinary; module Game; module Canvas

# Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState
    attr_accessor :dialogue, :layerManager, :variables, :quests, :layerTimeScale, :cameraZooms, :dungeonLayers, :cameraAngles, :cameraX, :cameraY, :originalColors, :effects, :storage, :down, :pressed, :released, :releasedControllers, :voiceRecognition, :controllerPresses, :controllerReleases, :heldButtons, :controllerDown, :sceneStarted, :fades, :responses, :heldEvents, :opened, :resumed, :touchStarted, :attracted, :curves, :swipe, :objectSwipe, :touchStarts, :touchEnds, :layerListMap, :touchPoints, :structureStrings, :clickedObject, :pressedPoints, :clickStarts, :clickEnds, :layersVisible, :disabledBehaviors, :bombCandidates, :stacks, :flipNames, :spritePoints, :reflections, :pressedButton, :pressNumber, :randomIndex, :selectorStart, :switches, :previousSwitches, :selectedTool, :shadows, :panelControls, :eventForces, :joystickPads, :stickAngles, :touchSticks, :idlePoint, :dialogs, :titleClicks, :orbits, :sceneFractions, :eventNumbers, :groupCamera, :drags, :dropped, :dragOrigins, :dragReturns, :cancelledDrags, :spawners, :linkMotion, :sliderValues, :sliderMaximum, :viewControls, :controlPointers, :sampledX, :sampledY, :sampledColor, :sampled, :strokeLayers, :strokeBackground, :displayImageUnavailable, :noise, :fieldPaths, :noiseFrequencies, :noiseOctaves, :noisePersistence, :noiseLacunarity, :rayX, :rayY, :rayZ, :rayDX, :rayDY, :rayDZ, :intersectionX, :intersectionY, :hasViewRay, :cameraPitch, :cameraYaw, :relativePointer, :timeScale, :dialogueDelta, :orientationListening, :orientationAvailable, :orientationFromDevice, :alpha, :beta, :gamma, :saves, :flock, :vibration, :sceneMillis, :objectTimers, :tweens, :cursorSampleFrame, :lastCursorMotion, :cursorX, :cursorY, :movedCursor, :deferred, :timerStarts, :pausedTimers, :sceneRemainder, :layerRemainders, :layerDeltas, :frameTimes, :framesPerSecond, :frameIndex, :generation, :lights, :topDown, :roomCamera, :unitSelection, :sliderNumbers, :paths, :navigation, :flashes, :platforms, :hedgehog, :worlds, :jointConnectors, :externalX, :externalY, :worldImages, :followedViews, :followLimits, :lastPressedCode, :keySeen, :polledLetters, :controllerNames, :controllerButtons, :lastButtonIds, :stickPositions, :pollsSpace, :pollsControl, :releasedGroups, :linkedPresses, :nearestByNode, :instanceRandom, :instancePicks, :oscillations, :attachments, :depthOffsets, :creationDepths, :initialDepthPending, :initialDepthChecked
    # The SwipeGesture extension tracks a single left button or touch in scene time.
    class Swipe
        attr_accessor :enabled, :active, :pointer, :start, :end, :endFrame, :x, :y, :lastX, :lastY, :layer
        alias_method :end_, :end
        alias_method :end_=, :end=

        def jfields_org_allbinary_game_canvas_GDInstructionState_Swipe
            @enabled = false unless instance_variable_defined?(:@enabled)
            @active = false unless instance_variable_defined?(:@active)
            @pointer = 0 unless instance_variable_defined?(:@pointer)
            @start = 0 unless instance_variable_defined?(:@start)
            @end = 0 unless instance_variable_defined?(:@end)
            @endFrame = -1
            @x = 0 unless instance_variable_defined?(:@x)
            @y = 0 unless instance_variable_defined?(:@y)
            @lastX = 0 unless instance_variable_defined?(:@lastX)
            @lastY = 0 unless instance_variable_defined?(:@lastY)
            @layer = ""
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDInstructionState_Swipe
        end
        

        def begin_(pointer, point, now)
            if !(@enabled) || @active
                return
            end
            @active = true
            @pointer = pointer
            @start = now
            @x = point.getX()
            @y = point.getY()
            @lastX = @x
            @lastY = @y
        end
        

        def move(pointer, point, ended, now, frame)
            if !(@active) || pointer != @pointer
                return
            end
            @lastX = point.getX()
            @lastY = point.getY()
            if ended
                @active = false
                @end = now
                @endFrame = frame
            end
        end
        

        def measure(expression)
            dx = ((((@lastX - @x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy = ((((@lastY - @y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            length = (Math.hypot(dx, dy)).ceil
            case expression[expression.lastIndexOf(":") + 1..].gsub("this.gdUtil.", "").replace("()", "")
            when "StartPointX"
                    return (@x).to_f
            when "StartPointY"
                    return (@y).to_f
            when "EndPointX"
                    return (@lastX).to_f
            when "EndPointY"
                    return (@lastY).to_f
            when "DirectionX"
                    return (dx).to_f
            when "DirectionY"
                    return (dy).to_f
            when "DirectionNormX"
                    return (length == 0.0 ? 0 : (dx).to_f / length)
            when "DirectionNormY"
                    return (length == 0.0 ? 0 : (dy).to_f / length)
            when "Length"
                    return length
            when "Angle"
                    return ((Math.atan2(dy, dx)) * 180 / Math::PI)
            else
                    raise ::Java::Lang::IllegalArgumentException.new(expression)
            end
        end
        

        def average(diagonal)
            index = Math.floorMod(((self.measure("Angle") / (((diagonal ? 45 : 90))).to_f + 0.5).floor).java_d2i, (diagonal ? 8 : 4))
            return (diagonal ? ["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] : ["RIGHT", "DOWN", "LEFT", "UP"][index])
        end
        

        def value(function, now)
            dx = ((((@lastX - @x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy = ((((@lastY - @y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            case function[function.lastIndexOf(":") + 1..].gsub("this.gdUtil.", "")
            when "StartX"
                    return (@x).to_f
            when "StartY"
                    return (@y).to_f
            when "EndX"
                    return ((@active ? 0 : @lastX)).to_f
            when "EndY"
                    return ((@active ? 0 : @lastY)).to_f
            when "DistanceX"
                    return ((dx).abs).to_f
            when "DistanceY"
                    return ((dy).abs).to_f
            when "Distance"
                    return Math.sqrt((dx).to_f * (dx).to_f + (dy).to_f * (dy).to_f)
            when "Angle"
                    return ((Math.atan2(dy, dx)) * 180 / Math::PI)
            when "Duration"
                    return ((((jw = (((@active ? now : @end)) - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).to_f * 0.001
            else
                    raise ::Java::Lang::IllegalArgumentException.new(function)
            end
        end
        

        def direction(expected)
            dx = ((((@lastX - @x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy = ((((@lastY - @y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return (expected == ((dx).abs > (dy).abs ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))))
        end
    end
    class Orbit
        attr_accessor :quantity, :speed, :radiusX, :radiusY, :spin, :angle, :depth, :fillGap, :offsets

        def jfields_org_allbinary_game_canvas_GDInstructionState_Orbit
            @quantity = 0.0 unless instance_variable_defined?(:@quantity)
            @speed = 0.0 unless instance_variable_defined?(:@speed)
            @radiusX = 0.0 unless instance_variable_defined?(:@radiusX)
            @radiusY = 0.0 unless instance_variable_defined?(:@radiusY)
            @spin = 0.0 unless instance_variable_defined?(:@spin)
            @angle = 0.0 unless instance_variable_defined?(:@angle)
            @depth = 0 unless instance_variable_defined?(:@depth)
            @fillGap = false unless instance_variable_defined?(:@fillGap)
            @offsets = ::Java::Util::WeakHashMap.new()
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDInstructionState_Orbit
        end
        

        # throws Exception
        def animate(state, center, factory, seconds)
            seconds = seconds.to_f
            children = ::Java::Util::ArrayList.new()
            index = 0
            while index < factory.instances.size()
                child = factory.instances.get(index)
                if !(child.isDestroyed()) && center.linkedGDGameLayerList.contains(child)
                    children.add(child)
                end
                index += 1
            end
            count = [0, (@quantity).java_d2i].max
            changed = count != children.size()
            while children.size() > count
                removed = children.remove(((((children.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                center.linkedGDGameLayerList.remove(removed)
                removed.linkedGDGameLayerList.remove(center)
                @offsets.remove(removed)
                removed.setDestroyed(true)
            end
            while children.size() < count
                child = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName)
                center.linkedGDGameLayerList.add(child)
                child.linkedGDGameLayerList.add(center)
                children.add(child)
            end
            @angle = ((@angle + @speed * seconds)).java_rem(360.0)
            index = 0
            while index < count
                child = children.get(index)
                if !(@offsets.containsKey(child)) || (changed && @fillGap)
                    @offsets.put(child, 360.0 * ((((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / (count).to_f)
                end
                radians = ((@angle + @offsets.get(child)) * Math::PI / 180)
                x = center.getXP() + ((((center.gdObject.width - child.gdObject.width) * 0.5 + @radiusX * Math.cos(radians)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                y = center.getYP() + ((((center.gdObject.height - child.gdObject.height) * 0.5 + @radiusY * Math.sin(radians)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                z = center.getZP() + @depth
                reorder = child.getZP() != z
                child.setPosition(x, y, z)
                child.gdObject.zOrder = z
                child.updateGDObject(0)
                if reorder
                    state.updateDepth(child)
                end
                if @spin != 0.0
                    state.eventForces.rotate(child, @spin * seconds)
                end
                index += 1
            end
        end
    end
    class Drag
        attr_accessor :layer, :behavior, :offsetX, :offsetY

        def jfields_org_allbinary_game_canvas_GDInstructionState_Drag
            @layer = nil unless instance_variable_defined?(:@layer)
            @behavior = nil unless instance_variable_defined?(:@behavior)
            @offsetX = 0 unless instance_variable_defined?(:@offsetX)
            @offsetY = 0 unless instance_variable_defined?(:@offsetY)
        end
        

        def initialize(layer, behavior, x, y)
            jfields_org_allbinary_game_canvas_GDInstructionState_Drag
            @layer = layer
            @behavior = behavior
            @offsetX = x - layer.getXP()
            @offsetY = y - layer.getYP()
        end
    end
    class DragOrigin
        attr_accessor :anyType, :behavior, :x, :y

        def jfields_org_allbinary_game_canvas_GDInstructionState_DragOrigin
            @anyType = nil unless instance_variable_defined?(:@anyType)
            @behavior = nil unless instance_variable_defined?(:@behavior)
            @x = 0 unless instance_variable_defined?(:@x)
            @y = 0 unless instance_variable_defined?(:@y)
        end
        

        def initialize(layer, behavior)
            jfields_org_allbinary_game_canvas_GDInstructionState_DragOrigin
            @anyType = layer.gdObject
            @behavior = behavior
            @x = layer.getXP()
            @y = layer.getYP()
        end
    end
    class OrientationSource
        

        def update(state, listening)
        end
    end
    class ObjectTimer
        attr_accessor :start, :pausedAt

        def jfields_org_allbinary_game_canvas_GDInstructionState_ObjectTimer
            @start = 0 unless instance_variable_defined?(:@start)
            @pausedAt = -1
        end
        

        def initialize(now)
            jfields_org_allbinary_game_canvas_GDInstructionState_ObjectTimer
            @start = now
        end
        

        def elapsed(now)
            return ((jw = (((@pausedAt < 0 ? now : @pausedAt)) - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        end
    end
    class DeferredCall
        attr_accessor :due, :action

        def jfields_org_allbinary_game_canvas_GDInstructionState_DeferredCall
            @due = 0 unless instance_variable_defined?(:@due)
            @action = nil unless instance_variable_defined?(:@action)
        end
        

        def initialize(due, action)
            jfields_org_allbinary_game_canvas_GDInstructionState_DeferredCall
            @due = due
            @action = action
        end
    end
    class LinkedPress
        attr_accessor :slots, :sourceSlot, :targetSlot, :previousSource, :previousTarget, :previousPicks

        def jfields_org_allbinary_game_canvas_GDInstructionState_LinkedPress
            @slots = nil unless instance_variable_defined?(:@slots)
            @sourceSlot = 0 unless instance_variable_defined?(:@sourceSlot)
            @targetSlot = 0 unless instance_variable_defined?(:@targetSlot)
            @previousSource = nil unless instance_variable_defined?(:@previousSource)
            @previousTarget = nil unless instance_variable_defined?(:@previousTarget)
            @previousPicks = nil unless instance_variable_defined?(:@previousPicks)
        end
        

        def initialize(slots, sourceSlot, targetSlot, picks)
            jfields_org_allbinary_game_canvas_GDInstructionState_LinkedPress
            @slots = slots
            @sourceSlot = sourceSlot
            @targetSlot = targetSlot
            @previousSource = slots[sourceSlot]
            @previousTarget = slots[targetSlot]
            @previousPicks = ::Java::Util::HashMap.new(picks)
        end
    end
    class Attachment
        attr_accessor :base, :dx, :dy, :start, :offset, :baseX, :baseY, :lastX, :lastY

        def jfields_org_allbinary_game_canvas_GDInstructionState_Attachment
            @base = nil unless instance_variable_defined?(:@base)
            @dx = 0 unless instance_variable_defined?(:@dx)
            @dy = 0 unless instance_variable_defined?(:@dy)
            @start = 0 unless instance_variable_defined?(:@start)
            @offset = 0 unless instance_variable_defined?(:@offset)
            @baseX = 0.0 unless instance_variable_defined?(:@baseX)
            @baseY = 0.0 unless instance_variable_defined?(:@baseY)
            @lastX = 0.0 unless instance_variable_defined?(:@lastX)
            @lastY = 0.0 unless instance_variable_defined?(:@lastY)
        end
        

        def initialize(child, base)
            jfields_org_allbinary_game_canvas_GDInstructionState_Attachment
            @base = base
            @start = base.gdObject.Angle()
            @baseX = (0.0001).java_max((base.gdObject.scaleX).abs)
            @baseY = (0.0001).java_max((base.gdObject.scaleY).abs)
            @lastX = @baseX
            @lastY = @baseY
            @offset = child.gdObject.Angle() - @start
            @dx = child.gdObject.CenterX() - base.gdObject.CenterX()
            @dy = child.gdObject.CenterY() - base.gdObject.CenterY()
        end
        

        # throws Exception
        def apply(child)
            angle = @base.gdObject.Angle()
            radians = ((((((angle - @start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * Math::PI / 180)
            cos = Math.cos(radians)
            sin = Math.sin(radians)
            sx = (0.0001).java_max((@base.gdObject.scaleX).abs)
            sy = (0.0001).java_max((@base.gdObject.scaleY).abs)
            dx = (@dx).to_f * sx / @baseX
            dy = (@dy).to_f * sy / @baseY
            if sx != @lastX || sy != @lastY
                child.gdObject.scaleX *= sx / @lastX
                child.gdObject.scaleY *= sy / @lastY
                child.updateSize()
                @lastX = sx
                @lastY = sy
            end
            child.setPosition(@base.gdObject.CenterX() + (((((dx * cos - dy * sin).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (child.gdObject.width).java_div(2), @base.gdObject.CenterY() + (((((dx * sin + dy * cos).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (child.gdObject.height).java_div(2), child.getZP())
            child.gdObject.setAngle(((((angle + @offset)).to_i + 32768) % 65536 - 32768), child)
            child.updateGDObject(0)
        end
    end
    class Fade
        attr_accessor :channels, :index, :channel, :initial, :target, :start, :duration

        def jfields_org_allbinary_game_canvas_GDInstructionState_Fade
            @channels = nil unless instance_variable_defined?(:@channels)
            @index = 0 unless instance_variable_defined?(:@index)
            @channel = nil unless instance_variable_defined?(:@channel)
            @initial = 0 unless instance_variable_defined?(:@initial)
            @target = 0 unless instance_variable_defined?(:@target)
            @start = (::Time.now.to_f * 1000).to_i
            @duration = 0 unless instance_variable_defined?(:@duration)
        end
        

        def initialize(channels, index, target, duration)
            jfields_org_allbinary_game_canvas_GDInstructionState_Fade
            @channels = channels
            @index = index
            @channel = channels.get(index)
            @initial = @channel.volume
            @target = [0, [100, target].min].max
            @duration = duration
        end
        

        def step(now)
            if @channels.get(@index) != @channel
                return true
            end
            ratio = (@duration <= 0 ? 1 : (1).java_min(([0, ((jw = (now - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)].max).to_f / (@duration).to_f))
            volume = ((((((@initial).to_f + ((((((@target - @initial) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * ratio).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @channel.setVolume(volume)
            @channel.volumeFraction = 0
            return ratio >= 1.0
        end
    end
    class Response
        attr_accessor :generation, :destination, :body, :continuation

        def jfields_org_allbinary_game_canvas_GDInstructionState_Response
            @generation = 0 unless instance_variable_defined?(:@generation)
            @destination = nil unless instance_variable_defined?(:@destination)
            @body = nil unless instance_variable_defined?(:@body)
            @continuation = nil unless instance_variable_defined?(:@continuation)
        end
        

        def initialize(generation, destination, body, continuation)
            jfields_org_allbinary_game_canvas_GDInstructionState_Response
            @continuation = continuation
            @generation = generation
            @destination = destination
            @body = body
        end
    end

    def jfields_org_allbinary_game_canvas_GDInstructionState
        @dialogue = GDDialogueTree.new()
        @layerManager = ::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager.getNullInstance()
        @variables = GDInstructionVariables.new()
        @quests = GDQuestUI.new()
        @layerTimeScale = ::Java::Util::HashMap.new()
        @cameraZooms = ::Java::Util::HashMap.new()
        @dungeonLayers = ::Java::Util::HashSet.new()
        @cameraAngles = ::Java::Util::HashMap.new()
        @cameraX = ::Java::Util::HashMap.new()
        @cameraY = ::Java::Util::HashMap.new()
        @originalColors = ::Java::Util::WeakHashMap.new()
        @effects = ::Java::Util::WeakHashMap.new()
        @storage = ::Java::Util::HashMap.new()
        @down = ::Java::Util::HashSet.new()
        @pressed = ::Java::Util::HashSet.new()
        @released = ::Java::Util::HashSet.new()
        @releasedControllers = ::Java::Util::HashSet.new()
        @voiceRecognition = GDVoiceRecognition.new()
        @controllerPresses = ::Java::Util::HashMap.new()
        @controllerReleases = ::Java::Util::HashMap.new()
        @heldButtons = ::Java::Util::HashMap.new()
        @controllerDown = ::Java::Util::HashMap.new()
        @sceneStarted = false unless instance_variable_defined?(:@sceneStarted)
        @fades = ::Java::Util::ArrayList.new()
        @responses = ::Java::Util::Concurrent::ConcurrentLinkedQueue.new()
        @heldEvents = ::Java::Util::HashSet.new()
        @opened = false unless instance_variable_defined?(:@opened)
        @resumed = false unless instance_variable_defined?(:@resumed)
        @touchStarted = false unless instance_variable_defined?(:@touchStarted)
        @attracted = ::Java::Util::WeakHashMap.new()
        @curves = GDCurvePath.new()
        @swipe = Swipe.new()
        @objectSwipe = Swipe.new()
        @touchStarts = ::Java::Util::ArrayList.new()
        @touchEnds = ::Java::Util::HashSet.new()
        @layerListMap = ::Java::Util::HashMap.new()
        @touchPoints = ::Java::Util::HashMap.new()
        @structureStrings = ::Java::Util::HashMap.new()
        @clickedObject = ""
        @pressedPoints = ::Java::Util::HashMap.new()
        @clickStarts = ::Java::Util::ArrayList.new()
        @clickEnds = ::Java::Util::ArrayList.new()
        @layersVisible = ::Java::Util::HashMap.new()
        @disabledBehaviors = ::Java::Util::WeakHashMap.new()
        @bombCandidates = ::Java::Util::ArrayList.new()
        @stacks = ::Java::Util::WeakHashMap.new()
        @flipNames = ::Java::Util::WeakHashMap.new()
        @spritePoints = ::Java::Util::HashMap.new()
        @reflections = ::Java::Util::WeakHashMap.new()
        @pressedButton = 1
        @pressNumber = 0 unless instance_variable_defined?(:@pressNumber)
        @randomIndex = 0 unless instance_variable_defined?(:@randomIndex)
        @selectorStart = -1
        @switches = ::Java::Util::WeakHashMap.new()
        @previousSwitches = ::Java::Util::WeakHashMap.new()
        @selectedTool = "None"
        @shadows = ::Java::Util::HashMap.new()
        @panelControls = GDPanelControls.new()
        @eventForces = GDEventForces.new()
        @joystickPads = ::Java::Util::HashMap.new()
        @stickAngles = ::Java::Util::HashMap.new()
        @touchSticks = ::Java::Util::HashMap.new()
        @idlePoint = ::Org::Allbinary::Graphics::GPoint.new(0, 0, 0)
        @dialogs = GDSettingsDialog::Values.new()
        @titleClicks = ::Java::Util::HashMap.new()
        @orbits = ::Java::Util::WeakHashMap.new()
        @sceneFractions = ::Java::Util::HashMap.new()
        @eventNumbers = ::Java::Util::HashMap.new()
        @groupCamera = false unless instance_variable_defined?(:@groupCamera)
        @drags = ::Java::Util::HashMap.new()
        @dropped = ::Java::Util::HashSet.new()
        @dragOrigins = ::Java::Util::WeakHashMap.new()
        @dragReturns = ::Java::Util::HashMap.new()
        @cancelledDrags = ::Java::Util::HashSet.new()
        @spawners = ::Java::Util::WeakHashMap.new()
        @linkMotion = ::Java::Util::WeakHashMap.new()
        @sliderValues = ::Java::Util::WeakHashMap.new()
        @sliderMaximum = ::Java::Util::WeakHashMap.new()
        @viewControls = ::Java::Util::ArrayList.new()
        @controlPointers = ::Java::Util::HashMap.new()
        @sampledX = 0 unless instance_variable_defined?(:@sampledX)
        @sampledY = 0 unless instance_variable_defined?(:@sampledY)
        @sampledColor = 0 unless instance_variable_defined?(:@sampledColor)
        @sampled = false unless instance_variable_defined?(:@sampled)
        @strokeLayers = ::Java::Util::ArrayList.new()
        @strokeBackground = 0 unless instance_variable_defined?(:@strokeBackground)
        @displayImageUnavailable = false unless instance_variable_defined?(:@displayImageUnavailable)
        @noise = GDNoise2D.new()
        @fieldPaths = ::Java::Util::WeakHashMap.new()
        @noiseFrequencies = ::Java::Util::HashMap.new()
        @noiseOctaves = ::Java::Util::HashMap.new()
        @noisePersistence = ::Java::Util::HashMap.new()
        @noiseLacunarity = ::Java::Util::HashMap.new()
        @rayX = 0.0 unless instance_variable_defined?(:@rayX)
        @rayY = 0.0 unless instance_variable_defined?(:@rayY)
        @rayZ = 0.0 unless instance_variable_defined?(:@rayZ)
        @rayDX = 0.0 unless instance_variable_defined?(:@rayDX)
        @rayDY = 0.0 unless instance_variable_defined?(:@rayDY)
        @rayDZ = 0.0 unless instance_variable_defined?(:@rayDZ)
        @intersectionX = 0.0 unless instance_variable_defined?(:@intersectionX)
        @intersectionY = 0.0 unless instance_variable_defined?(:@intersectionY)
        @hasViewRay = false unless instance_variable_defined?(:@hasViewRay)
        @cameraPitch = 0.0 unless instance_variable_defined?(:@cameraPitch)
        @cameraYaw = 0.0 unless instance_variable_defined?(:@cameraYaw)
        @relativePointer = GDRelativePointer.new()
        @timeScale = 1.0
        @dialogueDelta = 0.0 unless instance_variable_defined?(:@dialogueDelta)
        @orientationListening = false unless instance_variable_defined?(:@orientationListening)
        @orientationAvailable = false unless instance_variable_defined?(:@orientationAvailable)
        @orientationFromDevice = false unless instance_variable_defined?(:@orientationFromDevice)
        @alpha = 0.0 unless instance_variable_defined?(:@alpha)
        @beta = 0.0 unless instance_variable_defined?(:@beta)
        @gamma = 0.0 unless instance_variable_defined?(:@gamma)
        @saves = GDSceneSave.new()
        @flock = GDFlock.new()
        @vibration = GDDeviceVibration.new()
        @sceneMillis = 0 unless instance_variable_defined?(:@sceneMillis)
        @objectTimers = ::Java::Util::WeakHashMap.new()
        @tweens = GDPositionTweens.new()
        @cursorSampleFrame = -1
        @lastCursorMotion = 0 unless instance_variable_defined?(:@lastCursorMotion)
        @cursorX = 0 unless instance_variable_defined?(:@cursorX)
        @cursorY = 0 unless instance_variable_defined?(:@cursorY)
        @movedCursor = false unless instance_variable_defined?(:@movedCursor)
        @deferred = ::Java::Util::ArrayList.new()
        @timerStarts = ::Java::Util::HashMap.new()
        @pausedTimers = ::Java::Util::HashMap.new()
        @sceneRemainder = 0.0 unless instance_variable_defined?(:@sceneRemainder)
        @layerRemainders = ::Java::Util::HashMap.new()
        @layerDeltas = ::Java::Util::HashMap.new()
        @frameTimes = ::Java::Util::ArrayDeque.new()
        @framesPerSecond = 0.0 unless instance_variable_defined?(:@framesPerSecond)
        @frameIndex = 0 unless instance_variable_defined?(:@frameIndex)
        @generation = 0 unless instance_variable_defined?(:@generation)
        @lights = ::Org::Allbinary::Game::Layer::GDLightMap.new()
        @topDown = GDTopDownMotion.new()
        @roomCamera = GDRoomCamera.new()
        @unitSelection = GDRtsSelection.new()
        @sliderNumbers = ::Java::Util::HashMap.new()
        @paths = GDPathMotion.new()
        @navigation = GDPathMotion.new()
        @flashes = ::Java::Util::WeakHashMap.new()
        @platforms = GDPlatformMotion.new()
        @hedgehog = GDHedgehogMotion.new()
        @worlds = ::Java::Util::ArrayList.new(1)
        @jointConnectors = ::Java::Util::WeakHashMap.new()
        @externalX = 0 unless instance_variable_defined?(:@externalX)
        @externalY = 0 unless instance_variable_defined?(:@externalY)
        @worldImages = ::Java::Util::HashMap.new()
        @followedViews = ::Java::Util::HashMap.new()
        @followLimits = ::Java::Util::HashMap.new()
        @lastPressedCode = 0 unless instance_variable_defined?(:@lastPressedCode)
        @keySeen = false unless instance_variable_defined?(:@keySeen)
        @polledLetters = 0 unless instance_variable_defined?(:@polledLetters)
        @controllerNames = ::Java::Util::HashMap.new()
        @controllerButtons = ::Java::Util::HashMap.new()
        @lastButtonIds = ::Java::Util::HashMap.new()
        @stickPositions = ::Java::Util::HashMap.new()
        @pollsSpace = false unless instance_variable_defined?(:@pollsSpace)
        @pollsControl = false unless instance_variable_defined?(:@pollsControl)
        @releasedGroups = ::Java::Util::HashMap.new()
        @linkedPresses = ::Java::Util::ArrayDeque.new()
        @nearestByNode = ::Java::Util::HashMap.new()
        @instanceRandom = ::Java::Util::Random.new()
        @instancePicks = ::Java::Util::HashMap.new()
        @oscillations = ::Java::Util::WeakHashMap.new()
        @attachments = ::Java::Util::WeakHashMap.new()
        @depthOffsets = ::Java::Util::HashMap.new()
        @creationDepths = ::Java::Util::HashMap.new()
        @initialDepthPending = false unless instance_variable_defined?(:@initialDepthPending)
        @initialDepthChecked = false unless instance_variable_defined?(:@initialDepthChecked)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDInstructionState
    end
    

    def cameraZoom(layer)
        return @cameraZooms.getOrDefault(layer, 1.0)
    end
    

    def setCameraZoom(layer, zoom)
        zoom = zoom.to_f
        if zoom > 0.0 && Double.isFinite(zoom)
            @cameraZooms.put(layer, zoom)
            if @dungeonLayers.contains(layer)
                self.projectView(layer, self.cameraLeft(layer), self.cameraTop(layer))
            end
        end
    end
    

    def copyCameraAngle(source, destination)
        @cameraAngles.put(destination, @cameraAngles.getOrDefault(source, 0.0))
    end
    

    def cameraLeft(layer)
        return @cameraX.getOrDefault(layer, 0)
    end
    

    def cameraTop(layer)
        return @cameraY.getOrDefault(layer, 0)
    end
    

    def installVoiceRecognition(service)
        @voiceRecognition = service
    end
    

    def firstMatch(event, active)
        if active
            return @heldEvents.add(event)
        end
        @heldEvents.remove(event)
        return false
    end
    

    def booleanArgument(values, numbers, index)
        if !(values).equal?(nil) && index < values.length && values[index] != nil
            value = values[index].to_s
            return (value.to_s.downcase == "true") || ("1" == value) || "yes".casecmp?(value)
        end
        return !(numbers).equal?(nil) && index < numbers.length && numbers[index] != 0
    end
    

    def swipePoint(expression)
        return (@objectSwipe.measure(expression)).java_d2i
    end
    

    def layerVisible(name)
        return @layersVisible.getOrDefault(name, true)
    end
    

    def setLayerVisible(name, visible)
        @layersVisible.put(name, visible)
    end
    

    def initiallyHidden(name)
        @layersVisible.putIfAbsent(name, false)
    end
    

    def inside_j2(layer, point)
        return self.inside(layer, self.groupCoordinate(layer, point.getX(), true), self.groupCoordinate(layer, point.getY(), false))
    end
    java_overload_classes(:inside_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Graphics::GPoint] }
    

    def inside_j3(layer, x, y)
        if !(self.layerVisible(layer.gdObject.gdLayerName))
            return false
        end
        if layer.hasPathOrigin()
            return layer.pathContains(x, y)
        end
        return ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false))
    end
    java_overload_classes(:inside_j3) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil] }

    def inside(*java_overload_args)
        return inside_j2(*java_overload_args) if java_overload_args.length == 2
        return inside_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method inside takes #{java_overload_args.length} arguments"
    end
    

    def enableBehavior(layer, behavior, enabled)
        if enabled
            if @disabledBehaviors.containsKey(layer)
                @disabledBehaviors.get(layer).remove(behavior)
            end
        else
            if !(@disabledBehaviors.containsKey(layer))
                @disabledBehaviors.put(layer, ::Java::Util::HashSet.new())
            end
            @disabledBehaviors.get(layer).add(behavior)
        end
    end
    

    # throws Exception
    def initializeBombPlayer(layer, behavior, id, capacity, range, bombKey)
        id = id.to_f
        capacity = capacity.to_f
        range = range.to_f
        prefix = "__behavior." + (behavior).java_text + "."
        @variables.set(layer.gdObject, (prefix).java_text + "Id", id)
        @variables.set(layer.gdObject, (prefix).java_text + "InitialBombCapacity", capacity)
        @variables.set(layer.gdObject, (prefix).java_text + "InitialBombRange", range)
        @variables.set(layer.gdObject, (prefix).java_text + "BombCapacity", capacity)
        @variables.set(layer.gdObject, (prefix).java_text + "BombRange", range)
        @variables.set(layer.gdObject, (prefix).java_text + "IsDead", false)
        if !(bombKey.empty?)
            @variables.set(layer.gdObject, "Keys.Bomb", bombKey)
        end
    end
    

    def enabled(layer, behavior)
        return !(@disabledBehaviors.containsKey(layer)) || !(@disabledBehaviors.get(layer).contains(behavior))
    end
    

    # throws Exception
    def stack(owner)
        if !(@stacks.containsKey(owner))
            @stacks.put(owner, ::Java::Util::ArrayList.new())
        end
        stack = @stacks.get(owner)
        i = ((((stack.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            if stack.get(i).isDestroyed()
                stack.remove(i)
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return stack
    end
    

    def configureFlip(layer, front, back)
        if !(@flipNames.containsKey(layer))
            @flipNames.put(layer, [front, back])
        end
    end
    

    def flipped(layer)
        return @flipNames.containsKey(layer) && @flipNames.get(layer)[1].equals(layer.gdObject.getAnimationFromIndex(layer.gdObject.animation))
    end
    

    # throws Exception
    def flip(layer, back)
        if @flipNames.containsKey(layer)
            name = @flipNames.get(layer)[(back ? 1 : 0)]
            if layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))
                layer.resetAnimation()
            end
        end
    end
    

    def needsSpritePoints()
        return @spritePoints.isEmpty()
    end
    

    def registerPoint_j5(name, animation, point, x, y)
        self.registerPoint(name, animation, point, x, y, 0, 0)
    end
    

    def registerPoint_j7(name, animation, point, x, y, originX, originY)
        @spritePoints.put((name).java_text + "/" + (animation).to_s + "/" + (point).java_text, [x, y, originX, originY])
    end

    def registerPoint(*java_overload_args)
        return registerPoint_j5(*java_overload_args) if java_overload_args.length == 5
        return registerPoint_j7(*java_overload_args) if java_overload_args.length == 7
        raise ArgumentError, "No method registerPoint takes #{java_overload_args.length} arguments"
    end
    

    def hasOffsetOrigin(anyType, point)
        xy = @spritePoints.get((anyType.name).java_text + "/" + (anyType.animation).java_text + "/" + (point).java_text)
        return !(xy).equal?(nil) && (xy[2] != 0 || xy[3] != 0)
    end
    

    def spriteWorldPoint(anyType, point, horizontal)
        xy = @spritePoints.get((anyType.name).java_text + "/" + (anyType.animation).java_text + "/" + (point).java_text)
        base = (horizontal ? anyType.X() : anyType.Y())
        if (xy).equal?(nil)
            return base
        end
        x = (((((xy[0] - xy[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * anyType.scaleX
        y = (((((xy[1] - xy[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * anyType.scaleY
        angle = ((anyType.Angle()) * Math::PI / 180)
        offset = (horizontal ? x * Math.cos(angle) - y * Math.sin(angle) : x * Math.sin(angle) + y * Math.cos(angle))
        return ((((base + (((((offset).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def pointOffset(layer, point, axis, fallback)
        if @spritePoints.isEmpty()
            return fallback
        end
        key = (layer.gdObject.name).java_text + "/" + (layer.gdObject.animation).java_text + "/" + (point).java_text
        return (@spritePoints.containsKey(key) ? @spritePoints.get(key)[axis] : fallback)
    end
    

    def pointerDown_j1(name)
        code = ("Right".casecmp?(name) ? 3 : ("Middle".casecmp?(name) ? 2 : 1))
        return self.pointerDown() && @pressedButton == code
    end
    

    def pressNumber()
        return @pressNumber
    end
    

    def touchBeganOnSide(left, width)
        (@touchStarts).java_for_each do |id|
            if @pressedPoints.containsKey(id) && (@pressedPoints.get(id).getX() < (width).java_div(2)) == left
                return true
            end
        end
        return false
    end
    

    def pointerDown_j0()
        return !(@pressedPoints.isEmpty())
    end

    def pointerDown(*java_overload_args)
        return pointerDown_j1(*java_overload_args) if java_overload_args.length == 1
        return pointerDown_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method pointerDown takes #{java_overload_args.length} arguments"
    end
    

    def randomIndex()
        return @randomIndex
    end
    

    # throws Exception
    def chooseRandom(layers, visibility)
        count = 0
        @randomIndex = 0
        index = 0
        while index < layers.size()
            layer = layers.get(index)
            if layer.isDestroyed() || (visibility != 0 && (visibility > 0) != layer.isVisible())
                index += 1; next
            end
            count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if rand * (count).to_f < 1.0
                @randomIndex = index
            end
            index += 1
        end
        return count > 0
    end
    

    def pressedCenter(objects, horizontal, fallback)
        index = 0
        while index < objects.size()
            layer = objects.get(index)
            if self.pressing(layer)
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY())
            end
            index += 1
        end
        return fallback
    end
    

    def startingSelectors()
        return @selectorStart >= 0 && @selectorStart == @frameIndex
    end
    

    def updateSelector(layer)
        if @selectorStart < 0
            @selectorStart = @frameIndex
        end
        layer.selector.chosen = 0
        index = 0
        while index < @clickEnds.size()
            point = @clickEnds.get(index)
            if self.inside(layer, @clickStarts.get(index)) && self.inside(layer, point)
                layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP())
            end
            index += 1
        end
    end
    

    def pressingAny(objects)
        i = 0
        while i < objects.size()
            if self.pressing(objects.get(i))
                return true
            end
            i += 1
        end
        return false
    end
    

    def hasPointerInput()
        return !(@pressedPoints.isEmpty()) || !(@clickEnds.isEmpty())
    end
    

    # throws Exception
    def updateSwitch(layer, initial)
        value = @switches.getOrDefault(layer, initial)
        @previousSwitches.put(layer, value)
        if !(@switches.containsKey(layer))
            self.setSwitch(layer, value)
        end
        if self.clicked(layer)
            self.setSwitch(layer, !(value))
        end
    end
    

    # throws Exception
    def setSwitch(layer, checked)
        @switches.put(layer, checked)
        if layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))
            layer.resetAnimation()
        end
    end
    

    def checked(layer)
        return @switches.getOrDefault(layer, false)
    end
    

    def justSwitched(layer, value)
        return self.checked(layer) == value && @previousSwitches.getOrDefault(layer, false) != value
    end
    

    def registerTouchStick(player, identifier, layers)
        @touchSticks.put((player).to_s + ":" + (identifier).java_text, layers)
    end
    

    def touchStick(player, identifier, angle)
        layers = @touchSticks.get((player).to_s + ":" + (identifier).java_text)
        if layers == nil || layers.size() == 0
            return 0.0
        end
        index = 0
        while index < layers.size()
            layer = layers.get(index)
            if self.stickPosition(layer) != @idlePoint
                return self.joystick(layer, angle)
            end
            index += 1
        end
        return (angle ? self.joystick(layers.get(0), true) : 0)
    end
    

    def stickPosition(layer)
        (@pressedPoints.keySet()).java_for_each do |id|
            if self.inside(layer, @pressedPoints.get(id)) && @touchPoints.containsKey(id)
                return @touchPoints.get(id)
            end
        end
        return @idlePoint
    end
    

    def joystick(layer, angle)
        point = self.stickPosition(layer)
        if point == @idlePoint
            return (angle ? @stickAngles.getOrDefault(layer, 0.0) : 0)
        end
        x = point.getX() - layer.gdObject.CenterX()
        y = point.getY() - layer.gdObject.CenterY()
        radius = (1).java_max((layer.gdObject.width).java_min(layer.gdObject.height) * 0.5)
        if x != 0.0 || y != 0.0
            @stickAngles.put(layer, ((Math.atan2(y, x)) * 180 / Math::PI))
        end
        return (angle ? @stickAngles.getOrDefault(layer, 0.0) : (1).java_min(Math.hypot(x, y) / radius))
    end
    

    # throws Exception
    def activateJoystick(layer, pad)
        if !(@joystickPads.containsKey(layer))
            @joystickPads.put(layer, pad.create(self, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName))
        end
        handle = @joystickPads.get(layer)
        radians = ((self.joystick(layer, true)) * Math::PI / 180)
        distance = self.joystick(layer, false) * (layer.gdObject.width).java_min(layer.gdObject.height) * 0.5
        x = layer.gdObject.CenterX() - (handle.gdObject.width).java_div(2) + (((((distance * Math.cos(radians)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = layer.gdObject.CenterY() - (handle.gdObject.height).java_div(2) + (((((distance * Math.sin(radians)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        handle.setPosition(x, y, layer.getZP() + 1)
        handle.updateGDObject(0)
    end
    

    def pressingX(layer)
        (@pressedPoints.keySet()).java_for_each do |id|
            if self.inside(layer, @pressedPoints.get(id)) && @touchPoints.containsKey(id)
                point = @touchPoints.get(id)
                return layer.sliderCoordinate(point.getX(), point.getY(), true)
            end
        end
        return layer.getXP()
    end
    

    def pressedOutside(layer)
        (@pressedPoints.keySet()).java_for_each do |id|
            if self.inside(layer, @pressedPoints.get(id)) && @touchPoints.containsKey(id) && !(self.inside(layer, @touchPoints.get(id)))
                return true
            end
        end
        return false
    end
    

    def pressing(layer)
        (@pressedPoints.keySet()).java_for_each do |id|
            if self.inside(layer, @pressedPoints.get(id)) && self.inside(layer, @touchPoints.get(id))
                return true
            end
        end
        return false
    end
    

    def overPointer(layer, x, y)
        (@clickEnds).java_for_each do |point|
            if self.inside(layer, point)
                return true
            end
        end
        if !(@clickEnds.isEmpty())
            return false
        end
        return self.hovered(layer, x, y)
    end
    

    def hovered(layer, x, y)
        if !(self.layerVisible(layer.gdObject.gdLayerName))
            return false
        end
        (@touchPoints.values()).java_for_each do |point|
            if self.inside(layer, point)
                return true
            end
        end
        if layer.hasPathOrigin()
            return layer.pathContains(x, y)
        end
        return ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y)
    end
    

    # throws Exception
    def clickedIndex(layers)
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if !(layer.isDestroyed()) && self.clicked(layer)
                return i
            end
            i += 1
        end
        return -1
    end
    

    def updateInputFocus(layer)
        if !(@clickEnds.isEmpty())
            last = ((((@clickEnds.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            focused = layer.isVisible() && layer.sceneLayerVisible && self.inside(layer, @clickStarts.get(last)) && self.inside(layer, @clickEnds.get(last))
            layer.getDimensionalBehavior().getAnimationBehavior().setFocus(focused)
        end
    end
    

    def self.insideChoice(layer, point, bounds, start)
        x = (point.getX() - layer.getXP()) * bounds[0]
        y = (point.getY() - layer.getYP()) * bounds[1]
        width = layer.gdObject.width
        height = layer.gdObject.height
        return x >= ((((bounds[start] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && x < (((((bounds[start] + bounds[start + 2]) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y >= ((((bounds[start + 1] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && y < (((((bounds[start + 1] + bounds[start + 3]) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def dialogCoordinate(layer, horizontal)
        if @clickEnds.isEmpty()
            return -1
        end
        index = ((((@clickEnds.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        start = @clickStarts.get(index)
        if start.getX() < layer.getXP() || start.getX() >= layer.getX2() || start.getY() < layer.getYP() || start.getY() >= layer.getY2()
            return -1
        end
        end_ = @clickEnds.get(index)
        return (horizontal ? end_.getX() - layer.getXP() : end_.getY() - layer.getYP())
    end
    

    def titleHit(layer, bounds)
        if !(self.layerVisible(layer.gdObject.gdLayerName))
            return -1
        end
        i = 0
        while i < @clickEnds.size()
            start = 2
            while ((((start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < bounds.length
                if GDInstructionState.insideChoice(layer, @clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, @clickEnds.get(i), bounds, start)
                    return ((((((start - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(4)
                end
                start = ((((start + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            i += 1
        end
        return -1
    end
    

    def choiceClicked(layer, bounds)
        if !(self.layerVisible(layer.gdObject.gdLayerName))
            return false
        end
        i = 0
        while i < @clickEnds.size()
            start = 2
            while ((((start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < bounds.length
                if GDInstructionState.insideChoice(layer, @clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, @clickEnds.get(i), bounds, start)
                    return true
                end
                start = ((((start + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            i += 1
        end
        return false
    end
    

    def hasDialogueClick()
        return !(@clickEnds.isEmpty())
    end
    

    def clicked(layer)
        i = 0
        while i < @clickEnds.size()
            if self.inside(layer, @clickStarts.get(i)) && self.inside(layer, @clickEnds.get(i))
                @clickedObject = layer.gdObject.name
                return true
            end
            i += 1
        end
        return false
    end
    

    def groupCoordinate(layer, pixel, horizontal)
        name = layer.gdObject.gdLayerName
        if !(@groupCamera) || !(@followedViews.containsKey(name))
            return pixel
        end
        util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        center = (((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight()))).java_div(2)
        return ((((self.projectedOrigin(name, horizontal) + center + (((((((((((pixel - center) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / self.cameraZoom(name)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    # throws Exception
    def overNamedObjects(scene, game, name, point)
        members = ::Java::Util::ArrayList.new()
        @variables.collect(scene, name, members)
        if members.isEmpty()
            @variables.collect(game, name, members)
        end
        (members).java_for_each do |item|
            if item.isDestroyed() || !(item.isVisible()) || !(self.layerVisible(item.gdObject.gdLayerName))
                next
            end
            x = self.groupCoordinate(item, point.getX(), true)
            y = self.groupCoordinate(item, point.getY(), false)
            if item.viewControl != ::Org::Allbinary::Game::Layer::GDViewControl::EMPTY
                if item.viewControl.contains(x - item.getXP(), y - item.getYP())
                    return true
                end
            elsif x >= item.getXP() && x < item.getX2() && y >= item.getYP() && y < item.getY2()
                return true
            end
        end
        return false
    end
    

    def usesGroupCamera(layer)
        return @groupCamera && @followedViews.containsKey(layer)
    end
    

    def dragCancelled(layer)
        return @cancelledDrags.contains(layer)
    end
    

    # throws Exception
    def cancelDrag(layer, duration, easing)
        origin = @dragOrigins.get(layer)
        if origin == nil || origin.anyType != layer.gdObject || layer.isDestroyed() || self.dragging(layer, origin.behavior) || @dragReturns.containsKey(layer)
            return
        end
        @tweens.startPosition(layer, RETURN_TWEEN, origin.x, origin.y, easing, self.sceneTime(), [0, duration].max, false)
        self.enableBehavior(layer, origin.behavior, false)
        @dragReturns.put(layer, origin)
        @dragOrigins.remove(layer)
    end
    

    # throws Exception
    def finishDragReturns()
        if @dragReturns.isEmpty()
            return
        end
        layers = @dragReturns.keySet().iterator()
        while layers.hasNext()
            layer = layers.next_()
            origin = @dragReturns.get(layer)
            if layer.isDestroyed() || layer.gdObject != origin.anyType
                layers.remove()
            elsif @tweens.finished(layer, RETURN_TWEEN)
                self.enableBehavior(layer, origin.behavior, true)
                @cancelledDrags.add(layer)
                layers.remove()
            end
        end
    end
    

    def dragging(layer, behavior)
        (@drags.values()).java_for_each do |drag|
            if drag.layer == layer && (behavior == drag.behavior)
                return true
            end
        end
        return false
    end
    

    def dropped_j1(layer)
        return @dropped.contains(layer)
    end
    java_overload_classes(:dropped_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }

    def dropped(*java_overload_args)
        return dropped_j1(*java_overload_args) if java_overload_args.length == 1
        return @dropped if java_overload_args.empty?
        raise ArgumentError, "No method dropped takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def beginDrag(id, candidates, behavior, originX, originY)
        originX = originX.to_f
        originY = originY.to_f
        if !(@pressedPoints.containsKey(id))
            return
        end
        point = @pressedPoints.get(id)
        selected = self.pickAt(candidates, point.getX() + (((((originX).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), point.getY() + (((((originY).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if selected < 0
            return
        end
        layer = candidates.get(selected)
        if !(self.enabled(layer, behavior)) || !(layer.isVisible())
            return
        end
        if @drags.containsKey(id) && @drags.get(id).layer.getZP() > layer.getZP()
            return
        end
        (@drags.values()).java_for_each do |active|
            if active.layer == layer
                return
            end
        end
        @dragOrigins.put(layer, DragOrigin.new(layer, behavior))
        @drags.put(id, Drag.new(layer, behavior, self.groupCoordinate(layer, point.getX(), true), self.groupCoordinate(layer, point.getY(), false)))
    end
    

    # throws Exception
    def startTouch(id, point)
        @relativePointer.pressed(id, point)
        @drags.remove(id)
        @pressedButton = ::Org::Allbinary::Game::Layout::GDPointer.getInstance().latestButton()
        if @pressedButton == 1
            self.controlInput(id, point, true, false)
        end
        @pressNumber = ((jw = (@pressNumber + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @touchStarted = true
        if @pressedButton == 1
            @swipe.begin_(id, point, @sceneMillis)
            @objectSwipe.begin_(id, point, @sceneMillis)
        end
        @touchStarts.add(id)
        @pressedPoints.put(id, point)
        @touchPoints.put(id, point)
    end
    

    # throws Exception
    def moveTouch(id, point, ended)
        self.controlInput(id, point, false, ended)
        @swipe.move(id, point, ended, @sceneMillis, @frameIndex)
        @objectSwipe.move(id, point, ended, @sceneMillis, @frameIndex)
        if @drags.containsKey(id)
            drag = @drags.get(id)
            if !(drag.layer.isDestroyed()) && self.enabled(drag.layer, drag.behavior)
                previous = @touchPoints.getOrDefault(id, point)
                if !(ended) || previous.getX() != point.getX() || previous.getY() != point.getY()
                    drag.layer.setPosition(((((self.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((self.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), drag.layer.getZP())
                    drag.layer.updateGDObject(0)
                end
                if ended
                    @dropped.add(drag.layer)
                end
            else
                @drags.remove(id)
            end
            if ended
                @drags.remove(id)
            end
        end
        @relativePointer.moved(id, point, ended)
        if ended
            @touchEnds.add(id)
            if @pressedPoints.containsKey(id)
                @clickStarts.add(@pressedPoints.remove(id))
                @clickEnds.add(point)
            end
            @touchPoints.remove(id)
        elsif @touchPoints.containsKey(id)
            @touchPoints.put(id, point)
        end
    end
    

    # throws Exception
    def updateButton(layer, type, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y)
        if !(layer.sceneLayerVisible) || layer.isDestroyed()
            return
        end
        if layer.bitmapText != ::Org::Allbinary::Game::Layer::GDBitmapText::EMPTY && layer.bitmapText.width() > 0 && layer.bitmapText.height() > 0 && (layer.gdObject.width != layer.bitmapText.width() || layer.gdObject.height != layer.bitmapText.height() || layer.getWidth() != layer.bitmapText.width() || layer.getHeight() != layer.bitmapText.height())
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height())
        end
        down = self.pressing(layer)
        over = !(self.pressedOutside(layer)) && self.hovered(layer, x, y)
        active = down || over
        if layer.bitmapText != ::Org::Allbinary::Game::Layer::GDBitmapText::EMPTY
            effect = (down ? pressed : (over ? focused : idle))
            if type.end_with?("ButtonObjectEffects")
                layer.bitmapText.buttonOutline((effect.empty? ? 0 : thickness), outline)
            elsif type.end_with?("ButtonColorTintTween") && !(effect.empty?)
                layer.bitmapText.setTint(::Org::Allbinary::Game::Layer::GDRichText.rgb(effect))
            end
            return
        end
        if layer.buttonEffect == ::Org::Allbinary::Game::Layer::GDButtonEffect::EMPTY
            layer.buttonEffect = ::Org::Allbinary::Game::Layer::GDButtonEffect.new(type, asset, thickness, outline)
        end
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), self.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut))
    end
    

    def spawner(layer)
        if !(@spawners.containsKey(layer))
            @spawners.put(layer, GDObjectSpawner.new())
        end
        return @spawners.get(layer)
    end
    

    # throws Exception
    def stepLinkedPaths(layers, behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset)
        acceleration = acceleration.to_f
        maximum = maximum.to_f
        rotationSpeed = rotationSpeed.to_f
        offset = offset.to_f
        i = 0
        while i < layers.size()
            actor = layers.get(i)
            if actor.isDestroyed()
                @linkMotion.remove(actor)
            elsif @linkMotion.containsKey(actor) && self.enabled(actor, behavior)
                @linkMotion.get(actor).step(actor, self.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            end
            i += 1
        end
    end
    

    # throws Exception
    def stepTurrets(layers, name, elapsed)
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if !(layer.isDestroyed()) && self.enabled(layer, name)
                layer.gdObject.turret(name).step(layer, self.layerDelta(layer.gdObject.gdLayerName, elapsed))
            end
            i += 1
        end
    end
    

    # throws Exception
    def updateAbilities(layer)
        layer.abilities.begin_(self.sceneTime())
        if layer.isDestroyed() || !(layer.sceneLayerVisible) || !(layer.isVisible())
            return
        end
        if layer.abilities.keys()
            index = 0
            while index < layer.abilities.count()
                key = layer.abilities.key(index)
                if !(key.empty?)
                    layer.abilities.input(index, self.held(key), self.justPressed(key))
                end
                index += 1
            end
        end
        index = 0
        while index < @clickStarts.size()
            down = @clickStarts.get(index)
            up = @clickEnds.get(index)
            layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP())
            index += 1
        end
    end
    

    # throws Exception
    def updateScroll(layer)
        if !(layer.sceneLayerVisible) || layer.isDestroyed()
            layer.scrollView.end_()
            return
        end
        x = layer.getXP()
        y = layer.getYP()
        (@pressedPoints.keySet()).java_for_each do |id|
            start = @pressedPoints.get(id)
            if @touchPoints.containsKey(id)
                layer.scrollView.drag(id, start.getX() - x, start.getY() - y, @touchPoints.get(id).getY() - y, false)
            end
        end
        i = 0
        while i < @clickStarts.size()
            start = @clickStarts.get(i)
            layer.scrollView.drag(0, start.getX() - x, start.getY() - y, @clickEnds.get(i).getY() - y, true)
            i += 1
        end
        if @pressedPoints.isEmpty()
            layer.scrollView.end_()
        end
    end
    

    def pinching()
        return @touchPoints.size() == 2
    end
    

    def pinchCenter(horizontal, layer)
        if !(self.pinching())
            return 0.0
        end
        sum = 0.0
        (@touchPoints.values()).java_for_each do |point|
            sum += (horizontal ? point.getX() : point.getY())
        end
        return sum / 2.0 + (((horizontal ? self.cameraLeft(layer) : self.cameraTop(layer)))).to_f
    end
    

    def startedTouches()
        return @touchStarts.size()
    end
    

    def hasPointer(id)
        return @touchPoints.containsKey(id)
    end
    

    def startedId(index)
        if index < 0 || index >= @touchStarts.size()
            return -1
        end
        return @touchStarts.get(index)
    end
    

    def hasTouchEnded()
        return !(@touchEnds.isEmpty())
    end
    

    def ended(id)
        return @touchEnds.contains(id)
    end
    

    def touchCoordinate(id, horizontal)
        if !(@touchPoints.containsKey(id))
            return 0
        end
        point = @touchPoints.get(id)
        return (horizontal ? point.getX() : point.getY())
    end
    

    def draggingControl(layer)
        return @controlPointers.containsValue(layer)
    end
    

    def hasViewControl(layer)
        return @viewControls.contains(layer)
    end
    

    def addViewControl(layer)
        if !(@viewControls.contains(layer))
            @viewControls.add(layer)
        end
    end
    

    # throws Exception
    def controlInput(id, point, press, ended)
        if press
            @controlPointers.remove(id)
            (@viewControls).java_for_each do |control|
                if control.isVisible() && !(control.isDestroyed()) && self.layerVisible(control.gdObject.gdLayerName) && control.viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP())
                    @controlPointers.put(id, control)
                    break
                end
            end
        end
        if @controlPointers.containsKey(id)
            control = @controlPointers.get(id)
            control.viewControl.input(point.getX() - control.getXP(), press)
            @sliderValues.put(control, control.viewControl.value())
            if ended
                @controlPointers.remove(id)
            end
        end
    end
    

    def addStrokeSurface(layer, width, height, background, color)
        if width <= 0 || height <= 0
            return
        end
        layer.strokeSurface = ::Org::Allbinary::Game::Layer::GDStrokeSurface.new(width, height)
        layer.strokeSurface.setColor(color)
        @strokeBackground = (0xff000000 - 0x100000000) | background
        if !(@strokeLayers.contains(layer))
            @strokeLayers.add(layer)
        end
    end
    

    # throws Exception
    def renderStroke(source, target)
        if source.strokeSurface.width() == 0 || source == target
            return false
        end
        copy = source.strokeSurface.snapshot()
        target.strokeSurface = copy
        target.gdObject.setX(source.getXP() + source.strokeSurface.left())
        target.gdObject.setY(source.getYP() + source.strokeSurface.top())
        target.gdObject.updateSize(copy.width(), copy.height())
        target.updateSize()
        target.updatePosition()
        @strokeLayers.remove(target)
        @strokeLayers.add(target)
        return true
    end
    

    def forgetStroke(layer)
        if layer.strokeSurface != ::Org::Allbinary::Game::Layer::GDStrokeSurface::EMPTY
            @strokeLayers.remove(layer)
        end
    end
    

    # throws Exception
    def strokePixel(x, y)
        color = @strokeBackground
        depth = (-2147483648)
        i = ((((@strokeLayers.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            layer = @strokeLayers.get(i)
            if layer.isDestroyed() || layer.strokeSurface == ::Org::Allbinary::Game::Layer::GDStrokeSurface::EMPTY
                @strokeLayers.remove(i)
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            if !(layer.isVisible()) || !(self.layerVisible(layer.gdObject.gdLayerName)) || layer.getZP() <= depth
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            sample = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP())
            if (((sample) & 0xFFFFFFFF) >> ((24) & 31)) != 0
                color = sample
                depth = layer.getZP()
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return color
    end
    

    # throws Exception
    def channel_j3(function, x, y)
        if !(@strokeLayers.isEmpty())
            component = (function.end_with?("Alpha") ? 24 : (function.end_with?("Red") ? 16 : (function.end_with?("Green") ? 8 : 0)))
            return (((((self.strokePixel(x, y)) & 0xFFFFFFFF) >> ((component) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
        end
        if @displayImageUnavailable
            return 0
        end
        if !(@sampled) || @sampledX != x || @sampledY != y
            frame = nil
            begin
                device = Class.forName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(nil)
                display = device.class.getMethod("getDeviceDisplay").invoke(device)
                frame = display.class.getMethod("getDisplayImage").invoke(display)
            rescue ::Java::Lang::ClassNotFoundException => unavailable
                @displayImageUnavailable = true
                return 0
            rescue NoSuchMethodException => unavailable
                @displayImageUnavailable = true
                return 0
            end
            image = frame.class.getField("image").get(frame)
            data = image.class.getMethod("getImageData").invoke(image)
            type = data.class
            if x < 0 || y < 0 || x >= type.getField("width").getInt(data) || y >= type.getField("height").getInt(data)
                return 0
            end
            pixel = type.getMethod("getPixel", Integer::TYPE, Integer::TYPE).invoke(data, x, y)
            palette = type.getField("palette").get(data)
            rgb = palette.class.getMethod("getRGB", Integer::TYPE).invoke(palette, pixel)
            alpha = type.getMethod("getAlpha", Integer::TYPE, Integer::TYPE).invoke(data, x, y)
            @sampledColor = (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (rgb.class.getField("red").getInt(rgb) << 16) | (rgb.class.getField("green").getInt(rgb) << 8) | rgb.class.getField("blue").getInt(rgb)
            @sampledX = x
            @sampledY = y
            @sampled = true
        end
        shift = (function.end_with?("Alpha") ? 24 : (function.end_with?("Red") ? 16 : (function.end_with?("Green") ? 8 : 0)))
        return (((((@sampledColor) & 0xFFFFFFFF) >> ((shift) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
    end
    

    def addFieldPath(layer, width, height, minimumLength)
        width = width.to_f
        height = height.to_f
        minimumLength = minimumLength.to_f
        @fieldPaths.put(layer, GDFieldPath.new(width, height, minimumLength))
    end
    

    def noise2d(generator, x, y)
        x = x.to_f
        y = y.to_f
        frequency = @noiseFrequencies.getOrDefault(generator, 1.0)
        persistence = @noisePersistence.getOrDefault(generator, 0.5)
        lacunarity = @noiseLacunarity.getOrDefault(generator, 2.0)
        octaves = @noiseOctaves.getOrDefault(generator, 1)
        amplitude = 1.0
        weights = 0.0
        total = 0.0
        i = 0
        while i < octaves
            total += amplitude * @noise.value(x * frequency, y * frequency)
            weights += (amplitude).abs
            amplitude *= persistence
            frequency *= lacunarity
            i += 1
        end
        return (weights == 0.0 ? 0 : total / weights)
    end
    

    def setViewRay(x, y, z, dx, dy, dz)
        x = x.to_f
        y = y.to_f
        z = z.to_f
        dx = dx.to_f
        dy = dy.to_f
        dz = dz.to_f
        length = Math.sqrt(dx * dx + dy * dy + dz * dz)
        if !(length > 0.0) || !(Double.isFinite(length))
            raise ::Java::Lang::IllegalArgumentException.new("Invalid view direction")
        end
        @rayX = x
        @rayY = y
        @rayZ = z
        @rayDX = dx / length
        @rayDY = dy / length
        @rayDZ = dz / length
        @hasViewRay = true
    end
    

    def listenForOrientation(enabled)
        @orientationListening = enabled
        if !(enabled)
            @orientationAvailable = false
            @orientationFromDevice = false
            @alpha = 0.0
            @beta = 0.0
            @gamma = 0.0
        end
    end
    

    def orientationActive()
        return @orientationListening && @orientationAvailable
    end
    

    def orientationSample(heading, pitch, roll)
        heading = heading.to_f
        pitch = pitch.to_f
        roll = roll.to_f
        if !(@orientationListening) || !(Double.isFinite(heading)) || !(Double.isFinite(pitch)) || !(Double.isFinite(roll))
            return
        end
        @orientationFromDevice = true
        @alpha = ((((heading).java_rem(360.0)) + 360.0)).java_rem(360.0)
        @beta = pitch
        @gamma = roll
        @orientationAvailable = true
    end
    

    def keyboardOrientation(elapsed)
        if !(@orientationListening) || @orientationFromDevice
            return
        end
        spin = ((((((self.held("E") ? 1 : 0)) - ((self.held("Q") ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        roll = ((((((self.held("Right") ? 1 : 0)) - ((self.held("Left") ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        pitch = ((((((self.held("Down") ? 1 : 0)) - ((self.held("Up") ? 1 : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if spin != 0 || roll != 0 || pitch != 0
            @orientationAvailable = true
        end
        @alpha = ((@alpha + 360.0 + (((jw = (spin * [100, elapsed].min)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).to_f * 0.12)).java_rem(360.0)
        @beta = (((((20 * pitch) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
        @gamma = (((((20 * roll) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
    end
    

    def orientationAlpha()
        return @alpha
    end
    

    def orientationBeta()
        return @beta
    end
    

    def orientationGamma()
        return @gamma
    end
    

    def objectTimer(layer, name)
        if !(@objectTimers.containsKey(layer.gdObject))
            @objectTimers.put(layer.gdObject, ::Java::Util::HashMap.new())
        end
        clocks = @objectTimers.get(layer.gdObject)
        if !(clocks.containsKey(name))
            clocks.put(name, ObjectTimer.new(@sceneMillis))
        end
        return clocks.get(name)
    end
    

    def resetObjectTimer(layer, name)
        clock = self.objectTimer(layer, name)
        clock.start = @sceneMillis
        if clock.pausedAt >= 0
            clock.pausedAt = clock.start
        end
    end
    

    def pauseObjectTimer(layer, name, paused)
        clock = self.objectTimer(layer, name)
        if paused && clock.pausedAt < 0
            clock.pausedAt = @sceneMillis
        elsif !(paused) && clock.pausedAt >= 0
            clock.start = ((jw = (clock.start + @sceneMillis - clock.pausedAt)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            clock.pausedAt = -1
        end
    end
    

    def hasObjectTimer(layer, name)
        return @objectTimers.containsKey(layer.gdObject) && @objectTimers.get(layer.gdObject).containsKey(name)
    end
    

    def objectTimerPaused(layer, name)
        return self.hasObjectTimer(layer, name) && @objectTimers.get(layer.gdObject).get(name).pausedAt >= 0
    end
    

    def objectTimerReached(layer, name, seconds)
        seconds = seconds.to_f
        if !(self.hasObjectTimer(layer, name))
            self.resetObjectTimer(layer, name)
            return false
        end
        return self.objectSeconds(layer, name) >= seconds
    end
    

    def readObjectTimer(layer, name)
        return (self.hasObjectTimer(layer, name) ? self.objectSeconds(layer, name) : 0)
    end
    

    def removeObjectTimer(layer, name)
        if @objectTimers.containsKey(layer.gdObject)
            @objectTimers.get(layer.gdObject).remove(name)
        end
    end
    

    def objectSeconds(layer, name)
        return (self.objectTimer(layer, name).elapsed(@sceneMillis)).to_f * 0.001
    end
    

    def sceneTime()
        return @sceneMillis
    end
    

    def cursorMoving(x, y)
        if @cursorSampleFrame != @frameIndex
            @cursorSampleFrame = @frameIndex
            @movedCursor = @cursorX != x || @cursorY != y
            @cursorX = x
            @cursorY = y
            if @movedCursor
                @lastCursorMotion = @sceneMillis
            end
        end
        return @movedCursor
    end
    

    def cursorStill(x, y, seconds)
        seconds = seconds.to_f
        return !(self.cursorMoving(x, y)) && (((jw = (@sceneMillis - @lastCursorMotion)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).to_f >= seconds * 1000.0
    end
    

    def afterSeconds_j2_1(seconds, action)
        seconds = seconds.to_f
        java_monitor.synchronize do
        @deferred.add(DeferredCall.new(((jw = (@sceneMillis + [0, (seconds * 1000.0).java_round].max)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808), action))
        end
    end
    java_overload_classes(:afterSeconds_j2_1) { [nil, ::Java::Lang::Runnable] }
    

    def afterSeconds_j2_2(seconds, action)
        seconds = seconds.to_f
        self.afterSeconds(seconds, Class.new(::Java::Lang::Runnable.is_a?(Class) ? ::Java::Lang::Runnable : Object) do
            include(::Java::Lang::Runnable) unless ::Java::Lang::Runnable.is_a?(Class)
            

            define_method(:run) do ||
                begin
                    action.process()
                rescue StandardError => failure
                    raise ::Java::Lang::IllegalStateException.new(failure)
                end
            end
            java_overload :run, 0
        end.new())
    end
    java_overload_classes(:afterSeconds_j2_2) { [nil, ::Org::Allbinary::Game::Layout::GDNode] }

    def afterSeconds(*java_overload_args)
        return afterSeconds_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method afterSeconds takes #{java_overload_args.length} arguments"
    end

    def afterSeconds_j2(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && java_overload_args[0].is_a?(::Numeric) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Java::Lang::Runnable))
        (java_n += 1; java_m = 2) if true && java_overload_args[0].is_a?(::Numeric) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDNode))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :afterSeconds_j2, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [nil, ::Java::Lang::Runnable]) if true && java_overload_args[0].is_a?(::Numeric) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Java::Lang::Runnable))
                java_p = JavaOverloadPick.better(java_p, 2, [nil, ::Org::Allbinary::Game::Layout::GDNode]) if true && java_overload_args[0].is_a?(::Numeric) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDNode))
                java_p[0]
            end
        end
        return afterSeconds_j2_1(*java_overload_args) if java_m == 1
        return afterSeconds_j2_2(*java_overload_args) if java_m == 2
        return afterSeconds_j2_2(*java_overload_args)
    end
    

    def resumeDueCalls()
        ready = nil
        (self).java_monitor.synchronize do
            if @deferred.isEmpty()
                return
            end
            ready = ::Java::Util::ArrayList.new()
            i = 0
            while i < @deferred.size()
                if @deferred.get(i).due <= @sceneMillis
                    ready.add(@deferred.remove(i))
                else
                    i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        (ready).java_for_each do |call|
            call.action.run()
        end
    end
    

    def removeTimer(timer)
        @timerStarts.remove(timer)
        @pausedTimers.remove(timer)
    end
    

    def timerPaused(timer)
        return @pausedTimers.containsKey(timer)
    end
    

    def pauseTimer(timer, paused)
        if paused
            @pausedTimers.putIfAbsent(timer, @sceneMillis)
        elsif @pausedTimers.containsKey(timer)
            duration = @sceneMillis - @pausedTimers.remove(timer)
            @timerStarts.put(timer, @timerStarts.getOrDefault(timer, 0) + duration)
        end
    end
    

    def resetTimer(timer)
        @pausedTimers.remove(timer)
        @timerStarts.put(timer, @sceneMillis)
    end
    

    def repeatEvery(timer, interval)
        interval = interval.to_f
        @timerStarts.putIfAbsent(timer, @sceneMillis)
        if self.timerSeconds(timer) < interval
            return false
        end
        self.resetTimer(timer)
        return true
    end
    

    def timerSeconds(timer)
        return (@pausedTimers.getOrDefault(timer, @sceneMillis) - @timerStarts.getOrDefault(timer, 0)) * 0.001
    end
    

    def recordFrame(now)
        if !(@frameTimes.isEmpty()) && now < @frameTimes.getLast()
            @frameTimes.clear()
        end
        duration = (@frameTimes.isEmpty() ? 0 : now - @frameTimes.getFirst())
        if duration > 0
            @framesPerSecond = (@frameTimes.size()).to_f * 1000.0 / (duration).to_f
        end
        while !(@frameTimes.isEmpty()) && @frameTimes.getFirst() < ((jw = (now - 1000)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            @frameTimes.removeFirst()
        end
        @frameTimes.addLast(now)
    end
    

    def frameRate()
        return @framesPerSecond
    end
    

    # throws Exception
    def showFrameRate(labels, prefix, decimals)
        factor = ((10) ** ([0, decimals].max))
        rounded = ((@framesPerSecond * factor).java_round).to_f / factor
        value = (decimals <= 0 ? ((rounded).java_d2l).to_s : (rounded).java_text)
        if decimals > 0 && value.indexOf(".") >= 0
            while value.length - value.indexOf(".") - 1 < decimals
                value = (value).java_text + ("0").java_text
            end
        end
        text = (prefix).java_text + (value).java_text
        i = 0
        while i < labels.size()
            label = labels.get(i)
            if !((text == label.Text()))
                label.setText(text)
            end
            i += 1
        end
    end
    

    def frameIndex()
        return @frameIndex
    end
    

    def beginFrame_j1(elapsed)
        return self.beginFrame(elapsed, 0)
    end
    

    def beginFrame_j2(elapsed, minimumFPS)
        @frameIndex = ((jw = (@frameIndex + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @dialogueDelta = ([0, [elapsed, 100].min].max).to_f / 1000.0
        (@viewControls).java_for_each do |control|
            control.viewControl.beginFrame()
        end
        @sampled = false
        @layerDeltas.clear()
        bounded = (minimumFPS > 0 ? (elapsed).java_min(1000.0 / (minimumFPS).to_f) : elapsed)
        scaled = bounded * @timeScale + @sceneRemainder
        delta = (scaled).java_d2l
        @sceneRemainder = scaled - (delta).to_f
        @sceneMillis = ((jw = (@sceneMillis + delta)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @vibration.advance(elapsed)
        GDInstructionState.orientationSource.update(self, @orientationListening)
        self.keyboardOrientation(elapsed)
        return delta
    end

    def beginFrame(*java_overload_args)
        return beginFrame_j1(*java_overload_args) if java_overload_args.length == 1
        return beginFrame_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method beginFrame takes #{java_overload_args.length} arguments"
    end
    

    def layerDelta(layer, elapsed)
        if !(@layerTimeScale.containsKey(layer))
            return elapsed
        end
        if !(@layerDeltas.containsKey(layer))
            scaled = elapsed * @layerTimeScale.get(layer) + @layerRemainders.getOrDefault(layer, 0.0)
            delta = (scaled).java_d2l
            @layerRemainders.put(layer, scaled - (delta).to_f)
            @layerDeltas.put(layer, delta)
        end
        return @layerDeltas.get(layer)
    end
    

    def open()
        ::Org::Allbinary::Game::Layout::GDPointer.getInstance().watchButtons()
        @sceneStarted = !(@opened)
        @resumed = @opened
        @opened = true
    end
    

    def flash(layer, behavior, kind, period)
        period = period.to_f
        if !(@flashes.containsKey(layer))
            @flashes.put(layer, ::Java::Util::HashMap.new())
        end
        group = @flashes.get(layer)
        if !(group.containsKey(behavior))
            group.put(behavior, GDFlash.new(kind, period))
        end
        return group.get(behavior)
    end
    

    # throws Exception
    def updateFlash(layer, behavior, kind, period, delta)
        period = period.to_f
        self.flash(layer, behavior, kind, period).step(layer, self, delta)
    end
    

    # throws Exception
    def childKeys(scene, path)
        return @variables.childKeys(scene, path)
    end
    

    # throws Exception
    def bindNestedChild(scene, path, key, keyVariable, valueVariable)
        return self.bindChild(scene, @variables.get(scene, path), key, keyVariable, valueVariable)
    end
    

    # throws Exception
    def structureKeys(structure, declared)
        return @variables.structureKeys(structure, declared)
    end
    

    # throws Exception
    def childCount(scene, name)
        return @variables.count(scene, name)
    end
    

    # throws Exception
    def bindArrayChild(scene, name, index, keyVariable, valueVariable)
        children = @variables.get(scene, name)
        key = (index).to_s
        if !(@variables.has(children, key))
            return false
        end
        if !(keyVariable.empty?)
            @variables.set(scene, keyVariable, index)
        end
        if !(valueVariable.empty?)
            @variables.set(scene, valueVariable, @variables.get(children, key))
        end
        return true
    end
    

    # throws Exception
    def bindChild(scene, structure, key, keyVariable, valueVariable)
        if !(@variables.has(structure, key))
            return false
        end
        @variables.set(scene, keyVariable, key)
        @variables.set(scene, valueVariable, @variables.get(structure, key))
        return true
    end
    

    def hasPhysics()
        return !(@worlds.isEmpty())
    end
    

    def jointConnector(marker)
        if !(@jointConnectors.containsKey(marker))
            @jointConnectors.put(marker, GDJointConnector.new())
        end
        return @jointConnectors.get(marker)
    end
    

    # throws Exception
    def placeExternalLayout(scene, game, layout, x, y)
        priorX = @externalX
        priorY = @externalY
        begin
            @externalX = (((((self.readDecimal(scene, game, x)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @externalY = (((((self.readDecimal(scene, game, y)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            layout.process()
        ensure
            @externalX = priorX
            @externalY = priorY
        end
    end
    

    def offsetExternalObject(anyType)
        anyType.setX(anyType.X() + @externalX)
        anyType.setY(anyType.Y() + @externalY)
    end
    

    def physics()
        if @worlds.isEmpty()
            @worlds.add(GDPhysicsWorld.new())
        end
        return @worlds.get(0)
    end
    

    def physicsCoordinate(layer, point, horizontal)
        pixel = (horizontal ? point.getX() : point.getY())
        origin = (horizontal ? layer.viewOriginX : layer.viewOriginY)
        if layer.viewZoom == 1.0
            return (((((origin + pixel) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
        end
        util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        center = ((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) * 0.5
        return (origin).to_f + center + ((pixel).to_f - center) / layer.viewZoom
    end
    

    def physicsPress(layer)
        (@touchStarts).java_for_each do |id|
            if !(@touchPoints.containsKey(id))
                next
            end
            start = @pressedPoints.get(id)
            x = (((((self.physicsCoordinate(layer, start, true)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = (((((self.physicsCoordinate(layer, start, false)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if self.inside(layer, x, y)
                return (id).java_unbox
            end
        end
        return GDInstructionState::NO_PHYSICS_POINTER
    end
    

    def physicsHeld(id)
        return @touchPoints.containsKey(id)
    end
    

    def physicsPointer(layer, id, start, horizontal)
        return self.physicsCoordinate(layer, (start ? @pressedPoints.get(id) : @touchPoints.get(id)), horizontal)
    end
    

    def pointerReleased(button)
        code = ("Right".casecmp?(button) ? 3 : ("Middle".casecmp?(button) ? 2 : 1))
        return self.hasTouchEnded() && @pressedButton == code
    end
    

    def self.followAxis(current, desired, rate, elapsed)
        current = current.to_f
        desired = desired.to_f
        rate = rate.to_f
        speed = (0).java_max((1).java_min(rate))
        return desired + (current - desired) * ((1.0 - speed) ** ((elapsed).to_f * 0.001))
    end
    

    # throws Exception
    def worldImage(resource)
        if !(@worldImages.containsKey(resource))
            @worldImages.put(resource, [::Org::Allbinary::Game::Layer::GDWorldImage.new(resource)])
        end
        return @worldImages.get(resource)
    end
    

    # throws Exception
    def spriteEffect(layer, resource, name, type, size, color)
        size = size.to_f
        base = self.worldImage(resource)
        if !((self.effects(layer).getOrDefault(name, "false").to_s.downcase == "true"))
            layer.worldImage = base
            return
        end
        key = (resource).java_text + "/" + (type).java_text + "/" + (size).java_double_text + "/" + (color).java_text
        if !(@worldImages.containsKey(key))
            @worldImages.put(key, [base[0].filter(type, (((((size).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), GDInstruction.tintColor(color))])
        end
        layer.worldImage = @worldImages.get(key)
    end
    

    def limitFollow(layer, left, top, right, bottom, width, height)
        if !(@followLimits.containsKey(layer))
            @followLimits.put(layer, (Array.new(7, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
        end
        limits = @followLimits.get(layer)
        limits[0] = left
        limits[1] = top
        limits[2] = right
        limits[3] = bottom
        limits[4] = width
        limits[5] = height
        limits[6] = ((((@frameIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def projectedOrigin(layer, horizontal)
        if !(@followedViews.containsKey(layer))
            return 0
        end
        return (horizontal ? self.cameraLeft(layer) : self.cameraTop(layer))
    end
    

    # throws Exception
    def follow(layers, halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down)
        offsetX = offsetX.to_f
        offsetY = offsetY.to_f
        left = left.to_f
        right = right.to_f
        up = up.to_f
        down = down.to_f
        if layers.size() == 0
            return
        end
        target = layers.get(0)
        name = target.gdObject.gdLayerName
        x = (horizontal ? target.gdObject.CenterX() + offsetX - halfWidth : 0)
        y = (vertical ? target.gdObject.CenterY() + offsetY - halfHeight : 0)
        if !(@followedViews.containsKey(name))
            @followedViews.put(name, [x, y])
        end
        view = @followedViews.get(name)
        view[0] = GDInstructionState.followAxis(view[0], x, (view[0] > x ? left : right), elapsed)
        view[1] = GDInstructionState.followAxis(view[1], y, (view[1] > y ? up : down), elapsed)
        if @followLimits.containsKey(name) && @followLimits.get(name)[6] == ((((@frameIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            limits = @followLimits.get(name)
            view[0] = GDInstruction.clamp((((((view[0]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limits[0], limits[2], limits[4])
            view[1] = GDInstruction.clamp((((((view[1]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), limits[1], limits[3], limits[5])
        end
        self.projectView(name, (((((view[0]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((view[1]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def easeView(name, left, top, targetZoom, ratio)
        left = left.to_f
        top = top.to_f
        targetZoom = targetZoom.to_f
        ratio = ratio.to_f
        @groupCamera = true
        if !(@followedViews.containsKey(name))
            @followedViews.put(name, [(self.cameraLeft(name)).to_f, (self.cameraTop(name)).to_f])
        end
        view = @followedViews.get(name)
        view[0] += (left - view[0]) * ratio
        view[1] += (top - view[1]) * ratio
        self.projectView(name, (((((view[0]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((view[1]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        zoom = self.cameraZoom(name)
        self.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio)
    end
    

    def centerWorldView(name, x, y)
        if !(@followedViews.containsKey(name))
            @followedViews.put(name, (Array.new(2, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) })
        end
        view = @followedViews.get(name)
        view[0] = (x).to_f
        view[1] = (y).to_f
        self.projectView(name, x, y)
    end
    

    def projectView(name, originX, originY)
        @cameraX.put(name, originX)
        @cameraY.put(name, originY)
        index = 0
        while index < @layerManager.getSize()
            if @layerManager.getLayerAt(index).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                item = @layerManager.getLayerAt(index)
                if (name == item.gdObject.gdLayerName)
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if @dungeonLayers.contains(name)
                        item.viewZoom = self.cameraZoom(name)
                    end
                end
            end
            index += 1
        end
    end
    

    def reset()
        @frameIndex = ((jw = (@frameIndex + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @touchSticks.clear()
        @initialDepthChecked = false
        @initialDepthPending = false
        @selectorStart = -1
        @quests.reset()
        @orbits.clear()
        @sceneFractions.clear()
        @attachments.clear()
        @oscillations.clear()
        @objectSwipe.enabled = false
        @objectSwipe.active = false
        @objectSwipe.endFrame = -1
        @attracted.clear()
        @swipe.enabled = false
        @swipe.active = false
        @swipe.endFrame = -1
        @swipe.start = 0
        @swipe.end_ = 0
        (java_oN136551 = @swipe; @swipe.lastX = 0
        java_oN136551.x = @swipe.lastX)
        (java_oN136607 = @swipe; @swipe.lastY = 0
        java_oN136607.y = @swipe.lastY)
        @swipe.layer = ""
        @groupCamera = false
        @followedViews.clear()
        @followLimits.clear()
        @worldImages.clear()
        @noise.setSeed(0)
        @noiseFrequencies.clear()
        @noiseOctaves.clear()
        @fieldPaths.clear()
        @strokeLayers.clear()
        @noisePersistence.clear()
        @noiseLacunarity.clear()
        @cameraPitch = 0.0
        @cameraYaw = 0.0
        @hasViewRay = false
        @switches.clear()
        @previousSwitches.clear()
        @selectedTool = "None"
        @shadows.clear()
        @panelControls.reset()
        @joystickPads.clear()
        @stickAngles.clear()
        @eventForces.reset()
        @sliderValues.clear()
        @sliderMaximum.clear()
        @controlPointers.clear()
        @viewControls.clear()
        @sampled = false
        @disabledBehaviors.clear()
        @lights.reset()
        @topDown.reset()
        @roomCamera.reset()
        @unitSelection.reset()
        @sliderNumbers.clear()
        @paths.clear()
        @navigation.clear()
        @spritePoints.clear()
        @reflections.clear()
        @releasedGroups.clear()
        @stacks.clear()
        @dialogs.clear()
        @bombCandidates.clear()
        @flipNames.clear()
        @flashes.clear()
        @platforms.reset()
        @hedgehog.reset()
        @worlds.clear()
        @generation = ((((@generation + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @opened = false
        @resumed = false
        @touchStarted = false
        @touchStarts.clear()
        @touchEnds.clear()
        @dropped.clear()
        @eventNumbers.clear()
        @clickStarts.clear()
        @clickEnds.clear()
        @clickedObject = ""
        @timeScale = 1.0
        @drags.clear()
        @dragOrigins.clear()
        @dragReturns.clear()
        @cancelledDrags.clear()
        @touchPoints.clear()
        @relativePointer.reset()
        @down.clear()
        @heldEvents.clear()
        @pressed.clear()
        @released.clear()
        @releasedControllers.clear()
        @controllerPresses.clear()
        @controllerReleases.clear()
        @heldButtons.clear()
        @controllerDown.clear()
        @sceneStarted = false
        (@originalColors.keySet()).java_for_each do |layer|
            layer.gdObject.basicColor = @originalColors.get(layer)
            layer.setBasicColor(layer.gdObject.basicColor)
        end
        @originalColors.clear()
        @effects.clear()
        @cameraZooms.clear()
        @dungeonLayers.clear()
        @layersVisible.clear()
        @spawners.clear()
        @linkMotion.clear()
        @cameraAngles.clear()
        @cameraX.clear()
        @cameraY.clear()
        @tweens.clear()
        @layerTimeScale.clear()
        @layerDeltas.clear()
        @layerRemainders.clear()
        @sceneRemainder = 0.0
        self.listenForOrientation(false)
        @saves.clear()
        @flock.clear()
        @titleClicks.clear()
        @vibration.stop()
        @sceneMillis = 0
        @jointConnectors.clear()
        @cursorSampleFrame = -1
        @lastCursorMotion = 0
        @cursorX = 0
        @cursorY = 0
        @frameTimes.clear()
        @framesPerSecond = 0.0
        (self).java_monitor.synchronize do
            @deferred.clear()
        end
        @timerStarts.clear()
        @pausedTimers.clear()
        @pressedPoints.clear()
        @objectTimers.clear()
        @storage.clear()
        @fades.clear()
        @responses.clear()
        @variables.reset()
    end
    

    def polledLetterMask()
        return @polledLetters
    end
    

    def lastPressedKey()
        @polledLetters = (((((((((1) << ((26) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if !(@keySeen)
            return ""
        end
        if @lastPressedCode == ::Javax::Microedition::Lcdui::Canvas::UP
            return "Up"
        end
        if @lastPressedCode == ::Javax::Microedition::Lcdui::Canvas::DOWN
            return "Down"
        end
        if @lastPressedCode == ::Javax::Microedition::Lcdui::Canvas::LEFT
            return "Left"
        end
        if @lastPressedCode == ::Javax::Microedition::Lcdui::Canvas::RIGHT
            return "Right"
        end
        if @lastPressedCode == 32
            return "Space"
        end
        if ABToGBUtil.getInstance().abCanvas != nil
            begin
                return ABToGBUtil.getInstance().abCanvas.getKeyName(@lastPressedCode)
            rescue StandardError => unmapped
            end
        end
        return ((((@lastPressedCode) & 0xFFFF).chr(::Encoding::UTF_8))).java_text
    end
    

    def gamepadButtonState(player, controller, layout, button, id, held)
        if held
            self.gamepadButton(player, controller, layout, button, id)
        elsif @controllerDown.containsKey(player) && @controllerDown.get(player).remove(id)
            @releasedControllers.add(player)
            @heldButtons.get(player).remove(button)
            if !(@controllerReleases.containsKey(player))
                @controllerReleases.put(player, ::Java::Util::HashSet.new())
            end
            @controllerReleases.get(player).add(button)
        end
    end
    

    def gamepadCount()
        return @controllerNames.size()
    end
    

    def buttonHeld(player, button)
        return @heldButtons.containsKey(player) && ((button.empty? ? !(@heldButtons.get(player).isEmpty()) : @heldButtons.get(player).contains(button)))
    end
    

    def buttonReleased(player, button)
        return @controllerReleases.containsKey(player) && @controllerReleases.get(player).contains(button)
    end
    

    def stick_j3(player, name, angle)
        x = self.axisValue(player, name, "Horizontal")
        y = self.axisValue(player, name, "Vertical")
        return (angle ? ((Math.atan2(y, x)) * 180 / Math::PI) : (1).java_min(Math.sqrt(x * x + y * y)))
    end
    

    def anyGamepadButtonReleased(player)
        return @releasedControllers.contains(player)
    end
    

    def gamepadJustPressed(player, button)
        return @controllerPresses.containsKey(player) && @controllerPresses.get(player).contains(button)
    end
    

    def gamepadButton_j5(player, controller, layout, button, id)
        self.gamepadButton(player, controller, layout, button)
        @lastButtonIds.put(player, id)
        if !(@controllerDown.containsKey(player))
            @controllerDown.put(player, ::Java::Util::HashSet.new())
        end
        if @controllerDown.get(player).add(id)
            if !(@heldButtons.containsKey(player))
                @heldButtons.put(player, ::Java::Util::HashSet.new())
            end
            @heldButtons.get(player).add(button)
            if !(@controllerPresses.containsKey(player))
                @controllerPresses.put(player, ::Java::Util::HashSet.new())
            end
            @controllerPresses.get(player).add(button)
        end
    end
    

    def lastButtonId(player)
        return @lastButtonIds.getOrDefault(player, -1)
    end
    

    def gamepadStick(player, controller, right, x, y)
        x = x.to_f
        y = y.to_f
        @controllerNames.put(player, controller)
        if !(@stickPositions.containsKey(player))
            @stickPositions.put(player, (Array.new(4, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
        end
        axes = @stickPositions.get(player)
        index = (right ? 2 : 0)
        axes[index] = (-1).java_max((1).java_min(x))
        axes[index + 1] = (-1).java_max((1).java_min(y))
    end
    

    def axisValue(player, stick, direction)
        if !(@stickPositions.containsKey(player))
            return 0.0
        end
        axes = @stickPositions.get(player)
        index = ("right".casecmp?(stick) ? 2 : 0)
        if "horizontal".casecmp?(direction)
            return axes[index]
        end
        if "vertical".casecmp?(direction)
            return axes[index + 1]
        end
        if "left".casecmp?(direction)
            return (0).java_max(-axes[index])
        end
        if "right".casecmp?(direction)
            return (0).java_max(axes[index])
        end
        if "up".casecmp?(direction)
            return (0).java_max(-axes[index + 1])
        end
        if "down".casecmp?(direction)
            return (0).java_max(axes[index + 1])
        end
        return 0.0
    end
    

    def gamepadButton_j4(player, controller, layout, button)
        @controllerNames.put(player, controller)
        if !(@controllerButtons.containsKey(player))
            @controllerButtons.put(player, ::Java::Util::HashMap.new())
        end
        @controllerButtons.get(player).put(layout, button)
    end

    def gamepadButton(*java_overload_args)
        return gamepadButton_j5(*java_overload_args) if java_overload_args.length == 5
        return gamepadButton_j4(*java_overload_args) if java_overload_args.length == 4
        raise ArgumentError, "No method gamepadButton takes #{java_overload_args.length} arguments"
    end
    

    def disconnectGamepad(player)
        @lastButtonIds.remove(player)
        @controllerDown.remove(player)
        @controllerPresses.remove(player)
        @controllerReleases.remove(player)
        @heldButtons.remove(player)
        @releasedControllers.remove(player)
        @stickPositions.remove(player)
        @controllerNames.remove(player)
        @controllerButtons.remove(player)
    end
    

    def gamepadType(player)
        return @controllerNames.getOrDefault(player, "")
    end
    

    def lastGamepadButton(player, layout)
        if !(@controllerButtons.containsKey(player))
            return ""
        end
        return @controllerButtons.get(player).getOrDefault(layout, "")
    end
    

    def updateTextEntries(entries)
        index = 0
        while index < entries.size()
            entry = entries.get(index)
            if !(entry.textEntryActive)
                entry.textEntryActive = true
                entry.textEntryValue = ""
                index += 1; next
            end
            (@pressed).java_for_each do |code|
                if code == 8 && !(entry.textEntryValue.isEmpty())
                    entry.textEntryValue = entry.textEntryValue.substring(0, ((((entry.textEntryValue.length() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                elsif code >= 32 && code <= 126
                    entry.textEntryValue += (((code) & 0xFFFF).chr(::Encoding::UTF_8))
                end
            end
            index += 1
        end
    end
    

    def key(code, held)
        if held
            if @down.add(code)
                @pressed.add(code)
                @lastPressedCode = code
                @keySeen = true
            end
        else
            if @down.remove(code)
                @released.add(code)
            end
        end
    end
    

    def justPressed(name)
        return self.hasKey(@pressed, name)
    end
    

    def held(name)
        return self.hasKey(@down, name)
    end
    

    def anyKeyPressed()
        return !(@down.isEmpty())
    end
    

    def anyKeyReleased()
        return !(@released.isEmpty())
    end
    

    def justReleased(name)
        return self.hasKey(@released, name)
    end
    

    def pollsPhysicalKey(code)
        return (code == 32 && @pollsSpace) || (code == 17 && @pollsControl)
    end
    

    def hasKey(keys, name)
        if name.length == 1
            letter = (name[0]).upcase
            if letter >= "A" && letter <= "Z"
                @polledLetters |= ((((1) << ((((letter).ord - ("A").ord)) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
            end
        end
        if "Add".casecmp?(name)
            return keys.contains(107) || keys.contains(43)
        end
        if "Subtract".casecmp?(name)
            return keys.contains(109) || keys.contains(45)
        end
        if "LShift".casecmp?(name) || "RShift".casecmp?(name)
            return keys.contains(16)
        end
        if "LControl".casecmp?(name)
            @pollsControl = true
            return keys.contains(17)
        end
        if "Back".casecmp?(name) || "Backspace".casecmp?(name)
            return keys.contains(8)
        end
        if name.length == 4 && name.start_with?("Num") && (name[3]).match?(/\d/)
            return keys.contains((name[3]).ord)
        end
        if name.length == 7 && name.start_with?("Numpad") && (name[6]).match?(/\d/)
            return keys.contains((name[6]).ord)
        end
        if "Escape".casecmp?(name)
            return keys.contains(27)
        end
        if "Delete".casecmp?(name)
            return keys.contains(127)
        end
        if "Space".casecmp?(name)
            @pollsSpace = true
            return keys.contains(32)
        end
        if "Up".casecmp?(name)
            return keys.contains(::Javax::Microedition::Lcdui::Canvas::UP)
        end
        if "Down".casecmp?(name)
            return keys.contains(::Javax::Microedition::Lcdui::Canvas::DOWN)
        end
        if "Left".casecmp?(name)
            return keys.contains(::Javax::Microedition::Lcdui::Canvas::LEFT)
        end
        if "Right".casecmp?(name)
            return keys.contains(::Javax::Microedition::Lcdui::Canvas::RIGHT)
        end
        if "Return".casecmp?(name) || "NumpadReturn".casecmp?(name) || "Fire".casecmp?(name)
            return keys.contains(::Javax::Microedition::Lcdui::Canvas::KEY_NUM0)
        end
        (keys).java_for_each do |code|
            if name.length == 1 && ((((code.to_i) & 0xFFFF).chr(::Encoding::UTF_8))).downcase == (name[0]).downcase
                return true
            end
            if name.length == 1 && (code).java_unbox >= 32 && (code).java_unbox <= 126
                next
            end
            begin
                if ABToGBUtil.getInstance().abCanvas != nil && name.casecmp?(ABToGBUtil.getInstance().abCanvas.getKeyName(code))
                    return true
                end
            rescue StandardError => unmapped
            end
        end
        return false
    end
    

    # throws Exception
    def beginLinkedPress(scene, sourceName, targetName, pointerId, slots, sourceSlot, targetSlot)
        if !(@pressedPoints.containsKey(pointerId)) || !(@touchPoints.containsKey(pointerId))
            return false
        end
        sources = ::Java::Util::ArrayList.new()
        @variables.collect(scene, sourceName, sources)
        targets = ::Java::Util::ArrayList.new()
        @variables.collect(scene, targetName, targets)
        index = ((((sources.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            source = sources.get(index)
            if source.isDestroyed() || !(source.isVisible()) || !(source.sceneLayerVisible) || !(self.inside(source, @pressedPoints.get(pointerId))) || !(self.inside(source, @touchPoints.get(pointerId)))
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            (targets).java_for_each do |target|
                if target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))
                    next
                end
                @linkedPresses.push(LinkedPress.new(slots, sourceSlot, targetSlot, @releasedGroups))
                @releasedGroups.put(sourceName, source)
                @releasedGroups.put(targetName, target)
                slots[sourceSlot] = source
                slots[targetSlot] = target
                return true
            end
            return false
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return false
    end
    

    def endLinkedPress()
        saved = @linkedPresses.pop()
        saved.slots[saved.sourceSlot] = saved.previousSource
        saved.slots[saved.targetSlot] = saved.previousTarget
        @releasedGroups.clear()
        @releasedGroups.putAll(saved.previousPicks)
    end
    

    # throws Exception
    def pickPressedGroup(scene, game, group, button)
        if !(self.pointerDown(button))
            return false
        end
        (@pressedPoints.values()).java_for_each do |start|
            if self.pickGroupAt(scene, game, group, start.getX(), start.getY())
                return true
            end
        end
        return false
    end
    

    # throws Exception
    def pickGroupAt(scene, game, group, x, y)
        objects = ::Java::Util::ArrayList.new()
        @variables.collect(scene, group, objects)
        if objects.isEmpty()
            @variables.collect(game, group, objects)
        end
        rectangles = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        index = ((((objects.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            anyType = objects.get(index)
            if !(anyType.isDestroyed()) && self.layerVisible(anyType.gdObject.gdLayerName) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), self.groupCoordinate(anyType, x, true), self.groupCoordinate(anyType, y, false)) && (!(@releasedGroups.containsKey(group)) || @releasedGroups.get(group).getZP() < anyType.getZP())
                @releasedGroups.put(group, anyType)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return @releasedGroups.containsKey(group)
    end
    

    def groupPick(group)
        return @releasedGroups.get(group)
    end
    

    def endGroupPick(group)
        @releasedGroups.remove(group)
    end
    

    # throws Exception
    def deleteGroupPick(group)
        if !(@releasedGroups.containsKey(group))
            return false
        end
        picked = @releasedGroups.get(group)
        if !(picked.isDestroyed())
            picked.setDestroyed(true)
        end
        return true
    end
    

    # throws Exception
    def pickAt(layers, x, y)
        rectangles = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        selected = -1
        top = (-2147483648)
        i = ((((layers.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            layer = layers.get(i)
            if self.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !(layer.isDestroyed()) && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), self.groupCoordinate(layer, x, true), self.groupCoordinate(layer, y, false))
                selected = i
                top = layer.getZP()
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return selected
    end
    

    # throws Exception
    def selectedLayers(scene, name, node)
        layers = ::Java::Util::ArrayList.new()
        @variables.collect(scene, name, layers)
        self.picks(node).restrict(layers)
        return layers.toArray(Array.new(0, nil))
    end
    

    def picks(node)
        if !(@instancePicks.containsKey(node))
            @instancePicks.put(node, GDInstanceSelection.new())
        end
        return @instancePicks.get(node)
    end
    

    def isPicked(node, layer)
        return self.picks(node).includes(layer)
    end
    

    # throws Exception
    def pickedLayer(scene, name, node)
        candidates = ::Java::Util::ArrayList.new()
        @variables.collect(scene, name, candidates)
        (candidates).java_for_each do |layer|
            if self.isPicked(node, layer)
                return layer
            end
        end
        raise ::Java::Lang::IllegalStateException.new("No selected instance of " + (name).java_text)
    end
    

    def finishFrame()
        @cancelledDrags.clear()
        @relativePointer.finishFrame()
        @nearestByNode.clear()
        (@instancePicks.values()).java_for_each do |selection|
            selection.reset()
        end
        @touchStarted = false
        @touchStarts.clear()
        @touchEnds.clear()
        @dropped.clear()
        @eventNumbers.clear()
        @clickStarts.clear()
        @clickEnds.clear()
        @clickedObject = ""
        @resumed = false
        @pressed.clear()
        @released.clear()
        @releasedControllers.clear()
        @controllerPresses.clear()
        @controllerReleases.clear()
        @sceneStarted = false
    end
    

    def setLoopIndex(key, index)
        @eventNumbers.put(key, (index).to_f)
    end
    

    def eventNumber(key)
        return @eventNumbers.getOrDefault(key, 0.0).to_i
    end
    

    def structureNumber(array, index, key)
        path = (array).java_text + "[" + (self.eventNumber(index)).to_s + "]." + (key).java_text
        return (JavaSemanticsText.parse_float(@structureStrings.getOrDefault(path, "0"))).java_d2i
    end
    

    # throws Exception
    def readText(scene, game, expression)
        return GDInstructionOperands.new(scene, game).text(expression)
    end
    

    # throws Exception
    def readColor(scene, game, expression)
        return (0xff000000 - 0x100000000) | ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.readText(scene, game, expression))
    end
    

    # throws Exception
    def readNumber(scene, game, expression)
        return (self.readDecimal(scene, game, expression)).java_d2i
    end
    

    # throws Exception
    def readDecimal(scene, game, expression)
        return GDInstructionOperands.new(scene, game).number(expression)
    end
    

    # throws Exception
    def repeatExtensionCount(scene, game, expression, argument)
        operands = GDInstructionOperands.new(scene, game)
        args = (argument.empty? ? Array.new(1, nil) : ["", operands.number(argument)])
        expression.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
        return (expression.getReturnValue()).to_i
    end
    

    # throws Exception
    def repeatCount(scene, game, expression)
        return ((GDInstructionOperands.new(scene, game).number(expression)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end
    

    # throws Exception
    def sineMotion(layers, behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed)
        x = x.to_f
        y = y.to_f
        horizontal = horizontal.to_f
        vertical = vertical.to_f
        speedX = speedX.to_f
        speedY = speedY.to_f
        phaseX = phaseX.to_f
        phaseY = phaseY.to_f
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if layer.isDestroyed() || !(self.enabled(layer, behavior))
                i += 1; next
            end
            if !(@oscillations.containsKey(layer))
                initial = x == 0.0 && y == 0.0
                @oscillations.put(layer, [(initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY])
            end
            location = @oscillations.get(layer)
            left = (horizontal == 0.0 ? layer.gdObject.X() : (((((location[0] + Math.cos(((location[2]) * Math::PI / 180)) * horizontal).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top = (vertical == 0.0 ? layer.gdObject.Y() : (((((location[1] + Math.sin(((location[3]) * Math::PI / 180)) * vertical).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            layer.setPosition(left, top, layer.getZP())
            layer.updateGDObject(0)
            location[2] = ((location[2] + speedX * (elapsed).to_f * 0.001)).java_rem(360.0)
            location[3] = ((location[3] + speedY * (elapsed).to_f * 0.001)).java_rem(360.0)
            i += 1
        end
    end
    

    # throws Exception
    def attached(child, base)
        return @attachments.containsKey(child) && @attachments.get(child).base == base && !(base.isDestroyed())
    end
    

    def stick_j2(child, base)
        if child != base
            @attachments.put(child, Attachment.new(child, base))
        end
    end
    java_overload_classes(:stick_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] }

    def stick(*java_overload_args)
        return stick_j3(*java_overload_args) if java_overload_args.length == 3
        return stick_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method stick takes #{java_overload_args.length} arguments"
    end
    

    def unstick(child)
        @attachments.remove(child)
    end
    

    # throws Exception
    def updateAttachments()
        if !(@attachments.isEmpty())
            (@attachments.keySet()).java_for_each do |child|
                attachment = @attachments.get(child)
                if !(child.isDestroyed()) && !(attachment.base.isDestroyed())
                    attachment.apply(child)
                end
            end
        end
    end
    

    def registerPlacementDepth(anyType, logicalDepth, zeroDefault)
        layer = anyType.gdLayerName
        offset = anyType.zOrder - logicalDepth
        anyType.placementDepthBase = offset
        @depthOffsets.put(layer, offset)
        next_ = (zeroDefault ? offset : (anyType.zOrder == 2147483647 ? 2147483647 : anyType.zOrder + 1))
        if !(@creationDepths.containsKey(layer)) || next_ > @creationDepths.get(layer)
            @creationDepths.put(layer, next_)
        end
    end
    

    def layerDepthOffset(layer)
        return @depthOffsets.getOrDefault(layer, (layer.empty? ? 200 : 0))
    end
    

    def creationDepth(layer)
        return @creationDepths.getOrDefault(layer, self.layerDepthOffset(layer))
    end
    

    # throws Exception
    def sortByY(layer)
        depth = layer.gdObject.placementDepthBase + layer.getYP()
        if depth != layer.getZP()
            layer.gdObject.zOrder = depth
            layer.setPosition(layer.getXP(), layer.getYP(), depth)
            self.updateDepth(layer)
        end
    end
    

    # throws Exception
    def updateDepth(layer)
        if !(@initialDepthChecked)
            @initialDepthPending = true
        end
        @layerManager.update(layer)
    end
    

    # throws Exception
    def initializeDepthOrder()
        count = @layerManager.getSize()
        if count == 0
            return
        end
        previous = 2147483647
        i = 0
        while i < count
            if @layerManager.getLayerAt(i).is_a?(::Org::Allbinary::Layer::AllBinaryLayer)
                item = @layerManager.getLayerAt(i)
                if item.getZP() > previous
                    @layerManager.update(item)
                else
                    previous = item.getZP()
                end
            end
            i += 1
        end
        @initialDepthChecked = true
        @initialDepthPending = false
    end
    

    # throws Exception
    def update(scene)
        if !(@shadows.isEmpty())
            trails = @shadows.values().iterator()
            while trails.hasNext()
                if trails.next_().expired()
                    trails.remove()
                end
            end
        end
        if @initialDepthPending
            self.initializeDepthOrder()
        end
        self.resumeDueCalls()
        @tweens.update(@sceneMillis)
        self.finishDragReturns()
        now = (::Time.now.to_f * 1000).to_i
        i = ((((@fades.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            if @fades.get(i).step(now)
                @fades.remove(i)
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        response = nil
        while ((response = @responses.poll())) != nil
            if response.generation == @generation
                @variables.set(scene, response.destination, response.body)
                jfaN163932 = response.continuation
                jfiN163932 = 0
                while jfiN163932 < jfaN163932.length
                    action = jfaN163932[jfiN163932]
                    jfiN163932 += 1
                    action.process()
                end
            end
        end
    end
    

    # throws Exception
    def channel_j5(game, index, action, volume, seconds)
        seconds = seconds.to_f
        if ("FadeMusicVolume" == action) || ("FadeSoundVolume" == action)
            channels = (("FadeSoundVolume" == action) ? game.soundChannels : game.musicChannels)
            if !(channels.containsKey(index))
                return
            end
            j = ((((@fades.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while j >= 0
                current = @fades.get(j)
                if current.channels == channels && current.index == index
                    @fades.remove(j)
                end
                j = ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            fade = Fade.new(channels, index, volume, ((seconds * 1000.0)).java_d2l)
            if !(fade.step((::Time.now.to_f * 1000).to_i))
                @fades.add(fade)
            end
            return
        end
        music = ("PauseMusicChannel" == action) || ("ResumeMusicChannel" == action)
        sound = ((music ? game.musicChannels : game.soundChannels)).get(index)
        if sound == nil
            return
        end
        if ("PauseSoundCanal" == action) || ("PauseMusicChannel" == action)
            if !(sound.paused)
                sound.player.stop()
                sound.paused = true
            end
        elsif sound.paused
            pausedAt = sound.player.getMediaTime()
            if pausedAt > 0
                sound.player.setMediaTime(pausedAt)
                sound.player.getPlayerP().start()
            else
                sound.player.start()
            end
            sound.paused = false
        end
    end
    java_overload_classes(:channel_j5) { [GDGlobals, nil, nil, nil, nil] }

    def channel(*java_overload_args)
        return channel_j3(*java_overload_args) if java_overload_args.length == 3
        return channel_j5(*java_overload_args) if java_overload_args.length == 5
        raise ArgumentError, "No method channel takes #{java_overload_args.length} arguments"
    end
    

    def effects_j1(layer)
        if !(@effects.containsKey(layer))
            @effects.put(layer, ::Java::Util::HashMap.new())
        end
        return @effects.get(layer)
    end
    java_overload_classes(:effects_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }

    def effects(*java_overload_args)
        return effects_j1(*java_overload_args) if java_overload_args.length == 1
        return @effects if java_overload_args.empty?
        raise ArgumentError, "No method effects takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def deleteStorage(name, client)
        storageFile = ::Org::Allbinary::Game::Configuration::Persistance::JSONPersistance.new(name)
        storageFile.loadAll(client)
        storageFile.deleteAll(client)
        self.unloadStorage(name)
    end
    

    def unloadStorage(name)
        @storage.remove(name)
    end
    

    # throws Exception
    def storeValue(name, record, path, value, client)
        parent = record
        begin_ = 0
        slash = path.indexOf("/")
        while slash >= 0
            key = path[begin_...slash]
            if !(parent.has(key))
                parent.put(key, ::Org::Json::Me::JSONObject.new())
            end
            parent = parent.getJSONObject(key)
            begin_ = ((((slash + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            slash = path.indexOf("/", begin_)
        end
        key = path[begin_..]
        if parent.has(key) && !(parent.get(key).is_a?(::Org::Json::Me::JSONObject))
            parent.put(key, value)
        else
            if !(parent.has(key))
                parent.put(key, ::Org::Json::Me::JSONObject.new())
            end
            parent.getJSONObject(key).put("value", value)
        end
        ::Org::Allbinary::Game::Configuration::Persistance::JSONPersistance.new(name).save(client, record.to_s)
        self.refreshStorage(name, record)
    end
    

    def refreshStorage(name, record)
        if @storage.containsKey(name)
            @storage.put(name, record)
        end
    end
    

    # throws Exception
    def load(name, client, cache)
        if !(cache) && @storage.containsKey(name)
            return @storage.get(name)
        end
        persistence = ::Org::Allbinary::Game::Configuration::Persistance::JSONPersistance.new(name)
        persistence.loadAll(client)
        json = persistence.getJSONAsString()
        result = (json.empty? ? ::Org::Json::Me::JSONObject.new() : ::Org::Json::Me::JSONTokener.new(json).nextValue())
        if cache
            @storage.put(name, result)
        end
        return result
    end
    

    def request(url, body, method, contentType, result, error, continuation)
        token = @generation
        worker = ::Java::Lang::JavaThread.new(->(java_outer_self) { Class.new(::Java::Lang::Runnable.is_a?(Class) ? ::Java::Lang::Runnable : Object) do
            include(::Java::Lang::Runnable) unless ::Java::Lang::Runnable.is_a?(Class)
            

            define_method(:run) do ||
                begin
                    connection = URL.new(url).openConnection()
                    begin
                        connection.setConnectTimeout(10000)
                        connection.setReadTimeout(15000)
                        connection.setRequestMethod((method.empty? ? "GET" : method))
                        connection.setRequestProperty("Content-Type", (contentType.empty? ? "application/x-www-form-urlencoded" : contentType))
                        if !(body.empty?) && !("GET".casecmp?(connection.getRequestMethod()))
                            connection.setDoOutput(true)
                            begin
                                output = connection.getOutputStream()
                                java_twr_p_N169821 = nil
                                begin
                                output.write(body.unpack("c*"))
                                rescue ::Exception => java_twr_t_N169821; java_twr_p_N169821 = java_twr_t_N169821; raise
                                ensure
                                    unless output.nil?
                                        if java_twr_p_N169821.nil? then output.close() else begin; output.close(); rescue ::Exception => java_twr_s_N169821; java_twr_p_N169821.addSuppressed(java_twr_s_N169821); end end
                                    end
                                end
                            end
                        end
                        begin
                            input = connection.getInputStream()
                            java_twr_p_N170212 = nil
                            begin
                            data = ::Java::Io::ByteArrayOutputStream.new()
                            buffer = (Array.new(4096, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
                            length = 0
                            while ((length = input.read(buffer))) != -1
                                data.write(buffer, 0, length)
                            end
                            java_outer_self.responses.add(Response.new(token, result, data.toString("UTF-8"), continuation))
                            rescue ::Exception => java_twr_t_N170212; java_twr_p_N170212 = java_twr_t_N170212; raise
                            ensure
                                unless input.nil?
                                    if java_twr_p_N170212.nil? then input.close() else begin; input.close(); rescue ::Exception => java_twr_s_N170212; java_twr_p_N170212.addSuppressed(java_twr_s_N170212); end end
                                end
                            end
                        end
                    ensure
                        connection.disconnect()
                    end
                rescue StandardError => problem
                    java_outer_self.responses.add(Response.new(token, error, problem.to_s, continuation))
                end
            end
            java_overload :run, 0
        end.new() }.call(self), "GD request")
        worker.setDaemon(true)
        worker.start()
    end

    def self.orientationSource()
        GDInstructionState.java_static_fields unless @java_static_fields_started
        return defined?(@@orientationSource) ? @@orientationSource : nil
    end

    def self.orientationSource=(value)
        GDInstructionState.java_static_fields unless @java_static_fields_started
        @@orientationSource = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RETURN_TWEEN, "__CancellableDraggable")
        begin
            @@orientationSource = OrientationSource.new()
            const_set(:NO_PHYSICS_POINTER, (-2147483648))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RETURN_TWEEN, :NO_PHYSICS_POINTER].include?(name)
            GDInstructionState.java_static_fields
            return GDInstructionState.const_get(name, false) if GDInstructionState.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::Java; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end
module ::Java; module Io; autoload :OutputStream, "java/io/OutputStream" unless const_defined?(:OutputStream, false); end; end
module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :ArrayDeque, "java/util/ArrayDeque" unless const_defined?(:ArrayDeque, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :Iterator, "java/util/Iterator" unless const_defined?(:Iterator, false); end; end
module ::Java; module Util; autoload :HashSet, "java/util/HashSet" unless const_defined?(:HashSet, false); end; end
module ::Java; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Java; module Util; module Concurrent; autoload :ConcurrentLinkedQueue, "java/util/concurrent/ConcurrentLinkedQueue" unless const_defined?(:ConcurrentLinkedQueue, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :JSONPersistance, "org/allbinary/game/configuration/persistance/JSONPersistance" unless const_defined?(:JSONPersistance, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDStrokeSurface, "org/allbinary/game/layer/GDStrokeSurface" unless const_defined?(:GDStrokeSurface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDLightMap, "org/allbinary/game/layer/GDLightMap" unless const_defined?(:GDLightMap, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false); end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDViewControl, "org/allbinary/game/layer/GDViewControl" unless const_defined?(:GDViewControl, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDButtonEffect, "org/allbinary/game/layer/GDButtonEffect" unless const_defined?(:GDButtonEffect, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDBitmapText, "org/allbinary/game/layer/GDBitmapText" unless const_defined?(:GDBitmapText, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDPointer, "org/allbinary/game/layout/GDPointer" unless const_defined?(:GDPointer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONTokener, "org/json/me/JSONTokener" unless const_defined?(:JSONTokener, false); end; end; end
autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false)
autoload :GDCurvePath, "org/allbinary/game/canvas/GDCurvePath" unless const_defined?(:GDCurvePath, false)
autoload :GDDeviceVibration, "org/allbinary/game/canvas/GDDeviceVibration" unless const_defined?(:GDDeviceVibration, false)
autoload :GDDialogueTree, "org/allbinary/game/canvas/GDDialogueTree" unless const_defined?(:GDDialogueTree, false)
autoload :GDEventForces, "org/allbinary/game/canvas/GDEventForces" unless const_defined?(:GDEventForces, false)
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDFieldPath, "org/allbinary/game/canvas/GDFieldPath" unless const_defined?(:GDFieldPath, false)
autoload :GDFlash, "org/allbinary/game/canvas/GDFlash" unless const_defined?(:GDFlash, false)
autoload :GDFlock, "org/allbinary/game/canvas/GDFlock" unless const_defined?(:GDFlock, false)
autoload :GDGlobals, "org/allbinary/game/canvas/GDGlobals" unless const_defined?(:GDGlobals, false)
autoload :GDHedgehogMotion, "org/allbinary/game/canvas/GDHedgehogMotion" unless const_defined?(:GDHedgehogMotion, false)
autoload :GDInstanceSelection, "org/allbinary/game/canvas/GDInstanceSelection" unless const_defined?(:GDInstanceSelection, false)
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionOperands, "org/allbinary/game/canvas/GDInstructionOperands" unless const_defined?(:GDInstructionOperands, false)
autoload :GDInstructionVariables, "org/allbinary/game/canvas/GDInstructionVariables" unless const_defined?(:GDInstructionVariables, false)
autoload :GDJointConnector, "org/allbinary/game/canvas/GDJointConnector" unless const_defined?(:GDJointConnector, false)
autoload :GDLinkedGrid, "org/allbinary/game/canvas/GDLinkedGrid" unless const_defined?(:GDLinkedGrid, false)
autoload :GDNoise2D, "org/allbinary/game/canvas/GDNoise2D" unless const_defined?(:GDNoise2D, false)
autoload :GDObjectSpawner, "org/allbinary/game/canvas/GDObjectSpawner" unless const_defined?(:GDObjectSpawner, false)
autoload :GDPanelControls, "org/allbinary/game/canvas/GDPanelControls" unless const_defined?(:GDPanelControls, false)
autoload :GDPathMotion, "org/allbinary/game/canvas/GDPathMotion" unless const_defined?(:GDPathMotion, false)
autoload :GDPhysicsWorld, "org/allbinary/game/canvas/GDPhysicsWorld" unless const_defined?(:GDPhysicsWorld, false)
autoload :GDPlatformMotion, "org/allbinary/game/canvas/GDPlatformMotion" unless const_defined?(:GDPlatformMotion, false)
autoload :GDPositionTweens, "org/allbinary/game/canvas/GDPositionTweens" unless const_defined?(:GDPositionTweens, false)
autoload :GDQuestUI, "org/allbinary/game/canvas/GDQuestUI" unless const_defined?(:GDQuestUI, false)
autoload :GDRelativePointer, "org/allbinary/game/canvas/GDRelativePointer" unless const_defined?(:GDRelativePointer, false)
autoload :GDRoomCamera, "org/allbinary/game/canvas/GDRoomCamera" unless const_defined?(:GDRoomCamera, false)
autoload :GDRtsSelection, "org/allbinary/game/canvas/GDRtsSelection" unless const_defined?(:GDRtsSelection, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDSceneSave, "org/allbinary/game/canvas/GDSceneSave" unless const_defined?(:GDSceneSave, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)
autoload :GDShadowClones, "org/allbinary/game/canvas/GDShadowClones" unless const_defined?(:GDShadowClones, false)
autoload :GDTopDownMotion, "org/allbinary/game/canvas/GDTopDownMotion" unless const_defined?(:GDTopDownMotion, false)
autoload :GDVoiceRecognition, "org/allbinary/game/canvas/GDVoiceRecognition" unless const_defined?(:GDVoiceRecognition, false)
require "java/lang/Runnable"
require "java/lang/Thread"
require "java/lang/System"

begin
    GDInstructionState.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

