# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"
# require "java/lang/reflect/Array"
# require "java/util/Arrays"
# require "java/util/Map"
require "org/allbinary/game/layout/GDNode"
require "org/allbinary/game/canvas/GDInstructionOperands"

module ::Org; module Allbinary; module Game; module Canvas

# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
class GDExtensionExpression < ::Org::Allbinary::Game::Layout::GDNode
    attr_accessor :game, :registry, :names, :result
    class Frame < GDInstructionOperands
        attr_accessor :groups, :factories, :iterationCount, :result, :returned, :hasReturn, :receiverDeleted, :registry, :extension, :behaviorType, :opacity, :outlineOpacity, :outlineWidth, :fillColor, :outlineColor

        def jfields_org_allbinary_game_canvas_GDExtensionExpression_Frame
            @groups = ::Java::Util::HashMap.new()
            @factories = ::Java::Util::HashMap.new()
            @iterationCount = 0 unless instance_variable_defined?(:@iterationCount)
            @result = 0.0 unless instance_variable_defined?(:@result)
            @returned = 0
            @hasReturn = false unless instance_variable_defined?(:@hasReturn)
            @receiverDeleted = false unless instance_variable_defined?(:@receiverDeleted)
            @registry = nil unless instance_variable_defined?(:@registry)
            @extension = ""
            @behaviorType = ""
            @opacity = 255
            @outlineOpacity = 255
            @outlineWidth = 0 unless instance_variable_defined?(:@outlineWidth)
            @fillColor = "255;255;255"
            @outlineColor = "0;0;0"
        end
        

        def canContinue()
            if (@iterationCount = ((((@iterationCount + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) > 1000000
                raise ::Java::Lang::IllegalStateException.new("Extension loop did not finish")
            end
            return true
        end
        java_overload :canContinue, 0
        

        # throws Exception
        def repetitions(expression)
            return [0, (self.number(expression)).java_d2i].max
        end
        java_overload :repetitions, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def indexedPath(path)
            start = path.indexOf("[")
            if start < 0
                return path
            end
            result = ::Java::Lang::StringBuilder.new(path[0...start])
            while start >= 0
                end_ = path.indexOf("]", ((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if end_ < 0
                    raise ::Java::Lang::IllegalArgumentException.new(path)
                end
                key = path[((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...end_]
                if key.include?("GetArgumentAsString(")
                    result.append(".").append(self.text(key))
                elsif @arguments.get(key).is_a?(String)
                    result.append(".").append(@arguments.get(key))
                else
                    result.append(".").append((self.number(key)).java_d2i)
                end
                start = path.indexOf("[", ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                result.append(path, ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (start < 0 ? path.length : start))
            end
            return result.to_s
        end
        java_overload :indexedPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def initialize(scene, game, registry)
            super(scene, game)
            jfields_org_allbinary_game_canvas_GDExtensionExpression_Frame
            @registry = registry
        end
        

        def bind(name, value)
            layers = ::Java::Util::ArrayList.new()
            if value.is_a?(GDExtensionObjectList)
                factory = value
                @factories.put(name, factory)
                self.bind(name, factory.instances)
                return
            end
            if value.is_a?(::Org::Allbinary::Util::BasicArrayList)
                group = value
                i = 0
                while i < group.size()
                    layers.add(group.get(i))
                    i += 1
                end
            elsif value.is_a?(Array)
                jfaN74078 = value
                jfiN74078 = 0
                while jfiN74078 < jfaN74078.length
                    layer = jfaN74078[jfiN74078]
                    jfiN74078 += 1
                    if layer != nil
                        layers.add(layer)
                    end
                end
            elsif value.is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                layers.add(value)
            else
                @arguments.put(name, value)
                return
            end
            @groups.put(name, layers)
            if !(layers.isEmpty())
                self.select(name, layers.get(0))
            end
        end
        java_overload :bind, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def layers(name)
            if !(@groups.containsKey(name))
                raise ::Java::Lang::IllegalArgumentException.new("No object argument " + (name).java_text)
            end
            return @groups.get(name)
        end
        java_overload :layers, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def snapshot(name)
            return ::Java::Util::ArrayList.new(self.layers(name))
        end
        java_overload :snapshot, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def select(name, layer)
            @arguments.put(name, layer)
        end
        java_overload :select, 2, -> { [nil, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
        

        # throws Exception
        def collect(name, list)
            if @groups.containsKey(name)
                list.clear()
                if @arguments.get(name).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                    list.add(@arguments.get(name))
                end
            else
                Frame.superclass.java_super_method(:collect, 2).bind(self).call(name, list)
            end
        end
        java_overload :collect, 2, -> { [nil, ::Java::Util::ArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Java::Util::ArrayList)) end
        

        # throws Exception
        def countInstances(name, picked)
            if @groups.containsKey(name)
                return @groups.get(name).size()
            end
            return Frame.superclass.java_super_method(:countInstances, 2).bind(self).call(name, picked)
        end
        java_overload :countInstances, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) end
        

        # throws Exception
        def childKeys(source)
            keys = ::Java::Util::ArrayList.new()
            container = @variables.get(@scene, source)
            if container.is_a?(Map)
                ((container).keySet()).java_for_each do |key|
                    keys.add((key).java_text)
                end
            elsif container.class.isArray()
                i = 0
                while i < Array.getLength(container)
                    keys.add((i).to_s)
                    i += 1
                end
            end
            return keys
        end
        java_overload :childKeys, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def bindChild(source, key, keyName, valueName)
            container = @variables.get(@scene, source)
            child = (container.is_a?(Map) ? (container).get(key) : Array.get(container, JavaSemanticsText.parse_int(key, 10, 32)))
            if !(keyName.empty?)
                @arguments.put(keyName, key)
            end
            if !(valueName.empty?)
                @arguments.put(valueName, child)
            end
        end
        java_overload :bindChild, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::String)) end
        

        # throws Exception
        def animateClones()
            source = self.target("Object")
            if source.isDestroyed()
                return
            end
            shadows = @state.shadows.get(source)
            if shadows == nil
                shadows = GDShadowClones.new(source)
                @state.shadows.put(source, shadows)
            end
            shadows.animate(@state, @factories.get("Clone"), (self.number("ClonesCount")).java_d2i, (self.number("FramesGap")).java_d2i, self.number("OpacityStart"), self.number("OpacityEnd"), self.number("ScaleEnd"), true.equals(self.behaviorField("MatchScaleX")), true.equals(self.behaviorField("MatchScaleY")), true.equals(self.behaviorField("MatchAngle")), true.equals(self.behaviorField("MatchAnimation")), true.equals(self.behaviorField("MatchAnimationFrame")), true.equals(self.behaviorField("MatchHorizontalFlip")), true.equals(self.behaviorField("MatchVerticalFlip")))
        end
        java_overload :animateClones, 0
        

        # throws Exception
        def snapPointyGrid()
            width = self.number("CellWidth")
            height = self.number("CellHeight")
            if width <= 0.0 || height <= 0.0
                return
            end
            offsetX = self.number("OffsetX")
            offsetY = self.number("OffsetY")
            (self.layers("Object")).java_for_each do |layer|
                z = (layer.gdObject.Y() - offsetY) * 4 / (3.0 * height)
                x = (layer.gdObject.X() - offsetX) / width - 0.5 * z
                y = -x - z
                column = (x + 0.5).floor
                row = (z + 0.5).floor
                diagonal = (y + 0.5).floor
                dx = (column - x).abs
                dy = (diagonal - y).abs
                dz = (row - z).abs
                if dx > dy && dx > dz
                    column = -diagonal - row
                elsif dy <= dz
                    row = -column - diagonal
                end
                px = ((((((column + row * 0.5) * width + offsetX).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                py = (((((row * 0.75 * height + offsetY).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                layer.setPosition(px, py, layer.getZP())
                layer.updateGDObject(0)
            end
        end
        java_overload :snapPointyGrid, 0
        

        def setNoiseFrequency()
            name = (@extension).java_text + "/" + (@arguments.get("Name")).java_text
            @state.noiseFrequencies.put(name, JavaSemanticsText.parse_float((@arguments.get("Frequency")).java_text))
        end
        java_overload :setNoiseFrequency, 0
        

        def readNoiseFrequency()
            name = (@extension).java_text + "/" + (@arguments.get("Name")).java_text
            @result = @state.noiseFrequencies.getOrDefault(name, 0.0)
        end
        java_overload :readNoiseFrequency, 0
        

        # throws Exception
        def assign_j3(path, op, source)
            self.assign(@scene, self.indexedPath(path), op, source)
        end
        

        # throws Exception
        def assign_j4(owner, path, op, source)
            right = self.number(source)
            if ("=" == op)
                @variables.set(owner, path, right)
                return
            end
            left = (@variables.has(owner, path) ? (@variables.get(owner, path)).to_f : 0)
            case op
            when "+"
                    @variables.set(owner, path, left + right)
                    
            when "-"
                    @variables.set(owner, path, left - right)
                    
            when "*"
                    @variables.set(owner, path, left * right)
                    
            when "/"
                    @variables.set(owner, path, left / right)
                    
            else
                    raise ::Java::Lang::IllegalArgumentException.new("Assignment " + (op).java_text)
            end
        end

        def assign(*java_overload_args)
            return assign_j3(*java_overload_args) if java_overload_args.length == 3
            return assign_j4(*java_overload_args) if java_overload_args.length == 4
            return super(*java_overload_args) if defined?(super)
        
            raise ArgumentError, "No method assign takes #{java_overload_args.length} arguments"
        end
        

        # throws Exception
        def firstStep(event)
            layer = self.target("Object")
            key = self.propertyPath((@arguments.get("Behavior")).java_text, "firstStep" + (event).java_text)
            if @variables.has(layer.gdObject, key)
                return false
            end
            @variables.set(layer.gdObject, key, true)
            return true
        end
        java_overload :firstStep, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def timerSeconds(params)
            return @state.objectSeconds(self.target(params[0]), self.text(params[1]))
        end
        java_overload :timerSeconds, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::String))))) end
        

        # throws Exception
        def dispatch(type, parameters)
            function = @game.extensionNode(type.gsub("::", "__") + "GDNode", @registry)
            callerSlot = function.is_a?(GDExtensionExpression) && (type.index("::") || -1) == type.lastIndexOf("::") && parameters.length > (function).names.length && @arguments.get(parameters[0]).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
            start = (parameters.length > 0 && (parameters[0].isEmpty() || callerSlot) ? 1 : 0)
            args = Array.new(((((parameters.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
            i = start
            while i < parameters.length
                token = parameters[i]
                dot = token.indexOf(".")
                if @factories.containsKey(token)
                    args[i - start + 1] = @factories.get(token)
                elsif dot > 0 && @arguments.get(token[0...dot]).is_a?(Map)
                    args[i - start + 1] = @variables.get(@arguments.get(token[0...dot]), token[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                elsif @arguments.containsKey(token)
                    args[i - start + 1] = @arguments.get(token)
                elsif function.is_a?(GDExtensionExpression) && (function).numericParameter(((((i - start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) && !(token.empty?)
                    args[i - start + 1] = self.number(token)
                elsif token.include?("::")
                    args[i - start + 1] = self.property(token.gsub("::this.gdUtil.", "::"))
                else
                    args[i - start + 1] = self.text(token)
                end
                i += 1
            end
            if function.is_a?(GDExtensionExpression)
                action = function
                getterName = action.operatorGetter()
                if !(getterName.empty?) && args.length > 2 && parameters.length >= ((((start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    operator = parameters[start]
                    operand = self.number(parameters[start + 1])
                    target = ((((action.names.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    ::Java::Lang::System.arraycopy(args, 3, args, 1, ((((target - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    value = operand
                    if !(("=" == operator))
                        getter = @game.extensionNode(getterName, @registry)
                        getter.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
                        previous = (getter.getReturnValue()).to_f
                        case operator
                        when "+"
                                value = previous + operand
                                
                        when "-"
                                value = previous - operand
                                
                        when "*"
                                value = previous * operand
                                
                        when "/"
                                value = previous / operand
                                
                        else
                                raise ::Java::Lang::IllegalArgumentException.new("Unsupported operator " + (operator).java_text)
                        end
                    end
                    args[target] = value
                end
            end
            function.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            return function.getReturnValue()
        end
        java_overload :dispatch, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || (java_overload_args[1][0].nil? || java_overload_args[1][0].is_a?(::String))))) end
        

        # throws Exception
        def condition(type, inverted, parameters)
            if @receiverDeleted
                return false
            end
            if type.start_with?("PlayingCard::PlayingCard::Check")
                return inverted != self.checkCard(self.target(parameters[0]), type, (@arguments.getOrDefault(parameters[1], parameters[1])).java_text, parameters[2])
            end
            if ("GlobalVolume" == type)
                return inverted != GDInstructionOperands.compare(@game.masterVolume(), parameters[1], self.number(parameters[2]))
            end
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == type)
                return inverted != @state.justSwitched(self.target(parameters[0]), type.end_with?("BeenChecked"))
            end
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == type)
                button = self.target(parameters[0])
                return inverted != (button.isVisible() && @state.hovered(button, @util.MouseX(), @util.MouseY()))
            end
            if ("ObjectTimer" == type)
                return inverted != (self.timerSeconds(parameters) > self.number(parameters[2]))
            end
            if ("CompareObjectTimer" == type)
                return inverted != GDInstructionOperands.compare(self.timerSeconds(parameters), parameters[2], self.number(parameters[3]))
            end
            case type
            when "VarGlobal"
                    return inverted != GDInstructionOperands.compare(self.numericVariable(@game, self.indexedPath(parameters[0])), parameters[1], self.number(parameters[2]))
            when "NumberVariable", "BuiltinCommonInstructions::CompareNumbers"
                    return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
            when "BehaviorActivated"
                    return inverted != @state.enabled(self.target(parameters[0]), (@arguments.getOrDefault(parameters[1], parameters[1])).java_text)
            when "Speed", "Vitesse"
                    return inverted != GDInstructionOperands.compare(@state.eventForces.speed(self.target(parameters[0])), parameters[1], self.number(parameters[2]))
            when "MouseButtonPressed"
                    return inverted != @state.pointerDown()
            when "IsCursorOnObject"
                    return inverted != @state.hovered(self.target(parameters[0]), @util.MouseX(), @util.MouseY())
            when "CompareObjectText", "TextObject::String"
                    return inverted != GDInstructionOperands.compare(self.target(parameters[0]).Text().compareTo(self.text(parameters[2])), parameters[1], 0)
            when "VarObjet"
                    layer = self.target(parameters[0])
                    path = self.indexedPath(parameters[1])
                    current = (@variables.has(layer.gdObject, path) ? @variables.get(layer.gdObject, path) : 0)
                    numericText = (current).java_text.trim()
                    number = (numericText.empty? ? 0 : JavaSemanticsText.parse_float(numericText))
                    return inverted != GDInstructionOperands.compare(number, parameters[2], self.number(parameters[3]))
            when "VariableChildExists2"
                    if @arguments.containsKey(parameters[0])
                        return inverted != @variables.has(@arguments.get(parameters[0]), self.text(parameters[1]))
                    end
                    
            when "BooleanVariable"
                    if parameters[0].contains("[")
                        return inverted != (true.equals(@variables.get(@scene, self.indexedPath(parameters[0]))) == self.truth(parameters[1]))
                    end
                    if @arguments.containsKey(parameters[0])
                        return inverted != (self.truth((@arguments.get(parameters[0])).java_text) == self.truth(parameters[1]))
                    end
                    if self.hasBehaviorField(parameters[0])
                        return inverted != (true.equals(self.behaviorField(parameters[0])) == self.truth(parameters[1]))
                    end
                    
            when "StringVariable"
                    if @arguments.containsKey(parameters[0]) || self.hasBehaviorField(parameters[0])
                        source = (@arguments.containsKey(parameters[0]) ? @arguments.get(parameters[0]) : self.behaviorField(parameters[0]))
                        return inverted != GDInstructionOperands.compare((source).java_text.compareTo(self.text(parameters[2])), parameters[1], 0)
                    end
                    
            when "CompareArgumentAsString"
                    argument = (@arguments.getOrDefault(self.text(parameters[0]), "")).java_text
                    return inverted != GDInstructionOperands.compare((argument <=> self.text(parameters[2])), parameters[1], 0)
            when "TiledSpriteObject::Opacity"
                    return inverted != GDInstructionOperands.compare(self.target(parameters[0]).gdObject.opacity, parameters[1], self.number(parameters[2]))
            when "SceneVariableAsBoolean"
                    return inverted != (true.equals(@variables.get(@scene, parameters[0])) == self.truth(parameters[1]))
            when "DepartScene"
                    return inverted != @state.sceneStarted
            when "KeyFromTextPressed"
                    return inverted != @state.held(self.text(parameters[1]))
            when "KeyFromTextReleased"
                    return inverted != @state.justReleased(self.text(parameters[1]))
            when "CollisionNP"
                    return inverted != self.collides(parameters[0], parameters[1])
            when "FlippableCapability::FlippableBehavior::FlippedY", "FlippedY"
                    return inverted != (self.target(parameters[0]).gdObject.scaleY < 0)
            when "FlippableCapability::FlippableBehavior::FlippedX", "FlippedX"
                    return inverted != (self.target(parameters[0]).gdObject.scaleX < 0)
            when "Distance"
                    dx = self.number((parameters[0]).java_text + ".CenterX()") - self.number((parameters[1]).java_text + ".CenterX()")
                    dy = self.number((parameters[0]).java_text + ".CenterY()") - self.number((parameters[1]).java_text + ".CenterY()")
                    return inverted != (Math.hypot(dx, dy) <= self.number(parameters[2]))
            when "ObjectVariableAsBoolean"
                    flag = @variables.get(self.target(parameters[0]).gdObject, parameters[1])
                    return inverted != (true.equals(flag) == self.truth(parameters[2]))
            when "PosX", "PosY"
                    position = self.number((parameters[0]).java_text + "." + type[3..] + "()")
                    return inverted != GDInstructionOperands.compare(position, parameters[1], self.number(parameters[2]))
            when "BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom"
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(self.target(parameters[0]).gdObject, type), parameters[1], self.number(parameters[2]))
            when "PickedInstancesCount"
                    return inverted != GDInstructionOperands.compare(self.layers(parameters[0]).size(), parameters[1], self.number(parameters[2]))
            when "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"
                    return inverted != @scene.instructions.platforms.moving(self.target(parameters[0]))
            when "PlatformBehavior::CanJump"
                    return inverted != @state.platforms.canJump(self.target(parameters[0]))
            when "PlatformBehavior::IsJumping"
                    return inverted != @state.platforms.jumping(self.target(parameters[0]))
            when "GetArgumentAsBoolean"
                    return inverted != self.truth((@arguments.get(GDInstructionOperands.unquote(parameters[0]))).java_text)
            else
                    
            end
            if (type == "LayerVisible")
                layer = self.target("Object")
                return inverted != (layer.isVisible() && layer.gdObject.gdLayerName.equals(self.text(parameters[1])))
            end
            if (type == "Visible")
                return inverted != self.target(parameters[0]).isVisible()
            end
            if (type == "SourisX") || (type == "SourisY")
                layer = self.text(parameters[3])
                coordinate = ((type == "SourisX") ? @util.MouseX() + @state.cameraLeft(layer) : @util.MouseY() + @state.cameraTop(layer))
                return inverted != GDInstructionOperands.compare(coordinate, parameters[1], self.number(parameters[2]))
            end
            if (type == "SourisBouton")
                return inverted != @state.touchStarted
            end
            if (type == "Egal")
                return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
            end
            property = type.lastIndexOf("::Property")
            if property > 0
                name = self.propertyPath((@arguments.get(parameters[1])).java_text, type[((((property + 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                value = @variables.get(self.target(parameters[0]).gdObject, name)
                if parameters.length == 2
                    return inverted != true.equals(value)
                end
                if value.is_a?(String)
                    return inverted != GDInstructionOperands.compare((value).compareTo(self.text(parameters[3])), parameters[2], 0)
                end
                return inverted != GDInstructionOperands.compare((value).to_f, parameters[2], self.number(parameters[3]))
            end
            if type.start_with?((@extension).java_text + "::")
                return inverted != true.equals(self.dispatch(type, parameters))
            end
            if ("VarScene" == type)
                if parameters[0].endsWith("]")
                    return inverted != GDInstructionOperands.compare(self.number(parameters[0]), parameters[1], self.number(parameters[2]))
                end
                path = self.indexedPath(parameters[0])
                left = (@variables.has(@scene, path) ? @variables.get(@scene, path) : 0)
                return inverted != GDInstructionOperands.compare((left).to_f, parameters[1], self.number(parameters[2]))
            end
            if ("Angle" == type)
                layer = @arguments.get(parameters[0])
                return inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters[1], self.number(parameters[2]))
            end
            instruction = GDInstruction.new(@scene, @game, Array.new(0, nil), type, inverted, parameters)
            instruction.arguments.putAll(@arguments)
            return instruction.execute()
        end
        java_overload :condition, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::String))))) end
        

        def truth(value)
            return "true".casecmp?(value) || "yes".casecmp?(value) || ("1" == value)
        end
        java_overload :truth, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def overlap(a, b)
            return a != b && a.gdObject.X() < b.gdObject.X2() && a.gdObject.X2() > b.gdObject.X() && a.gdObject.Y() < b.gdObject.Y2() && a.gdObject.Y2() > b.gdObject.Y()
        end
        java_overload :overlap, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
        

        def collides(first, second)
            if !(@arguments.containsKey(first))
                return false
            end
            a = self.target(first)
            (self.layers(second)).java_for_each do |b|
                if self.overlap(a, b)
                    return true
                end
            end
            return false
        end
        java_overload :collides, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
        

        def separate(a, b)
            if !(self.overlap(a, b))
                return
            end
            left = b.gdObject.X() - a.gdObject.X2()
            right = b.gdObject.X2() - a.gdObject.X()
            top = b.gdObject.Y() - a.gdObject.Y2()
            bottom = b.gdObject.Y2() - a.gdObject.Y()
            dx = ((left).abs < (right).abs ? left : right)
            dy = ((top).abs < (bottom).abs ? top : bottom)
            horizontal = (dx).abs < (dy).abs
            a.setPosition(a.gdObject.X() + ((horizontal ? dx : 0)), a.gdObject.Y() + ((horizontal ? 0 : dy)), a.getZP())
            a.updateGDObject(0)
        end
        java_overload :separate, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
        

        def target(name)
            value = @arguments.get(name)
            if !(value.is_a?(::Org::Allbinary::Game::Layer::GDGameLayer))
                raise ::Java::Lang::IllegalArgumentException.new("Missing object " + (name).java_text)
            end
            return value
        end
        java_overload :target, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def propertyPath(behavior, property)
            return "__behavior." + (behavior).java_text + "." + (property).java_text
        end
        java_overload :propertyPath, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
        

        # throws Exception
        def defaultValue(key, type, value)
            path = self.propertyPath((@arguments.get("Behavior")).java_text, key)
            owner = self.target("Object")
            if !(@variables.has(owner.gdObject, path))
                initial = nil
                if (type == "Number")
                    initial = (value.isEmpty() ? 0.0 : JavaSemanticsText.parse_float(value.replace(",", ".")))
                elsif (type == "Boolean")
                    initial = (value).java_text
                else
                    initial = value
                end
                @variables.set(owner.gdObject, path, initial)
            end
        end
        java_overload :defaultValue, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
        

        def fieldPath(key)
            return self.propertyPath((@arguments.get("Behavior")).java_text, key)
        end
        java_overload :fieldPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def hasBehaviorField(key)
            return @arguments.containsKey("Behavior") && @arguments.get("Object").is_a?(::Org::Allbinary::Game::Layer::GDGameLayer) && @variables.has(self.target("Object").gdObject, self.fieldPath(key))
        end
        java_overload :hasBehaviorField, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def behaviorField(key)
            return @variables.get(self.target("Object").gdObject, self.fieldPath(key))
        end
        java_overload :behaviorField, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def text(value)
            expression = value.trim()
            if !(@arguments.containsKey(expression)) && self.hasBehaviorField(expression)
                field = self.behaviorField(expression)
                if field.is_a?(String)
                    return field
                end
            end
            dot = expression.indexOf(".")
            separator = (expression.index("::") || -1)
            if dot > 0 && separator > dot && expression.end_with?("()") && expression.indexOf("(") == ((((expression.length - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && @arguments.get(expression[0...dot]).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer) && expression.indexOf(" ") < 0 && expression.indexOf("+") < 0
                return (self.property(expression.gsub("::this.gdUtil.", "::"))).java_text
            end
            return Frame.superclass.java_super_method(:text, 1).bind(self).call(value)
        end
        java_overload :text, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def property(expression)
            dot = expression.indexOf(".")
            marker = (expression.index("::") || -1)
            name = expression[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...marker]
            behavior = (@arguments.getOrDefault(name, name)).java_text
            owner = self.target(expression[0...dot])
            member = expression[((((marker + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            if ("PlayingCard" == behavior) || (("Behavior" == name) && ("PlayingCard" == @behaviorType))
                if ("Value" == member) || ("SuiteId" == member) || ("Id" == member)
                    return GDInstructionOperands.cardNumber(self.cardId(owner, behavior), member)
                end
            end
            if (member == "MaxSpeed")
                return @state.platforms.maximumSpeed(owner)
            end
            if member.start_with?("Property")
                return @variables.get(owner.gdObject, self.propertyPath(behavior, member[8..]))
            end
            type = (("Behavior" == name) && !(@behaviorType.empty?) ? @behaviorType : behavior)
            node = @game.extensionNode((@extension).java_text + "__" + (type).java_text + "__" + (member).java_text + "GDNode", @registry)
            node.processExtensionParams([self, owner, behavior], (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(3, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            return node.getReturnValue()
        end
        java_overload :property, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def number(source)
            expression = source.strip.gsub("::this.gdUtil.", "::").replace("this.gdUtil.", "")
            if expression.start_with?("PlayingCard::")
                return Frame.superclass.java_super_method(:number, 1).bind(self).call(expression)
            end
            if self.hasBehaviorField(expression) && self.behaviorField(expression).is_a?(Number)
                return (self.behaviorField(expression)).to_f
            end
            if expression.start_with?("Inventories[")
                return Frame.superclass.java_super_method(:number, 1).bind(self).call(self.structurePath(expression))
            end
            if expression.start_with?("round(") && expression.end_with?(")")
                return ((self.number(expression[6...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])).java_round).to_f
            end
            if expression.start_with?("RandomFloatInRange(") && expression.end_with?(")")
                args = expression[19...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                split = GDInstructionOperands.operator(args, ",")
                return @util.RandomFloatInRange(self.number(args.substring(0, split)), self.number(args.substring(((((split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            end
            if expression.start_with?("max(") && expression.end_with?(")")
                args = expression[4...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                split = GDInstructionOperands.operator(args, ",")
                return (self.number(args.substring(0, split))).java_max(self.number(args.substring(((((split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
            end
            dot = expression.indexOf(".")
            if dot > 0 && (expression.index("::") || -1) > dot && @arguments.get(expression[0...dot]).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer) && expression.end_with?("()") && expression.indexOf("(") == ((((expression.length - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && expression.indexOf("*") < 0 && expression.indexOf("/") < 0 && expression.indexOf("+") < 0 && expression.indexOf("-") < 0
                return (self.property(expression)).to_f
            end
            return Frame.superclass.java_super_method(:number, 1).bind(self).call(expression)
        end
        java_overload :number, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        def paintColor(drawing, color, alpha)
            first = color.indexOf(";")
            last = color.lastIndexOf(";")
            rgb = ((((JavaSemanticsText.parse_int(color[0...first], 10, 32) * 65536 + JavaSemanticsText.parse_int(color[((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...last], 10, 32) * 256 + JavaSemanticsText.parse_int(color[((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..], 10, 32)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            drawing.addFillColor(::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().createInstanceA(((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000), rgb))
        end
        java_overload :paintColor, 3, -> { [::Org::Allbinary::Game::Layer::GDPrimitiveDrawing, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && java_overload_args[2].is_a?(::Integer) end
        

        # throws Exception
        def draw(kind, args)
            drawing = self.target(args[0]).primitiveDrawing
            case kind
            when "FillOpacity"
                    @opacity = (self.number(args[2])).java_d2i
                    return
            when "OutlineOpacity"
                    @outlineOpacity = (self.number(args[2])).java_d2i
                    return
            when "OutlineSize"
                    @outlineWidth = (self.number(args[2])).java_d2i
                    return
            when "FillColor"
                    @fillColor = self.color(args[1])
                    return
            when "OutlineColor"
                    @outlineColor = self.color(args[1])
                    return
            when "Rectangle"
                    x = (self.number(args[1])).java_d2i
                    y = (self.number(args[2])).java_d2i
                    right = (self.number(args[3])).java_d2i
                    bottom = (self.number(args[4])).java_d2i
                    border = @outlineWidth
                    if border > 0
                        self.paintColor(drawing, @outlineColor, @outlineOpacity)
                        drawing.addFillRectangle(x, y, right, bottom)
                    end
                    self.paintColor(drawing, @fillColor, @opacity)
                    drawing.addFillRectangle(((((x + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((right - border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bottom - border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    return
            when "Circle"
                    cx = (self.number(args[1])).java_d2i
                    cy = (self.number(args[2])).java_d2i
                    radius = (self.number(args[3])).java_d2i
                    self.paintColor(drawing, @fillColor, @opacity)
                    row = ((((-radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while row <= radius
                        chord = (Math.sqrt((radius).to_f * (radius).to_f - (row).to_f * (row).to_f)).java_d2i
                        drawing.addFillRectangle(((((cx - chord) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((cy + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((cx + chord + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((cy + row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    return
            else
                    raise ::Java::Lang::UnsupportedOperationException.new("Primitive drawing " + (kind).java_text)
            end
        end
        java_overload :draw, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || (java_overload_args[1][0].nil? || java_overload_args[1][0].is_a?(::String))))) end
        

        # throws Exception
        def color(arg)
            return (arg.include?("::") ? (self.property(arg.gsub("::this.gdUtil.", "::"))).java_text : self.text(arg))
        end
        java_overload :color, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
        

        # throws Exception
        def action(type, inverted, parameters)
            if @receiverDeleted
                return
            end
            case type
            when "PlayingCard::PlayingCard::SetCardId"
                    self.setCardId(self.target(parameters[0]), (@arguments.getOrDefault(parameters[1], parameters[1])).java_text, self.number(parameters[2]))
                    return
            when "Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2"
                    @state.tweens.startSize(self.target(parameters[0]), self.text(parameters[2]), type.end_with?("WidthTween2"), self.number(parameters[3]), self.text(parameters[4]), @state.sceneTime(), ((1000.0 * self.number(parameters[5]))).java_d2l, self.truth(parameters[6]))
                    return
            when "TextObject::ChangeColor"
                    (java_oN102957 = self.target(parameters[0]).textStyle(); java_oN102957.color = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.text(parameters[1])))
                    return
            when "TextObject::ShowShadow"
                    (java_oN103080 = self.target(parameters[0]).textStyle(); java_oN103080.shadow = ("yes" == parameters[1]) || (parameters[1].to_s.downcase == "true"))
                    return
            when "TextObject::SetOutline"
                    outline = self.target(parameters[0]).textStyle()
                    outline.outline = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.text(parameters[1]))
                    outline.outlineWidth = (self.number(parameters[2])).java_d2i
                    return
            when "TextObject::SetShadow"
                    shadow = self.target(parameters[0]).textStyle()
                    shadow.shadowColor = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.text(parameters[1]))
                    shadow.distance = (self.number(parameters[3])).java_d2i
                    shadow.direction = self.number(parameters[4])
                    return
            when "TextObject::Text::SetFontSize"
                    (java_oN103736 = self.target(parameters[0]).textStyle(); java_oN103736.size = [1, (self.number(parameters[2])).java_d2i].max)
                    return
            when "TextObject::String"
                    label = self.target(parameters[0])
                    content = self.text(parameters[2])
                    label.setText((("+" == parameters[1]) ? (label.Text()).java_text + (content).java_text : content))
                    return
            when "TiledSpriteObject::Opacity", "SetX", "SetY"
                    eventAction = ((type == "SetX") ? "MettreX" : ((type == "SetY") ? "MettreY" : ((type == "TiledSpriteObject::Opacity") ? "Opacity" : type)))
                    actionArgs = Arrays.copyOf(parameters, parameters.length)
                    if (type == "SetX") || (type == "SetY")
                        actionArgs[2] = (self.number(parameters[2])).java_text
                    end
                    action = GDInstruction.new(@scene, @game, Array.new(0, nil), eventAction, false, actionArgs)
                    action.arguments.putAll(@arguments)
                    action.execute()
                    return
            when "RotateTowardAngle"
                    turning = self.target(parameters[0])
                    difference = Math.IEEEremainder(self.number(parameters[1]) - turning.gdObject.Angle(), 360.0)
                    speedLimit = (self.number(parameters[2])).abs
                    maxTurn = (speedLimit == 0.0 ? 180 : speedLimit * @util.TimeDelta())
                    @state.eventForces.rotate(turning, (-maxTurn).java_max((maxTurn).java_min(difference)))
                    return
            when "SetAngle"
                    rotated = self.target(parameters[0])
                    rotated.gdObject.setAngle(((((self.number(parameters[2])).java_round).to_i + 32768) % 65536 - 32768), rotated)
                    return
            when "AddForceTowardPosition", "RotateTowardPosition"
                    aimed = self.target(parameters[0])
                    dx = self.number(parameters[1]) - aimed.gdObject.CenterX()
                    dy = self.number(parameters[2]) - aimed.gdObject.CenterY()
                    if dx == 0.0 && dy == 0.0
                        return
                    end
                    direction = ((Math.atan2(dy, dx)) * 180 / Math::PI)
                    if ("AddForceTowardPosition" == type)
                        @state.eventForces.add(aimed, direction, self.number(parameters[3]))
                    else
                        current = aimed.gdObject.Angle()
                        speed = (self.number(parameters[3])).abs
                        limit = (speed == 0.0 ? 180 : speed * @util.TimeDelta())
                        turn = Math.IEEEremainder(direction - current, 360)
                        aimed.gdObject.setAngle(((((current + (-limit).java_max((limit).java_min(turn))).java_round).to_i + 32768) % 65536 - 32768), aimed)
                    end
                    return
            when "AddForceAL"
                    @state.eventForces.add(self.target(parameters[0]), self.number(parameters[1]), self.number(parameters[2]))
                    return
            when "ClearForces", "Arreter"
                    @state.eventForces.stop(self.target(parameters[0]))
                    return
            when "SetNumberVariable"
                    if self.hasBehaviorField(parameters[0])
                        self.assign(self.target("Object").gdObject, self.fieldPath(parameters[0]), parameters[1], parameters[2])
                        return
                    end
                    self.assign(parameters[0], parameters[1], parameters[2])
                    return
            when "SetBooleanVariable"
                    if self.hasBehaviorField(parameters[0])
                        @variables.set(self.target("Object").gdObject, self.fieldPath(parameters[0]), self.truth(parameters[1]))
                        return
                    end
                    
            when "SetStringVariable"
                    if !(self.hasBehaviorField(parameters[0])) && ("=" == parameters[1])
                        @variables.set(@scene, self.indexedPath(parameters[0]), self.text(parameters[2]))
                        return
                    end
                    if self.hasBehaviorField(parameters[0])
                        prefix = (("+" == parameters[1]) ? (self.behaviorField(parameters[0])).java_text : "")
                        @variables.set(self.target("Object").gdObject, self.fieldPath(parameters[0]), (prefix).java_text + (self.text(parameters[2])).java_text)
                        return
                    end
                    
            when "SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "PlaySound"
                    @game.playExtensionSound(parameters[1])
                    return
            when "SetZOrder", "VariableRemoveChild"
                    operation = (("CopyArgumentToVariable" == type) ? "CopyArgumentToVariable2" : type)
                    copyOut = (type == "CopyVariableToArgument") || (type == "CopyVariableToArgument2")
                    operands = (copyOut ? [parameters[0], self.indexedPath(parameters[1])] : parameters)
                    instruction = GDInstruction.new(@scene, @game, Array.new(0, nil), operation, false, operands)
                    instruction.arguments.putAll(@arguments)
                    instruction.execute()
                    return
            when "ResetTimer"
                    @state.resetTimer(self.text(parameters[1]))
                    return
            when "RemoveTimer"
                    @state.removeTimer(self.text(parameters[1]))
                    return
            when "ModVarGlobal"
                    self.assign(@game, self.indexedPath(parameters[0]), parameters[1], parameters[2])
                    return
            when "ModVarGlobalTxt"
                    begin
                        path = self.indexedPath(parameters[0])
                        before = (("+" == parameters[1]) && @variables.has(@game, path) ? @variables.get(@game, path).to_s : "")
                        @variables.set(@game, path, (before).java_text + (self.text(parameters[2])).java_text)
                        return
                    end
            when "SetGlobalVariableAsBoolean"
                    @variables.set(@game, self.indexedPath(parameters[0]), self.truth(parameters[1]))
                    return
            when "ResetObjectTimer"
                    @state.resetObjectTimer(self.target(parameters[0]), self.text(parameters[1]))
                    return
            when "RemoveObjectTimer"
                    @state.removeObjectTimer(self.target(parameters[0]), self.text(parameters[1]))
                    return
            when "SetReturnBoolean"
                    @returned = self.truth(parameters[0])
                    @hasReturn = true
                    return
            when "SetReturnString"
                    @returned = self.text(parameters[0])
                    @hasReturn = true
                    return
            when "EnableEffect", "SetEffectStringParameter"
                    effect = GDInstruction.new(@scene, @game, Array.new(0, nil), type, false, parameters)
                    effect.arguments.putAll(@arguments)
                    effect.execute()
                    return
            when "SetSceneVariableAsBoolean"
                    @variables.set(@scene, self.indexedPath(parameters[0]), self.truth(parameters[1]))
                    return
            when "Create"
                    name = parameters[1]
                    if !(@factories.containsKey(name))
                        raise ::Java::Lang::IllegalArgumentException.new("No creation binding for " + (name).java_text)
                    end
                    created = @factories.get(name).create(@state, (self.number(parameters[2])).java_d2i, (self.number(parameters[3])).java_d2i, self.text(parameters[4]))
                    self.layers(name).add(created)
                    self.select(name, created)
                    return
            when "ChangeWidth", "ChangeHeight"
                    target = self.target(parameters[0])
                    size = (self.number(parameters[2])).java_d2i
                    if !(("=" == parameters[1]))
                        raise ::Java::Lang::UnsupportedOperationException.new((type).java_text + " " + (parameters[1]).java_text)
                    end
                    target.gdObject.updateSize(((type == "ChangeWidth") ? size : target.gdObject.width), ((type == "ChangeHeight") ? size : target.gdObject.height))
                    target.updateSize()
                    return
            when "Delete"
                    (self.layers(parameters[0])).java_for_each do |anyType|
                        if !(anyType.isDestroyed())
                            anyType.setDestroyed(true)
                        end
                    end
                    self.layers(parameters[0]).clear()
                    if ("Object" == parameters[0]) && @arguments.containsKey("Behavior")
                        @receiverDeleted = true
                    end
                    @arguments.remove(parameters[0])
                    return
            when "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey"
                    @state.topDown.control(self.target(parameters[0]), type[(type.index("::Simulate") || -1) + 10...((((type.length - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                    return
            when "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey"
                    @state.platforms.control(self.target(parameters[0]), (type.end_with?("RightKey") ? "Right" : "Left"))
                    return
            when "PlatformBehavior::MaxSpeed"
                    @state.platforms.setMaximumSpeed(self.target(parameters[0]), self.number(parameters[3]))
                    return
            when "PlatformBehavior::IgnoreDefaultControls"
                    @state.platforms.ignoreControls(self.target(parameters[0]), self.truth(parameters[2]))
                    return
            when "PlatformBehavior::ChangePlatformType"
                    @state.platforms.jumpThrough(self.target(parameters[0]), ("Jumpthru" == self.text(parameters[2])))
                    return
            when "SetBooleanObjectVariable", "SetObjectVariableAsBoolean"
                    @variables.set(self.target(parameters[0]).gdObject, parameters[1], self.truth(parameters[2]))
                    return
            when "SeparateFromObjects"
                    (self.layers(parameters[1])).java_for_each do |other|
                        self.separate(self.target(parameters[0]), other)
                    end
                    return
            when "SetStringObjectVariable"
                    ownerLayer = self.target(parameters[0])
                    fieldName = self.indexedPath(parameters[1])
                    prefix = (("+" == parameters[2]) && @variables.has(ownerLayer.gdObject, fieldName) ? (@variables.get(ownerLayer.gdObject, fieldName)).java_text : "")
                    @variables.set(ownerLayer.gdObject, fieldName, (prefix).java_text + (self.text(parameters[3])).java_text)
                    return
            when "SetNumberObjectVariable", "ModVarObjet"
                    self.assign(self.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3])
                    return
            else
                    
            end
            if type.start_with?("PrimitiveDrawing::")
                self.draw(type["PrimitiveDrawing::".length..], parameters)
                return
            end
            if (type == "Montre") || (type == "Cache") || (type == "Show") || (type == "Hide")
                self.target(parameters[0]).setVisible((type == "Montre") || (type == "Show"))
                return
            end
            separator = type.lastIndexOf("::")
            if separator > 0
                member = type[((((separator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
                if member.start_with?("SetProperty") && parameters.length == 3
                    behavior = (@arguments.getOrDefault(parameters[1], parameters[1])).java_text
                    path = self.propertyPath(behavior, member["SetProperty".length..])
                    @variables.set(self.target(parameters[0]).gdObject, path, self.truth(parameters[2]))
                    return
                end
                if member.start_with?("SetProperty") && parameters.length == 4
                    behavior = (@arguments.getOrDefault(parameters[1], parameters[1])).java_text
                    path = self.propertyPath(behavior, member["SetProperty".length..])
                    owner = self.target(parameters[0]).gdObject
                    if @variables.get(owner, path).is_a?(String)
                        @variables.set(owner, path, self.text(parameters[3]))
                    else
                        self.assign(owner, path, parameters[2], parameters[3])
                    end
                    return
                end
                if parameters.length >= 4 && parameters[2].equals("=")
                    node = @game.extensionNode(type.gsub("::", "__") + "GDNode", @registry)
                    objects = [self, self.target(parameters[0]), parameters[1], (self.number(parameters[3])).java_text]
                    node.processExtensionParams(objects, (Array.new(4, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(4, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(4, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
                    return
                end
            end
            if type.start_with?((@extension).java_text + "::")
                self.dispatch(type, parameters)
                return
            end
            raise ::Java::Lang::UnsupportedOperationException.new("Extension action " + (type).java_text)
        end
        java_overload :action, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::String))))) end
        

        # throws Exception
        def setResult(expression)
            @result = self.number(expression)
        end
        java_overload :setResult, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    end

    def jfields_org_allbinary_game_canvas_GDExtensionExpression
        @game = nil unless instance_variable_defined?(:@game)
        @registry = nil unless instance_variable_defined?(:@registry)
        @names = nil unless instance_variable_defined?(:@names)
        @result = 0
    end
    

    def initialize(id, game, registry, names)
        super(id)
        jfields_org_allbinary_game_canvas_GDExtensionExpression
        @game = game
        @names = names
        @registry = registry
    end
    

    def processExtensionParams(objects, ints, longs, floats)
        frame = Frame.new(GDSceneGlobals.current(), @game, @registry)
        if !(objects).equal?(nil) && objects.length > 0 && objects[0].is_a?(::Java::Util::HashMap)
            ((objects[0]).entrySet()).java_for_each do |entry|
                if entry.getValue().is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                    frame.bind((entry.getKey()).java_text, entry.getValue())
                end
            end
        end
        i = 1
        while i < @names.length
            if !(objects).equal?(nil) && i < objects.length && objects[i] != nil
                frame.bind(@names[i], objects[i])
            elsif !(ints).equal?(nil) && i < ints.length
                frame.bind(@names[i], ints[i])
            end
            i += 1
        end
        begin
            if !(objects).equal?(nil) && objects.length > 0 && objects[0].is_a?(Array)
                jfaN67119 = objects[0]
                jfiN67119 = 0
                while jfiN67119 < jfaN67119.length
                    entry = jfaN67119[jfiN67119]
                    jfiN67119 += 1
                    frame.defaultValue(entry[0], entry[1], entry[2])
                end
            end
            self.evaluate(frame)
            @result = (frame.hasReturn ? frame.returned : (frame.result).java_text)
            return true
        rescue StandardError => problem
            raise ::Java::Lang::IllegalStateException.new(problem)
        end
    end
    java_overload :processExtensionParams, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || true))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].instance_variable_get(:@java_component) || :J) == :J && (java_overload_args[2].empty? || java_overload_args[2][0].is_a?(::Integer)))) && (java_overload_args[3].nil? || (java_overload_args[3].is_a?(::Array) && (java_overload_args[3].instance_variable_get(:@java_component) || :F) == :F && (java_overload_args[3].empty? || java_overload_args[3][0].is_a?(::Numeric)))) end
    

    # throws Exception
    def applyTo(caller, layer, defaults)
        args = Array.new(@names.length, nil)
        args[0] = defaults
        args[1] = layer
        args[2] = caller.p(1)
        i = 3
        while i < args.length
            argument = caller.p(((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if self.numericParameter(i)
                args[i] = (caller.n(((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_text
            else
                args[i] = argument
            end
            i += 1
        end
        self.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
    end
    java_overload :applyTo, 3, -> { [GDInstruction, ::Org::Allbinary::Game::Layer::GDGameLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDInstruction)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::Array))))) end
    

    # throws Exception
    def processBehavior(scene, params, types, index, picks, *factories)
        frame = Frame.new(scene, @game, @registry)
        layers = ::Java::Util::ArrayList.new()
        frame.context = picks
        frame.collect(params[0], layers)
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if index >= 0 && i != index
                i += 1; next
            end
            if picks.length > 0 && !(GDExtensionExpression.contains(picks, layer)) && GDExtensionExpression.hasSelection(picks, layers)
                i += 1; next
            end
            args = Array.new(@names.length, nil)
            args[1] = layer
            p = 1
            while p < types.length && p < params.length
                if (("objectListOrEmptyIfJustDeclared" == types[p]) || ("objectList" == types[p])) && factories.length > 0
                    args[p + 1] = factories[0]
                elsif ("expression" == types[p])
                    args[p + 1] = (frame.number(params[p])).java_text
                else
                    args[p + 1] = frame.text(params[p])
                end
                p = ((((p + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if args.length == ((((types.length + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && ("Value" == @names[@names.length - 1]) && params.length > types.length
                valueIndex = (("=" == params[types.length - 1]) ? types.length : ((((types.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if valueIndex < params.length
                    args[args.length - 1] = frame.number(params[valueIndex])
                end
            end
            self.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            i += 1
        end
        return true
    end
    

    def self.contains(picks, layer)
        jfaN70271 = picks
        jfiN70271 = 0
        while jfiN70271 < jfaN70271.length
            picked = jfaN70271[jfiN70271]
            jfiN70271 += 1
            if picked == layer
                return true
            end
        end
        return false
    end
    

    def self.hasSelection(picks, layers)
        jfaN70454 = picks
        jfiN70454 = 0
        while jfiN70454 < jfaN70454.length
            picked = jfaN70454[jfiN70454]
            jfiN70454 += 1
            if layers.contains(picked)
                return true
            end
        end
        return false
    end
    

    # throws Exception
    def initializeBehavior(layers, behavior, defaults)
        variables = GDSceneGlobals.current().instructions.variables
        initialized = "__behavior." + (behavior).java_text + ".__initialized"
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if variables.has(layer.gdObject, initialized)
                i += 1; next
            end
            parameters = [defaults, layer, behavior]
            self.processExtensionParams(parameters, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(3, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            variables.set(layer.gdObject, initialized, true)
            i += 1
        end
    end
    java_overload :initializeBehavior, 3, -> { [::Org::Allbinary::Util::BasicArrayList, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::Array))))) end
    

    def stepBehavior(layers, behavior, defaults)
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if !(GDSceneGlobals.current().instructions.enabled(layer, behavior))
                i += 1; next
            end
            parameters = [defaults, layer, behavior]
            self.processExtensionParams(parameters, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(3, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            i += 1
        end
    end
    java_overload :stepBehavior, 3, -> { [::Org::Allbinary::Util::BasicArrayList, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::Array))))) end
    

    def operatorGetter()
        return ""
    end
    java_overload :operatorGetter, 0
    

    def numericParameter(position)
        return false
    end
    java_overload :numericParameter, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def evaluate(frame)
        raise ::Java::Lang::UnsupportedOperationException.new("Missing expression body")
    end
    java_overload :evaluate, 1, -> { [Frame] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(Frame)) end
    

    def getReturnValue()
        return @result
    end
    java_overload :getReturnValue, 0
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDGlobals, "org/allbinary/game/canvas/GDGlobals" unless const_defined?(:GDGlobals, false)
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionVariables, "org/allbinary/game/canvas/GDInstructionVariables" unless const_defined?(:GDInstructionVariables, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDShadowClones, "org/allbinary/game/canvas/GDShadowClones" unless const_defined?(:GDShadowClones, false)
require "java/lang/System"

end; end; end; end

