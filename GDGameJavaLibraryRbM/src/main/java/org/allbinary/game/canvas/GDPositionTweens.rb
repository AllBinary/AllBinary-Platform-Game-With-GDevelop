# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens
    attr_accessor :lockObject, :active, :sceneTransitions, :cameraTransitions, :completed
    class CameraTransition
        attr_accessor :state, :name, :layer, :easing, :fromX, :fromY, :toX, :toY, :start, :duration

        def jfields_org_allbinary_game_canvas_GDPositionTweens_CameraTransition
            @state = nil unless instance_variable_defined?(:@state)
            @name = nil unless instance_variable_defined?(:@name)
            @layer = nil unless instance_variable_defined?(:@layer)
            @easing = nil unless instance_variable_defined?(:@easing)
            @fromX = 0 unless instance_variable_defined?(:@fromX)
            @fromY = 0 unless instance_variable_defined?(:@fromY)
            @toX = 0.0 unless instance_variable_defined?(:@toX)
            @toY = 0.0 unless instance_variable_defined?(:@toY)
            @start = 0 unless instance_variable_defined?(:@start)
            @duration = 0 unless instance_variable_defined?(:@duration)
        end
        

        def initialize(state, name, layer, x, y, easing, duration)
            x = x.to_f
            y = y.to_f
            jfields_org_allbinary_game_canvas_GDPositionTweens_CameraTransition
            @state = state
            @name = name
            @layer = layer
            @easing = easing
            @fromX = state.cameraLeft(layer)
            @fromY = state.cameraTop(layer)
            @toX = x
            @toY = y
            @start = state.sceneTime()
            @duration = duration
        end
        

        def update(now)
            t = (@duration <= 0 ? 1 : (0).java_max((1).java_min(((((jw = (now - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).to_f / (@duration).to_f)))
            progress = (t >= 1.0 ? 1 : GDPositionTweens.eased(t, @easing))
            @state.centerWorldView(@layer, ((((((@fromX).to_f + (@toX - (@fromX).to_f) * progress).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((((@fromY).to_f + (@toY - (@fromY).to_f) * progress).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return t >= 1.0
        end
    end
    class SceneTransition
        attr_accessor :scene, :variables, :name, :path, :easing, :initial, :target, :start, :duration

        def jfields_org_allbinary_game_canvas_GDPositionTweens_SceneTransition
            @scene = nil unless instance_variable_defined?(:@scene)
            @variables = nil unless instance_variable_defined?(:@variables)
            @name = nil unless instance_variable_defined?(:@name)
            @path = nil unless instance_variable_defined?(:@path)
            @easing = nil unless instance_variable_defined?(:@easing)
            @initial = 0.0 unless instance_variable_defined?(:@initial)
            @target = 0.0 unless instance_variable_defined?(:@target)
            @start = 0 unless instance_variable_defined?(:@start)
            @duration = 0 unless instance_variable_defined?(:@duration)
        end
        

        def initialize(scene, variables, name, path, target, easing, start, duration)
            target = target.to_f
            jfields_org_allbinary_game_canvas_GDPositionTweens_SceneTransition
            @scene = scene
            @variables = variables
            @name = name
            @path = path
            @target = target
            @easing = easing
            @start = start
            @duration = duration
            value = variables.get(scene, path)
            @initial = (value.is_a?(Number) ? (value).to_f : 0)
        end
        

        # throws Exception
        def update(now)
            t = (@duration <= 0 ? 1 : (1).java_min((0).java_max(((((jw = (now - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).to_f / (@duration).to_f)))
            value = (t >= 1.0 ? @target : @initial + (@target - @initial) * GDPositionTweens.eased(t, @easing))
            @variables.set(@scene, @path, value)
            return t >= 1.0
        end
    end
    class Transition
        attr_accessor :layer, :owner, :name, :horizontal, :distance, :angular, :resizing, :scaling, :initialScaleX, :initialScaleY, :initialSize, :alpha, :initialOpacity, :initialAngle, :easing, :start, :duration, :destroy, :advanced, :otherDistance, :otherAdvanced

        def jfields_org_allbinary_game_canvas_GDPositionTweens_Transition
            @layer = nil unless instance_variable_defined?(:@layer)
            @owner = nil unless instance_variable_defined?(:@owner)
            @name = nil unless instance_variable_defined?(:@name)
            @horizontal = false unless instance_variable_defined?(:@horizontal)
            @distance = 0.0 unless instance_variable_defined?(:@distance)
            @angular = false unless instance_variable_defined?(:@angular)
            @resizing = false unless instance_variable_defined?(:@resizing)
            @scaling = false unless instance_variable_defined?(:@scaling)
            @initialScaleX = 0.0 unless instance_variable_defined?(:@initialScaleX)
            @initialScaleY = 0.0 unless instance_variable_defined?(:@initialScaleY)
            @initialSize = 0 unless instance_variable_defined?(:@initialSize)
            @alpha = false unless instance_variable_defined?(:@alpha)
            @initialOpacity = 0.0 unless instance_variable_defined?(:@initialOpacity)
            @initialAngle = 0 unless instance_variable_defined?(:@initialAngle)
            @easing = nil unless instance_variable_defined?(:@easing)
            @start = 0 unless instance_variable_defined?(:@start)
            @duration = 0 unless instance_variable_defined?(:@duration)
            @destroy = false unless instance_variable_defined?(:@destroy)
            @advanced = 0 unless instance_variable_defined?(:@advanced)
            @otherDistance = 0.0 unless instance_variable_defined?(:@otherDistance)
            @otherAdvanced = 0 unless instance_variable_defined?(:@otherAdvanced)
        end
        

        def initialize(layer, name, horizontal, target, easing, start, duration, destroy)
            target = target.to_f
            jfields_org_allbinary_game_canvas_GDPositionTweens_Transition
            @layer = layer
            @owner = layer.gdObject
            @name = name
            @horizontal = horizontal
            @distance = target - ((horizontal ? layer.getXP() : layer.getYP()))
            @easing = easing
            @start = start
            @duration = duration
            @destroy = destroy
        end
        

        def progress(now)
            return (@duration <= 0 ? 1.0 : (0).java_max((1).java_min(((((jw = (now - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).to_f / (@duration).to_f)))
        end
        

        # throws Exception
        def update(now)
            if @layer.gdObject != @owner || @layer.isDestroyed()
                return true
            end
            t = self.progress(now)
            self.apply(GDPositionTweens.eased(t, @easing))
            if t >= 1.0 && @destroy
                @layer.setDestroyed(true)
            end
            return t >= 1.0
        end
        

        # throws Exception
        def apply(progress)
            progress = progress.to_f
            amount = (((((@distance * progress).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            delta = ((((amount - @advanced) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @advanced = amount
            otherAmount = (((((@otherDistance * progress).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            otherDelta = ((((otherAmount - @otherAdvanced) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @otherAdvanced = otherAmount
            if @scaling
                @owner.scaleX = (@initialScaleX + @distance * progress)
                @owner.scaleY = (@initialScaleY + @otherDistance * progress)
                @layer.updateGDObject(0)
            elsif @resizing
                dimension = [0, ((((@initialSize + amount) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                @layer.gdObject.updateSize((@horizontal ? dimension : @layer.gdObject.width), (@horizontal ? @layer.gdObject.height : dimension))
                @layer.updateSize()
            elsif @alpha
                @layer.gdObject.opacity = (@initialOpacity + @distance * progress)
                @layer.updateGDObject(0)
            elsif @angular
                if delta != 0
                    @layer.gdObject.setAngle(((((@initialAngle + amount)).to_i + 32768) % 65536 - 32768), @layer)
                end
            elsif delta != 0 || otherDelta != 0
                @layer.setPosition(@layer.getXP() + ((@horizontal ? delta : otherDelta)), @layer.getYP() + ((@horizontal ? otherDelta : delta)), @layer.getZP())
                @layer.updateGDObject(0)
            end
        end
    end
    class VariableTransition < Transition
        attr_accessor :variables, :path, :initial, :target

        def jfields_org_allbinary_game_canvas_GDPositionTweens_VariableTransition
            @variables = nil unless instance_variable_defined?(:@variables)
            @path = nil unless instance_variable_defined?(:@path)
            @initial = 0.0 unless instance_variable_defined?(:@initial)
            @target = 0.0 unless instance_variable_defined?(:@target)
        end
        

        def initialize(layer, name, path, variables, target, easing, start, duration, destroy)
            target = target.to_f
            super(layer, name, true, layer.getXP(), easing, start, duration, destroy)
            jfields_org_allbinary_game_canvas_GDPositionTweens_VariableTransition
            @variables = variables
            @path = path
            @target = target
            value = variables.get(@owner, path)
            @initial = (value.is_a?(Number) ? (value).to_f : 0.0)
        end
        

        # throws Exception
        def apply(progress)
            progress = progress.to_f
            @variables.set(@owner, @path, (progress == 1.0 ? @target : @initial + (@target - @initial) * progress))
        end
        java_overload :apply, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    end

    def jfields_org_allbinary_game_canvas_GDPositionTweens
        @lockObject = Object.new
        @active = ::Java::Util::ArrayList.new()
        @sceneTransitions = ::Java::Util::ArrayList.new()
        @cameraTransitions = ::Java::Util::ArrayList.new()
        @completed = ::Java::Util::WeakHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPositionTweens
    end
    

    def self.eased(t, easing)
        t = t.to_f
        progress = 0.0
        if ("swingFrom" == easing) || ("easeInBack" == easing)
            progress = t * t * (2.70158 * t - 1.70158)
        elsif ("swingTo" == easing) || ("easeOutBack" == easing)
            u = t - 1.0
            progress = u * u * (2.70158 * u + 1.70158) + 1.0
        elsif ("bouncePast" == easing)
            center = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)))
            distance = 2.75 * t - center
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance)
        elsif ("easeOutQuad" == easing)
            progress = t * (2.0 - t)
        elsif ("easeInOutQuad" == easing)
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        elsif ("easeInOutCubic" == easing)
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        elsif ("easeInOutSine" == easing)
            progress = (1.0 - Math.cos(t * Math::PI)) / 2.0
        elsif ("easeOutSine" == easing)
            progress = Math.sin((t * Math::PI).java_div(2))
        elsif ("easeOutExpo" == easing)
            progress = (t >= 1.0 ? 1 : 1.0 - ((2) ** ((-10).to_f * t)))
        elsif ("easeOutCubic" == easing)
            inverse = 1.0 - t
            progress = 1.0 - inverse * inverse * inverse
        elsif ("easeInCirc" == easing)
            progress = 1.0 - Math.sqrt((0).java_max(1.0 - t * t))
        elsif ("easeInCubic" == easing)
            progress = t * t * t
        else
            progress = t
        end
        return progress
    end
    

    def startCamera(state, name, layer, x, y, easing, duration)
        x = x.to_f
        y = y.to_f
        (@lockObject).java_monitor.synchronize do
            i = ((((@cameraTransitions.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while i >= 0
                prior = @cameraTransitions.get(i)
                if prior.name.equals(name) || prior.layer.equals(layer)
                    @cameraTransitions.remove(i)
                end
                i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            camera = CameraTransition.new(state, name, layer, x, y, easing, duration)
            if !(camera.update(camera.start))
                @cameraTransitions.add(camera)
            end
        end
    end
    

    # throws Exception
    def startSceneVariable(scene, variables, name, path, target, easing, start, duration)
        target = target.to_f
        (@lockObject).java_monitor.synchronize do
            index = ((((@sceneTransitions.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                if @sceneTransitions.get(index).name.equals(name)
                    @sceneTransitions.remove(index)
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            transition = SceneTransition.new(scene, variables, name, path, target, easing, start, duration)
            if !(transition.update(start))
                @sceneTransitions.add(transition)
            end
        end
    end
    

    # throws Exception
    def startVariable(layer, name, path, variables, target, easing, start, duration, destroy)
        target = target.to_f
        self.schedule(VariableTransition.new(layer, name, path, variables, target, easing, start, duration, destroy))
    end
    

    # throws Exception
    def stop(layer, name, finish)
        (@lockObject).java_monitor.synchronize do
            index = ((((@active.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                item = @active.get(index)
                if item.layer == layer && item.name.equals(name)
                    @active.remove(index)
                    if finish && item.update(((jw = (item.start + item.duration)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))
                        self.complete(item)
                    end
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
    end
    

    def clear()
        (@lockObject).java_monitor.synchronize do
            @active.clear()
            @sceneTransitions.clear()
            @cameraTransitions.clear()
            @completed.clear()
        end
    end
    

    def finished(layer, name)
        (@lockObject).java_monitor.synchronize do
            return @completed.containsKey(layer.gdObject) && @completed.get(layer.gdObject).contains(name)
        end
    end
    

    # throws Exception
    def complete(transition)
        if transition.layer.gdObject != transition.owner || transition.layer.isDestroyed()
            @completed.remove(transition.owner)
            return
        end
        if !(@completed.containsKey(transition.layer.gdObject))
            @completed.put(transition.layer.gdObject, ::Java::Util::HashSet.new())
        end
        @completed.get(transition.layer.gdObject).add(transition.name)
    end
    

    def progress(layer, name, now)
        (@lockObject).java_monitor.synchronize do
            (@active).java_for_each do |item|
                if item.layer == layer && item.owner == layer.gdObject && item.name.equals(name)
                    return item.progress(now)
                end
            end
            return (self.finished(layer, name) ? 1.0 : 0.0)
        end
    end
    

    def playing(layer, name)
        (@lockObject).java_monitor.synchronize do
            (@active).java_for_each do |item|
                if item.layer == layer && item.owner == layer.gdObject && item.name.equals(name)
                    return true
                end
            end
            return false
        end
    end
    

    # throws Exception
    def start(layer, name, horizontal, target, easing, now, duration, destroy)
        target = target.to_f
        self.schedule(Transition.new(layer, name, horizontal, target, easing, now, duration, destroy))
    end
    

    # throws Exception
    def startSize(layer, name, width, target, easing, now, duration, destroy)
        target = target.to_f
        item = Transition.new(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height)
        item.distance = target - (item.initialSize).to_f
        self.schedule(item)
    end
    

    # throws Exception
    def startOpacity(layer, name, target, easing, now, duration, destroy)
        target = target.to_f
        transition = Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = (0).java_max((255).java_min(target)) - transition.initialOpacity
        self.schedule(transition)
    end
    

    # throws Exception
    def startScale(layer, name, x, y, easing, now, duration, destroy)
        x = x.to_f
        y = y.to_f
        transition = Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = x - transition.initialScaleX
        transition.otherDistance = y - transition.initialScaleY
        layer.setScalable()
        self.schedule(transition)
    end
    

    # throws Exception
    def startAngle(layer, name, target, easing, now, duration, destroy)
        target = target.to_f
        transition = Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = layer.gdObject.Angle()
        transition.distance = target - (transition.initialAngle).to_f
        self.schedule(transition)
    end
    

    # throws Exception
    def startPosition(layer, name, x, y, easing, now, duration, destroy)
        x = x.to_f
        y = y.to_f
        transition = Transition.new(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = y - layer.getYP()
        self.schedule(transition)
    end
    

    # throws Exception
    def schedule(next_)
        (@lockObject).java_monitor.synchronize do
            index = ((((@active.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                item = @active.get(index)
                if item.layer == next_.layer && item.name.equals(next_.name)
                    @active.remove(index)
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if @completed.containsKey(next_.layer.gdObject)
                @completed.get(next_.layer.gdObject).remove(next_.name)
            end
            if next_.update(next_.start)
                self.complete(next_)
            else
                @active.add(next_)
            end
        end
    end
    

    # throws Exception
    def update(now)
        (@lockObject).java_monitor.synchronize do
            index = ((((@cameraTransitions.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                if @cameraTransitions.get(index).update(now)
                    @cameraTransitions.remove(index)
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index = ((((@sceneTransitions.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                if @sceneTransitions.get(index).update(now)
                    @sceneTransitions.remove(index)
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index = ((((@active.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                transition = @active.get(index)
                if transition.update(now)
                    @active.remove(index)
                    self.complete(transition)
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashSet, "java/util/HashSet" unless const_defined?(:HashSet, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDInstructionVariables, "org/allbinary/game/canvas/GDInstructionVariables" unless const_defined?(:GDInstructionVariables, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)

end; end; end; end

