# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "java/lang/reflect/Array"
# require "java/lang/reflect/Field"
# require "java/lang/reflect/Modifier"
# require "java/util/Map"
require "org/allbinary/game/canvas/GDInstructionOperands"

module ::Org; module Allbinary; module Game; module Canvas

# One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
class GDInstruction < GDInstructionOperands
    attr_accessor :type, :parameters, :inverted, :channels, :creationBindings, :orbitDefaults, :namedObjects, :dungeonImages, :sliceImages, :recolorImages, :recolorNames, :targetCollision, :maskAnchorX, :maskAnchorY, :collisionContext, :createSource, :collisionActionOffset, :choiceBounds, :choiceName, :selectionBoxes, :boxColor, :drawingStyle, :roomView, :initialMotionSetting, :floodTiles, :bubble, :bubbleText, :bubbleInitial, :resultNode, :saveBindings, :sceneConditionArguments, :noticeDistance, :noticeSeconds, :directoryResult, :testerControls, :testerWidth, :testerHeight, :testerSceneWidth, :testerSceneHeight, :absorptionSource, :absorptionTarget, :numberFilters, :stringFilters, :captionFilters, :behaviorExpressions, :behaviorAction, :behaviorDefaults, :accumulatedForce, :healthDefaults, :swipeSeconds, :swipeDistance, :pointerFilter, :buttonFilter, :buttonInverted, :originX, :originY, :objectSlot, :createdOrbitTarget, :fieldCellWidth, :fieldCellHeight, :newestStackMember, :platformCollisionSelection, :collisionSlot, :iteratedCollisionTarget, :pairSelection, :movingPair, :pairFrame, :previousPairX, :previousPairY, :unlinkOnDelete, :cameraPointer, :previousPointerX, :previousPointerY, :distanceTargets, :spawnTarget, :rayMasks
    class RayMask
        attr_accessor :name, :animation, :polygons

        def jfields_org_allbinary_game_canvas_GDInstruction_RayMask
            @name = nil unless instance_variable_defined?(:@name)
            @animation = 0 unless instance_variable_defined?(:@animation)
            @polygons = nil unless instance_variable_defined?(:@polygons)
        end
        

        def initialize(name, animation, polygons)
            jfields_org_allbinary_game_canvas_GDInstruction_RayMask
            @name = name
            @animation = animation
            @polygons = polygons
        end
    end

    def jfields_org_allbinary_game_canvas_GDInstruction
        @type = nil unless instance_variable_defined?(:@type)
        @parameters = nil unless instance_variable_defined?(:@parameters)
        @inverted = false unless instance_variable_defined?(:@inverted)
        @channels = nil unless instance_variable_defined?(:@channels)
        @creationBindings = ::Java::Util::ArrayList.new()
        @orbitDefaults = NO_ORBIT
        @namedObjects = ::Java::Util::HashMap.new()
        @dungeonImages = ::Java::Util::HashMap.new()
        @sliceImages = ::Java::Util::HashMap.new()
        @recolorImages = NO_RECOLOR_IMAGES
        @recolorNames = NO_RECOLOR_NAMES
        @targetCollision = -1
        @maskAnchorX = 0.0 unless instance_variable_defined?(:@maskAnchorX)
        @maskAnchorY = 0.0 unless instance_variable_defined?(:@maskAnchorY)
        @collisionContext = NO_PICK
        @createSource = NO_PICK
        @collisionActionOffset = -1
        @choiceBounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @choiceName = ""
        @selectionBoxes = Array.new(0, nil)
        @boxColor = 0 unless instance_variable_defined?(:@boxColor)
        @drawingStyle = false unless instance_variable_defined?(:@drawingStyle)
        @roomView = false unless instance_variable_defined?(:@roomView)
        @initialMotionSetting = 0.0 unless instance_variable_defined?(:@initialMotionSetting)
        @floodTiles = Array.new(0, nil)
        @bubble = ::Org::Allbinary::Game::Layer::GDChatBubble::NONE
        @bubbleText = Array.new(0, nil)
        @bubbleInitial = Array.new(0, nil)
        @resultNode = -1
        @saveBindings = NO_SAVE_BINDINGS
        @sceneConditionArguments = -1
        @noticeDistance = 0.0 unless instance_variable_defined?(:@noticeDistance)
        @noticeSeconds = 0.0 unless instance_variable_defined?(:@noticeSeconds)
        @directoryResult = ""
        @testerControls = NO_TESTER_CONTROLS
        @testerWidth = 0 unless instance_variable_defined?(:@testerWidth)
        @testerHeight = 0 unless instance_variable_defined?(:@testerHeight)
        @testerSceneWidth = 0 unless instance_variable_defined?(:@testerSceneWidth)
        @testerSceneHeight = 0 unless instance_variable_defined?(:@testerSceneHeight)
        @absorptionSource = -1
        @absorptionTarget = -1
        @numberFilters = ::Java::Util::ArrayList.new()
        @stringFilters = ::Java::Util::ArrayList.new()
        @captionFilters = ::Java::Util::ArrayList.new()
        @behaviorExpressions = ::Java::Util::HashMap.new()
        @behaviorAction = false unless instance_variable_defined?(:@behaviorAction)
        @behaviorDefaults = NO_DEFAULTS
        @accumulatedForce = false unless instance_variable_defined?(:@accumulatedForce)
        @healthDefaults = NO_HEALTH_DEFAULTS
        @swipeSeconds = 0.0 unless instance_variable_defined?(:@swipeSeconds)
        @swipeDistance = 0.0 unless instance_variable_defined?(:@swipeDistance)
        @pointerFilter = false unless instance_variable_defined?(:@pointerFilter)
        @buttonFilter = ""
        @buttonInverted = false unless instance_variable_defined?(:@buttonInverted)
        @originX = 0.0 unless instance_variable_defined?(:@originX)
        @originY = 0.0 unless instance_variable_defined?(:@originY)
        @objectSlot = -1
        @createdOrbitTarget = false unless instance_variable_defined?(:@createdOrbitTarget)
        @fieldCellWidth = 0 unless instance_variable_defined?(:@fieldCellWidth)
        @fieldCellHeight = 0 unless instance_variable_defined?(:@fieldCellHeight)
        @newestStackMember = false unless instance_variable_defined?(:@newestStackMember)
        @platformCollisionSelection = false unless instance_variable_defined?(:@platformCollisionSelection)
        @collisionSlot = -1
        @iteratedCollisionTarget = false unless instance_variable_defined?(:@iteratedCollisionTarget)
        @pairSelection = false unless instance_variable_defined?(:@pairSelection)
        @movingPair = false unless instance_variable_defined?(:@movingPair)
        @pairFrame = -1
        @previousPairX = 0 unless instance_variable_defined?(:@previousPairX)
        @previousPairY = 0 unless instance_variable_defined?(:@previousPairY)
        @unlinkOnDelete = false unless instance_variable_defined?(:@unlinkOnDelete)
        @cameraPointer = -1
        @previousPointerX = 0 unless instance_variable_defined?(:@previousPointerX)
        @previousPointerY = 0 unless instance_variable_defined?(:@previousPointerY)
        @distanceTargets = false unless instance_variable_defined?(:@distanceTargets)
        @spawnTarget = Array.new(1, nil)
        @rayMasks = NO_MASKS
    end
    

    def initialize(scene, game, channels, type, inverted, parameters)
        super(scene, game)
        jfields_org_allbinary_game_canvas_GDInstruction
        @type = type
        if ("DialogueTree::KeyPressed" == type) || ("DialogueTree::KeyReleased" == type) || ("KeyFromTextPressed" == type) || ("KeyFromTextReleased" == type) || ("AnyKeyPressed" == type) || ("AnyKeyReleased" == type)
            GDGameInputProcessor.registerLetterInput(scene)
        end
        @inverted = inverted
        @channels = channels
        @parameters = parameters
    end
    

    def withDungeonObject(name, image, binding)
        @dungeonImages.put(name, image)
        return self.withNamedObject(name, binding)
    end
    java_overload :withDungeonObject, 3, -> { [nil, nil, GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(GDExtensionObjectList)) end
    

    def withRecolorFrames(names)
        @recolorNames = names
        return self
    end
    java_overload :withRecolorFrames, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::Array))))) end
    

    # throws Exception
    def recolor(layer)
        if @recolorImages.length == 0
            if @recolorNames.length == 0
                raise ::Java::Lang::IllegalStateException.new("Missing Recolorizer frames " + (layer.gdObject.name).java_text)
            end
            images = Array.new(@recolorNames.length, nil)
            i = 0
            while i < @recolorNames.length
                names = @recolorNames[i]
                if names.length == 0
                    raise ::Java::Lang::IllegalStateException.new("Empty Recolorizer animation " + (i).to_s)
                end
                images[i] = Array.new(names.length, nil)
                j = 0
                while j < names.length
                    images[i][j] = @state.worldImage(names[j])[0]
                    j += 1
                end
                i += 1
            end
            @recolorImages = images
        end
        from = GDInstruction.tintColor(self.s(2))
        to = (self.p(3).contains("RandomColor::") ? @util.Random(0xffffff) : GDInstruction.tintColor(self.s(3)))
        layer.recolorizer = GDRecolorizer.new(layer.recolorizer, @recolorImages, GDRecolorizer::Rule.new(from, to, self.n(4), self.n(5), self.n(6)))
    end
    java_overload :recolor, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    def withSliceSource(name, resource)
        @sliceImages.put(name, resource)
        return self
    end
    java_overload :withSliceSource, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    # throws Exception
    def sliceObjects(picked)
        factory = @namedObjects.get(self.p(2))
        if factory == nil
            return false
        end
        self.collect(self.p(1), @selection)
        if @selection.isEmpty()
            return false
        end
        source = self.sourceLayer(@selection)
        if source == nil || !(source.isVisible())
            return false
        end
        path = @sliceImages.get(source.gdObject.name)
        if path == nil || path.empty?
            return false
        end
        image = ::Org::Allbinary::Game::Layer::GDWorldImage.load(path)
        width = source.gdObject.width
        height = source.gdObject.height
        columns = [1, (self.n(3)).java_d2i].max
        rows = [1, (self.n((self.p(6).isEmpty() ? 4 : 6))).java_d2i].max
        dx = [1, ((width).to_f / (columns).to_f).java_round_i].max
        dy = [1, ((height).to_f / (rows).to_f).java_round_i].max
        pixels = (Array.new(image.getWidth() * image.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
        surface = [::Org::Allbinary::Game::Layer::GDWorldImage.new(::Javax::Microedition::Lcdui::Image.createRGBImage([(0xffffffff - 0x100000000)], 1, 1, true))]
        created = false
        y = 0
        while y < height
            h = [((((height - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dy].min
            scan = ((((((y + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * image.getHeight()).java_div(height) * image.getWidth()
            x = 0
            while x < width
                w = [((((width - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dx].min
                pixel = pixels[scan + ((((((x + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * image.getWidth()).java_div(width)]
                if (((pixel) & 0xFFFFFFFF) >> ((24) & 31)) == 0
                    x = ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                part = factory.create(@state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName)
                part.gdObject.updateSize(w, h)
                part.updateSize()
                part.worldImage = surface
                part.gdObject.basicColor = @util.createTint(pixel)
                part.setBasicColor(part.gdObject.basicColor)
                part.linkedGDGameLayerList.add(source)
                source.linkedGDGameLayerList.add(part)
                self.pick(picked, part)
                created = true
                x = ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            y = ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return created
    end
    java_overload :sliceObjects, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withNamedObject(name, binding)
        @namedObjects.put(name, binding)
        return self
    end
    java_overload :withNamedObject, 2, -> { [nil, GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(GDExtensionObjectList)) end
    

    def withMaskAnchor(x, y)
        x = x.to_f
        y = y.to_f
        @maskAnchorX = x
        @maskAnchorY = y
        return self
    end
    java_overload :withMaskAnchor, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def withCreateSource(context)
        @createSource = context
        return self
    end
    java_overload :withCreateSource, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withCollisionActionContext(context, secondOffset)
        @collisionContext = context
        @collisionActionOffset = secondOffset
        return self
    end
    java_overload :withCollisionActionContext, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && java_overload_args[1].is_a?(::Integer) end
    

    def withCollisionTargets(node, context)
        @targetCollision = node
        @collisionContext = context
        return self
    end
    java_overload :withCollisionTargets, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    def withChoices(name, bounds)
        @choiceName = name
        @choiceBounds = bounds
        return self
    end
    java_overload :withChoices, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) end
    

    def withDrawingStyle()
        @drawingStyle = true
        return self
    end
    java_overload :withDrawingStyle, 0
    

    def withSelectionBox(binding, color)
        @selectionBoxes = [binding]
        @boxColor = color
        return self
    end
    java_overload :withSelectionBox, 2, -> { [GDExtensionObjectList, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def gridCell()
        snap = (@type == "TileMapTools::SnapOnTile")
        remove = (@type == "TileMapTools::RemoveTileAtObject")
        cursorIndex = (snap || remove ? 1 : 3)
        self.collect(self.p(cursorIndex), @selection)
        maps = ::Java::Util::ArrayList.new()
        self.collect(self.p(((((cursorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), maps)
        if maps.isEmpty() || @selection.isEmpty()
            return false
        end
        map = maps.get(0)
        cursor = self.sourceLayer(@selection)
        cell = map.grid.at(map, cursor)
        if snap
            map.grid.snap(map, cursor, cell)
        elsif remove
            map.grid.set(map, cell, -1)
        elsif (@type == "TileMapTools::TileIdAtObject")
            return @inverted != (cell >= 0 && self.matches(map.grid.id(cell), 1))
        else
            map.grid.set(map, cell, (self.adjusted(map.grid.id(cell), 1)).java_d2i)
        end
        return true
    end
    java_overload :gridCell, 0
    

    def withMotionSetting(initial)
        initial = initial.to_f
        @initialMotionSetting = initial
        return self
    end
    java_overload :withMotionSetting, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def withRoomView()
        @roomView = true
        return self
    end
    java_overload :withRoomView, 0
    

    def withFloodTiles(tiles)
        @floodTiles = [tiles]
        return self
    end
    java_overload :withFloodTiles, 1, -> { [GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) end
    

    def withBubbleText(binding, initial)
        count = @bubbleText.length
        labels = Array.new(((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        initialValues = Array.new(((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        ::Java::Lang::System.arraycopy(@bubbleText, 0, labels, 0, count)
        ::Java::Lang::System.arraycopy(@bubbleInitial, 0, initialValues, 0, count)
        labels[count] = binding
        initialValues[count] = initial
        @bubbleText = labels
        @bubbleInitial = initialValues
        return self
    end
    java_overload :withBubbleText, 2, -> { [GDExtensionObjectList, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def withBubbleColor(background, tag)
        @bubble = ::Org::Allbinary::Game::Layer::GDChatBubble.new(background, tag)
        return self
    end
    java_overload :withBubbleColor, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    # throws Exception
    def bubbleString(index)
        if index >= @bubbleText.length
            return ""
        end
        label = @bubbleText[index]
        if label.instances.size() == 0
            layer = label.create(@state, 0, 0, self.s(5))
            layer.setText(@bubbleInitial[index])
        end
        layer = label.instances.get(0)
        if index == 0
            layer.chatBubble = @bubble
        else
            @bubble.nameLayer(layer)
            layer.gdObject.setX(-layer.gdObject.width - 32)
            layer.updatePosition()
        end
        return layer.Text()
    end
    java_overload :bubbleString, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def withSatellite(binding)
        @creationBindings.add(binding)
        return self
    end
    java_overload :withSatellite, 1, -> { [GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) end
    

    def withOrbit(quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap)
        quantity = quantity.to_f
        speed = speed.to_f
        radiusX = radiusX.to_f
        radiusY = radiusY.to_f
        spin = spin.to_f
        offset = offset.to_f
        depth = depth.to_f
        defaults = GDInstructionState::Orbit.new()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = (depth).java_d2i
        defaults.fillGap = fillGap
        @orbitDefaults = defaults
        return self
    end
    java_overload :withOrbit, 8, -> { [nil, nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric) && java_overload_args[3].is_a?(::Numeric) && java_overload_args[4].is_a?(::Numeric) && java_overload_args[5].is_a?(::Numeric) && java_overload_args[6].is_a?(::Numeric) && (java_overload_args[7] == true || java_overload_args[7] == false) end
    

    # throws Exception
    def orbit(layer)
        if !(@state.orbits.containsKey(layer))
            @state.orbits.put(layer, ::Java::Util::HashMap.new())
        end
        behaviors = @state.orbits.get(layer)
        name = self.p(1)
        if !(behaviors.containsKey(name))
            defaults = @orbitDefaults
            initial = GDInstructionState::Orbit.new()
            initial.quantity = defaults.quantity
            initial.speed = defaults.speed
            initial.radiusX = defaults.radiusX
            initial.radiusY = defaults.radiusY
            initial.spin = defaults.spin
            initial.angle = defaults.angle
            initial.depth = defaults.depth
            initial.fillGap = defaults.fillGap
            behaviors.put(name, initial)
        end
        orbit = behaviors.get(name)
        case @type[@type.lastIndexOf("::") + 2..]
        when "SetRadiusX"
                orbit.radiusX = self.adjusted(orbit.radiusX, 2)
                
        when "SetRadiusY"
                orbit.radiusY = self.adjusted(orbit.radiusY, 2)
                
        when "SetQuantity"
                orbit.quantity = self.adjusted(orbit.quantity, 2)
                
        when "SetOrbitAngularSpeed"
                orbit.speed = self.adjusted(orbit.speed, 2)
                
        when "SetSpiningSpeed"
                orbit.spin = self.adjusted(orbit.spin, 2)
                
        when "AnimateOrbitingObjects"
                if !(@creationBindings.isEmpty())
                    orbit.animate(@state, layer, @creationBindings.get(0), @util.TimeDelta())
                end
                
        else
                raise ::Java::Lang::IllegalArgumentException.new(@type)
        end
    end
    java_overload :orbit, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    def withJoystick(binding)
        @creationBindings.add(binding)
        return self
    end
    java_overload :withJoystick, 1, -> { [GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) end
    

    def withPoint(x, y)
        @pointOffsetX = x
        @pointOffsetY = y
        return self
    end
    java_overload :withPoint, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def withInstanceFilters(outputNode, inputs)
        if outputNode >= 0
            @resultNode = outputNode
        end
        if @instanceFilters.length == 0
            @instanceFilters = inputs
        elsif inputs.length > 0
            combined = (Array.new(((((@instanceFilters.length + inputs.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            ::Java::Lang::System.arraycopy(@instanceFilters, 0, combined, 0, @instanceFilters.length)
            ::Java::Lang::System.arraycopy(inputs, 0, combined, @instanceFilters.length, inputs.length)
            @instanceFilters = combined
        end
        return self
    end
    java_overload :withInstanceFilters, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) end
    

    def withPositionFilter(target, horizontal, op, threshold, inverted)
        self.addPositionFilter(target, horizontal, op, threshold, inverted)
        return self
    end
    java_overload :withPositionFilter, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::String)) && (java_overload_args[4] == true || java_overload_args[4] == false) end
    

    def parameterCount()
        return @parameters.length
    end
    java_overload :parameterCount, 0
    

    def p(index)
        value = (index < @parameters.length ? @parameters[index] : "")
        if value.empty? && index < @behaviorDefaults.length
            return @behaviorDefaults[index]
        end
        return value
    end
    java_overload :p, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def n(index)
        return self.number(self.p(index))
    end
    java_overload :n, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def s(index)
        expression = self.p(index)
        if (expression.start_with?("ObjectVarToJSON(") || expression.start_with?("this.gdUtil.ObjectVarToJSON(")) && expression.end_with?(")")
            comma = expression.indexOf(",")
            if comma > 0
                source = self.structurePath(expression[expression.indexOf("(") + 1...comma])
                path = self.structurePath(expression[((((comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                layers = ::Java::Util::ArrayList.new()
                self.collect(source, layers)
                if layers.isEmpty()
                    return ""
                end
                anyType = self.sourceLayer(layers).gdObject
                if !(@variables.has(anyType, path))
                    return ""
                end
                wrapper = ::Org::Json::Me::JSONArray.new()
                wrapper.put(self.storageJson(@variables.get(anyType, path)))
                encoded = wrapper.to_s
                return encoded[1...((((encoded.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            end
        end
        return self.text(expression)
    end
    java_overload :s, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def executeAwaited(continuation)
        @state.request(self.s(0), self.s(1), self.s(2), self.s(3), self.p(4), self.p(5), continuation)
        return true
    end
    java_overload :executeAwaited, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    # throws Exception
    def execute_j0()
        return self.execute(-1, NO_PICK)
    end
    

    # throws Exception
    def executeIndex(index)
        return self.execute(index, NO_PICK)
    end
    java_overload :executeIndex, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def executePicked(picked)
        return self.execute(-1, picked)
    end
    java_overload :executePicked, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    # throws Exception
    def executeLinkSource(picked, slot)
        if slot < 0 || slot >= picked.length || picked[slot] == nil || picked[slot].isDestroyed()
            return false
        end
        return self.execute(-1, [picked[slot]])
    end
    java_overload :executeLinkSource, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def linkCreated(created, source)
        if created == nil || source == nil || created.isDestroyed() || source.isDestroyed()
            return false
        end
        GDInstruction.link(created, source)
        return true
    end
    java_overload :linkCreated, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def scaleCreatedText(created)
        @context = NO_PICK
        @selection.clear()
        jfaN82039 = created
        jfiN82039 = 0
        while jfiN82039 < jfaN82039.length
            layer = jfaN82039[jfiN82039]
            jfiN82039 += 1
            if layer != nil && !(layer.isDestroyed())
                @selection.add(layer)
            end
        end
        @selected = 0
        while @selected < @selection.size()
            self.change(@selection.get(@selected))
            @selected += 1
        end
        return !(@selection.isEmpty())
    end
    java_overload :scaleCreatedText, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    # throws Exception
    def executeExtension(names, objects, ints, longs, floats)
        @arguments.clear()
        first = (names.length > 0 && names[0].isEmpty() ? 1 : 0)
        if (@type == "BuiltinAsync::ResolveAsyncEventsFunction")
            if first == 1 && !(objects).equal?(nil) && objects.length > 0 && objects[0].is_a?(::Java::Lang::Runnable)
                (objects[0]).run()
            end
            return true
        end
        i = first
        while i < names.length
            if !(objects).equal?(nil) && i < objects.length && objects[i] != nil
                argument = objects[i]
                if (@type == "CopyArgumentToVariable2") && argument.class.isArray()
                    length = Array.getLength(argument)
                    copy = Array.newInstance(argument.class.getComponentType(), length)
                    ::Java::Lang::System.arraycopy(argument, 0, copy, 0, length)
                    @arguments.put(names[i], copy)
                else
                    @arguments.put(names[i], argument)
                end
            elsif !(ints).equal?(nil) && i < ints.length
                @arguments.put(names[i], ints[i])
            elsif !(floats).equal?(nil) && i < floats.length
                @arguments.put(names[i], floats[i])
            elsif !(longs).equal?(nil) && i < longs.length
                @arguments.put(names[i], longs[i])
            end
            i += 1
        end
        return self.execute()
    end
    java_overload :executeExtension, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::String))))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || true))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[2].empty? || java_overload_args[2][0].is_a?(::Integer)))) && (java_overload_args[3].nil? || (java_overload_args[3].is_a?(::Array) && (java_overload_args[3].instance_variable_get(:@java_component) || :J) == :J && (java_overload_args[3].empty? || java_overload_args[3][0].is_a?(::Integer)))) && (java_overload_args[4].nil? || (java_overload_args[4].is_a?(::Array) && (java_overload_args[4].instance_variable_get(:@java_component) || :F) == :F && (java_overload_args[4].empty? || java_overload_args[4][0].is_a?(::Numeric)))) end
    

    # throws Exception
    def storagePicked(client, layers)
        @context = layers
        begin
            return self.storage(client)
        ensure
            @context = NO_PICK
        end
    end
    java_overload :storagePicked, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    # throws Exception
    def storageExists(client)
        return self.storagePicked(client, NO_PICK)
    end
    java_overload :storageExists, 1, -> { [nil] } do |java_overload_args| true end
    

    def withSavedVariable(name, global)
        if @saveBindings == NO_SAVE_BINDINGS
            @saveBindings = GDSceneSave::Definition.new()
        end
        @saveBindings.variable(name, global)
        return self
    end
    java_overload :withSavedVariable, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) end
    

    def withSavedSprite(name, factory, standard, profiles)
        if @saveBindings == NO_SAVE_BINDINGS
            @saveBindings = GDSceneSave::Definition.new()
        end
        @saveBindings.anyType(name, factory, standard, profiles)
        return self
    end
    java_overload :withSavedSprite, 4, -> { [nil, GDExtensionObjectList, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(GDExtensionObjectList)) && (java_overload_args[2] == true || java_overload_args[2] == false) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::String)) end
    

    # throws Exception
    def storage(client)
        if ("SaveState::CreateGameSaveStateInStorage" == @type) || ("SaveState::RestoreGameSaveStateFromStorage" == @type)
            @state.saves.run(@state, @scene, @game, @saveBindings, self.s(1), self.s(2), ("SaveState::CreateGameSaveStateInStorage" == @type), client)
            return true
        end
        if ("DeleteFichier" == @type)
            @state.deleteStorage(self.s(0), client)
            return true
        end
        cache = (@type == "LoadFile")
        record = @state.load(self.s(0), client, cache)
        if ("GroupExists" == @type)
            current = record
            key = self.s(1)
            while !(current.has(key))
                split = key.indexOf("/")
                if split < 0
                    return false
                end
                group = key[0...split]
                if !(current.has(group)) || !(current.get(group).is_a?(::Org::Json::Me::JSONObject))
                    return false
                end
                current = current.getJSONObject(group)
                key = key[((((split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
            end
            return true
        end
        if ("EcrireFichierExp" == @type)
            @state.storeValue(self.s(0), record, self.s(1), self.n(2), client)
            return true
        end
        if ("EcrireFichierTxt" == @type)
            text = self.p(2)
            serialized = nil
            if (text.start_with?("ToJSON(") || text.start_with?("this.gdUtil.ToJSON(")) && text.end_with?(")")
                path = self.structurePath(text[text.indexOf("(") + 1...((((text.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                serialized = self.storageJson(@variables.get(self.owner(path), path)).to_s
            else
                serialized = self.s(2)
            end
            @state.storeValue(self.s(0), record, self.s(1), serialized, client)
            return true
        end
        return cache || self.readNumber(record, self.s(1))
    end
    java_overload :storage, 1, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    # throws Exception
    def storageJson(value)
        if value == nil
            return 0
        end
        if value.is_a?(Map)
            fields = ::Org::Json::Me::JSONObject.new()
            ((value).entrySet()).java_for_each do |entry|
                fields.put(entry.getKey().to_s, self.storageJson(entry.getValue()))
            end
            return fields
        end
        if value.class.isArray()
            items = ::Org::Json::Me::JSONArray.new()
            index = 0
            while index < Array.getLength(value)
                items.put(self.storageJson(Array.get(value, index)))
                index += 1
            end
            return items
        end
        if value.is_a?(::Org::Allbinary::Game::Configuration::Persistance::GDStructure)
            fields = ::Org::Json::Me::JSONObject.new()
            (value.class.getDeclaredFields()).java_for_each do |field|
                key = field.getName()
                if !(Modifier.isPublic(field.getModifiers())) || Modifier.isStatic(field.getModifiers()) || field.isSynthetic() || (key.end_with?("Index") && @variables.has(value, key[0...((((key.length - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]))
                    next
                end
                if !(key.end_with?("JSONObject")) && !(key.end_with?("JSONArray"))
                    fields.put(key, self.storageJson(field.get(value)))
                end
            end
            (@variables.structureKeys(value, Array.new(0, nil))).java_for_each do |member|
                if !(fields.has(member))
                    fields.put(member, self.storageJson(@variables.get(value, member)))
                end
            end
            return fields
        end
        return value
    end
    java_overload :storageJson, 1, -> { [nil] } do |java_overload_args| true end
    

    # throws Exception
    def readNumber(record, path)
        current = record
        key = path
        while !(current.has(key))
            slash = key.indexOf("/")
            if slash < 0
                return false
            end
            segment = key[0...slash]
            if !(current.has(segment)) || !(current.get(segment).is_a?(::Org::Json::Me::JSONObject))
                return false
            end
            current = current.getJSONObject(segment)
            key = key[((((slash + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
        end
        if current.get(key).is_a?(::Org::Json::Me::JSONObject)
            current = current.getJSONObject(key)
            key = "value"
            if !(current.has(key))
                return false
            end
        end
        value = current.get(key)
        if ("ReadStringFromStorage" == @type) || ("LireFichierTxt" == @type)
            @variables.set(self.owner(self.p(3)), self.p(3), value)
            return true
        end
        if !(value.is_a?(Number)) && !(value.is_a?(String))
            return false
        end
        number = 0.0
        begin
            number = JavaSemanticsText.parse_float(value)
        rescue ::Java::Lang::NumberFormatException => invalid
            return false
        end
        if (number).nan? || (number).infinite?
            return false
        end
        @variables.set(@scene, self.p(3), number)
        return true
    end
    java_overload :readNumber, 2, -> { [::Org::Json::Me::JSONObject, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Json::Me::JSONObject)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def self.copyValue(source)
        if source.is_a?(Map)
            result = ::Java::Util::HashMap.new()
            values = source
            (values.keySet()).java_for_each do |key|
                result.put(key, GDInstruction.copyValue(values.get(key)))
            end
            return result
        end
        if source.is_a?(::Java::Util::ArrayList)
            copy = ::Java::Util::ArrayList.new()
            (source).java_for_each do |child|
                copy.add(GDInstruction.copyValue(child))
            end
            return copy
        end
        if source.class.isArray()
            length = Array.getLength(source)
            component = source.class.getComponentType()
            copy = Array.newInstance(component, length)
            if component.isPrimitive()
                ::Java::Lang::System.arraycopy(source, 0, copy, 0, length)
            else
                i = 0
                while i < length
                    child = Array.get(source, i)
                    if child != nil
                        Array.set(copy, i, GDInstruction.copyValue(child))
                    end
                    i += 1
                end
            end
            return copy
        end
        return source
    end
    

    # throws Exception
    def copyToArgument(argument, source)
        target = @arguments.get(GDInstructionOperands.unquote(argument))
        if target == nil
            return false
        end
        owner = ((@type == "CopyVariableToArgument") ? @scene : self.owner(source))
        if !(@variables.has(owner, source))
            return false
        end
        copy = GDInstruction.copyValue(@variables.get(owner, source))
        if target.is_a?(String)
            path = target
            @variables.set(self.owner(path), path, copy)
            return true
        end
        if target.is_a?(Map) && copy.is_a?(Map)
            destination = target
            destination.clear()
            destination.putAll(copy)
            return true
        end
        if target.is_a?(::Java::Util::ArrayList) && copy.is_a?(::Java::Util::ArrayList)
            destination = target
            destination.clear()
            destination.addAll(copy)
            return true
        end
        if target.class == copy.class && target.class.isArray() && Array.getLength(target) == Array.getLength(copy)
            ::Java::Lang::System.arraycopy(copy, 0, target, 0, Array.getLength(copy))
            return true
        end
        return false
    end
    java_overload :copyToArgument, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    # throws Exception
    def adjusted_j1(original)
        original = original.to_f
        return self.adjusted(original, 2)
    end
    

    # throws Exception
    def adjusted_j2(original, operator)
        original = original.to_f
        delta = self.n(((((operator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        case self.p(operator)
        when "+"
                return original + delta
        when "-"
                return original - delta
        when "*"
                return original * delta
        when "/"
                return (delta == 0.0 ? original : original / delta)
        when "="
                return delta
        else
                raise ::Java::Lang::IllegalArgumentException.new("Audio operator " + (self.p(operator)).java_text)
        end
    end

    def adjusted(*java_overload_args)
        return adjusted_j1(*java_overload_args) if java_overload_args.length == 1
        return adjusted_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method adjusted takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def adjustAudioChannel()
        index = (self.n(1)).java_d2i
        channel = ((("ModPlayingOffsetSoundChannel" == @type) || ("SetSoundChannelPitch" == @type) || ("SetSoundChannelVolume" == @type) ? @game.soundChannels : @game.musicChannels)).get(index)
        if channel == nil
            return false
        end
        if ("ModPitchMusicChannel" == @type) || ("SetSoundChannelPitch" == @type)
            GDGlobals.applyPitch(channel.player, self.adjusted(GDGlobals.pitch(channel)))
        elsif @type.start_with?("ModPlayingOffset")
            position = self.adjusted(channel.player.getMediaTime() / 1000000.0)
            channel.player.setMediaTime((((0).java_max(position) * 1000000.0)).java_d2l)
        else
            music = channel
            volume = (0).java_max((100).java_min(self.adjusted(music.volume + music.volumeFraction)))
            rounded = (((((volume).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if rounded != music.volume
                music.setVolume(rounded)
            end
            music.volume = rounded
            music.volumeFraction = volume - (rounded).to_f
        end
        return true
    end
    java_overload :adjustAudioChannel, 0
    

    # throws Exception
    def toggle(owner, path)
        @variables.set(owner, path, !(true.equals(@variables.get(owner, path))))
    end
    java_overload :toggle, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    # throws Exception
    def matches(left, op)
        left = left.to_f
        return GDInstructionOperands.compare(left, self.p(op), self.n(((((op + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    end
    java_overload :matches, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def readStructure(destination, source)
        (source.keysAsArray()).java_for_each do |key|
            child = key
            value = source.get(child)
            if value.is_a?(::Org::Json::Me::JSONObject) && @variables.has(destination, child)
                nested = @variables.get(destination, child)
                if !(nested.is_a?(String)) && !(nested.is_a?(Number)) && !(nested.is_a?(Object))
                    self.readStructure(nested, value)
                    next
                end
            end
            @variables.set(destination, child, self.jsonValue(value))
        end
    end
    java_overload :readStructure, 2, -> { [nil, ::Org::Json::Me::JSONObject] } do |java_overload_args| true && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Json::Me::JSONObject)) end
    

    # throws Exception
    def jsonValue(item)
        if item == ::Org::Json::Me::JSONObject::NULL
            return ""
        end
        if item.is_a?(::Org::Json::Me::JSONObject)
            structure = ::Java::Util::HashMap.new()
            self.readStructure(structure, item)
            return structure
        end
        if item.is_a?(::Org::Json::Me::JSONArray)
            array = item
            values = Array.new(array.length(), nil)
            i = 0
            while i < array.length()
                values[i] = self.jsonValue(array.get(i))
                i += 1
            end
            return values
        end
        return item
    end
    java_overload :jsonValue, 1, -> { [nil] } do |java_overload_args| true end
    

    # throws Exception
    def followGroup()
        self.collect(self.p(1), @selection)
        if @selection.isEmpty()
            return false
        end
        layerName = @selection.get(0).gdObject.gdLayerName
        left = Float::INFINITY
        top = Float::INFINITY
        right = (-Float::INFINITY)
        bottom = (-Float::INFINITY)
        (@selection).java_for_each do |layer|
            if layer.isDestroyed()
                next
            end
            anyType = layer.gdObject
            left = (left).java_min(GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
            top = (top).java_min(GDInstructionOperands.property(anyType, "BoundingBoxTop"))
            right = (right).java_max(GDInstructionOperands.property(anyType, "BoundingBoxRight"))
            bottom = (bottom).java_max(GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
        end
        if !(Double.isFinite(left))
            return false
        end
        width = right - left + 2.0 * self.n(2)
        height = bottom - top + 2.0 * self.n(3)
        wrapper = (@type == "FollowObjectsWithCamera::FollowObjectsWithCamera")
        maximum = self.n((wrapper ? 5 : 4))
        speed = self.n((wrapper ? 8 : 5))
        ratio = (speed > 0.0 ? speed : 0.05)
        screenWidth = @util.SceneWindowWidth()
        screenHeight = @util.SceneWindowHeight()
        targetZoom = ((maximum == 0.0 ? 1 : maximum)).java_min(((screenWidth).to_f / (1).java_max(width)).java_min((screenHeight).to_f / (1).java_max(height)))
        @variables.set(@scene, "__FollowObjects.CameraWidth", width)
        @variables.set(@scene, "__FollowObjects.CameraHeight", height)
        @variables.set(@scene, "__FollowObjects.CameraZoom", targetZoom)
        @state.easeView(layerName, (left + right - (screenWidth).to_f) / 2.0, (top + bottom - (screenHeight).to_f) / 2.0, targetZoom, ratio)
        return true
    end
    java_overload :followGroup, 0
    

    # throws Exception
    def copyView()
        source = self.s(1)
        destination = self.s(3)
        left = (self.copySetting(5) ? @state.cameraLeft(source) : @state.cameraLeft(destination))
        top = (self.copySetting(6) ? @state.cameraTop(source) : @state.cameraTop(destination))
        @state.centerWorldView(destination, left, top)
        if self.copySetting(7)
            @state.setCameraZoom(destination, @state.cameraZoom(source))
        end
        if self.copySetting(8)
            @state.cameraAngles.put(destination, @state.cameraAngles.getOrDefault(source, 0.0))
        end
        return true
    end
    java_overload :copyView, 0
    

    def copySetting(index)
        flag = self.p(index)
        return flag.empty? || "yes".casecmp?(flag) || "true".casecmp?(flag) || "oui".casecmp?(flag)
    end
    java_overload :copySetting, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def travel(index, picked)
        self.collect(self.p(1), @selection)
        if @selection.isEmpty()
            return false
        end
        @selected = 0
        while @selected < @selection.size()
            actor = @selection.get(@selected)
            if index >= 0 && index != @selected
                @selected += 1; next
            end
            if picked.length > 0 && actor != self.sourceLayerForTravel(picked)
                @selected += 1; next
            end
            if @state.paths.speed(actor) > 0 || @state.paths.found(actor)
                @selected += 1; next
            end
            minimum = ((self.n(3)).abs).java_d2i
            maximum = ((self.n(4)).abs).java_d2i
            distance = @util.RandomInRange((minimum == 0 ? 100 : minimum), (maximum == 0 ? 200 : maximum))
            spread = ((180.0 * (1.0 - self.n(6)))).java_d2i
            direction = ((self.n(5) + @util.RandomInRange(((((-spread) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), spread)) * Math::PI / 180)
            @state.paths.destination(actor, actor.getXP() + ((((((distance).to_f * Math.cos(direction)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), actor.getYP() + ((((((distance).to_f * Math.sin(direction)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @selected += 1
        end
        return true
    end
    java_overload :travel, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    def sourceLayerForTravel(picked)
        jfaN99033 = picked
        jfiN99033 = 0
        while jfiN99033 < jfaN99033.length
            layer = jfaN99033[jfiN99033]
            jfiN99033 += 1
            if layer != nil && @selection.contains(layer)
                return layer
            end
        end
        return @selection.get(@selected)
    end
    java_overload :sourceLayerForTravel, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withSceneCondition(node, count)
        @behaviorExpressions.put(@type, node)
        @sceneConditionArguments = count
        return self
    end
    java_overload :withSceneCondition, 2, -> { [::Org::Allbinary::Game::Layout::GDNode, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDNode)) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def evaluateSceneCondition(index, picked)
        node = @behaviorExpressions.get(@type)
        if @sceneConditionArguments == 0
            node.processExtensionParams(Array.new(1, nil), (Array.new(1, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(1, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(1, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            return @inverted != true.equals(node.getReturnValue())
        end
        self.collect(self.p(1), @selection)
        i = 0
        while i < @selection.size()
            layer = @selection.get(i)
            if index >= 0 && index != i
                i += 1; next
            end
            if picked.length > 0 && self.sourceLayer(@selection) != layer
                i += 1; next
            end
            node.processExtensionParams(["", layer], (Array.new(2, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(2, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(2, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            if true.equals(node.getReturnValue())
                return !(@inverted)
            end
            i += 1
        end
        return @inverted
    end
    java_overload :evaluateSceneCondition, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    def withSettingsClient(client)
        @state.dialogs.bind(client)
        return self
    end
    java_overload :withSettingsClient, 1, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    def withFloatingLabel(distance, seconds)
        distance = distance.to_f
        seconds = seconds.to_f
        @noticeDistance = distance
        @noticeSeconds = seconds
        return self
    end
    java_overload :withFloatingLabel, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def afterDirectoryCreation(result)
        @directoryResult = result
        return self
    end
    java_overload :afterDirectoryCreation, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def transition(start)
        self.collect(self.p(0), @selection)
        matched = false
        (@selection).java_for_each do |layer|
            if layer.isDestroyed()
                next
            end
            if !(start)
                matched |= layer.transition.length != 0 && layer.transition[0].ended()
            elsif layer.transition.length == 0 || layer.transition[0].ended()
                color = self.s(2)
                layer.transition = [GDFlashTransition.new(@state, (color.isEmpty() ? 0 : ::Org::Allbinary::Game::Layer::GDRichText.rgb(color)), self.n(3), self.s(4), self.s(5), (self.p(6).isEmpty() ? 255 : (self.n(6)).java_d2i))]
                matched = true
            end
        end
        return @inverted != matched
    end
    java_overload :transition, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    # throws Exception
    def dialogueBox()
        self.collect(self.p(0), @selection)
        operation = @type[@type.lastIndexOf("::") + 2..]
        frame = @state.frameIndex()
        matches = false
        (@selection).java_for_each do |layer|
            box = layer.dialogueBox
            if box == GDDialogueBox::EMPTY
                next
            end
            box.input(@state, layer)
            case operation
            when "IsOpen"
                    matches |= box.isOpen()
                    next
            when "IsTyping"
                    matches |= box.typing()
                    next
            when "IsWaitingForChoice"
                    matches |= box.waiting()
                    next
            when "WasFinished"
                    matches |= box.finished(frame)
                    next
            when "HasJustAdvanced"
                    matches |= box.advanced(frame)
                    next
            when "WasTypedCharacter"
                    matches |= box.typed(frame)
                    next
            when "WasChoicePicked"
                    matches |= box.chose(frame)
                    next
            when "IsChoicePicked"
                    matches |= box.chose(frame) && box.picked(frame).equals(self.s(1))
                    next
            when "Open"
                    box.open(@state)
                    
            when "Close"
                    box.close(@state)
                    
            when "Clear"
                    box.clear()
                    
            when "SkipTyping"
                    box.skip()
                    
            when "Advance"
                    box.advance(@state)
                    
            when "AddLine", "ShowLine"
                    box.addLine(@state, self.s(1), self.s(2), self.s(3), (operation == "ShowLine"))
                    
            when "AddChoice"
                    box.addChoice(self.s(1), self.s(2))
                    
            when "SetTypingSpeed"
                    box.setSpeed(self.n(1))
                    
            when "SetShouldPauseGame"
                    box.setPause(@state, "yes".casecmp?(self.p(1)) || (self.p(1).to_s.downcase == "true"))
                    
            when "SetShouldShowPortrait"
                    box.setPortrait("yes".casecmp?(self.p(1)) || (self.p(1).to_s.downcase == "true"))
                    
            else
                    return false
            end
            matches = true
        end
        return @inverted != matches
    end
    java_overload :dialogueBox, 0
    

    def withGamepadTester(controls, width, height, sceneWidth, sceneHeight)
        @testerControls = controls
        @testerWidth = width
        @testerHeight = height
        @testerSceneWidth = sceneWidth
        @testerSceneHeight = sceneHeight
        return self
    end
    java_overload :withGamepadTester, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::Array))))) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    # throws Exception
    def weaponHud()
        self.collect(self.p(0), @selection)
        operation = @type[@type.lastIndexOf("::") + 2..]
        matched = false
        (@selection).java_for_each do |layer|
            hud = layer.weaponHud
            if hud == GDWeaponHud::EMPTY
                next
            end
            case operation
            when "WasWeaponChanged"
                    matched |= hud.changed(@state, layer)
                    next
            when "SetSlot"
                    hud.setSlot((self.n(1)).java_d2i, self.s(3), (self.n(5)).java_d2i, (self.n(6)).java_d2i, (self.n(7)).java_d2i, ("yes" == self.p(8)) || (self.p(8).to_s.downcase == "true"))
                    
            when "SelectSlot"
                    hud.select((self.n(1)).java_d2i, @state.frameIndex())
                    
            when "SetAmmo"
                    hud.ammo((self.n(1)).java_d2i, (self.n(2)).java_d2i, (self.n(3)).java_d2i)
                    
            when "SetReloadTimeLeft"
                    hud.reload(self.n(1), self.n(2))
                    
            when "TriggerFireFlash", "TriggerEmptyFlash"
                    hud.flash((::Time.now.to_f * 1000).to_i, (operation == "TriggerEmptyFlash"))
                    
            else
                    return false
            end
            matched = true
        end
        return @inverted != matched
    end
    java_overload :weaponHud, 0
    

    # throws Exception
    def upgradePicker()
        self.collect(self.p(0), @selection)
        operation = @type[@type.lastIndexOf("::") + 2..]
        frame = @state.frameIndex()
        matches = false
        (@selection).java_for_each do |layer|
            picker = layer.upgradePicker
            if picker == GDUpgradePicker::EMPTY
                next
            end
            picker.input(@state, layer)
            case operation
            when "IsOpen"
                    matches |= picker.isOpen()
                    next
            when "WasCardPicked"
                    matches |= picker.wasPicked(frame)
                    next
            when "IsCardPicked"
                    matches |= picker.picked(frame, self.s(1))
                    next
            when "WasRerolled"
                    matches |= picker.rerolled(frame)
                    next
            when "Clear"
                    picker.clear()
                    
            when "AddCard"
                    picker.add(self.s(1), self.s(2), self.s(3), self.s(4), self.s(5), self.s(6), self.s(7))
                    
            when "SetTitle"
                    picker.title = self.s(1)
                    
            when "SetSubtitle"
                    picker.subtitle = self.s(1)
                    
            when "SetRerollText"
                    picker.rerollText = self.s(1)
                    
            when "SetRerollCount"
                    picker.rerolls = [0, (self.n(1)).java_d2i].max
                    
            when "Open"
                    picker.open(@state)
                    
            when "Close"
                    picker.close(@state)
                    
            else
                    return false
            end
            matches = true
        end
        return @inverted != matches
    end
    java_overload :upgradePicker, 0
    

    # throws Exception
    def inventory()
        self.collect(self.p(0), @selection)
        op = @type[@type.lastIndexOf("::") + 2..]
        matched = false
        (@selection).java_for_each do |layer|
            shop = layer.shop
            if shop == GDShopDialog::EMPTY
                next
            end
            shop.input(@state, layer)
            case op
            when "IsOpen"
                    matched |= layer.isVisible()
                    next
            when "IsItemBought"
                    matched |= !(shop.bought().isEmpty())
                    next
            when "WasItemBought"
                    matched |= shop.bought().equals(self.s(1))
                    next
            when "IsPurchaseFailed"
                    matched |= !(shop.failure().isEmpty())
                    next
            when "WasClosed"
                    matched |= shop.closed(@state.frameIndex())
                    next
            when "IsItemLocked"
                    matched |= shop.known(self.s(1)) && shop.item(self.s(1)).locked
                    next
            when "Open"
                    shop.open(layer, @state.frameIndex())
                    
            when "Amount"
                    matched |= self.matches(shop.amount(), 1)
                    next
            when "SetAmount"
                    shop.amount((self.adjusted(shop.amount(), 1)).java_d2i)
                    
            when "SetAmountInstantly"
                    shop.amount((self.n(1)).java_d2i)
                    
            when "SetMoney"
                    shop.money(self.s(1), (self.n(2)).java_d2i)
                    
            when "AddItem"
                    shop.add(self.s(1), self.s(2), self.s(3), (self.n(4)).java_d2i, self.s(5), self.s(6))
                    
            when "AddItemsFromVariable"
                    source = self.p(1)
                    values = @variables.get(self.owner(source), source)
                    i = 0
                    while @variables.has(values, (i).to_s)
                        row = @variables.get(values, (i).to_s)
                        shop.add(@variables.get(row, "Id").to_s, @variables.get(row, "Title").to_s, @variables.get(row, "Description").to_s, ((self.numericVariable(row, "Price")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), @variables.get(row, "Icon").to_s, @variables.get(row, "Category").to_s)
                        i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    
            when "SaveToVariable", "LoadFromVariable"
                    path = (self.p(1)).java_text + ".ShopInventory"
                    if ("SaveToVariable" == op)
                        @variables.set(self.owner(path), path, shop.save())
                    elsif @variables.has(self.owner(path), path)
                        shop.load(@variables.get(self.owner(path), path).to_s)
                    end
                    
            else
                    id = self.s(1)
                    if !(shop.known(id))
                        next
                    end
                    item = shop.item(id)
                    case op
                    when "SetItemMaxLevel"
                            item.max = [0, (self.n(2)).java_d2i].max
                            
                    when "SetItemLevel"
                            item.level = [0, (self.n(2)).java_d2i].max
                            
                    when "SetItemPriceMultiplier"
                            item.multiplier = (0).java_max(self.n(2))
                            
                    when "SetItemCurrency"
                            item.currency = self.s(2)
                            
                    when "SetItemCanBeEquipped"
                            item.equip = ("yes" == self.p(2)) || (self.p(2).to_s.downcase == "true")
                            
                    when "EquipItem"
                            shop.equip(item)
                            
                    when "LockItem"
                            item.locked = ("yes" == self.p(2)) || (self.p(2).to_s.downcase == "true")
                            item.lockReason = self.s(3)
                            
                    else
                            return false
                    end
                    
            end
            matched = true
        end
        return @inverted != matched
    end
    java_overload :inventory, 0
    

    # throws Exception
    def dialog()
        if (@type == "SettingsDialog::IsToggleOn")
            return @inverted != (@state.dialogs.number(self.s(1)) >= 0.5)
        end
        if (@type == "SettingsDialog::ChoiceValue")
            return @inverted != GDInstructionOperands.compare(@state.dialogs.label(self.s(3)).compareTo(self.s(2)), self.p(1), 0)
        end
        self.collect(self.p(0), @selection)
        operation = @type[@type.lastIndexOf("::") + 2..]
        matched = false
        (@selection).java_for_each do |layer|
            dialog = layer.dialog
            if dialog == GDSettingsDialog::EMPTY
                next
            end
            dialog.input(@state, layer)
            case operation
            when "AddSlider"
                    dialog.slider(@state, self.s(1), self.s(2), self.n(3), self.n(4), self.n(5), self.n(6), self.s(7), self.s(8))
                    
            when "AddChoice"
                    dialog.choice(@state, self.s(1), self.s(2), self.s(3), (self.n(4)).java_d2i, self.s(5))
                    
            when "AddToggle"
                    dialog.toggle(@state, self.s(1), self.s(2), "yes".casecmp?(self.p(3)) || (self.p(3).to_s.downcase == "true"), self.s(4))
                    
            when "SetDescription"
                    dialog.describe(self.s(1), self.s(2))
                    
            when "Open"
                    dialog.open(@state, layer)
                    
            when "IsOpen"
                    matched |= layer.isVisible()
                    next
            when "WasClosed"
                    matched |= dialog.wasClosed(@state.frameIndex())
                    next
            when "WasAnySettingChanged"
                    matched |= dialog.changed(@state.frameIndex())
                    next
            when "IsSelectionMoved"
                    matched |= dialog.moved(@state.frameIndex())
                    next
            when "IsButtonClicked"
                    matched |= dialog.clicked(self.s(1))
                    next
            else
                    return false
            end
            matched = true
        end
        return @inverted != matched
    end
    java_overload :dialog, 0
    

    def withAbsorptionSlots(source, target)
        @absorptionSource = source
        @absorptionTarget = target
        return self
    end
    java_overload :withAbsorptionSlots, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def execute_j2(index, picked)
        @context = picked
        @selection.clear()
        @selected = 0
        if !(@directoryResult.empty?) && !(GDDirectories::OK.equals(@variables.get(@scene, @directoryResult)))
            return false
        end
        if (@type == "Absorbus::PlaceImage") || (@type == "Absorbus::RemoveWithImage") || (@type == "Absorbus::Absorb") || (@type == "Absorbus::AreGoingNearer")
            return @inverted != GDAbsorbus.execute(self, @type, picked, @absorptionSource, @absorptionTarget)
        end
        if @type.start_with?("JointConnector::")
            return GDJointConnector.execute(self, @type, picked, index)
        end
        if (@type == "DungeonGenerator::GenerateDungeonRooms") || (@type == "DungeonGenerator::GenerateDungeonCave")
            return GDDungeonGenerator.generate(self, @type.end_with?("Cave"), @namedObjects, @dungeonImages)
        end
        if (@type == "DungeonGenerator::IsRoomEntrance")
            self.collect(self.p(1), @selection)
            return @inverted != (!(@selection.isEmpty()) && self.numericVariable(self.sourceLayer(@selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0)
        end
        if @type.start_with?("DialogueTree::")
            return @inverted != @state.dialogue.execute(self, @type["DialogueTree::".length..], @state.frameIndex())
        end
        if @type.start_with?("BoidsMovement::BoidsMovement::")
            operation = @type[@type.lastIndexOf("::") + 2..]
            if ("MoveToObject" == operation)
                self.collect(self.p(2), @selection)
                if @selection.isEmpty()
                    return false
                end
                target = @selection.get(0)
                self.collect(self.p(0), @selection)
                weight = self.n(3)
                (@selection).java_for_each do |bird|
                    @state.flock.seek(bird, target, weight)
                end
            elsif ("MoveToPosition" == operation)
                x = self.n(2)
                y = self.n(3)
                weight = self.n(4)
                self.collect(self.p(0), @selection)
                (@selection).java_for_each do |bird|
                    @state.flock.seek(bird, x, y, weight)
                end
            elsif ("AvoidObject" == operation)
                radius = self.n(3)
                weight = self.n(4)
                obstacles = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), obstacles)
                self.collect(self.p(0), @selection)
                (@selection).java_for_each do |bird|
                    (obstacles).java_for_each do |obstacle|
                        if bird != obstacle
                            @state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight)
                        end
                    end
                end
            elsif operation.start_with?("Set")
                self.collect(self.p(0), @selection)
                key = operation[3..]
                value = self.n(2)
                (@selection).java_for_each do |bird|
                    @state.flock.set(bird, key, value)
                end
            end
            return true
        end
        if (@type == "GameOverDialog::GameOverDialog::SetScore") || (@type == "GameOverDialog::GameOverDialog::IsRetryClicked")
            self.collect(self.p(0), @selection)
            accepted = false
            (@selection).java_for_each do |dialogLayer|
                gameOver = dialogLayer.gameOverDialog
                if gameOver == GDGameOverDialog::EMPTY
                    next
                end
                if @type.end_with?("::SetScore")
                    gameOver.setScore((self.n(1)).java_d2i)
                    accepted = true
                else
                    accepted |= gameOver.retryClicked(@state, dialogLayer)
                end
            end
            return @inverted != accepted
        end
        if @state.quests.enabled && (@type.start_with?("InventoryUI::") || @type.start_with?("Objectives::") || @type.start_with?("ObjectiveMarker::") || @type.start_with?("PauseMenu::PauseDialog::") || (@type == "Inventories::SetItemCount") || (@type == "Inventories::SetIsItemEquipped") || (@type == "Inventories::RemoveItem"))
            return @inverted != @state.quests.process(self, @type)
        end
        if @type.start_with?("CharacterSelector::CharacterSelector::")
            self.collect(self.p(0), @selection)
            operation = @type[@type.lastIndexOf("::") + 2..]
            matched = false
            (@selection).java_for_each do |layer|
                if layer.characterSelector != GDCharacterSelector::EMPTY
                    matched |= layer.characterSelector.process(self, layer, operation)
                end
            end
            return @inverted != matched
        end
        if @type.start_with?("WeaponHUD::WeaponHUD::")
            return self.weaponHud()
        end
        if @type.start_with?("UpgradePicker::UpgradePicker::")
            return self.upgradePicker()
        end
        if @type.start_with?("DialogueBox::DialogueBox::")
            return self.dialogueBox()
        end
        if (@type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")
            return self.transition(true)
        end
        if (@type == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")
            return self.transition(false)
        end
        if @type.start_with?("Shop::ShopDialog::") || @type.start_with?("Shop::CurrencyCounter::")
            return self.inventory()
        end
        if (@type == "FloatingText::FloatingText::SetText")
            self.collect(self.p(0), @selection)
            if @selection.isEmpty()
                return false
            end
            label = @selection.get(((((@selection.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            label.floatingLabel = self.s(2)
            @state.tweens.start(label, "Notice", false, label.getYP() - @noticeDistance, "easeOutQuad", @state.sceneTime(), ((1000.0 * @noticeSeconds)).java_d2l, true)
            return true
        end
        if @type.start_with?("SettingsDialog::") || @type.start_with?("PauseMenu::PauseDialog::")
            return self.dialog()
        end
        if @type.start_with?("TitleMenu::TitleMenu::")
            name = self.p(0)
            self.collect(name, @selection)
            check = @type.end_with?("::WasAnyButtonClicked")
            clicked = false
            (@selection).java_for_each do |layer|
                menu = layer.titleMenu
                if menu == GDTitleMenu::EMPTY
                    next
                end
                if check && menu.input(@state, layer)
                    @state.titleClicks.put(name, menu.clicked())
                    clicked = true
                elsif @type.end_with?("::SetButtonEnabled")
                    menu.enable(self.s(1), "yes".casecmp?(self.p(2)) || "true".casecmp?(self.p(2)))
                elsif @type.end_with?("::ShowMenu") || @type.end_with?("::HideMenu")
                    menu.show(layer, @type.end_with?("::ShowMenu"))
                end
            end
            if check && !(clicked)
                @state.titleClicks.remove(name)
            end
            return !(check) || @inverted != clicked
        end
        if @choiceBounds.length > 0
            self.collect(@choiceName, @selection)
            (@selection).java_for_each do |choice|
                if @state.choiceClicked(choice, @choiceBounds)
                    return !(@inverted)
                end
            end
            return @inverted
        end
        if ("RTSUnitSelection::IsSelected" == @type) || ("RTSUnitSelection::IsPreSelected" == @type)
            self.collect(self.p(1), @selection)
            pending = @type.end_with?("::IsPreSelected")
            jfaN117606 = picked
            jfiN117606 = 0
            while jfiN117606 < jfaN117606.length
                unit = jfaN117606[jfiN117606]
                jfiN117606 += 1
                if unit != nil && @selection.contains(unit)
                    return @inverted != @state.unitSelection.contains(unit, pending)
                end
            end
            i = 0
            while i < @selection.size()
                candidate = @selection.get(i)
                if index >= 0 && i != index
                    i += 1; next
                end
                if @inverted != @state.unitSelection.contains(candidate, pending)
                    return true
                end
                i += 1
            end
            return false
        end
        if (@type == "TileMapTools::TileIdAtObject")
            return self.gridCell()
        end
        if @sceneConditionArguments >= 0
            return self.evaluateSceneCondition(index, picked)
        end
        name = self.p(0)
        case @type
        when "ObjectSlicer::SliceObjectIntoPieces"
                return self.sliceObjects(picked)
        when "CreateByName"
                begin
                    requested = self.s(2)
                    if !(@namedObjects.containsKey(requested))
                        return false
                    end
                    created = @namedObjects.get(requested).create(@state, (self.n(3)).java_d2i, (self.n(4)).java_d2i, self.s(5))
                    self.pick(picked, created)
                    return true
                end
        when "TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject"
                return self.gridCell()
        when "RTSUnitSelection::RTSUnitSelection"
                begin
                    if @selectionBoxes.length == 0
                        return false
                    end
                    boxes = @selectionBoxes[0]
                    if boxes.instances.size() == 0
                        boxes.create(@state, 0, 0, self.s(3))
                    end
                    painter = boxes.instances.get(0)
                    painter.gdObject.zOrder = (self.n(4)).java_d2i
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                    @state.updateDepth(painter)
                    self.collect(self.p(1), @selection)
                    @state.unitSelection.update(@state, @selection, painter, @util.MouseX(), @util.MouseY(), self.p(7), self.p(5), self.p(6), @boxColor)
                    return true
                end
        when "RoomBasedCameraMovement::ActiveRoomChanged"
                return @inverted != @state.roomCamera.changed
        when "RoomBasedCameraMovement::IsCameraMoving"
                return @inverted != @state.roomCamera.moving
        when "RoomBasedCameraMovement::IsCameraZooming"
                return @inverted != @state.roomCamera.zooming
        when "RoomBasedCameraMovement::MoveCameraToActiveRoom"
                begin
                    self.collect(self.p(1), @selection)
                    triggers = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), triggers)
                    if triggers.isEmpty()
                        return false
                    end
                    @state.roomCamera.follow(@state, @selection, triggers.get(0).gdObject, self.s(3), self.n(4), self.n(5), self.n(6), self.n(7), @util.SceneWindowWidth(), @util.SceneWindowHeight())
                    return true
                end
        when "Noise::Create"
                @state.noiseFrequencies.putIfAbsent(self.s(1), 1.0)
                return true
        when "Noise::SetSeed"
                @state.noise.setSeed((self.n(1)).java_d2i)
                return true
        when "Noise::SetFrequency"
                @state.noiseFrequencies.put(self.s(2), self.n(1))
                return true
        when "Noise::SetOctaves"
                @state.noiseOctaves.put(self.s(2), [1, (self.n(1)).java_d2i].max)
                return true
        when "Noise::SetPersistence"
                @state.noisePersistence.put(self.s(2), self.n(1))
                return true
        when "Noise::SetLacunarity"
                @state.noiseLacunarity.put(self.s(2), self.n(1))
                return true
        when "Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint"
                begin
                    self.collect(self.p(1), @selection)
                    save = @type.end_with?("::SaveCheckpoint")
                    exists = @type.end_with?("::CheckpointExist")
                    if @selection.isEmpty()
                        return exists && @inverted
                    end
                    key = self.s((save ? 4 : (exists ? 2 : 3)))
                    horizontal = "__Checkpoints.Position.X" + (key).java_text
                    vertical = "__Checkpoints.Position.Y" + (key).java_text
                    if save
                        x = self.n(2)
                        y = self.n(3)
                        selectedOwner = false
                        (@context).java_for_each do |candidate|
                            if @selection.contains(candidate)
                                selectedOwner = true
                                break
                            end
                        end
                        (@selection).java_for_each do |owner|
                            if selectedOwner && owner != self.sourceLayer(@selection)
                                next
                            end
                            @variables.set(owner.gdObject, horizontal, x)
                            @variables.set(owner.gdObject, vertical, y)
                        end
                        return true
                    end
                    owner = self.sourceLayer(@selection).gdObject
                    present = @variables.has(owner, horizontal) && @variables.has(owner, vertical)
                    if exists
                        return @inverted != present
                    end
                    if !(present) && ("yes".casecmp?(self.p(4)) || "true".casecmp?(self.p(4)))
                        return true
                    end
                    x = (present ? ((self.numericVariable(owner, horizontal)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) : 0)
                    y = (present ? ((self.numericVariable(owner, vertical)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) : 0)
                    targets = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), targets)
                    (targets).java_for_each do |target|
                        target.setPosition(x, y, target.getZP())
                        target.updateGDObject(0)
                    end
                    return true
                end
        when "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject"
                begin
                    copies = @namedObjects.get(self.p(1))
                    if copies == nil
                        return false
                    end
                    copies.createGrid(@state, (self.n(2)).java_d2i, (self.n(3)).java_d2i, self.n(4), self.n(5), self.n(6), self.n(7), self.s(8), self.s(9), (self.n(10)).java_d2i)
                    return true
                end
        when "RectangularFloodFill::RectangularFloodFill"
                begin
                    if @floodTiles.length == 0
                        return false
                    end
                    self.collect(self.p(1), @selection)
                    (@selection).java_for_each do |rectangle|
                        @floodTiles[0].fill(@state, rectangle.gdObject, self.n(3), self.n(4), self.s(5), (self.n(6)).java_d2i)
                    end
                    return true
                end
        when "ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"
                self.collect(name, @selection)
                if @selection.isEmpty() || @bubble == ::Org::Allbinary::Game::Layer::GDChatBubble::NONE
                    return false
                end
                @bubble.update((self.n(2)).java_d2i, (self.n(3)).java_d2i, self.bubbleString(0), self.bubbleString(1))
                return true
        when "SpriteMasking::Mask"
                masks = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), masks)
                if masks.isEmpty()
                    return false
                end
                self.collect(self.p(1), @selection)
                (@selection).java_for_each do |masked|
                    masked.clipToSprite(masks.get(0), @maskAnchorX, @maskAnchorY)
                end
                return !(@selection.isEmpty())
        when "SpriteMasking::MaskWithShapePainter"
                painters = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), painters)
                if painters.isEmpty()
                    return false
                end
                self.collect(self.p(1), @selection)
                (@selection).java_for_each do |masked|
                    masked.fieldMask = painters.get(0).field
                end
                return !(@selection.isEmpty())
        when "CurvedMovement::CreatePathFromSvg"
                @state.curves.create(self.s(1), self.s(2))
                return true
        when "CurvedMovement::ScalePath"
                @state.curves.scale(self.s(1), self.n(2), self.n(3))
                return true
        when "SetSceneVariableAsBoolean"
                sceneFlag = (self.p(1).to_s.downcase == "true")
                if @variables.has(@scene, name) && @variables.get(@scene, name).is_a?(Number)
                    @variables.set(@scene, name, (sceneFlag ? 1 : 0))
                else
                    @variables.set(@scene, name, sceneFlag)
                end
                return true
        when "SceneVariableAsBoolean"
                flagValue = @variables.get(@scene, name)
                actualFlag = (flagValue.is_a?(Number) ? (flagValue).to_f != 0.0 : true.equals(flagValue))
                return @inverted != (actualFlag == (self.p(1).to_s.downcase == "true"))
        when "ToggleSceneVariableAsBoolean"
                self.toggle(@scene, name)
                return true
        when "ToggleGlobalVariableAsBoolean"
                self.toggle(@game, name)
                return true
        when "PushNumber", "SceneVariablePushNumber"
                @variables.resize(((@type == "PushNumber") ? self.owner(name) : @scene), name, 0, self.n(1), true)
                return true
        when "GlobalVariablePushString", "PushString"
                @variables.pushString(((@type == "GlobalVariablePushString") ? @game : self.owner(name)), name, self.s(1))
                return true
        when "ArrayTools::AppendAll"
                @variables.appendAll(@scene, self.p(1), self.p(2))
                return true
        when "ArrayTools::ObjectShuffle"
                self.collect(self.p(1), @selection)
                (@selection).java_for_each do |targetLayer|
                    @variables.reorder(targetLayer.gdObject, self.p(2), true)
                end
                return true
        when "ArrayTools::Shuffle", "ArrayTools::Sort"
                @variables.reorder(@scene, self.p(1), (@type == "ArrayTools::Shuffle"))
                return true
        when "VariableClearChildren", "ClearVariableChildren"
                owner = self.owner(name)
                children = @variables.get(owner, name)
                if children.is_a?(Array)
                    @variables.set(owner, name, Array.new(0) { Array.new(0, nil) })
                elsif children != nil && children.class.isArray()
                    @variables.set(owner, name, Array.newInstance(children.class.getComponentType(), 0))
                elsif children.is_a?(::Java::Util::HashMap)
                    (children).clear()
                end
                return true
        when "SceneVariableRemoveAt", "GlobalVariableRemoveAt"
                @variables.removeAt(((@type == "GlobalVariableRemoveAt") ? @game : @scene), name, (self.n(1)).java_d2i)
                return true
        when "SceneVariableChildCount"
                return @inverted != self.matches(@variables.count(@scene, name), 1)
        when "RemoveVariableAt"
                @variables.resize(self.owner(name), name, (self.n(1)).java_d2i, 0, false)
                return true
        when "VariableRemoveChild"
                @variables.removeChild(self.owner(name), name, self.s(1))
                return true
        when "VariableChildExists2"
                return @inverted != @variables.has(self.owner(name), (name).java_text + "." + (self.s(1)).java_text)
        when "VariableChildCount"
                return @inverted != self.matches(@variables.count(self.owner(name), name), 1)
        when "CompareArgumentAsNumber"
                return @inverted != self.matches(self.number(GDInstructionOperands.unquote(name)), 1)
        when "CopyVariableToArgument", "CopyVariableToArgument2"
                return self.copyToArgument(name, self.structurePath(self.p(1)))
        when "CopyArgumentToVariable2"
                key = GDInstructionOperands.unquote(name)
                if !(@arguments.containsKey(key))
                    return false
                end
                destination = self.structurePath(self.p(1))
                @variables.set(self.owner(destination), destination, GDInstruction.copyValue(@arguments.get(key)))
                return true
        when "SendAsyncRequest"
                @state.request(self.s(0), self.s(1), self.s(2), self.s(3), self.p(4), self.p(5), Array.new(0, nil))
                return true
        when "UnloadFile"
                @state.unloadStorage(self.s(0))
                return true
        when "SpatialSound::SetSoundPosition"
                @game.positionSound((self.n(1)).java_d2i, self.n(2), self.n(3), self.n(4))
                return true
        when "SpatialSound::SetListenerPosition"
                @game.moveListener(self.n(0), self.n(1), self.n(2))
                return true
        when "GlobalVariableAsBoolean"
                globalFlag = @variables.get(@game, name)
                activeFlag = (globalFlag.is_a?(Number) ? (globalFlag).to_f != 0.0 : true.equals(globalFlag))
                return @inverted != (activeFlag == (self.p(1).to_s.downcase == "true"))
        when "SetGlobalVariableAsBoolean"
                @variables.set(@game, name, (self.p(1).to_s.downcase == "true"))
                return true
        when "GlobalVolume"
                return @inverted != self.matches(@game.masterVolume(), 1)
        when "Toolbar::SelectedTool"
                return @inverted != GDInstructionOperands.compare(@state.selectedTool.compareTo(self.s(2)), self.p(1), 0)
        when "Toolbar::SetTool"
                @state.selectedTool = self.s(2)
                self.collect(self.p(1), @selection)
                (@selection).java_for_each do |button|
                    @state.setSwitch(button, @state.selectedTool.equals(@variables.get(button.gdObject, "BuildingName")))
                end
                return true
        when "Toolbar::UpdateToolSelection"
                self.collect(self.p(1), @selection)
                (@selection).java_for_each do |button|
                    if @state.justSwitched(button, true)
                        (@selection).java_for_each do |otherButton|
                            if otherButton != button
                                @state.setSwitch(otherButton, false)
                            end
                        end
                        break
                    end
                end
                @state.selectedTool = "None"
                (@selection).java_for_each do |button|
                    if @state.checked(button)
                        @state.selectedTool = (@variables.get(button.gdObject, "BuildingName")).java_text
                        break
                    end
                end
                return true
        when "SetGlobalVolume", "ModGlobalVolume"
                @game.setMasterVolume(self.adjusted(@game.masterVolume(), 1))
                return true
        when "SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel"
                return self.adjustAudioChannel()
        when "SoundChannelPlayingOffset", "MusicChannelPlayingOffset"
                playback = ((("SoundChannelPlayingOffset" == @type) ? @game.soundChannels : @game.musicChannels)).get((self.n(1)).java_d2i)
                return @inverted != self.matches((playback == nil ? 0 : playback.player.getMediaTime() / 1000000.0), 2)
        when "SoundChannelPitch"
                return @inverted != self.matches(GDGlobals.pitch(@game.soundChannels.get((self.n(1)).java_d2i)), 2)
        when "StopSoundChannel"
                @game.stopSoundChannel((self.n(1)).java_d2i)
                return true
        when "StopMusicChannel"
                @game.stopMusicChannel((self.n(1)).java_d2i)
                return true
        when "UnloadAllAudio"
                @game.unloadAllAudio(@channels)
                return true
        when "MusicPlaying"
                return @inverted != @game.musicPlaying((self.n(1)).java_d2i)
        when "MusicPaused"
                return @inverted != @game.musicPaused((self.n(1)).java_d2i)
        when "SoundChannelVolume"
                begin
                    channel = @game.soundChannels.get((self.n(1)).java_d2i)
                    return @inverted != self.matches((channel == nil ? 0 : channel.volume + channel.volumeFraction), 2)
                end
        when "MusicChannelVolume", "MusicCanalVolume"
                music = @game.musicChannels.get((self.n(1)).java_d2i)
                return @inverted != self.matches((music == nil ? 0 : music.volume + music.volumeFraction), 2)
        when "FileSystem::MakeDirectory", "FileSystem.MakeDirectory"
                begin
                    created = GDDirectories.getInstance().makeDirectory(self.s(0))
                    if !(self.p(1).isEmpty())
                        @variables.set(@scene, self.p(1), (created ? GDDirectories::OK : GDDirectories::ERROR))
                    end
                    return created
                end
        when "Screenshot::TakeScreenshot"
                ::Org::Allbinary::Game::Layout::GDScreenshot.getInstance().save(self.s(1))
                return true
        when "ShowLayer", "HideLayer"
                @state.setLayerVisible(self.s(1), (@type == "ShowLayer"))
                return true
        when "LayerVisible"
                return @inverted != @state.layerVisible(self.s(1))
        when "SetWindowTitle"
                ABToGBUtil.getInstance().abCanvas.setTitle(self.s(1))
                return true
        when "SetAdaptGameResolutionAtRuntime"
                @util.setAdaptResolution(("yes" == self.p(1)) || ("oui" == self.p(1)) || (self.p(1).to_s.downcase == "true"), (@parameters.length >= 4 ? (self.n(2)).java_d2i : 0), (@parameters.length >= 4 ? (self.n(3)).java_d2i : 0))
                return true
        when "SetGameResolutionResizeMode"
                @util.setResizeMode(self.s(1))
                return true
        when "HideCursor", "CacheSouris"
                ::Org::Allbinary::Game::Layout::GDPointer.getInstance().setVisible(false)
                return true
        when "ShowCursor", "MontreSouris"
                ::Org::Allbinary::Game::Layout::GDPointer.getInstance().setVisible(true)
                return true
        when "IsMouseInsideCanvas"
                return @inverted != @util.mouseInsideCanvas()
        when "CameraBorderLeft"
                return @inverted != self.matches(@state.cameraLeft(self.s(1)), 3)
        when "CameraBorderTop"
                return @inverted != self.matches(@state.cameraTop(self.s(1)), 3)
        when "CameraBorderRight"
                return @inverted != self.matches(@state.cameraLeft(self.s(1)) + @util.SceneWindowWidth(), 3)
        when "CameraBorderBottom"
                return @inverted != self.matches(@state.cameraTop(self.s(1)) + @util.SceneWindowHeight(), 3)
        when "CameraAngle"
                return @inverted != self.matches(@state.cameraAngles.getOrDefault(self.s(3), 0.0), 1)
        when "SetCameraAngle", "RotateCamera"
                angleLayer = self.s(3)
                previousAngle = @state.cameraAngles.getOrDefault(angleLayer, 0.0)
                angleValue = self.n(2)
                case self.p(1)
                when "+"
                        angleValue = previousAngle + angleValue
                        
                when "-"
                        angleValue = previousAngle - angleValue
                        
                when "*"
                        angleValue = previousAngle * angleValue
                        
                when "/"
                        if angleValue == 0.0
                            return false
                        end
                        angleValue = previousAngle / angleValue
                        
                when "=", ""
                        
                else
                        raise ::Java::Lang::IllegalArgumentException.new("Camera rotation operator " + (self.p(1)).java_text)
                end
                @state.cameraAngles.put(angleLayer, angleValue)
                return true
        when "SetGameResolutionSize"
                @util.setResolution((self.n(1)).java_d2i, (self.n(2)).java_d2i)
                return true
        when "FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"
                return self.followGroup()
        when "CopyCameraSettings::CopyCameraSettings"
                return self.copyView()
        when "TravelToRandomPositions::TravelToRandomPositions"
                return self.travel(index, picked)
        when "Tween::TweenSceneVariableNumber3"
                @state.tweens.startSceneVariable(@scene, @variables, self.s(1), self.structurePath(self.p(2)), self.n(3), self.s(4), @state.sceneTime(), (1000.0 * self.n(5)).java_round)
                return true
        when "Tween::TweenCameraPosition"
                @state.tweens.startCamera(@state, self.s(1), self.s(4), self.n(2) - @util.SceneWindowWidth() / 2.0, self.n(3) - @util.SceneWindowHeight() / 2.0, self.s(6), (self.n(5)).java_round)
                return true
        when "ZoomCamera"
                @state.setCameraZoom(self.s(2), self.n(1))
                return true
        when "SetCameraCenterX"
                return self.moveCamera(true)
        when "SetCameraCenterY"
                return self.moveCamera(false)
        when "ClampCamera"
                self.clampCamera()
                return true
        when "DragCameraWithPointer::DragCameraWithPointer"
                self.dragCamera()
                return true
        when "PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume"
                channel = (self.n(1)).java_d2i
                if channel >= 0
                    @state.channel(@game, channel, @type, (self.n(2)).java_d2i, self.n(3))
                end
                return true
        when "MouseX", "CursorX"
                return @inverted != self.matches(@util.MouseX() + @state.cameraX.getOrDefault(self.s(3), 0), 1)
        when "MouseY", "SourisY"
                return @inverted != self.matches(@util.MouseY() + @state.cameraY.getOrDefault(self.s(3), 0), 1)
        when "SoundPaused"
                return @inverted != @game.soundPaused((self.n(1)).java_d2i)
        when "SoundStopped"
                return @inverted != @game.soundStopped((self.n(1)).java_d2i)
        when "SoundPlaying"
                soundIndex = (self.n(1)).java_d2i
                return @inverted != (!(@game.soundPaused(soundIndex)) && !(@game.soundStopped(soundIndex)))
        when "VarScene"
                if name.include?("[")
                    reference = self.structurePath(name)
                    left = (@variables.has(@scene, reference) ? (@variables.get(@scene, reference)).to_f : 0)
                    return @inverted != self.matches(left, 1)
                end
                return @inverted != self.matches(self.number(name), 1)
        when "NumberVariable"
                return @inverted != self.matches(self.number(name), 1)
        when "StringVariable"
                stringField = (name.include?("].") ? self.structurePath(name) : name)
                stringOwner = self.owner(stringField)
                currentText = (@variables.has(stringOwner, stringField) ? @variables.get(stringOwner, stringField).to_s : "")
                return @inverted != GDInstructionOperands.compare((currentText <=> self.s(2)), self.p(1), 0)
        when "SetStringVariable"
                @variables.set(self.owner(name), (name.include?("].") ? self.structurePath(name) : name), self.s(2))
                return true
        when "JSONToVariableStructure2", "JSONToGlobalVariableStructure"
                serialized = self.s(0)
                if serialized.empty?
                    return false
                end
                parsed = ::Org::Json::Me::JSONObject.new(serialized)
                destinationPath = self.p(1)
                destinationOwner = ((@type == "JSONToVariableStructure2") ? @scene : @game)
                if @variables.has(destinationOwner, destinationPath)
                    self.readStructure(@variables.get(destinationOwner, destinationPath), parsed)
                else
                    @variables.set(destinationOwner, destinationPath, self.jsonValue(parsed))
                end
                return true
        when "ModVarGlobalTxt"
                globalTextPath = self.structurePath(name)
                fieldDot = globalTextPath.indexOf(".")
                rootField = (fieldDot > 0 ? globalTextPath[0...fieldDot] : globalTextPath)
                if @game.implicitStructureStrings.containsKey(globalTextPath) || !(@variables.has(@game, rootField))
                    @game.implicitStructureStrings.put(globalTextPath, self.s(2))
                    return true
                end
                @variables.set(@game, globalTextPath, self.s(2))
                return true
        when "ModVarGlobal"
                @variables.set(@game, name, self.adjusted(self.numericVariable(@game, name), 1))
                return true
        when "ModVarSceneTxt"
                textPath = self.structurePath(name)
                textPrefix = (("+" == self.p(1)) && @variables.has(@scene, textPath) ? (@variables.get(@scene, textPath)).java_text : "")
                @variables.set(@scene, textPath, (textPrefix).java_text + (self.s(2)).java_text)
                return true
        when "ModVarScene"
                numericPath = self.structurePath(name)
                next_ = self.n(2)
                accumulate = self.p(2).contains("TimeDelta(") && (("+" == self.p(1)) || ("-" == self.p(1)))
                stored = (("=" == self.p(1)) || !(@variables.has(@scene, numericPath)) ? 0 : (@variables.get(@scene, numericPath)).to_f)
                prior = (accumulate ? stored + @state.sceneFractions.getOrDefault(numericPath, 0.0) : stored)
                result = 0.0
                case self.p(1)
                when "+"
                        result = prior + next_
                        
                when "-"
                        result = prior - next_
                        
                when "*"
                        result = prior * next_
                        
                when "/"
                        result = prior / next_
                        
                else
                        result = next_
                end
                @variables.set(@scene, numericPath, result)
                if self.p(2).contains(".DraggableSliderControl::") || (("=" == self.p(1)) && (self.p(2).contains("/") || self.p(2).contains("ExtendedMath::")) && result != Math.rint(result))
                    @state.sliderNumbers.put(numericPath, result)
                else
                    @state.sliderNumbers.remove(numericPath)
                end
                if accumulate
                    written = (@variables.get(@scene, numericPath)).to_f
                    @state.sceneFractions.put(numericPath, result - written)
                else
                    @state.sceneFractions.remove(numericPath)
                end
                return true
        when "SetNumberVariable"
                if name.include?("].") && name.indexOf("[") > 0
                    field = self.structurePath(name)
                    root = self.owner(field)
                    priorChildValue = (("=" == self.p(1)) ? 0 : self.numericVariable(root, field))
                    @variables.set(root, field, self.adjusted(priorChildValue, 1))
                    return true
                end
                if (name.include?(".") && !(name.start_with?("this.")) && @variables.has(self.owner(name), name[0...name.indexOf(".")])) || (name.indexOf("[") > 0 && name.end_with?("]") && @variables.has(self.owner(name), name[0...name.indexOf("[")]))
                    path = self.structurePath(name)
                    variableOwner = self.owner(path)
                    oldValue = (("=" == self.p(1)) ? 0 : self.numericVariable(variableOwner, path))
                    @variables.set(variableOwner, path, self.adjusted(oldValue, 1))
                    return true
                end
                if ("=" == self.p(1)) && @variables.has(self.owner(name), name)
                    @variables.set(self.owner(name), name, self.n(2))
                    return true
                end
                previous = @state.eventNumbers.getOrDefault(name, 0.0)
                operand = self.n(2)
                case self.p(1)
                when "+"
                        @state.eventNumbers.put(name, previous + operand)
                        
                when "-"
                        @state.eventNumbers.put(name, previous - operand)
                        
                when "*"
                        @state.eventNumbers.put(name, previous * operand)
                        
                when "/"
                        @state.eventNumbers.put(name, previous / operand)
                        
                else
                        @state.eventNumbers.put(name, operand)
                end
                return true
        when "PinchGesture::IsPinching"
                return @inverted != @state.pinching()
        when "TouchX", "TouchY"
                horizontal = (@type == "TouchX")
                return @inverted != self.matches(@state.touchCoordinate((self.n(1)).java_d2i, horizontal) + ((horizontal ? @state.cameraLeft(self.s(4)) : @state.cameraTop(self.s(4)))), 2)
        when "HasTouchEnded"
                return @inverted != @state.ended((self.n(1)).java_d2i)
        when "SystemInfo::HasTouchScreen"
                touchScreenFactory = ::Org::Allbinary::Input::Motion::Button::TouchScreenFactory.getInstance()
                return @inverted != (touchScreenFactory.isTouch() && (!(::Org::Allbinary::Game::Layout::GDConfig.getInstance().isFingerControls()) || touchScreenFactory.getTouchScreenType() != ::Org::Allbinary::Input::Motion::Button::TouchScreenTypesFactory.getInstance().NOTOUCH))
        when "SystemInfo::IsPreview"
                return @inverted
        when "AnyKeyReleased"
                return @inverted != @state.anyKeyReleased()
        when "VoiceRecognition::StartListening"
                @state.voiceRecognition.listen(self.s(1))
                return true
        when "VoiceRecognition::OnSuccess"
                return @inverted != @state.voiceRecognition.success()
        when "VoiceRecognition::OnError"
                return @inverted != @state.voiceRecognition.failed()
        when "Gamepads::C_Any_Button_pressed"
                return @inverted != @state.buttonHeld((self.n(1)).java_d2i, "")
        when "Gamepads::C_Button_released"
                return @inverted != @state.buttonReleased((self.n(1)).java_d2i, self.s(2))
        when "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle"
                return @inverted != GDInstructionOperands.compare(@state.touchStick((self.n(3)).java_d2i, self.s(4), @type.end_with?("StickAngle")), self.p(1), self.n(2))
        when "Gamepads::StickForce"
                return @inverted != GDInstructionOperands.compare(@state.stick((self.n(3)).java_d2i, self.s(4), false), self.p(1), self.n(2))
        when "Gamepads::IsButtonJustPressed"
                return @inverted != @state.gamepadJustPressed((self.n(1)).java_d2i, self.s(2))
        when "Gamepads::C_any_button_released"
                return @inverted != @state.anyGamepadButtonReleased((self.n(1)).java_d2i)
        when "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide"
                return @inverted != @state.touchBeganOnSide("Left".casecmp?(self.s(2)), @util.SceneWindowWidth())
        when "Player::IsSteppingOnFloor"
                begin
                    end_ = ((((@parameters.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    animationIndex = JavaSemanticsText.parse_int(self.p(end_), 10, 32)
                    self.collect(self.p(1), @selection)
                    (@selection).java_for_each do |player|
                        if !(@state.platforms.grounded(player)) || !(self.p(animationIndex).equals(player.gdObject.getAnimationFromIndex(player.gdObject.animation)))
                            next
                        end
                        frame = player.getIndexedAnimationInterface().getFrame()
                        i = ((((animationIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        while i < end_
                            if frame == JavaSemanticsText.parse_int(self.p(i), 10, 32)
                                return !(@inverted)
                            end
                            i += 1
                        end
                    end
                    return @inverted
                end
        when "MousePointerLock::RequestPointerLock"
                @state.relativePointer.request(@util.MouseX(), @util.MouseY())
                return true
        when "MousePointerLock::ExitPointerLock"
                @state.relativePointer.exit()
                return true
        when "MousePointerLock::isPointerActuallyLocked"
                return @inverted
        when "MousePointerLock::isPointerLockUnavailable"
                return !(@inverted)
        when "MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock"
                return @inverted != @state.relativePointer.active()
        when "MousePointerLock::IsMoving"
                @state.relativePointer.hover(@util.MouseX(), @util.MouseY())
                return @inverted != (@state.relativePointer.dx != 0 || @state.relativePointer.dy != 0)
        when "MousePointerLock::MovementX", "MousePointerLock::MovementY"
                @state.relativePointer.hover(@util.MouseX(), @util.MouseY())
                return @inverted != self.matches((@type.end_with?("MovementX") ? @state.relativePointer.dx : @state.relativePointer.dy), 1)
        when "MousePointerLock::TouchSpeedFactor"
                return @inverted != self.matches(@state.relativePointer.touchSpeed, 1)
        when "MousePointerLock::SetMovementX"
                @state.relativePointer.dx = self.adjusted(@state.relativePointer.dx, 1)
                return true
        when "MousePointerLock::SetMovementY"
                @state.relativePointer.dy = self.adjusted(@state.relativePointer.dy, 1)
                return true
        when "MousePointerLock::SetTouchSpeedFactor"
                @state.relativePointer.touchSpeed = self.adjusted(@state.relativePointer.touchSpeed, 1)
                return true
        when "CursorMovement::CursorIsMoving"
                return @inverted != @state.cursorMoving(@util.MouseX(), @util.MouseY())
        when "CursorMovement::CursorStayStill"
                return @inverted != @state.cursorStill(@util.MouseX(), @util.MouseY(), self.n(1))
        when "Gamepads::C_Controller_X_is_connected"
                return @inverted != !(@state.gamepadType((self.n(1)).java_d2i).isEmpty())
        when "Gamepads::C_Controller_type"
                begin
                    controllerPlayer = self.n(1)
                    controllerType = self.s(2)
                    if controllerPlayer < 1.0 || controllerPlayer > 5.0 || controllerPlayer != ((controllerPlayer).java_d2i).to_f || controllerType.empty?
                        return @inverted
                    end
                    controllerName = @state.gamepadType((controllerPlayer).java_d2i)
                    length = controllerType.length
                    offset = 0
                    while offset <= ((((controllerName.length - length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if controllerName.regionMatches(true, offset, controllerType, 0, length)
                            return !(@inverted)
                        end
                        offset = ((((offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    return @inverted
                end
        when "Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way"
                return @inverted != @state.held(self.s(3))
        when "Gamepads::C_Button_pressed"
                if @state.gamepadCount() > 0
                    return @inverted != @state.buttonHeld((self.n(1)).java_d2i, self.s(2))
                end
                return @inverted != @state.held(self.s(2))
        when "SpriteMultitouchJoystick::IsButtonPressed"
                return @inverted != @state.held(self.s(2))
        when "BackButton::onBackButtonPressed"
                return @inverted != @state.justPressed("Escape")
        when "KeyFromTextPressed", "KeyPressed"
                return @inverted != @state.held(self.s(1))
        when "DeviceVibration::StartVibration"
                @state.vibration.start((self.n(0)).java_d2i)
                return true
        when "DeviceVibration::StartVibrationPattern"
                @state.vibration.startPattern(self.s(0))
                return true
        when "SaveState::SetVariableSaveConfiguration"
                @state.saves.configure(self.p(1), "yes".casecmp?(self.p(2)) || (self.p(2).to_s.downcase == "true"), self.s(3))
                return true
        when "SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed"
                return @inverted != @state.saves.completed(@type.start_with?("SaveState::Save"), @type.end_with?("Succeeded"), @state.frameIndex())
        when "SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad"
                return @inverted != self.matches(@state.saves.elapsed(@type.end_with?("Save"), @state.sceneTime()), 1)
        when "DeviceSensors::ActivateOrientationListener"
                @state.listenForOrientation(true)
                return true
        when "DeviceSensors::DeactivateOrientationListener"
                @state.listenForOrientation(false)
                return true
        when "DeviceSensors::OrientationSensorActive"
                return @inverted != @state.orientationActive()
        when "DeviceVibration::StopVibration"
                @state.vibration.stop()
                return true
        when "ResetTimer"
                @state.resetTimer(self.s(1))
                return true
        when "NoCollisionPoint", "AnyCollisionPoint"
                begin
                    requireHit = (@type == "AnyCollisionPoint")
                    pointX = self.n(1)
                    pointY = self.n(2)
                    self.collect(name, @selection)
                    (@selection).java_for_each do |candidate|
                        if !(candidate.isDestroyed()) && @state.platforms.contains(candidate, (((pointX + @originX * (candidate.gdObject.scaleX).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((pointY + @originY * (candidate.gdObject.scaleY).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
                            return @inverted != requireHit
                        end
                    end
                    return @inverted == requireHit
                end
        when "NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny"
                matchRequired = (@type == "CursorOnAny")
                visibleOnly = (@type == "NoCursorOnVisibleObject")
                self.collect(name, @selection)
                (@selection).java_for_each do |candidate|
                    if visibleOnly && !(candidate.isVisible())
                        next
                    end
                    if !(candidate.isDestroyed()) && @state.overPointer(candidate, @util.MouseX(), @util.MouseY())
                        return @inverted != matchRequired
                    end
                end
                return @inverted == matchRequired
        when "NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"
                self.collect(name, @selection)
                joystickPressed = false
                (@selection).java_for_each do |joystick|
                    if @state.pressing(joystick)
                        joystickPressed = true
                        break
                    end
                end
                return @inverted != ((("NoJoystickPressed" == @type) ? !(joystickPressed) : joystickPressed))
        when "MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed"
                return @inverted != @state.pointerDown(self.s(1))
        when "SwipeGesture::EnableSwipeDetection"
                @state.swipe.enabled = (self.p(1).to_s.downcase == "true")
                if !(@state.swipe.enabled)
                    @state.swipe.active = false
                end
                return true
        when "SwipeGesture::SetLayer"
                @state.swipe.layer = self.s(2)
                return true
        when "SwipeGesture::DrawSwipe"
                self.collect(self.p(1), @selection)
                if @state.swipe.active
                    (@selection).java_for_each do |painter|
                        if painter.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                            swipe = @state.swipe
                            (painter.primitiveDrawing).draw(false, swipe.x - painter.getXP(), swipe.y - painter.getYP(), swipe.lastX - painter.getXP(), swipe.lastY - painter.getYP(), (self.n(2)).java_d2i)
                        end
                    end
                end
                return true
        when "SwipeGesture::IsSwipeInProgress"
                return @inverted != @state.swipe.active
        when "SwipeGesture::HasSwipeJustEnded"
                return @inverted != (@state.frameIndex() == @state.swipe.endFrame)
        when "SwipeGesture::SwipeDirection_4way"
                return @inverted != @state.swipe.direction(self.s(1))
        when "SwipeGesture::Distance", "SwipeGesture::Duration"
                return @inverted != self.matches(@state.swipe.value(@type, @state.sceneTime()), 1)
        when "AnyKeyPressed"
                return @inverted != @state.anyKeyPressed()
        when "NbObjet"
                return @inverted != self.matches(self.countInstances(name, @instanceFilters.length > 0), 1)
        when "KeyReleased"
                return @inverted != @state.justReleased(self.s(1))
        when "MouseButtonReleased"
                return @inverted != @state.pointerReleased(self.s(1))
        when "Physics2::GravityY"
                @state.physics().changeGravityY(self)
                return true
        when "Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled"
                return @inverted != (@state.physics().jointValue(@type["Physics2::".length..], (self.n(2)).java_d2i) != 0)
        when "Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed"
                @state.physics().adjustJoint(@type, self)
                return true
        when "Physics2::Gravity"
                @state.physics().gravity(self.n(2), self.n(3))
                return true
        when "Physics2::TimeScale"
                @state.physics().timeScale(self.n(2))
                return true
        when "Physics2::JointReactionForce"
                return @inverted != self.matches(@state.physics().reactionForce((self.n(2)).java_d2i), 3)
        when "Physics2::MouseJointTarget"
                @state.physics().target((self.n(2)).java_d2i, self.n(3), self.n(4))
                return true
        when "Physics2::Remove joint"
                @state.physics().remove((self.n(2)).java_d2i)
                return true
        when "HasAnyTouchOrMouseStarted", "HasAnyTouchStarted"
                return @inverted != @state.touchStarted
        when "KeyFromTextJustPressed"
                return @inverted != @state.justPressed(self.s(1))
        when "SetBooleanVariable"
                if name.include?(".")
                    booleanOwner = self.owner(name)
                    current = @variables.has(booleanOwner, name) && true.equals(@variables.get(booleanOwner, name))
                    @variables.set(booleanOwner, name, (("Toggle" == self.p(1)) ? !(current) : (self.p(1).to_s.downcase == "true")))
                    return true
                end
                @state.eventNumbers.put(name, ((self.p(1).to_s.downcase == "true") ? 1.0 : 0.0))
                return true
        when "BooleanVariable"
                if name.include?(".")
                    booleanOwner = self.owner(name)
                    current = @variables.has(booleanOwner, name) && true.equals(@variables.get(booleanOwner, name))
                    return @inverted != (current == (self.p(1).to_s.downcase == "true"))
                end
                return @inverted != ((@state.eventNumbers.getOrDefault(name, 0.0) != 0) == (self.p(1).to_s.downcase == "true"))
        when "VarGlobalTxt"
                begin
                    variable = self.structurePath(name)
                    value = (@variables.has(@game, variable) ? (@variables.get(@game, variable)).java_text : @game.implicitStructureStrings.getOrDefault(variable, ""))
                    return @inverted != GDInstructionOperands.compare((value <=> self.s(2)), self.p(1), 0)
                end
        when "BuiltinCommonInstructions::CompareStrings"
                if name.end_with?(".ObjectName()") && @state.hasPointerInput()
                    self.collect(name[0...((((name.length - ".ObjectName()".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @selection)
                    (@selection).java_for_each do |candidate|
                        if (@state.pressing(candidate) || @state.clicked(candidate)) && GDInstructionOperands.compare(candidate.gdObject.name.compareTo(self.s(2)), self.p(1), 0)
                            return !(@inverted)
                        end
                    end
                    return @inverted
                end
                return @inverted != GDInstructionOperands.compare(self.s(0).compareTo(self.s(2)), self.p(1), 0)
        when "TimerPaused"
                return @inverted != @state.timerPaused(self.s(1))
        when "PauseTimer"
                @state.pauseTimer(self.s(1), true)
                return true
        when "UnPauseTimer"
                @state.pauseTimer(self.s(1), false)
                return true
        when "RepeatEveryXSeconds::Repeat"
                return @inverted != @state.repeatEvery(self.s(1), self.n(2))
        when "Timer"
                return @inverted != (@state.timerSeconds(self.s(2)) >= self.n(1))
        when "KeyFromTextReleased"
                return @inverted != @state.justReleased(self.s(1))
        when "CompareTimer"
                return @inverted != self.matches(@state.timerSeconds(self.s(1)), 2)
        when "Inventories::HasItem"
                item = self.s(2)
                itemCount = "Inventories." + (self.s(1)).java_text + "." + (item).java_text + ".Count"
                return @inverted != (!(item.isEmpty()) && @variables.has(@scene, itemCount) && (@variables.get(@scene, itemCount)).to_f > 0.0)
        when "Inventories::AddItem", "Inventories::RemoveItem"
                return @behaviorExpressions.get(@type).processExtensionParams(["", self.s(1), self.s(2)], (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(3, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
        when "Sticker::IsStuck", "Sticker::Sticker::IsStuck"
                begin
                    first = ((@type == "Sticker::IsStuck") ? 1 : 0)
                    self.collect(self.p(first), @selection)
                    parents = ::Java::Util::ArrayList.new()
                    self.collect(self.p(((((first + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), parents)
                    if @resultNode >= 0
                        matches = @state.picks(@resultNode)
                        matches.reset()
                        found = false
                        (@selection).java_for_each do |child|
                            matches.consider(child)
                            attached = false
                            (parents).java_for_each do |parent|
                                if @state.attached(child, parent)
                                    attached = true
                                    break
                                end
                            end
                            if attached != @inverted
                                matches.include(child)
                                found = true
                            end
                        end
                        return found
                    end
                    (@selection).java_for_each do |child|
                        (parents).java_for_each do |parent|
                            if @state.attached(child, parent)
                                return !(@inverted)
                            end
                        end
                    end
                    return @inverted
                end
        when "Distance"
                if @distanceTargets
                    return self.selectDistanceTargets()
                end
                if @resultNode >= 0
                    return self.objects(name, index, picked)
                end
                self.collect(name, @selection)
                destinationsForDistance = ::Java::Util::ArrayList.new()
                self.collect(self.p(1), destinationsForDistance)
                distanceLimit = self.n(2)
                (@selection).java_for_each do |from|
                    if from.isDestroyed()
                        next
                    end
                    (destinationsForDistance).java_for_each do |to|
                        if from == to || to.isDestroyed()
                            next
                        end
                        dx = to.gdObject.CenterX() - from.gdObject.CenterX()
                        dy = to.gdObject.CenterY() - from.gdObject.CenterY()
                        if @inverted != (Math.sqrt(dx * dx + dy * dy) < distanceLimit)
                            self.pick(picked, from)
                            return true
                        end
                    end
                end
                return false
        when "LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving"
                return @inverted != GDLinkedGrid.pathAction(self, @type[@type.lastIndexOf("::") + 2..])
        when "LinkTools::CanReach"
                return self.canReach(picked)
        when "LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength"
                return @inverted != GDLinkedGrid.reach(self, @resultNode, (@type == "LinkTools::CanReachWithMaxWeight"))
        when "Isometry::SnapObjectToIsometricVirtualGrid"
                return GDLinkedGrid.snap(self)
        when "LinkTools::LinkIsometricRectangularNeighbors"
                return GDLinkedGrid.linkIsometric(self)
        when "MinesweeperFunctions::CalculateGridNeighbors"
                return self.calculateGridNeighbors()
        when "LinkTools::LinkHexagonalNeighbors"
                return self.linkHexagonalNeighbors(picked)
        when "LinkedObjects::PickObjectsLinkedTo"
                self.collect(self.p(1), @selection)
                sources = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), sources)
                if !(sources.isEmpty()) && picked.length > 0
                    source = self.sourceLayer(sources)
                    sources.clear()
                    sources.add(source)
                end
                linked = @state.picks(@resultNode)
                linked.reset()
                foundLink = false
                (@selection).java_for_each do |candidate|
                    linked.consider(candidate)
                    (sources).java_for_each do |source|
                        if candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate)
                            linked.include(candidate)
                            if !(foundLink)
                                self.pick(picked, candidate)
                            end
                            foundLink = true
                            break
                        end
                    end
                end
                return @inverted != foundLink
        when "LinkedObjects::RemoveLinkBetween"
                self.collect(self.p(1), @selection)
                linkedPartners = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), linkedPartners)
                (@selection).java_for_each do |source|
                    (linkedPartners).java_for_each do |partner|
                        source.linkedGDGameLayerList.remove(partner)
                        partner.linkedGDGameLayerList.remove(source)
                    end
                end
                return true
        when "LinkedObjects::RemoveAllLinksOf"
                self.collect(self.p(1), @selection)
                jfaN156653 = picked
                jfiN156653 = 0
                while jfiN156653 < jfaN156653.length
                    selectedOwner = jfaN156653[jfiN156653]
                    jfiN156653 += 1
                    if selectedOwner != nil && @selection.contains(selectedOwner)
                        @selection.clear()
                        @selection.add(selectedOwner)
                        break
                    end
                end
                (@selection).java_for_each do |linkedOwner|
                    GDInstruction.unlinkAll(linkedOwner)
                end
                return true
        when "RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject"
                return self.followRectangleBorder(picked)
        when "LinkedObjects::LinkObjects"
                self.collect(self.p(1), @selection)
                if @createdOrbitTarget && @selection.size() > 1
                    @selection.subList(0, ((((@selection.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
                end
                partners = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), partners)
                if @instanceFilters.length > 0 && picked.length == 1
                    GDInstruction.restrictLinkSource(@selection, picked[0])
                    GDInstruction.restrictLinkSource(partners, picked[0])
                end
                if @nearestNode >= 0 && @state.nearestByNode.containsKey(@nearestNode)
                    nearest = @state.nearestByNode.get(@nearestNode)
                    if @selection.contains(nearest)
                        @selection.clear()
                        @selection.add(nearest)
                    end
                    if partners.contains(nearest)
                        partners.clear()
                        partners.add(nearest)
                    end
                end
                (@selection).java_for_each do |first|
                    (partners).java_for_each do |second|
                        GDInstruction.link(first, second)
                    end
                end
                return true
        when "CharacterMovement::ChooseAnimationDirection"
                return self.objects(self.p(1), index, picked)
        when "PickRandomInstance", "AjoutHasard"
                return self.objects((self.p(1).isEmpty() ? name : self.p(1)), index, picked)
        when "ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween"
                return self.objects(self.p(3), index, picked)
        when "SnapToGrid::SnapObjectToVirtualGrid"
                return self.objects(self.p(1), index, picked)
        when "AjoutObjConcern", "PickAllInstances"
                self.collect((self.p(1).isEmpty() ? name : self.p(1)), @selection)
                return !(@inverted)
        when "Raycaster3D::RaycastFromCameraCenter"
                return @inverted != self.castViewRay(picked)
        when "SceneInstancesCount"
                return @inverted != self.matches(self.countInstances(self.p(1), false), 2)
        when "BuiltinCommonInstructions::CompareNumbers", "Egal"
                return @inverted != self.matches(self.n(0), 1)
        when "RenderToSprite::RenderObject"
                begin
                    self.collect(self.p(1), @selection)
                    if @selection.isEmpty()
                        return false
                    end
                    sprites = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), sprites)
                    if sprites.isEmpty()
                        return false
                    end
                    target = (@createdOrbitTarget ? sprites.get(((((sprites.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) : self.sourceLayer(sprites))
                    return @state.renderStroke(self.sourceLayer(@selection), target)
                end
        when "RenderToSprite::RenderScene"
                begin
                    self.collect(self.p(1), @selection)
                    if @selection.isEmpty()
                        return true
                    end
                    target = self.pickedViewLayer()
                    if target.renderView == ::Org::Allbinary::Game::Layer::GDRenderView::EMPTY
                        target.renderView = ::Org::Allbinary::Game::Layer::GDRenderView.new()
                    end
                    target.renderView.capture(@state.layerManager, @state.cameraLeft(""), @state.cameraTop(""), @util.SceneWindowWidth(), @util.SceneWindowHeight(), self.p(2))
                    return true
                end
        when "FixCamera"
                begin
                    self.collect(self.p(1), @selection)
                    if @selection.isEmpty()
                        return true
                    end
                    focus = self.pickedViewLayer().gdObject
                    camera = self.s(6)
                    width = @util.SceneWindowWidth()
                    height = @util.SceneWindowHeight()
                    left = ((self.n(2)).java_d2i).java_max(((((((self.n(4)).java_d2i - width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(focus.X() + ((focus.width - width)).java_div(2)))
                    top = ((self.n(3)).java_d2i).java_max(((((((self.n(5)).java_d2i - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(focus.Y() + ((focus.height - height)).java_div(2)))
                    @state.centerWorldView(camera, left, top)
                    return true
                end
        when "CentreCamera", "CenterCameraOnObject"
                self.collect(self.p(1), @selection)
                if !(@selection.isEmpty())
                    focus = @selection.get(0).gdObject
                    camera = self.s(3)
                    left = focus.X() + (focus.width).java_div(2) - (@util.SceneWindowWidth()).java_div(2)
                    top = focus.Y() + (focus.height).java_div(2) - (@util.SceneWindowHeight()).java_div(2)
                    if @roomView
                        @state.centerWorldView(camera, left, top)
                        return true
                    end
                    physicsTarget = @state.hasPhysics() && @state.physics().hasAnchor(@selection.get(0), "Center")
                    if physicsTarget && ("yes".casecmp?(self.p(2)) || "true".casecmp?(self.p(2)))
                        @state.physics().followCamera(camera, @selection.get(0))
                    end
                    if @state.usesGroupCamera(camera) || @state.platforms.hasBodies() || @state.topDown.usesGrid(@selection.get(0)) || @state.hasPhysics()
                        @state.centerWorldView(camera, left, top)
                    else
                        self.setCameraOrigin(camera, @state.cameraLeft(camera) + left, @state.cameraTop(camera) + top)
                    end
                end
                return true
        when "SceneJustResumed"
                return @inverted != @state.resumed
        when "WithThreeJS::Rotate3DCameraLikeHead"
                sign = (("-" == self.p(1)) ? -1 : 1)
                if ("=" == self.p(1))
                    @state.cameraPitch = 0
                    @state.cameraYaw = 0
                end
                if !(self.p(2).isEmpty())
                    @state.cameraPitch += (sign).to_f * self.n(2)
                end
                if !(self.p(3).isEmpty())
                    @state.cameraYaw += (sign).to_f * self.n(3)
                end
                return true
        when "ChangeTimeScale"
                scale = self.n(1)
                if scale >= 0.0 && Double.isFinite(scale)
                    @state.timeScale = scale
                end
                return true
        when "ChangeLayerTimeScale"
                layerScale = self.n(2)
                if layerScale >= 0.0 && Double.isFinite(layerScale)
                    @state.layerTimeScale.put(self.s(1), layerScale)
                end
                return true
        when "TimeScale"
                return @inverted != self.matches(@state.timeScale, 1)
        when "CameraCenterX"
                return @inverted != self.matches(@state.cameraLeft(self.s(3)) + @util.SceneWindowWidth() / 2.0, 1)
        when "CameraCenterY"
                return @inverted != self.matches(@state.cameraTop(self.s(3)) + @util.SceneWindowHeight() / 2.0, 1)
        when "LayerTimeScale"
                return @inverted != self.matches(@state.layerTimeScale.getOrDefault(self.s(1), 1.0), 2)
        else
                return self.objects(name, index, picked)
        end
    end

    def execute(*java_overload_args)
        return execute_j0(*java_overload_args) if java_overload_args.length == 0
        return execute_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method execute takes #{java_overload_args.length} arguments"
    end
    

    def withNumberFilter(name, operator, value, inverted)
        @numberFilters.add([name, operator, value, (inverted).java_text])
        return self
    end
    java_overload :withNumberFilter, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && (java_overload_args[3] == true || java_overload_args[3] == false) end
    

    # throws Exception
    def matchesNumbers(anyType)
        (@numberFilters).java_for_each do |filter|
            value = self.numericVariable(anyType, filter[0])
            if (filter[3].to_s.downcase == "true") == GDInstructionOperands.compare(value, filter[1], self.number(filter[2]))
                return false
            end
        end
        return true
    end
    java_overload :matchesNumbers, 1, -> { [::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
    

    def withStringFilter(name, operator, text, inverted)
        @stringFilters.add([name, operator, text, (inverted).java_text])
        return self
    end
    java_overload :withStringFilter, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) && (java_overload_args[3] == true || java_overload_args[3] == false) end
    

    def withCaptionFilter(operator, text, inverted)
        @captionFilters.add([operator, text, (inverted).java_text])
        return self
    end
    java_overload :withCaptionFilter, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2] == true || java_overload_args[2] == false) end
    

    # throws Exception
    def matchesCaptions(layer)
        (@captionFilters).java_for_each do |filter|
            comparison = layer.Text().compareTo(self.text(filter[1]))
            if (filter[2].to_s.downcase == "true") == GDInstructionOperands.compare(comparison, filter[0], 0)
                return false
            end
        end
        return true
    end
    java_overload :matchesCaptions, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def matchesStrings(anyType)
        (@stringFilters).java_for_each do |filter|
            stored = (@variables.has(anyType, filter[0]) ? @variables.get(anyType, filter[0]).to_s : "")
            if (filter[3].to_s.downcase == "true") == GDInstructionOperands.compare(stored.compareTo(self.text(filter[2])), filter[1], 0)
                return false
            end
        end
        return true
    end
    java_overload :matchesStrings, 1, -> { [::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
    

    def withAccumulatedForce()
        @accumulatedForce = true
        return self
    end
    java_overload :withAccumulatedForce, 0
    

    def withBehaviorAction(node, *defaults)
        @behaviorAction = true
        @behaviorExpressions.put(@type, node)
        @behaviorDefaults = defaults
        return self
    end
    

    def withHealthDefaults(initial, maximum)
        @healthDefaults = [["Health", "Number", initial], ["CurrentHealth", "Number", initial], ["MaxHealth", "Number", maximum]]
        return self
    end
    java_overload :withHealthDefaults, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def withSwipe(seconds, distance)
        seconds = seconds.to_f
        distance = distance.to_f
        @swipeSeconds = seconds
        @swipeDistance = distance
        return self
    end
    java_overload :withSwipe, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def withBehaviorExpression(function, node)
        @behaviorExpressions.put(function, node)
        return self
    end
    java_overload :withBehaviorExpression, 2, -> { [nil, ::Org::Allbinary::Game::Layout::GDNode] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDNode)) end
    

    # throws Exception
    def behaviorValue(layer, function, argument)
        name = function.gsub("::this.gdUtil.", "::")
        if name.end_with?("::JoystickAngle")
            return @state.joystick(layer, true)
        end
        if name.end_with?("::JoystickForce")
            return @state.joystick(layer, false)
        end
        if name.end_with?(".ObjectStack::Height")
            return (@state.stack(layer).size()).to_f
        end
        if name.end_with?(".ObjectStack::HeightOf")
            elements = ::Java::Util::ArrayList.new()
            self.collect(argument.trim(), elements)
            if elements.isEmpty()
                return (-1).to_f
            end
            stack = @state.stack(layer)
            if @selected < @selection.size() && elements.contains(@selection.get(@selected))
                return stack.indexOf(@selection.get(@selected))
            end
            return stack.indexOf(self.sourceLayer(elements))
        end
        if name.end_with?(".ObjectSpawner::SpawnerCapacity")
            return @state.spawner(layer).capacity
        end
        if name.end_with?(".ObjectSpawner::SpawnPeriod")
            return @state.spawner(layer).period
        end
        if name.end_with?("::AimingAngle") || name.include?(".PlayingCard::")
            return GDInstruction.superclass.java_super_method(:behaviorValue, 3).bind(self).call(layer, function, argument)
        end
        expression = @behaviorExpressions.get(name)
        if expression == nil
            return GDInstruction.superclass.java_super_method(:behaviorValue, 3).bind(self).call(layer, function, argument)
        end
        behavior = name[name.indexOf(".") + 1...(name.index("::") || -1)]
        arguments = (argument.isEmpty() ? ["", layer, behavior] : ["", layer, behavior, self.number(argument)])
        expression.processExtensionParams(arguments, (Array.new(arguments.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(arguments.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(arguments.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
        return (expression.getReturnValue()).to_f
    end
    java_overload :behaviorValue, 3, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::String)) end
    

    def withButtonFilter(type, inverted)
        @buttonFilter = type
        @buttonInverted = inverted
        return self
    end
    java_overload :withButtonFilter, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1] == true || java_overload_args[1] == false) end
    

    # throws Exception
    def buttonMatches(layer, type)
        if !(@state.layerVisible(layer.gdObject.gdLayerName))
            return false
        end
        if type.end_with?("::IsClicked")
            return @state.clicked(layer)
        end
        if type.end_with?("::IsPressed")
            return @state.pressing(layer)
        end
        if type.end_with?("::IsPressedOutside")
            return @state.pressedOutside(layer)
        end
        over = @state.hovered(layer, @util.MouseX(), @util.MouseY())
        if type.end_with?("::IsHovered")
            return over && !(@state.pressing(layer))
        end
        return !(over) && !(@state.pressing(layer)) && !(@state.pressedOutside(layer))
    end
    java_overload :buttonMatches, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def withPointerSelection(name)
        @pointerSelection = name
        return self
    end
    java_overload :withPointerSelection, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def withCollisionOrigin(x, y)
        x = x.to_f
        y = y.to_f
        @originX = x
        @originY = y
        return self
    end
    java_overload :withCollisionOrigin, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Numeric) end
    

    def withPointerSource()
        @pointerSource = true
        return self
    end
    java_overload :withPointerSource, 0
    

    def withPointerFilter()
        @pointerFilter = true
        return self
    end
    java_overload :withPointerFilter, 0
    

    def withCreatedMarchingField(width, height)
        @fieldCellWidth = width
        @fieldCellHeight = height
        return self.withNewestInstance()
    end
    java_overload :withCreatedMarchingField, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def withNewestStackMember()
        @newestStackMember = true
        return self
    end
    java_overload :withNewestStackMember, 0
    

    def withCreatedOrbitTarget()
        return self.withNewestInstance()
    end
    java_overload :withCreatedOrbitTarget, 0
    

    def withNewestInstance()
        @createdOrbitTarget = true
        return self
    end
    java_overload :withNewestInstance, 0
    

    def withPlatformCollisionSelection()
        @platformCollisionSelection = true
        return self
    end
    java_overload :withPlatformCollisionSelection, 0
    

    def withIteratedCollisionTarget()
        @iteratedCollisionTarget = true
        return self
    end
    java_overload :withIteratedCollisionTarget, 0
    

    def withCollisionSlot(slot)
        @collisionSlot = slot
        return self
    end
    java_overload :withCollisionSlot, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def self.tileOverlap(map, left, top, right, bottom)
        left = left.to_f
        top = top.to_f
        right = right.to_f
        bottom = bottom.to_f
        surfaces = map.tileSurfaces
        i = 0
        while i < surfaces.length
            if right > map.getXP() + surfaces[i] && bottom > map.getYP() + surfaces[i + 1] && left < map.getXP() + surfaces[i + 2] && top < map.getYP() + surfaces[i + 3]
                return true
            end
            i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return false
    end
    

    # throws Exception
    def self.intersectsTiles(map, other)
        surfaces = other.tileSurfaces
        if (surfaces).equal?(::Org::Allbinary::Game::Layer::GDGameLayer::NO_TILE_SURFACES)
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
        end
        i = 0
        while i < surfaces.length
            if GDInstruction.tileOverlap(map, other.getXP() + surfaces[i], other.getYP() + surfaces[i + 1], other.getXP() + surfaces[i + 2], other.getYP() + surfaces[i + 3])
                return true
            end
            i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return false
    end
    

    def self.orbitContact(surface, moving, contact)
        angle = ((surface.Angle()) * Math::PI / 180)
        cos = Math.cos(angle)
        sin = Math.sin(angle)
        dx = moving.CenterX() - surface.CenterX()
        dy = moving.CenterY() - surface.CenterY()
        c = (cos).abs
        s = (sin).abs
        if 2.0 * (dx).abs > moving.width + c * surface.width + s * surface.height || 2.0 * (dy).abs > moving.height + s * surface.width + c * surface.height
            return false
        end
        u = dx * cos + dy * sin
        v = dy * cos - dx * sin
        along = (surface.width + c * moving.width + s * moving.height) * 0.5 - (u).abs
        across = (surface.height + s * moving.width + c * moving.height) * 0.5 - (v).abs
        if along < 0.0 || across < 0.0
            return false
        end
        if contact.length == 3
            sign = Math.copySign(1.0, (along < across ? u : v))
            contact[0] = sign * ((along < across ? cos : -sin))
            contact[1] = sign * ((along < across ? sin : cos))
            contact[2] = (along).java_min(across) + 1.0
        end
        return true
    end
    

    def self.fieldContact(field, body, displacement)
        left = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        right = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        top = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        bottom = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        west = 0.0
        east = 0.0
        north = 0.0
        south = 0.0
        bounds = field.hitboxes()
        i = 0
        while i < bounds.length
            x = bounds[i]
            y = bounds[i + 1]
            endX = ((((x + bounds[i + 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            endY = ((((y + bounds[i + 3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if right <= (x).to_f || left >= (endX).to_f || top >= (endY).to_f || bottom <= (y).to_f
                i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            if displacement.length == 0
                return true
            end
            west = (west).java_max(right - (x).to_f)
            east = (east).java_max((endX).to_f - left)
            north = (north).java_max(bottom - (y).to_f)
            south = (south).java_max((endY).to_f - top)
            i = ((((i + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if west == 0.0
            return false
        end
        dx = (west < east ? -(west).ceil : (east).ceil)
        dy = (north < south ? -(north).ceil : (south).ceil)
        displacement[0] = ((dx).abs < (dy).abs ? dx : 0)
        displacement[1] = ((dx).abs < (dy).abs ? 0 : dy)
        return true
    end
    

    # throws Exception
    def self.intersects(first, second)
        if first == second || first.isDestroyed() || second.isDestroyed()
            return false
        end
        if first.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
            return GDInstruction.fieldContact(first.field, second, NO_CONTACT)
        end
        if second.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
            return GDInstruction.fieldContact(second.field, first, NO_CONTACT)
        end
        if first.hasPathBox() && second.hasPathBox()
            return first.pathContact(second)
        end
        a = first.gdObject
        b = second.gdObject
        if b.orbitSurface && a.Angle() == 0
            return GDInstruction.orbitContact(b, a, NO_CONTACT)
        end
        if a.orbitSurface && b.Angle() == 0
            return GDInstruction.orbitContact(a, b, NO_CONTACT)
        end
        if a.Angle() == 0 && b.Angle() == 0 && a.width > 0 && a.height > 0 && b.width > 0 && b.height > 0
            if a.collisionParts().length > 0 && b.collisionParts().length == 0
                return a.intersectsCenteredParts(b)
            end
            if b.collisionParts().length > 0 && a.collisionParts().length == 0
                return b.intersectsCenteredParts(a)
            end
        end
        if a.width > 0 && b.width > 0 && a.height > 0 && b.height > 0 && (GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft") || GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft") || GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop") || GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop"))
            return false
        end
        if first.tileSurfaces != ::Org::Allbinary::Game::Layer::GDGameLayer::NO_TILE_SURFACES
            return GDInstruction.intersectsTiles(first, second)
        end
        if second.tileSurfaces != ::Org::Allbinary::Game::Layer::GDGameLayer::NO_TILE_SURFACES
            return GDInstruction.intersectsTiles(second, first)
        end
        if b.width == 0 && b.height == 0 && a.width > 0 && a.height > 0
            return second.getCollidableInferface().isCollision(second, first)
        end
        return first.getCollidableInferface().isCollision(first, second)
    end
    

    def self.restrictLinkSource(layers, source)
        if layers.contains(source)
            layers.clear()
            layers.add(source)
        end
    end
    

    # throws Exception
    def followRectangleBorder(picked)
        self.collect(self.p(1), @selection)
        if picked.length == 1
            GDInstruction.restrictLinkSource(@selection, picked[0])
        end
        centers = ::Java::Util::ArrayList.new()
        self.collect(self.p(3), centers)
        chooseCorner = (@type == "RectangleMovement::MoveToNearestCorner")
        (@selection).java_for_each do |moving|
            if moving.isDestroyed() || moving.rectanglePath == ::Org::Allbinary::Game::Layer::GDRectanglePath::EMPTY
                next
            end
            selectedCenter = -1
            distance = Float::INFINITY
            i = 0
            while i < centers.size()
                center = centers.get(i)
                if moving == center || center.isDestroyed()
                    i += 1; next
                end
                if moving.linkedGDGameLayerList.contains(center)
                    selectedCenter = i
                    break
                end
                nextDistance = GDInstructionOperands.distanceToClosestEdge(center, moving)
                if nextDistance < distance
                    distance = nextDistance
                    selectedCenter = i
                end
                i += 1
            end
            if selectedCenter < 0
                next
            end
            center = centers.get(selectedCenter)
            if !(moving.linkedGDGameLayerList.contains(center))
                GDInstruction.link(moving, center)
                @variables.set(moving.gdObject, "__RectangleMovement.Linked", true)
                @variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            end
            path = moving.rectanglePath
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"))
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"))
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"))
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"))
            if chooseCorner
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
            end
        end
        return true
    end
    java_overload :followRectangleBorder, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withUnlinkOnDelete()
        @unlinkOnDelete = true
        return self
    end
    java_overload :withUnlinkOnDelete, 0
    

    # throws Exception
    def self.unlinkAll(owner)
        links = owner.linkedGDGameLayerList
        n = ((((links.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while n >= 0
            partner = links.get(n)
            partner.linkedGDGameLayerList.remove(owner)
            n = ((((n - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        links.clear()
    end
    

    # throws Exception
    def self.link(first, second)
        if first == second || first.isDestroyed() || second.isDestroyed()
            return
        end
        if !(first.linkedGDGameLayerList.contains(second))
            first.linkedGDGameLayerList.add(second)
        end
        if !(second.linkedGDGameLayerList.contains(first))
            second.linkedGDGameLayerList.add(first)
        end
    end
    

    def self.bombCoordinate(position)
        return ((((((((((position).to_f / (BOMB_CELL).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * BOMB_CELL) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    # throws Exception
    def canPutBomb(player)
        settings = "__behavior." + (self.p(1)).java_text + "."
        capacity = ((self.numericVariable(player.gdObject, (settings).java_text + "BombCapacity")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        id = ((self.numericVariable(player.gdObject, (settings).java_text + "Id")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        x = GDInstruction.bombCoordinate(player.gdObject.X())
        y = GDInstruction.bombCoordinate(player.gdObject.Y())
        self.collectScene(self.p(2), @state.bombCandidates)
        owned = 0
        (@state.bombCandidates).java_for_each do |bomb|
            if bomb.isDestroyed()
                next
            end
            if bomb.gdObject.X() == x && bomb.gdObject.Y() == y
                return false
            end
            if self.numericVariable(bomb.gdObject, "__behavior." + (self.p(3)).java_text + ".PlayerId") == id
                owned = ((((owned + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return owned < capacity
    end
    java_overload :canPutBomb, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def putBomb(player)
        factory = @namedObjects.get(self.p(2))
        if factory == nil || !(self.canPutBomb(player))
            return
        end
        settings = "__behavior." + (self.p(1)).java_text + "."
        id = ((self.numericVariable(player.gdObject, (settings).java_text + "Id")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        range = ((self.numericVariable(player.gdObject, (settings).java_text + "BombRange")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        x = GDInstruction.bombCoordinate(player.gdObject.X())
        y = GDInstruction.bombCoordinate(player.gdObject.Y())
        bomb = factory.create(@state, x, y, "")
        behavior = "__behavior." + (self.p(3)).java_text + "."
        @variables.set(bomb.gdObject, (behavior).java_text + "PlayerId", id)
        @variables.set(bomb.gdObject, (self.p(3)).java_text + "::PlayerId", id)
        @variables.set(bomb.gdObject, (behavior).java_text + "ExplosionRange", range)
        @variables.set(bomb.gdObject, "IsOverlaping." + (id).to_s, true)
        @state.resetObjectTimer(bomb, "Detonator")
        bomb.gdObject.zOrder = bomb.gdObject.placementDepthBase + y + BOMB_DEPTH
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP())
        @state.updateDepth(bomb)
    end
    java_overload :putBomb, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def bombContact(player, allow)
        key = "IsOverlaping." + (((self.numericVariable(player.gdObject, "__behavior." + (self.p(1)).java_text + ".Id")).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })).to_s
        self.collectScene(self.p(2), @state.bombCandidates)
        (@state.bombCandidates).java_for_each do |bomb|
            if bomb.isDestroyed()
                next
            end
            touching = GDInstruction.intersects(player, bomb)
            if allow
                if touching
                    @variables.set(bomb.gdObject, key, true)
                end
                next
            end
            if true.equals(@variables.get(bomb.gdObject, key))
                distance = Math.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY())
                if distance <= (BOMB_CLEARANCE).to_f
                    next
                end
                @variables.set(bomb.gdObject, key, false)
            end
            if touching
                @state.topDown.separate(player, bomb)
            end
        end
    end
    java_overload :bombContact, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1] == true || java_overload_args[1] == false) end
    

    # throws Exception
    def calculateGridNeighbors()
        self.collect(self.p(1), @selection)
        neighbors = ::Java::Util::ArrayList.new()
        self.collect(self.p(2), neighbors)
        (@selection).java_for_each do |cell|
            if cell.isDestroyed()
                next
            end
            tile = cell.gdObject
            centerX = tile.CenterX()
            centerY = tile.CenterY()
            count = 0
            row = -1
            while row <= 1
                column = -1
                while column <= 1
                    x = centerX + column * tile.width
                    y = centerY + row * tile.width
                    (neighbors).java_for_each do |neighbor|
                        if neighbor == cell || neighbor.isDestroyed()
                            next
                        end
                        if self.linkPoint(neighbor, x + @originX * (neighbor.gdObject.scaleX).abs, y + @originY * (neighbor.gdObject.scaleY).abs)
                            count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            break
                        end
                    end
                    column = ((((column + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @variables.set(tile, GDInstructionOperands::GRID_NEIGHBORS, count)
        end
        return true
    end
    java_overload :calculateGridNeighbors, 0
    

    # throws Exception
    def linkHexagonalNeighbors(picked)
        self.collect(self.p(1), @selection)
        if picked.length == 1
            GDInstruction.restrictLinkSource(@selection, picked[0])
        end
        neighbors = ::Java::Util::ArrayList.new()
        self.collect(self.p(2), neighbors)
        width = self.n(3)
        row = self.n(4) * 0.75
        (@selection).java_for_each do |source|
            if source.isDestroyed()
                next
            end
            (neighbors).java_for_each do |neighbor|
                if neighbor == source || neighbor.isDestroyed()
                    next
                end
                x = source.gdObject.X() + @originX * (neighbor.gdObject.scaleX).abs
                y = source.gdObject.Y() + @originY * (neighbor.gdObject.scaleY).abs
                if self.linkPoint(neighbor, x + width, y) || self.linkPoint(neighbor, x - width, y) || self.linkPoint(neighbor, x + width / 2.0, y + row) || self.linkPoint(neighbor, x - width / 2.0, y + row) || self.linkPoint(neighbor, x + width / 2.0, y - row) || self.linkPoint(neighbor, x - width / 2.0, y - row)
                    GDInstruction.link(source, neighbor)
                end
            end
        end
        return true
    end
    java_overload :linkHexagonalNeighbors, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def linkPoint(neighbor, x, y)
        x = x.to_f
        y = y.to_f
        return @state.platforms.contains(neighbor, (((((x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    java_overload :linkPoint, 3, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric) end
    

    # throws Exception
    def canReach(picked)
        result = @state.picks(@resultNode)
        result.reset()
        self.collectScene(self.p(1), @selection)
        (@selection).java_for_each do |candidate|
            result.consider(candidate)
        end
        self.collect(self.p(1), @selection)
        remaining = ::Java::Util::IdentityHashMap.new()
        (@selection).java_for_each do |candidate|
            if !(candidate.isDestroyed())
                remaining.put(candidate, true)
            end
        end
        queue = ::Java::Util::ArrayList.new()
        self.collect(self.p(2), queue)
        head = 0
        distance = 0
        found = false
        while head < queue.size()
            end_ = queue.size()
            while head < end_
                source = queue.get((jp = head; head = ((((head + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp))
                if source.isDestroyed()
                    next
                end
                if distance == 0
                    @variables.set(source.gdObject, "__linkTools.weightSum", 0)
                end
                links = source.linkedGDGameLayerList
                i = 0
                while i < links.size()
                    adjacent = links.get(i)
                    if remaining.remove(adjacent) == nil
                        i += 1; next
                    end
                    result.include(adjacent)
                    @variables.set(adjacent.gdObject, "__linkTools.weightSum", ((((distance + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    queue.add(adjacent)
                    if !(found)
                        self.pick(picked, adjacent)
                    end
                    found = true
                    i += 1
                end
            end
            distance = ((((distance + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return @inverted != found
    end
    java_overload :canReach, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withCollisionPair(output, moving)
        @resultNode = output
        @pairSelection = true
        @movingPair = moving
        return self
    end
    java_overload :withCollisionPair, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1] == true || java_overload_args[1] == false) end
    

    # throws Exception
    def selectPhysicsPairs()
        matches = @state.picks(@resultNode)
        matches.reset()
        targets = ::Java::Util::ArrayList.new()
        self.collect(self.p(2), targets)
        started = (@type == "Physics2::CollisionStarted")
        (@selection).java_for_each do |layer|
            matches.consider(layer)
        end
        if !(@inverted)
            (targets).java_for_each do |target|
                matches.consider(target)
            end
        end
        found = false
        (@selection).java_for_each do |layer|
            if layer.isDestroyed()
                next
            end
            hit = false
            (targets).java_for_each do |target|
                if layer != target && !(target.isDestroyed()) && @state.physics().touching(layer, target, started)
                    hit = true
                    if !(@inverted)
                        matches.include(target)
                    end
                end
            end
            if hit != @inverted
                matches.include(layer)
                found = true
            end
        end
        return found
    end
    java_overload :selectPhysicsPairs, 0
    

    # throws Exception
    def selectPair()
        matches = @state.picks(@resultNode)
        matches.reset()
        targets = ::Java::Util::ArrayList.new()
        self.collect(self.p(1), targets)
        (@selection).java_for_each do |layer|
            matches.consider(layer)
        end
        (targets).java_for_each do |layer|
            matches.consider(layer)
        end
        found = false
        (@selection).java_for_each do |source|
            if source.isDestroyed()
                next
            end
            blocked = false
            (targets).java_for_each do |target|
                if source == target || target.isDestroyed()
                    next
                end
                a = source.gdObject
                b = target.gdObject
                x = a.X() - a.boxOriginX * (a.scaleX).abs
                y = a.Y() - a.boxOriginY * (a.scaleY).abs
                u = b.X() - b.boxOriginX * (b.scaleX).abs
                v = b.Y() - b.boxOriginY * (b.scaleY).abs
                if x + a.width <= u || x >= u + b.width || y + a.height <= v || y >= v + b.height
                    next
                end
                if @inverted
                    blocked = true
                    break
                end
                if @movingPair
                    if @pairFrame == @state.frameIndex() && @previousPairX == a.X() && @previousPairY == a.Y()
                        raise ::Java::Lang::IllegalStateException.new("Collision loop did not move " + (a.name).java_text)
                    end
                    @pairFrame = @state.frameIndex()
                    @previousPairX = a.X()
                    @previousPairY = a.Y()
                end
                matches.include(source)
                matches.include(target)
                return true
            end
            if @inverted && !(blocked)
                matches.include(source)
                found = true
            end
        end
        return found
    end
    java_overload :selectPair, 0
    

    def saveActionPair(source, target)
        @collisionContext[0] = source
        @collisionContext[1] = target
        self.pick(@collisionContext, source)
        targetIndex = ((((@collisionActionOffset + @collisionSlot) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @collisionSlot >= 0 && targetIndex < @collisionContext.length
            @collisionContext[targetIndex] = target
        end
    end
    java_overload :saveActionPair, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def filteredContact(source, target)
        a = source.gdObject
        b = target.gdObject
        if @parameters.length > 4 && a.Angle() == 0 && b.Angle() == 0
            tolerance = (("yes" == self.p(4)) ? 1 : 0)
            return a.X() + a.width >= b.X() + tolerance && b.X() + b.width >= a.X() + tolerance && a.Y() + a.height >= b.Y() + tolerance && b.Y() + b.height >= a.Y() + tolerance
        end
        return GDInstruction.intersects(source, target)
    end
    java_overload :filteredContact, 2, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def collisionSelection(picked)
        targets = ::Java::Util::ArrayList.new()
        self.collect(self.p(1), targets)
        filter = (@type == "CollisionNP")
        selection = @state.picks(@resultNode)
        if filter
            selection.reset()
        end
        matched = false
        (@selection).java_for_each do |source|
            if source.isDestroyed()
                next
            end
            overlap = false
            (targets).java_for_each do |target|
                if source == target || target.isDestroyed()
                    next
                end
                overlap = (filter ? self.filteredContact(source, target) : GDInstruction.intersects(source, target))
                if overlap
                    if filter && !(matched) && !(@inverted) && @collisionActionOffset >= 0
                        self.saveActionPair(source, target)
                    end
                    break
                end
            end
            if filter
                selection.consider(source)
                if @inverted != overlap
                    if !(matched)
                        self.pick(picked, source)
                        self.pick(@createSource, source)
                    end
                    selection.include(source)
                    matched = true
                end
            elsif overlap != (@type == "AllCollide")
                return @inverted
            end
        end
        return (filter ? matched : !(@inverted))
    end
    java_overload :collisionSelection, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    # throws Exception
    def colliding(picked)
        candidates = ::Java::Util::ArrayList.new()
        self.collect(self.p(1), candidates)
        if @iteratedCollisionTarget && @collisionSlot >= 0 && @collisionSlot < picked.length
            iteration = picked[@collisionSlot]
            if !(candidates.contains(iteration))
                return @inverted
            end
            candidates.clear()
            candidates.add(iteration)
        end
        if @targetCollision >= 0
            hits = @state.picks(@targetCollision)
            hits.reset()
            found = false
            (candidates).java_for_each do |second|
                hits.consider(second)
                if second.isDestroyed()
                    next
                end
                contact = false
                (@selection).java_for_each do |first|
                    if first != second && !(first.isDestroyed()) && self.filteredContact(first, second)
                        contact = true
                        if @collisionActionOffset >= 0
                            self.saveActionPair(first, second)
                        else
                            self.pick(@collisionContext, first)
                        end
                        if @collisionSlot >= 0 && @collisionSlot < @collisionContext.length
                            @collisionContext[@collisionSlot] = second
                        end
                        break
                    end
                end
                if contact != @inverted
                    hits.include(second)
                    found = true
                end
            end
            return found
        end
        (@selection).java_for_each do |first|
            if first.isDestroyed()
                next
            end
            (candidates).java_for_each do |second|
                if first == second || second.isDestroyed()
                    next
                end
                if GDInstruction.intersects(first, second)
                    if @inverted
                        return false
                    end
                    if @collisionActionOffset >= 0
                        self.saveActionPair(first, second)
                    end
                    self.pick(picked, first)
                    if @collisionSlot >= 0 && @collisionSlot < picked.length
                        picked[@collisionSlot] = second
                    end
                    return true
                end
            end
        end
        return @inverted
    end
    java_overload :colliding, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    # throws Exception
    def dragCamera()
        if @state.startedTouches() > 0 && !(@state.hasPointer(@cameraPointer))
            @cameraPointer = @state.startedId(0)
            @previousPointerX = @state.touchCoordinate(@cameraPointer, true)
            @previousPointerY = @state.touchCoordinate(@cameraPointer, false)
        end
        if !(@state.hasPointer(@cameraPointer))
            @cameraPointer = -1
            return
        end
        name = self.s(2)
        direction = self.s(3)
        x = @state.touchCoordinate(@cameraPointer, true)
        y = @state.touchCoordinate(@cameraPointer, false)
        dx = (direction.equals("vertical") ? 0 : ((((@previousPointerX - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        dy = (direction.equals("horizontal") ? 0 : ((((@previousPointerY - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @previousPointerX = x
        @previousPointerY = y
        if @roomView
            zoom = @state.cameraZoom(name)
            @state.centerWorldView(name, @state.cameraLeft(name) + ((((((dx).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @state.cameraTop(name) + ((((((dy).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            return
        end
        self.setCameraOrigin(name, @state.cameraLeft(name) + dx, @state.cameraTop(name) + dy)
    end
    java_overload :dragCamera, 0
    

    def withDistanceTargets(output)
        @distanceTargets = true
        @resultNode = output
        return self
    end
    java_overload :withDistanceTargets, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def selectDistanceTargets()
        result = @state.picks(@resultNode)
        result.reset()
        self.collect(self.p(1), @selection)
        nearest = @state.nearestByNode.get(@nearestNode)
        matched = false
        @selected = 0
        while @selected < @selection.size()
            target = @selection.get(@selected)
            result.consider(target)
            if nearest == nil || nearest == target || nearest.isDestroyed() || target.isDestroyed()
                @selected += 1; next
            end
            dx = target.gdObject.CenterX() - nearest.gdObject.CenterX()
            dy = target.gdObject.CenterY() - nearest.gdObject.CenterY()
            if @inverted != (Math.hypot(dx, dy) < self.n(2))
                result.include(target)
                matched = true
            end
            @selected += 1
        end
        return matched
    end
    java_overload :selectDistanceTargets, 0
    

    def withNearestNode(node)
        @nearestNode = node
        return self
    end
    java_overload :withNearestNode, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def withObjectSlot(slot)
        @objectSlot = slot
        return self
    end
    java_overload :withObjectSlot, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def pick(picked, layer)
        if @objectSlot >= 0 && @objectSlot < picked.length
            picked[@objectSlot] = layer
        end
    end
    java_overload :pick, 2, -> { [nil, ::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def objects(name, index, picked)
        sceneIndex = index >= 0 && (name == @pointerSelection) && !(name.empty?)
        if @arguments.get(name).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
            @selection.add(@arguments.get(name))
        elsif sceneIndex
            self.collectScene(name, @selection)
        else
            self.collect(name, @selection)
        end
        if ((@type == "VarObjet") && self.p(3).contains(".Variable(") && !(self.p(3).startsWith((name).java_text + "."))) || @platformCollisionSelection || (@type == "Raycast") || (@type == "RaycastToPosition") || (@type == "CollisionPoint") || (@type == "PickRandomInstance") || (@type == "AjoutHasard") || @type.start_with?("ObjectStack::Contains") || (@type == "ObjectStack::HasOnTop")
        elsif @objectSlot >= 0 && @objectSlot < picked.length
            layer = picked[@objectSlot]
            if layer != nil && @instanceFilters.length > 0 && (name == layer.gdObject.name) && !(@selection.contains(layer))
                return false
            end
            if layer != nil && ((name == layer.gdObject.name) || @selection.contains(layer))
                @selection.clear()
                @selection.add(layer)
            end
        else
            jfaN196850 = picked
            jfiN196850 = 0
            while jfiN196850 < jfaN196850.length
                layer = jfaN196850[jfiN196850]
                jfiN196850 += 1
                if layer != nil && @instanceFilters.length > 0 && (name == layer.gdObject.name) && !(@selection.contains(layer))
                    return false
                end
                if layer != nil && ((name == layer.gdObject.name) || @selection.contains(layer))
                    @selection.clear()
                    @selection.add(layer)
                    break
                end
            end
        end
        if @createdOrbitTarget && index < 0 && @selection.size() > 1
            @selection.subList(0, ((((@selection.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
        end
        if index >= 0
            if index >= @selection.size()
                @selection.clear()
            else
                layer = @selection.get(index)
                @selection.clear()
                if !(sceneIndex) || @state.overPointer(layer, @util.MouseX(), @util.MouseY())
                    @selection.add(layer)
                    if sceneIndex
                        (@instanceFilters).java_for_each do |node|
                            @state.picks(node).restrict(@selection)
                        end
                    end
                end
            end
        end
        if @behaviorAction
            action = @behaviorExpressions.get(@type)
            i = 0
            while i < @selection.size()
                @selected = i
                action.applyTo(self, @selection.get(i), @healthDefaults)
                i += 1
            end
            return true
        end
        if @pairSelection
            return self.selectPair()
        end
        if @resultNode >= 0 && ((@type == "Physics2::Collision") || (@type == "Physics2::CollisionStarted"))
            return self.selectPhysicsPairs()
        end
        if (@type == "NoneCollide") || (@type == "AllCollide") || ((@type == "CollisionNP") && @resultNode >= 0)
            return self.collisionSelection(picked)
        end
        if (@type == "CollisionNP")
            return self.colliding(picked)
        end
        if (@type == "RaycastToPosition") || (@type == "Raycast")
            if @resultNode >= 0
                @state.picks(@resultNode).reset()
            end
            return self.raycast(picked)
        end
        if @resultNode >= 0 || (@type == "PickRandomInstance") || (@type == "AjoutHasard") || (@type == "EstTourne")
            matches = @state.picks(@resultNode)
            matches.reset()
            if (@type == "PickRandomInstance") || (@type == "AjoutHasard")
                chosen = matches.choose(@selection, @state.instanceRandom)
                if chosen && !(@inverted)
                    matches.restrict(@selection)
                    self.pick(picked, @selection.get(0))
                end
                return @inverted != chosen
            end
            if (@type == "EstTourne")
                targets = ::Java::Util::ArrayList.new()
                self.collect(self.p(1), targets)
                return matches.facing(@selection, targets, self.n(2), @inverted)
            end
            found = false
            @selected = 0
            while @selected < @selection.size()
                layer = @selection.get(@selected)
                matches.consider(layer)
                if !(layer.isDestroyed()) && @inverted != self.test(layer)
                    matches.include(layer)
                    if !(found)
                        if ("CollisionPoint" == @type)
                            self.pick(picked, layer)
                        end
                        self.pick(@createSource, layer)
                    end
                    found = true
                end
                @selected += 1
            end
            return found
        end
        if (@type == "PickNearest")
            @state.nearestByNode.remove(@nearestNode)
            if @selection.isEmpty()
                return false
            end
            x = self.n(1)
            y = self.n(2)
            nearest = @selection.get(0)
            best = Math.hypot(nearest.gdObject.CenterX() - x, nearest.gdObject.CenterY() - y)
            (@selection).java_for_each do |candidate|
                distance = Math.hypot(candidate.gdObject.CenterX() - x, candidate.gdObject.CenterY() - y)
                if (@inverted ? distance > best : distance < best)
                    nearest = candidate
                    best = distance
                end
            end
            self.pick(picked, nearest)
            if @nearestNode >= 0
                @state.nearestByNode.put(@nearestNode, nearest)
            end
            return true
        end
        if @nearestNode >= 0 && @selection.contains(@state.nearestByNode.get(@nearestNode))
            @selection.clear()
            @selection.add(@state.nearestByNode.get(@nearestNode))
        end
        if (@type == "PickedInstancesCount")
            return @inverted != self.matches(self.pickedCount(name, @selection), 1)
        end
        action = (@type.start_with?("LevelSelector::LevelSelector::") && !(@type.end_with?("::IsAnyLevelChosen"))) || @orbitDefaults != NO_ORBIT || (@type == "ObjectStack::ObjectStack::AddOnTop") || (@type == "ObjectStack::ObjectStack::Remove") || (@type == "ObjectStack::ObjectStack::Clear") || @type.start_with?("Recolorizer::") || (@type == "PlayingCard::PlayingCard::SetCardId") || (@type == "GamepadTester::GamepadTester::SetPlayerId") || (@type == "CancellableDraggable::CancellableDraggable::CancelLastDragging") || (@type == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || (@type == "Sticker::Sticker::Unstick") || (@type == "ObjectStack::ObjectStack::MoveInto") || (@type == "ObjectStack::ObjectStack::Shuffle") || (@type == "ThreeDFlip::ThreeDFlip::Flip") || (@type == "Territory::Territory::Initialize") || (@type == "PathPainter::PathPainter::Abort") || (@type == "PathPainter::PathPainter::Reset") || (@type == "PathPainter::PathPainter::DrawPathOnField") || (@type == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (@type.start_with?("Turret::Turret::") && !((@type == "Turret::Turret::IsMoving"))) || (@type == "ThreeDFlip::ThreeDFlip::FlipToSecond") || (@type.start_with?("Flash::Flash") && !(@type.end_with?("::IsFlashing"))) || (@type == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || @type.start_with?("VideoAction::") || (@type == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || (@type == "ObjectSpawner::ObjectSpawner::SpawnObject") || (@type.start_with?("MarchingSquares::MarchingSquaresBehavior::") && !(@type.end_with?("::ContainsPoint")) && !(@type.end_with?("::CheckFieldValue")) && !(@type.end_with?("::CheckFillOutside"))) || @type.start_with?("PrimitiveDrawing::") || (@type.start_with?("Physics2::Add") && @type.include?("Joint")) || (@type == "Physics2::SetFixedRotation") || (@type == "Physics2::SetDynamic") || (@type == "Physics2::ApplyImpulse") || (@type == "Physics2::ApplyForceTowardPosition") || (@type == "Physics2::SetStatic") || (@type == "Physics2::LinearVelocityX") || (@type == "Physics2::LinearVelocityY") || (@type == "Physics2::LinearVelocityAngle") || (@type == "Physics2::LinearDamping") || (@type == "Physics2::ApplyForce") || (@type == "Physics2::ApplyImpulseTowardPosition") || (@type == "Physics2::ApplyPolarImpulse") || (@type == "Physics2::ApplyPolarForce") || (@type == "Physics2::ApplyTorque") || (@type == "ModVarObjet") || (@type == "OpacityCapability::OpacityBehavior::SetValue") || (@type == "Player::PlayerBehavior::PutBomb") || (@type == "Player::PlayerBehavior::AllowToWalkOnBomb") || (@type == "Player::PlayerBehavior::SeparateFromBomb") || (@type == "PauseObjectTimer") || (@type == "UnPauseObjectTimer") || (@type == "RemoveObjectTimer") || (@type == "Delete") || (@type == "ResetObjectTimer") || (@type == "SetNumberObjectVariable") || (@type == "Tween::TweenBehavior::AddObjectPositionTween2") || (@type == "Tween::TweenBehavior::AddObjectOpacityTween2") || (@type == "Tween::AddObjectOpacityTween") || (@type == "Tween::AddObjectScaleTween") || (@type == "Tween::AddObjectAngleTween") || (@type == "Tween::AddObjectPositionTween") || (@type == "Tween::AddObjectPositionXTween") || (@type == "Tween::AddObjectPositionYTween") || (@type == "Tween::TweenBehavior::AddObjectPositionXTween2") || (@type == "Tween::TweenBehavior::AddObjectPositionYTween2") || (@type == "Tween::TweenBehavior::AddObjectScaleTween2") || (@type == "SetCenter") || (@type == "SetCenterX") || (@type == "SetCenterY") || (@type == "FlippableCapability::FlippableBehavior::FlipY") || (@type == "FlippableCapability::FlippableBehavior::FlipX") || (@type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || (@type == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || (@type == "ActivateBehavior") || @type.start_with?("TopDownMovementBehavior::Simulate") || (@type == "AdvancedJump::HorizontalDash::SimulateDashKey") || (@type == "AdvancedJump::DiveDash::SimulateDiveKey") || @type.start_with?("HedgehogPlatformer::HedgehogCharacter::Simulate") || (@type == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || (@type == "PlatformBehavior::SimulateLeftKey") || (@type == "PlatformBehavior::SimulateRightKey") || (@type == "PlatformBehavior::SimulateJumpKey") || (@type == "PlatformBehavior::SimulateUpKey") || (@type == "PlatformBehavior::SimulateDownKey") || (@type == "PlatformBehavior::SimulateLadderKey") || (@type == "TextContainerCapability::TextContainerBehavior::SetValue") || (@type == "TextInput::TextInputObject::SetText") || (@type == "TextObject::String") || (@type == "EnableEffect") || (@type == "SetEffectStringParameter") || (@type == "SetEffectDoubleParameter") || (@type == "SnapToGrid::SnapObjectToVirtualGrid") || (@type == "SetStringObjectVariable") || (@type == "SetBooleanObjectVariable") || (@type == "SetObjectVariableAsBoolean") || (@type == "Sticker::Sticker::Stick") || (@type == "ToggleObjectVariableAsBoolean") || (@type == "PushStringToObjectVariable") || (@type == "PushNumberToObjectVariable") || (@type == "ObjectVariableRemoveAt") || (@type == "PlatformBehavior::SetCanJump") || (@type == "PlatformBehavior::JumpSpeed") || (@type == "PlatformBehavior::SimulateControl") || (@type == "PlatformBehavior::JumpSustainTime") || (@type == "PlatformBehavior::Gravity") || (@type == "PlatformBehavior::MaxFallingSpeed") || (@type == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || (@type == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") || (@type == "SetX") || (@type == "SetY") || (@type == "Show") || (@type == "Hide") || (@type == "BehaviorRemapper::RemapForPlatformer::SetCustom") || (@type == "PauseAnimation") || (@type == "PlayAnimation") || (@type == "AnimatableCapability::AnimatableBehavior::PauseAnimation") || (@type == "AnimatableCapability::AnimatableBehavior::PlayAnimation") || (@type == "BBText::SetWrappingWidth") || (@type == "BBText::SetColor") || (@type == "TextObject::Text::SetFontSize") || (@type == "TextObject::Scale") || (@type == "TextObject::WrappingWidth") || (@type == "ResourceBar::ResourceBar::SetValue") || (@type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || (@type == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || (@type == "Tween::StopTween") || (@type == "Tween::TweenBehavior::AddObjectVariableTween3") || (@type == "Tween::TweenBehavior::AddObjectOpacityTween3") || (@type.start_with?("AbilityBar::AbilityBar::") && !(@type.end_with?("::WasTriggered"))) || (@type == "ScoreCounter::ScoreCounter::SetScore") || (@type == "PanelSpriteButton::PanelSpriteButton::SetLabelText") || (@type == "PanelSpriteButton::PanelSpriteButton::SetOpacity") || (@type == "PanelSpriteButton::PanelSpriteButton::Activate") || (@type == "TopDownMovementBehavior::MaxSpeed") || (@type == "TopDownMovementBehavior::Deceleration") || @type.start_with?("TileMap::Set") || (@type == "TopDownMovementBehavior::IgnoreDefaultControls") || (@type == "ChangeLayer") || (@type == "ChangeScaleWidth") || (@type == "ChangeScaleHeight") || (@type == "SetXY") || (@type == "MettreXY") || (@type == "MettreX") || (@type == "MettreY") || (@type == "Health::Health::Hit") || (@type == "Health::Health::SetHealth") || (@type == "MagneticEffect::MagneticEffect::Attraction") || (@type == "MagneticEffect::MagneticEffect::StopAttraction") || (@type.start_with?("RectangleMovement::RectangleMovement::") && !(@type.include?("::Is"))) || (@type == "CurvedMovement::SpeedPathMovement::SetPath") || (@type == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") || (@type == "CurvedMovement::SpeedPathMovement::AccelarateAt") || (@type == "AddForceVers") || (@type == "AddForceTowardObject") || (@type == "PutAroundPosition") || (@type == "PutAroundObject") || (@type == "AddForceAL") || (@type == "AddForceXY") || (@type == "ChangeScale") || (@type == "ChangePlan") || (@type == "SetZOrder") || (@type == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") || (@type == "SpineObject::SpineObject::SetAnimation") || (@type == "ChangeAnimationSpeedScale") || (@type == "PlatformBehavior::MaxSpeed") || (@type == "FlipX") || (@type == "AnimatableCapability::AnimatableBehavior::SetName") || @type.start_with?("Bounce::Bounce::BounceOff") || (@type == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || (@type == "DraggablePhysics::DraggablePhysics::SetMaxForce") || (@type == "DraggablePhysics::DraggablePhysics::SetMouseButton") || (@type == "DraggablePhysics::DraggablePhysics::SetFrequency") || (@type == "DraggablePhysics::DraggablePhysics::SetDamping") || (@type == "DraggablePhysics::DraggablePhysics::ReleaseDrag") || (@type == "PanelSpriteSlider::PanelSpriteSlider::SetValue") || (@type == "PanelSpriteSlider::PanelSpriteSlider::Activate") || (@type == "ScalableCapability::ScalableBehavior::SetX") || (@type == "ScalableCapability::ScalableBehavior::SetY") || (@type == "ResizableCapability::ResizableBehavior::SetWidth") || (@type == "ResizableCapability::ResizableBehavior::SetHeight") || (@type == "FaceForward::FaceForward::SetRotationSpeed") || (@type == "Checkbox::Checkbox::SetChecked") || (@type == "DraggableSliderControl::DraggableSliderControl::SetValue") || (@type == "DraggableSliderControl::DraggableSliderControl::SetValueMax") || (@type == "BitmapText::SetTint") || (@type == "BitmapText::BitmapTextObject::SetText") || (@type == "BitmapText::BitmapTextObject::SetOpacity") || (@type == "ScalableCapability::ScalableBehavior::SetValue") || (@type == "ChangeColor") || (@type == "Opacity") || (@type == "Rotate") || (@type == "RotateTowardPosition") || (@type == "TourneVersPos") || (@type == "TourneVers") || (@type == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || (@type == "RotateTowardAngle") || (@type == "TiledUnitsBar::TiledUnitsBar::SetValue") || (@type == "TiledSpriteObject::Width") || (@type == "TiledSpriteObject::SetOpacity") || (@type == "TiledSpriteObject::XOffset") || (@type == "TiledSpriteObject::YOffset") || (@type == "SeparateFromObjects") || (@type == "AddForceTowardPosition") || (@type == "PathfindingBehavior::MaxSpeed") || (@type == "PathfindingBehavior::SetDestination") || (@type == "NavMeshPathfinding::MoveTo") || (@type == "CharacterMovement::ChooseAnimationDirection") || (@type == "DrawPathfinding::DrawPathfinding::DrawPathfinding") || (@type == "SetAngle") || (@type == "ChangeDirection") || (@type == "Arreter") || (@type == "ClearForces") || (@type == "ChangeSprite") || (@type == "ChangeAnimation") || (@type == "SetAnimationName") || (@type == "AnimatableCapability::AnimatableBehavior::SetIndex")
        end_ = @selection.size()
        @selected = 0
        while @selected < end_
            layer = @selection.get(@selected)
            if action
                if !(@buttonFilter.empty?) && @buttonInverted == self.buttonMatches(layer, @buttonFilter)
                    @selected += 1; next
                end
                if self.matchesNumbers(layer.gdObject) && self.matchesStrings(layer.gdObject) && self.matchesCaptions(layer)
                    self.change(layer)
                end
            elsif @pointerFilter && !(@state.overPointer(layer, @util.MouseX(), @util.MouseY()))
                @selected += 1; next
            elsif @inverted != self.test(layer)
                self.pick(picked, layer)
                return true
            end
            @selected += 1
        end
        return action
    end
    java_overload :objects, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) end
    

    # throws Exception
    def test(layer)
        if ("GamepadTester::GamepadTester::PlayerId" == @type)
            return layer.gamepadTester.length > 0 && self.matches(layer.gamepadTester[0].player, 1)
        end
        if ("ResizableCapability::ResizableBehavior::Width" == @type)
            return self.matches((layer.strokeSurface == ::Org::Allbinary::Game::Layer::GDStrokeSurface::EMPTY ? layer.gdObject.width : layer.strokeSurface.width()), 2)
        end
        if ("ResizableCapability::ResizableBehavior::Height" == @type)
            return self.matches((layer.strokeSurface == ::Org::Allbinary::Game::Layer::GDStrokeSurface::EMPTY ? layer.gdObject.height : layer.strokeSurface.height()), 2)
        end
        if @type.start_with?("PathPainter::PathPainter::")
            if !(@state.fieldPaths.containsKey(layer))
                return false
            end
            path = @state.fieldPaths.get(layer)
            x = self.number("CursorX()")
            y = self.number("CursorY()")
            if path.step(@state.frameIndex(), @state.pointerDown("Left"), x, y)
                path.display(layer, x, y)
            end
            if @type.end_with?("::HasIntersectionWithBall")
                fields = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), fields)
                (fields).java_for_each do |field|
                    if !(field.isDestroyed()) && path.intersects(field.field, x, y)
                        return true
                    end
                end
                return false
            end
            return path.condition(@type)
        end
        anyType = layer.gdObject
        if @type.start_with?("PlayingCard::PlayingCard::Check")
            return self.checkCard(layer, @type, self.p(1), self.p(2))
        end
        if ("ObjectStack::ObjectStack::CheckHeight" == @type)
            return (@state.stack(layer).size()).to_f == self.n(2)
        end
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == @type)
            return layer.field.contains(self.n(2), self.n(3))
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == @type)
            return layer.field.valueAt(self.n(2), self.n(3)) > self.n(4)
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == @type)
            return layer.field.fillOutside() == self.copySetting(2)
        end
        if ("ToggleSwitch::ToggleSwitch::IsChecked" == @type)
            return layer.control().checked()
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == @type)
            return @state.justSwitched(layer, @state.checked(layer))
        end
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated" == @type)
            return @state.enabled(layer, "ButtonFSM")
        end
        if (@type.start_with?("ButtonStates::ButtonFSM::") || @type.start_with?("PanelSpriteButton::PanelSpriteButton::")) && (@type.end_with?("::IsIdle") || @type.end_with?("::IsClicked") || @type.end_with?("::IsPressed") || @type.end_with?("::IsPressedOutside") || @type.end_with?("::IsHovered"))
            buttonBehavior = (@type.start_with?("PanelSpriteButton::") ? "ButtonFSM" : self.p(1))
            return @state.enabled(layer, buttonBehavior) && self.buttonMatches(layer, @type)
        end
        if (@type == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")
            return @state.spawner(layer).spawned
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == @type)
            return @state.checked(layer)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == @type)
            return @state.justSwitched(layer, true)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == @type)
            return @state.justSwitched(layer, false)
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == @type)
            return layer.isVisible() && @state.hovered(layer, @util.MouseX(), @util.MouseY())
        end
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged" == @type)
            return @state.physics().dragging(layer)
        end
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed" == @type) || ("MultitouchJoystick::MultitouchButton::IsPressed" == @type)
            return @state.pressing(layer)
        end
        if ("MultitouchJoystick::MultitouchButton::IsReleased" == @type)
            return @state.clicked(layer)
        end
        if ("ObjectStack::ObjectStack::Height" == @type)
            return self.matches(@state.stack(layer).size(), 2)
        end
        if ("ObjectStack::ObjectStack::IsEmpty" == @type)
            return @state.stack(layer).isEmpty()
        end
        if ("ObjectStack::Contains" == @type) || ("ObjectStack::ContainsAt" == @type) || ("ObjectStack::HasOnTop" == @type) || ("ObjectStack::ContainsBetween" == @type)
            owners = ::Java::Util::ArrayList.new()
            self.collect(self.p(1), owners)
            (@context).java_for_each do |candidate|
                if candidate != nil && owners.contains(candidate)
                    owners.clear()
                    owners.add(candidate)
                    break
                end
            end
            interval = (@type == "ObjectStack::ContainsBetween")
            at = (@type == "ObjectStack::ContainsAt")
            low = (interval || at ? (self.n(4)).java_d2i : 0)
            high = (interval ? (self.n(5)).java_d2i : (at ? low : 2147483647))
            (owners).java_for_each do |owner|
                stack = @state.stack(owner)
                position = stack.indexOf(layer)
                if position < 0
                    next
                end
                if (@type == "ObjectStack::HasOnTop")
                    if position == ((((stack.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        return true
                    end
                elsif position >= low && position <= high
                    return true
                end
            end
            return false
        end
        if ("ThreeDFlip::ThreeDFlip::IsFlipped" == @type)
            return @state.flipped(layer)
        end
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump" == @type)
            return @state.platforms.canCoyoteJump(layer)
        end
        if ("AbilityBar::AbilityBar::WasTriggered" == @type)
            return layer.abilities.triggered(self.s(1))
        end
        if ("ScoreCounter::ScoreCounter::Score" == @type)
            return self.matches(layer.score(), 1)
        end
        if (@type == "Swipe::Swipe::IsDone")
            gesture = @state.objectSwipe
            gesture.enabled = true
            return gesture.endFrame == @state.frameIndex() && gesture.end_ - gesture.start <= @swipeSeconds * 1000.0 && gesture.measure("Length") >= @swipeDistance
        end
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == @type) && @state.hasViewControl(layer)
            return @state.draggingControl(layer)
        end
        if @type.start_with?("RectangleMovement::RectangleMovement::Is")
            return layer.rectanglePath.matches(@type[@type.lastIndexOf(":") + 1..])
        end
        if @type.start_with?("Flash::Flash") && @type.end_with?("::IsFlashing")
            kind = @type[7...@type.lastIndexOf("::")]
            return @state.flash(layer, self.p(1), kind, 0.1).running()
        end
        if (@type == "CurvedMovement::SpeedPathMovement::Speed")
            return self.matches(@state.curves.speed(layer), 2)
        end
        if (@type == "Player::PlayerBehavior::CanPutBomb")
            return self.canPutBomb(layer)
        end
        if @behaviorExpressions.containsKey(@type)
            node = @behaviorExpressions.get(@type)
            args = Array.new(((((@parameters.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
            args[1] = layer
            args[2] = self.p(1)
            others = ::Java::Util::ArrayList.new()
            p = 2
            while p < @parameters.length
                self.collect(self.p(p), others)
                args[p + 1] = (others.isEmpty() ? self.s(p) : others.get(0))
                p += 1
            end
            node.processExtensionParams(args, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(args.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(args.length, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
            result = node.getReturnValue()
            if result.is_a?(String) && @parameters.length >= 4
                return GDInstructionOperands.compare((result).compareTo(self.s(3)), self.p(2), 0)
            end
            if result.is_a?(Number) && @parameters.length >= 4 && (("=" == self.p(2)) || ("!=" == self.p(2)) || self.p(2).startsWith("<") || self.p(2).startsWith(">"))
                return self.matches((result).to_f, 2)
            end
            return true.equals(result)
        end
        case @type
        when "Tween::Exists", "Tween::HasFinished"
                return @state.tweens.finished(layer, self.s(2))
        when "Tween::IsPlaying"
                return @state.tweens.playing(layer, self.s(2))
        when "CompareObjectTimer"
                return self.matches(@state.objectSeconds(layer, self.s(1)), 2)
        when "AnimatableCapability::AnimatableBehavior::Index"
                return self.matches(anyType.animation, 2)
        when "OpacityCapability::OpacityBehavior::Value"
                return self.matches(anyType.opacity, 2)
        when "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"
                if !(anyType.is_a?(::Org::Allbinary::Game::Layer::SoftJoystickInterface)) || !(@state.pointerDown())
                    return false
                end
                stick = anyType
                if !(@state.hasPointer(stick.getId()))
                    return false
                end
                stickX = stick.StickForceX()
                stickY = stick.StickForceY()
                if ((stickX).abs).java_max((stickY).abs) < 0.1
                    return false
                end
                if @type.end_with?("8Way")
                    vertical = ((stickY).abs > 0.4142 * (stickX).abs ? ((stickY < 0.0 ? "Down" : "Up")) : "")
                    horizontal = ((stickX).abs > 0.4142 * (stickY).abs ? ((stickX < 0.0 ? "Left" : "Right")) : "")
                    return ((vertical).java_text + (horizontal).java_text).equalsIgnoreCase(self.s(1))
                end
                pushed = ((stickX).abs > (stickY).abs ? ((stickX < 0.0 ? "Left" : "Right")) : ((stickY < 0.0 ? "Down" : "Up")))
                return pushed.casecmp?(self.s(1))
        when "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround"
                return @state.topDown.movingAround(layer, self.n(2), self.n(3))
        when "TopDownMovementBehavior::IsMoving"
                return @state.topDown.moving(layer) || layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0 || layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0
        when "Distance"
                distanceTargets = ::Java::Util::ArrayList.new()
                self.collect(self.p(1), distanceTargets)
                limit = self.n(2)
                (distanceTargets).java_for_each do |otherLayer|
                    if layer != otherLayer && !(otherLayer.isDestroyed()) && Math.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit
                        return true
                    end
                end
                return false
        when "ZOrder", "Plan"
                return self.matches(anyType.zOrder - anyType.placementDepthBase, 1)
        when "TileMap::TilemapJsonFile"
                return layer.tiledScene.file.equals(self.p(1))
        when "TileMap::DisplayMode"
                return layer.tiledScene.mode.equals(self.s(1))
        when "TileMap::LayerIndex"
                return self.matches(layer.tiledScene.index, 1)
        when "Sprite"
                return self.matches(layer.getIndexedAnimationInterface().getFrame(), 1)
        when "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround"
                return @state.paths.movingAround(layer, self.n(2), self.n(3))
        when "PathfindingBehavior::Speed"
                return self.matches(@state.paths.speed(layer), 2)
        when "BehaviorActivated"
                return @state.enabled(layer, self.p(1))
        when "CharacterMovement::IsMoving"
                return @state.topDown.moving(layer) || @state.enabled(layer, self.p(2)) && @state.navigation.distanceSquared(layer) > 9
        when "NavMeshPathfinding::DestinationReached"
                return @state.navigation.reached(layer)
        when "NavMeshPathfinding::PathFound"
                return @state.navigation.found(layer)
        when "Physics2::IsSleeping"
                return @state.physics().sleeping(layer)
        when "Physics2::JointFirstObject"
                return @state.physics().firstJointBody(layer, (self.n(2)).java_d2i)
        when "PathfindingBehavior::PathFound"
                return @state.paths.found(layer)
        when "ScalableCapability::ScalableBehavior::X"
                return self.matches(anyType.scaleX, 2)
        when "ScalableCapability::ScalableBehavior::Y"
                return self.matches(anyType.scaleY, 2)
        when "ResizableCapability::ResizableBehavior::Width"
                return self.matches(anyType.width, 2)
        when "ResizableCapability::ResizableBehavior::Height"
                return self.matches(anyType.height, 2)
        when "ScaleWidth"
                return self.matches(anyType.scaleX, 1)
        when "BBText::IsWrappingWidth"
                return self.matches(layer.textStyle().wrap, 1)
        when "Video::ToggleRequested"
                begin
                    if !(@state.overPointer(layer, @util.MouseX(), @util.MouseY()))
                        return anyType.video.toggleRequested(false)
                    end
                    if @state.held("Space")
                        return anyType.video.toggleRequested(true)
                    end
                    if !(@state.pointerReleased("Left"))
                        return anyType.video.toggleRequested(false)
                    end
                    videoControls = ::Java::Util::ArrayList.new()
                    self.collect(self.p(1), videoControls)
                    (videoControls).java_for_each do |button|
                        if @state.clicked(button)
                            return anyType.video.toggleRequested(true)
                        end
                    end
                    self.collect(self.p(2), videoControls)
                    (videoControls).java_for_each do |control|
                        if @state.clicked(control)
                            return anyType.video.toggleRequested(false)
                        end
                    end
                    return anyType.video.toggleRequested(@state.clicked(layer))
                end
        when "Video::WasPlaying"
                return anyType.video.wasPlaying()
        when "Video::WasPaused"
                return !(anyType.video.wasPlaying())
        when "Video::Play"
                return anyType.video.playing()
        when "Video::Pause"
                return !(anyType.video.playing())
        when "Video::Mute"
                return anyType.video.muted()
        when "Video::Loop"
                return anyType.video.looping()
        when "Video::Volume"
                return self.matches(anyType.video.volume(), 1)
        when "Video::CurrentTime"
                return self.matches(anyType.video.time(), 1)
        when "Opacity", "CompareOpacity", "TextObject::Opacity"
                return self.matches(anyType.opacity, 1)
        when "PosX"
                return self.matches(anyType.X(), 1)
        when "PosY"
                return self.matches(anyType.Y(), 1)
        when "ObjectVariableChildCount"
                return self.matches(@variables.count(anyType, self.structurePath(self.p(1))), 2)
        when "BooleanObjectVariable"
                booleanPath = (self.p(1).contains("[") ? self.structurePath(self.p(1)) : self.p(1))
                return (@variables.has(anyType, booleanPath) && true.equals(@variables.get(anyType, booleanPath))) == (self.p(2).to_s.downcase == "true")
        when "ObjectVariableAsBoolean"
                return true.equals(@variables.get(anyType, self.p(1))) == (self.p(2).to_s.downcase == "true")
        when "TextInput::TextInputObject::Focused"
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus()
        when "CompareObjectText", "TextInput::TextInputObject::Text"
                return GDInstructionOperands.compare(layer.Text().compareTo(self.s(2)), self.p(1), 0)
        when "TextContainerCapability::TextContainerBehavior::Value"
                return GDInstructionOperands.compare(layer.Text().compareTo(self.s(3)), self.p(2), 0)
        when "VarObjet"
                if self.p(3).contains(".Variable(") || @variables.get(anyType, self.p(1)).is_a?(String)
                    return self.matches(self.numericVariable(anyType, self.p(1)), 2)
                end
                objectNumber = @variables.get(anyType, self.p(1))
                return self.matches((objectNumber.is_a?(Number) ? (objectNumber).to_f : 0), 2)
        when "NumberObjectVariable"
                objectNumber = @variables.get(anyType, self.p(1))
                return self.matches((objectNumber.is_a?(Number) ? (objectNumber).to_f : 0), 2)
        when "StringObjectVariable"
                value = (@variables.has(anyType, self.p(1)) ? @variables.get(anyType, self.p(1)).to_s : "")
                return GDInstructionOperands.compare((value <=> self.s(3)), self.p(2), 0)
        when "IsEffectEnabled"
                effect = self.s(1)
                return anyType.hasEffect(effect) && !(("false" == @state.effects(layer).get(effect)))
        when "Checkbox::Checkbox::IsChecked"
                return layer.control().checked()
        when "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged"
                return @state.enabled(layer, "PanelSpriteSlider") && @state.pressing(layer)
        when "LevelSelector::LevelSelector::IsAnyLevelChosen"
                return layer.selector.chosen > 0
        when "TopDownMovementBehavior::XVelocity"
                return self.matches(@state.topDown.velocity(layer, true), 2)
        when "TopDownMovementBehavior::YVelocity"
                return self.matches(@state.topDown.velocity(layer, false), 2)
        when "Visible"
                return layer.isVisible()
        when "Invisible"
                return !(layer.isVisible())
        when "Arret"
                return layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0 && layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0
        when "Animation"
                return self.matches(anyType.animation, 1)
        when "PlatformBehavior::CanJump"
                return @state.platforms.canJump(layer)
        when "PlatformBehavior::IsJumping"
                return @state.platforms.jumping(layer)
        when "Turret::Turret::IsMoving"
                return layer.gdObject.turret(self.p(1)).moving()
        when "PlatformBehavior::IsMoving"
                return @state.platforms.moving(layer)
        when "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"
                return @state.platforms.movingEvenALittle(layer)
        when "PlatformBehavior::IsFalling"
                return @state.platforms.falling(layer)
        when "PlatformBehavior::IsOnLadder"
                return @state.platforms.onLadder(layer)
        when "PlatformBehavior::IsOnFloor"
                return @state.platforms.grounded(layer)
        when "PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked"
                return @state.clicked(layer)
        when "ObjectTimerPaused"
                return @state.objectTimerPaused(layer, self.s(1))
        when "ObjectTimer"
                return @state.objectTimerReached(layer, self.s(1), self.n(2))
        when "ButtonStates::ButtonFSM::IsHovered"
                return @state.hovered(layer, @util.MouseX(), @util.MouseY())
        when "PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed"
                return @state.pressing(layer)
        when "FlippableCapability::FlippableBehavior::FlippedX"
                return anyType.scaleX < 0
        when "FlippableCapability::FlippableBehavior::FlippedY"
                return anyType.scaleY < 0
        when "HasNoForces"
                return @state.eventForces.speed(layer) == 0 && layer.isMovingX() == 0 && layer.isMovingY() == 0
        when "DraggableBehavior::Dragged"
                return @state.dragging(layer, self.p(1))
        when "CancellableDraggable::CancellableDraggable::DraggingIsCancelled"
                return @state.dragCancelled(layer)
        when "DraggableBehavior::Dropped"
                return @state.dropped(layer)
        when "Physics2::IsStatic"
                return @state.physics().stationary(layer)
        when "Physics2::LinearVelocityLength"
                return self.matches(Math.hypot(@state.physics().velocity(layer, true), @state.physics().velocity(layer, false)), 2)
        when "Physics2::CollisionStarted", "Physics2::Collision"
                colliders = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), colliders)
                return @state.physics().touching(layer, colliders, ("Physics2::CollisionStarted" == @type))
        when "CollisionPoint"
                return @state.platforms.contains(layer, (((self.n(1) + @originX * (anyType.scaleX).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((self.n(2) + @originY * (anyType.scaleY).abs).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        when "SpineObject::SpineObject::Animation"
                return GDInstructionOperands.compare(anyType.animationMixingDuration, self.p(1), self.n(2))
        when "AnimatableCapability::AnimatableBehavior::Name"
                return GDInstructionOperands.compare(anyType.getAnimationFromIndex(anyType.animation).compareTo(self.s(3)), self.p(2), 0)
        when "AnimationName"
                return self.s(1).equals(anyType.getAnimationFromIndex(anyType.animation))
        when "SourisSurObjet", "IsCursorOnObject"
                return @state.hovered(layer, @util.MouseX(), @util.MouseY())
        when "AnimatableCapability::AnimatableBehavior::HasAnimationEnded"
                return layer.singleFrameEnded() || layer.hasAnimationEnded()
        when "AnimationEnded", "AnimationEnded2"
                return layer.hasAnimationEnded()
        when "AngleOfDisplacement", "IsTotalForceAngleAround"
                vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                angle = (@state.eventForces.speed(layer) > 0 ? @state.eventForces.angle(layer) : ((Math.atan2(vy, vx)) * 180 / Math::PI))
                if ("AngleOfDisplacement" == @type)
                    return (self.n(1) - ((angle < 0.0 ? angle + 360.0 : angle))).abs < self.n(2) / 2.0
                end
                return GDInstruction.around(angle, self.n(1), self.n(2))
        else
                return self.matches(GDInstructionOperands.property(anyType, @type), 1)
        end
    end
    java_overload :test, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    def self.around(angle, target, tolerance)
        angle = angle.to_f
        target = target.to_f
        tolerance = tolerance.to_f
        return (Math.IEEEremainder(angle - target, 360)).abs <= tolerance
    end
    

    # throws Exception
    def centerPosition(position, size, op)
        center = (position).to_f + (size).to_f * 0.5
        value = self.n(((((op + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        case self.p(op)
        when "+"
                return ((((position + (value).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        when "-"
                return ((((position - (value).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        when "*"
                return ((center * value - (size).to_f * 0.5)).java_d2i
        when "/"
                return (value == 0.0 ? position : ((center / value - (size).to_f * 0.5)).java_d2i)
        else
                return ((value - (size).to_f * 0.5)).java_d2i
        end
    end
    java_overload :centerPosition, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    # throws Exception
    def reflect(factory)
        self.collect(self.p(5), @selection)
        if @selection.isEmpty()
            return false
        end
        surface = @selection.get(0).getYP()
        self.collect(self.p(2), @selection)
        @selected = 0
        while @selected < @selection.size()
            source = @selection.get(@selected)
            if source.isDestroyed()
                @selected += 1; next
            end
            if !(@state.reflections.containsKey(source))
                @state.reflections.put(source, ::Java::Util::HashMap.new())
            end
            copies = @state.reflections.get(source)
            target = self.p(1)
            x = source.getXP()
            y = ((((2 * surface) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - source.getYP() - source.gdObject.height + (self.n(3)).java_d2i
            if !(copies.containsKey(target)) || copies.get(target).isDestroyed()
                copies.put(target, factory.create(@state, x, y, self.s(7)))
            end
            mirror = copies.get(target)
            if ("yes" == self.p(8)) || ("true" == self.p(8))
                mirror.setDestroyed(true)
                copies.remove(target)
                @selected += 1; next
            end
            mirror.setVisible(source.isVisible() && y >= source.getYP() + self.n(9))
            mirror.reflect(source, x, y, (self.n(4)).java_d2i)
            @selected += 1
        end
        return true
    end
    java_overload :reflect, 1, -> { [GDExtensionObjectList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDExtensionObjectList)) end
    

    # throws Exception
    def bounce(layer)
        obstacles = ::Java::Util::ArrayList.new()
        self.collect(self.p(2), obstacles)
        (obstacles).java_for_each do |obstacle|
            if obstacle == layer || obstacle.isDestroyed()
                next
            end
            if obstacle.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
                shift = (Array.new(2, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
                if !(GDInstruction.fieldContact(obstacle.field, layer, shift))
                    next
                end
                horizontal = shift[0] != 0.0
                sign = (((horizontal ? shift[0] : shift[1])) < 0.0 ? -1 : 1)
                if horizontal
                    value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(((((sign * (((((value).abs) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                else
                    value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(((((sign * (((((value).abs) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                end
                @state.eventForces.reflect(layer, horizontal, sign)
                layer.setPosition(layer.getXP() + (shift[0]).java_d2i, layer.getYP() + (shift[1]).java_d2i, layer.getZP())
                layer.gdObject.forceAngle = layer.linearVelocityAngle()
                layer.updateGDObject(0)
                break
            end
            if obstacle.gdObject.orbitSurface && layer.gdObject.Angle() == 0 && @state.eventForces.speed(layer) > 0 && (@type == "Bounce::Bounce::BounceOff")
                contact = (Array.new(3, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
                if !(GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact))
                    next
                end
                @state.eventForces.reflectNormal(layer, contact[0], contact[1])
                layer.setPosition(layer.getXP() + (((((contact[0] * contact[2]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getYP() + (((((contact[1] * contact[2]).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
                layer.updateGDObject(0)
                break
            end
            dx = (layer.getX2()).java_min(obstacle.getX2()) - (layer.getXP()).java_max(obstacle.getXP())
            dy = (layer.getY2()).java_min(obstacle.getY2()) - (layer.getYP()).java_max(obstacle.getYP())
            if dx < 0 || dy < 0
                next
            end
            horizontal = @type.end_with?("Horizontally") || (!(@type.end_with?("Vertically")) && dx < dy)
            x = layer.getXP()
            y = layer.getYP()
            if horizontal
                sign = (x + layer.getX2() < obstacle.getXP() + obstacle.getX2() ? -1 : 1)
                value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(((((sign * (((((value).abs) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                @state.eventForces.reflect(layer, true, sign)
                layer.setPosition(((((x + sign * (dx + 1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, layer.getZP())
            else
                sign = (y + layer.getY2() < obstacle.getYP() + obstacle.getY2() ? -1 : 1)
                value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(((((sign * (((((value).abs) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                @state.eventForces.reflect(layer, false, sign)
                layer.setPosition(x, ((((y + sign * (dy + 1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.getZP())
            end
            layer.gdObject.forceAngle = layer.linearVelocityAngle()
            layer.updateGDObject(0)
            break
        end
    end
    java_overload :bounce, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    # throws Exception
    def speedValue(current, operator)
        current = current.to_f
        operand = self.n(((((operator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        case self.p(operator)
        when "+"
                return current + operand
        when "-"
                return current - operand
        when "*"
                return current * operand
        when "/"
                return (operand == 0.0 ? current : current / operand)
        else
                return operand
        end
    end
    java_overload :speedValue, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def spawn(index, picked, target)
        @spawnTarget[0] = target
        return self.execute(index, picked)
    end
    java_overload :spawn, 3, -> { [nil, nil, GDExtensionObjectList] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(GDExtensionObjectList)) end
    

    def self.moveStackRange(destination, height, source, lower, upper)
        first = [0, lower].max
        last = [upper, ((((source.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        if first > last
            return
        end
        position = (height < 0 ? [0, ((((destination.size() + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max : [height, destination.size()].min)
        moved = ::Java::Util::ArrayList.new(source.subList(first, ((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        source.subList(first, ((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
        destination.addAll([position, destination.size()].min, moved)
    end
    

    # throws Exception
    def change(layer)
        if layer.strokeSurface != ::Org::Allbinary::Game::Layer::GDStrokeSurface::EMPTY && @type.start_with?("PrimitiveDrawing::")
            surface = layer.strokeSurface
            case @type
            when "PrimitiveDrawing::Drawer::ClearShapes"
                    surface.clear()
                    return
            when "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor"
                    surface.setColor(::Org::Allbinary::Game::Layer::GDRichText.rgb(self.s(1)))
                    return
            when "PrimitiveDrawing::LineV2"
                    begin
                        x = self.n(3)
                        y = self.n(4)
                        start = surface.width() == 0 && @state.pressNumber() > 0
                        priorX = (start ? x : self.n(1))
                        priorY = (start ? y : self.n(2))
                        surface.stroke(priorX - layer.getXP(), priorY - layer.getYP(), x - layer.getXP(), y - layer.getYP(), self.n(5))
                        return
                    end
            when "PrimitiveDrawing::Circle"
                    centerX = self.n(1) - layer.getXP()
                    centerY = self.n(2) - layer.getYP()
                    surface.stroke(centerX, centerY, centerX, centerY, 2.0 * self.n(3))
                    return
            else
                    
            end
        end
        if @fieldCellWidth > 0 && layer.field == ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
            layer.initField(@util.SceneWindowWidth(), @util.SceneWindowHeight(), @fieldCellWidth, @fieldCellHeight)
            layer.field.setInterpolated(true)
            layer.field.setFill(255, 255, 255, 255)
        end
        if @type.start_with?("Flash::Flash")
            kind = @type[7...@type.lastIndexOf("::")]
            flash = @state.flash(layer, self.p(1), kind, 0.1)
            if @type.end_with?("::Stop")
                flash.stop(layer, @state)
            elsif @type.end_with?("::SetHalfPeriodTime")
                flash.period(self.adjusted(flash.period(), 2))
            elsif @type.end_with?("::Flash")
                opacity = (kind == "FlashOpacity")
                flash.start(layer, @state, self.n((opacity ? 3 : 2)), ((kind == "FlashColor") ? @util.createTint(GDInstruction.tintColor(self.s(3))) : layer.gdObject.basicColor), (opacity ? self.n(4) : 0), ((kind == "FlashEffect") ? self.s(3) : ""))
            end
            return
        end
        catch(:jbN234829) do
        case @type
        when "PlayingCard::PlayingCard::SetCardId"
                self.setCardId(layer, self.p(1), self.n(2))
                
        when "GamepadTester::GamepadTester::SetPlayerId"
                priorId = (layer.gamepadTester.length == 0 ? 1 : layer.gamepadTester[0].player)
                playerId = (self.adjusted(priorId, 1)).java_d2i
                layer.gamepadTester = [GDGamepadTester.new(@state, playerId, @testerControls, @testerWidth, @testerHeight, @testerSceneWidth, @testerSceneHeight)]
                layer.setTextGeometry(@testerWidth, @testerHeight)
                
        when "Player::PlayerBehavior::PutBomb"
                self.putBomb(layer)
                
        when "Player::PlayerBehavior::AllowToWalkOnBomb"
                self.bombContact(layer, true)
                
        when "Player::PlayerBehavior::SeparateFromBomb"
                self.bombContact(layer, false)
                
        when "ObjectStack::ObjectStack::MoveInto"
                begin
                    sources = ::Java::Util::ArrayList.new()
                    self.collect(self.p(3), sources)
                    height = (self.n(2)).java_d2i
                    lower = (self.n(5)).java_d2i
                    upper = (self.n(6)).java_d2i
                    (sources).java_for_each do |source|
                        GDInstruction.moveStackRange(@state.stack(layer), height, @state.stack(source), lower, upper)
                    end
                    
                end
        when "ObjectStack::ObjectStack::AddOnTop"
                additions = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), additions)
                if @newestStackMember && additions.size() > 1
                    additions.subList(0, ((((additions.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).clear()
                end
                stack = @state.stack(layer)
                (additions).java_for_each do |addition|
                    if !(stack.contains(addition))
                        stack.add(addition)
                    end
                end
                
        when "ObjectStack::ObjectStack::Remove"
                removals = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), removals)
                @state.stack(layer).removeAll(removals)
                
        when "ObjectStack::ObjectStack::Clear"
                @state.stack(layer).clear()
                
        when "ObjectStack::ObjectStack::Shuffle"
                begin
                    cards = @state.stack(layer)
                    i = ((((cards.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while i > 0
                        otherIndex = ((rand * ((((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f)).java_d2i
                        card = cards.get(i)
                        cards.set(i, cards.get(otherIndex))
                        cards.set(otherIndex, card)
                        i -= 1
                    end
                    
                end
        when "ThreeDFlip::ThreeDFlip::Flip"
                layer.gdObject.scaleX = -layer.gdObject.scaleX
                
        when "ThreeDFlip::ThreeDFlip::FlipToSecond"
                @state.flip(layer, ("yes" == self.p(2)) || ("true" == self.p(2)))
                
        when "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"
                owner = @state.spawner(layer)
                owner.capacity = (self.adjusted(owner.capacity, 2)).java_d2i
                
        when "ObjectSpawner::ObjectSpawner::SetSpawnPeriod"
                (java_oN237370 = @state.spawner(layer); java_oN237370.period = (0).java_max(self.n(2)))
                
        when "ObjectSpawner::ObjectSpawner::SpawnObject"
                @state.spawner(layer).spawn(@state, layer, @spawnTarget[0])
                
        when "FlipX"
                legacyFlip = ("yes" == self.p(1)) || ("oui" == self.p(1)) || (self.p(1).to_s.downcase == "true")
                layer.gdObject.scaleX = (layer.gdObject.scaleX).abs * ((legacyFlip ? -1 : 1))
                
        when "FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY"
                flip = ("yes" == self.p(2)) || ("oui" == self.p(2)) || (self.p(2).to_s.downcase == "true")
                if @type.end_with?("FlipY")
                    layer.gdObject.scaleY = (layer.gdObject.scaleY).abs * ((flip ? -1 : 1))
                else
                    layer.gdObject.scaleX = (layer.gdObject.scaleX).abs * ((flip ? -1 : 1))
                end
                
        when "MarchingSquares::MarchingSquaresBehavior::ClearField"
                layer.field.clear()
                
        when "MarchingSquares::MarchingSquaresBehavior::SetCellWidth"
                layer.field.setCellSize(self.n(2), layer.field.cellHeight())
                
        when "MarchingSquares::MarchingSquaresBehavior::SetCellHeight"
                layer.field.setCellSize(layer.field.cellWidth(), self.n(2))
                
        when "MarchingSquares::MarchingSquaresBehavior::SetFillOutside"
                layer.field.setFillOutside(self.copySetting(2))
                
        when "MarchingSquares::MarchingSquaresBehavior::SetThreshold"
                layer.field.setThreshold(self.n(2))
                
        when "MarchingSquares::MarchingSquaresBehavior::MergeField"
                begin
                    fields = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), fields)
                    operation = self.s(4)
                    (fields).java_for_each do |field|
                        if !(field.isDestroyed())
                            layer.field.merge(field.field, operation)
                        end
                    end
                    
                end
        when "MarchingSquares::MarchingSquaresBehavior::TransformField"
                layer.field.transform(self.n(2), self.n(3))
                
        when "MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"
                layer.field.flood(self.n(2), self.n(3), self.n(4), self.n(5), (self.p(6).isEmpty() ? 0 : self.n(6)), @type.end_with?("::UpsidedownFloodFrom"))
                
        when "Territory::Territory::Initialize"
                layer.field.initializeTerritory(19)
                
        when "PathPainter::PathPainter::DrawPathOnField"
                begin
                    if !(@state.fieldPaths.containsKey(layer))
                        throw :jbN234829
                    end
                    fields = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), fields)
                    (fields).java_for_each do |field|
                        if !(field.isDestroyed())
                            @state.fieldPaths.get(layer).deposit(field.field)
                        end
                    end
                    
                end
        when "PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset"
                begin
                    if !(@state.fieldPaths.containsKey(layer))
                        throw :jbN234829
                    end
                    path = @state.fieldPaths.get(layer)
                    cursorX = self.number("CursorX()")
                    cursorY = self.number("CursorY()")
                    path.reset(@type.end_with?("::Reset") && @state.pointerDown("Left"), cursorX, cursorY)
                    path.display(layer, cursorX, cursorY)
                    
                end
        when "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"
                @state.setSwitch(layer, !(@state.checked(layer)))
                
        when "MarchingSquares::MarchingSquaresBehavior::ClampField"
                layer.field.clamp(self.n(2), self.n(3))
                
        when "MarchingSquares::MarchingSquaresBehavior::SetGridValue"
                layer.field.setGridValue((self.n(2)).java_d2i, (self.n(3)).java_d2i, self.n(4))
                
        when "MarchingSquares::MarchingSquaresBehavior::AddHill"
                layer.field.hill(self.n(2), self.n(3), self.n(4), self.n(5), self.n(6), self.n(7), self.s(8))
                
        when "MarchingSquares::MarchingSquaresBehavior::AddLine"
                layer.field.stroke(self.n(2), self.n(3), self.n(4), self.n(5), self.n(6), self.n(7), false)
                
        when "MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk"
                diskX = self.n(2)
                diskY = self.n(3)
                layer.field.stroke(diskX, diskY, diskX, diskY, self.n(4), self.n(5), @type.end_with?("MaskDisk"), @type.end_with?("AddDisk") && ("Addition" == self.s(6)))
                
        when "MarchingSquares::MarchingSquaresBehavior::DrawField"
                layer.field.draw()
                
        when "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes"
                layer.field.updateHitboxes()
                
        when "SnapToGrid::SnapObjectToVirtualGrid"
                begin
                    cellWidth = self.n(2)
                    cellHeight = self.n(3)
                    if cellWidth <= 0.0 || cellHeight <= 0.0
                        throw :jbN234829
                    end
                    offsetX = self.n(4)
                    offsetY = self.n(5)
                    x = (((((cellWidth * ((layer.gdObject.X() - offsetX) / cellWidth + 0.5).floor + offsetX).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    y = (((((cellHeight * ((layer.gdObject.Y() - offsetY) / cellHeight + 0.5).floor + offsetY).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(0)
                    
                end
        when "PrimitiveDrawing::OutlineOpacity"
                if layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    outline = layer.primitiveDrawing
                    outline.outlineOpacity = [0, [255, (self.adjusted(outline.outlineOpacity, 1)).java_d2i].min].max
                end
                
        when "PrimitiveDrawing::OutlineSize"
                if @drawingStyle && layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    outlines = layer.primitiveDrawing
                    outlines.outlineSize = [0, (self.adjusted(outlines.outlineSize, 1)).java_d2i].max
                    throw :jbN234829
                end
                (java_oN242239 = layer.control(); java_oN242239.thickness = [0, (((((self.adjusted(layer.control().thickness, 1)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max)
                
        when "PrimitiveDrawing::Rectangle"
                if @drawingStyle && layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    rectangles = layer.primitiveDrawing
                    ox = (rectangles.absolute ? layer.getXP() : 0)
                    oy = (rectangles.absolute ? layer.getYP() : 0)
                    rectangles.rectangle((((((self.n(1)).java_d2i - ox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(2)).java_d2i - oy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(3)).java_d2i - ox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(4)).java_d2i - oy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    throw :jbN234829
                end
                @state.addViewControl(layer)
                absolute = layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing) && (layer.primitiveDrawing).absolute
                shiftX = (absolute ? layer.getXP() : 0)
                shiftY = (absolute ? layer.getYP() : 0)
                layer.control().rectangle((((((self.n(1)).java_d2i - shiftX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(2)).java_d2i - shiftY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(3)).java_d2i - shiftX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(4)).java_d2i - shiftY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), layer.control().outline)
                
        when "PrimitiveDrawing::FillOpacity"
                if layer.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY
                    layer.field.setFillOpacity((self.adjusted(layer.field.fillOpacity(), 1)).java_d2i)
                end
                if layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    painter = layer.primitiveDrawing
                    painter.fillOpacity = [0, [255, (self.adjusted(painter.fillOpacity, 1)).java_d2i].min].max
                end
                
        when "PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle"
                if layer.field != ::Org::Allbinary::Game::Layer::GDMarchingField::EMPTY && (@type == "PrimitiveDrawing::FillColor")
                    layer.field.setFillColor(::Org::Allbinary::Game::Layer::GDRichText.rgb(self.s(1)))
                    throw :jbN234829
                end
                if layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    drawing = layer.primitiveDrawing
                    if @type.end_with?("Color")
                        rgb = self.s(1)
                        drawing.color(@type.end_with?("FillColor"), ((";;" == rgb) ? 0 : ::Org::Allbinary::Game::Layer::GDRichText.rgb(rgb)))
                    else
                        originX = (drawing.absolute ? layer.getXP() : 0)
                        originY = (drawing.absolute ? layer.getYP() : 0)
                        circle = @type.end_with?("Circle")
                        drawing.draw(circle, (((((((((self.n(1)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((((((self.n(2)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (circle ? 0 : (((((((((self.n(3)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (circle ? 0 : (((((((((self.n(4)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - originY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (((((self.n((circle ? 3 : 5))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    end
                end
                
        when "Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint"
                jointId = 0
                if ("Physics2::AddGearJoint" == @type)
                    jointId = @state.physics().gear(self)
                else
                    partners = ::Java::Util::ArrayList.new()
                    self.collect(self.p((("Physics2::AddMotorJoint" == @type) ? 2 : 4)), partners)
                    if partners.isEmpty()
                        throw :jbN234829
                    end
                    jointId = @state.physics().connect(@type, layer, self.sourceLayer(partners), self)
                end
                output = self.p(((((@parameters.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jointId > 0 && !(output.isEmpty())
                    @variables.set(@scene, output, jointId)
                end
                
        when "Physics2::AddMouseJoint"
                handle = @state.physics().mouse(layer, self.n(2), self.n(3), (self.p(4).isEmpty() ? 500 : self.n(4)), (self.p(5).isEmpty() ? 10 : self.n(5)), (self.p(6).isEmpty() ? 1 : self.n(6)))
                if !(self.p(7).isEmpty())
                    @variables.set(@scene, self.p(7), handle)
                end
                
        when "Physics2::AddRevoluteJoint"
                if !(@state.physics().ready())
                    @state.afterSeconds(0, ->(java_outer_self) { Class.new(::Java::Lang::Runnable.is_a?(Class) ? ::Java::Lang::Runnable : Object) do
                        include(::Java::Lang::Runnable) unless ::Java::Lang::Runnable.is_a?(Class)
                        

                        define_method(:run) do ||
                            begin
                                java_outer_self.execute()
                            rescue StandardError => error
                                raise ::Java::Lang::IllegalStateException.new(error)
                            end
                        end
                        java_overload :run, 0
                    end.new() }.call(self))
                    throw :jbN234829
                end
                joint = @state.physics().pivot(layer, self.n(2), self.n(3), ("yes" == self.p(4)), self.n(5), self.n(6), self.n(7), ("yes" == self.p(8)), self.n(9), self.n(10))
                if !(self.p(11).isEmpty())
                    @variables.set(@scene, self.p(11), joint)
                end
                
        when "Physics2::SetFixedRotation"
                @state.physics().fixedRotation(layer, ("yes" == self.p(2)) || (self.p(2).to_s.downcase == "true"))
                
        when "Physics2::SetDynamic"
                @state.physics().dynamic(layer)
                
        when "Physics2::SetStatic"
                @state.physics().stationaryMode(layer)
                
        when "Physics2::LinearVelocityX", "Physics2::LinearVelocityY"
                physics = @state.physics()
                velocityX = @type.end_with?("X")
                v = self.speedValue(physics.velocity(layer, velocityX), 2)
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v))
                
        when "Physics2::LinearVelocityAngle"
                radians = ((self.n(2)) * Math::PI / 180)
                velocity = self.n(3)
                @state.physics().velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians))
                
        when "Physics2::LinearDamping"
                @state.physics().damping(layer, self.speedValue(@state.physics().damping(layer), 2))
                
        when "Physics2::ApplyForce"
                @state.physics().forceAt(layer, self.n(2), self.n(3), self.n(4), self.n(5))
                
        when "Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce"
                forceAngleRadians = ((self.n(2)) * Math::PI / 180)
                magnitude = self.n(3)
                if (@type == "Physics2::ApplyPolarImpulse")
                    @state.physics().impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, self.n(4), self.n(5))
                else
                    @state.physics().forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, self.n(4), self.n(5))
                end
                
        when "Physics2::ApplyTorque"
                @state.physics().torque(layer, self.n(2))
                
        when "Physics2::ApplyImpulse"
                @state.physics().impulseAt(layer, self.n(2), self.n(3), self.n(4), self.n(5))
                
        when "Physics2::ApplyImpulseTowardPosition"
                @state.physics().impulseToward(layer, self.n(2), self.n(3), self.n(4), self.n(5), self.n(6))
                
        when "Physics2::ApplyForceTowardPosition"
                @state.physics().force(layer, self.n(2), self.n(3), self.n(4), self.n(5), self.n(6))
                
        when "ActivateBehavior"
                enabled = ("yes" == self.p(2)) || ("oui" == self.p(2)) || (self.p(2).to_s.downcase == "true")
                if ("PlatformerObject" == self.p(1))
                    @state.platforms.active(layer, enabled)
                else
                    @state.enableBehavior(layer, self.p(1), enabled)
                end
                
        when "PanelSpriteButton::PanelSpriteButton::Activate"
                @state.enableBehavior(layer, "ButtonFSM", ("yes" == self.p(1)) || ("oui" == self.p(1)) || (self.p(1).to_s.downcase == "true"))
                
        when "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"
                @state.enableBehavior(layer, "Joystick", ("yes" == self.p(1)) || (self.p(1).to_s.downcase == "true"))
                
        when "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"
                if layer.gdObject.is_a?(::Org::Allbinary::Game::Layer::SoftJoystickInterface) && @state.startedTouches() > 0
                    id = @state.startedId(0)
                    (layer.gdObject).setId(id)
                    layer.setPosition(@state.touchCoordinate(id, true) - (layer.gdObject.width).java_div(2), @state.touchCoordinate(id, false) - (layer.gdObject.height).java_div(2), layer.getZP())
                    layer.updateGDObject(0)
                    @state.enableBehavior(layer, "Joystick", true)
                end
                
        when "TileMap::SetAnimationSpeedScale"
                layer.tiledScene.speed = self.adjusted(layer.tiledScene.speed, 1)
                
        when "TileMap::SetDisplayMode"
                layer.tiledScene.mode = self.s(1)
                
        when "TileMap::SetLayerIndex"
                layer.tiledScene.index = (self.adjusted(layer.tiledScene.index, 1)).java_d2i
                
        when "TileMap::SetTilemapJsonFile"
                layer.tiledScene.file = self.p(1)
                
        when "TopDownMovementBehavior::IgnoreDefaultControls"
                @state.topDown.ignoreDefaultControls(layer, ("yes" == self.p(2)) || "true".casecmp?(self.p(2)))
                
        when "TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration"
                speedSetting = @type.end_with?("::MaxSpeed")
                motionSetting = @state.topDown.setting(layer, speedSetting, @initialMotionSetting)
                @state.topDown.configure(layer, speedSetting, self.adjusted(motionSetting, 2))
                
        when "TopDownMovementBehavior::SimulateLeftKey"
                @state.topDown.control(layer, "Left")
                
        when "TopDownMovementBehavior::SimulateRightKey"
                @state.topDown.control(layer, "Right")
                
        when "TopDownMovementBehavior::SimulateUpKey"
                @state.topDown.control(layer, "Up")
                
        when "TopDownMovementBehavior::SimulateDownKey"
                @state.topDown.control(layer, "Down")
                
        when "TopDownMovementBehavior::SimulateControl"
                @state.topDown.control(layer, self.s(2))
                
        when "AdvancedJump::HorizontalDash::SimulateDashKey"
                if @state.enabled(layer, self.p(1))
                    @state.platforms.dash(layer)
                end
                
        when "AdvancedJump::DiveDash::SimulateDiveKey"
                if @state.enabled(layer, self.p(1))
                    @state.platforms.dive(layer)
                end
                
        when "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey"
                @state.hedgehog.control(layer, "Left")
                
        when "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey"
                @state.hedgehog.control(layer, "Right")
                
        when "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"
                @state.hedgehog.control(layer, "Jump")
                
        when "PlatformBehavior::SimulateLeftKey"
                @state.platforms.control(layer, "Left")
                
        when "PlatformBehavior::SimulateRightKey"
                @state.platforms.control(layer, "Right")
                
        when "PlatformBehavior::SimulateUpKey"
                @state.platforms.control(layer, "Up")
                
        when "PlatformBehavior::SimulateDownKey"
                @state.platforms.control(layer, "Down")
                
        when "PlatformBehavior::SimulateLadderKey"
                @state.platforms.control(layer, "Ladder")
                
        when "PlatformBehavior::SimulateJumpKey"
                @state.platforms.control(layer, "Jump")
                
        when "Tween::StopTween"
                @state.tweens.stop(layer, self.s(2), ("yes" == self.p(3)) || (self.p(3).to_s.downcase == "true"))
                
        when "Tween::TweenBehavior::AddObjectVariableTween3"
                @state.tweens.startVariable(layer, self.s(2), self.structurePath(self.p(3)), @variables, self.n(4), self.s(5), @state.sceneTime(), ((1000.0 * self.n(6))).java_d2l, ("yes" == self.p(7)) || (self.p(7).to_s.downcase == "true"))
                
        when "Tween::TweenBehavior::AddObjectOpacityTween3"
                @state.tweens.startOpacity(layer, self.s(3), self.n(4), self.s(5), @state.sceneTime(), ((1000.0 * self.n(6))).java_d2l, ("yes" == self.p(7)) || (self.p(7).to_s.downcase == "true"))
                
        when "Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween"
                @state.tweens.startOpacity(layer, self.s(2), self.n(3), self.s(4), @state.sceneTime(), ((self.n(5) * (((@type.end_with?("Tween2") ? 1000 : 1))).to_f)).java_d2l, ("yes" == self.p(6)) || ("oui" == self.p(6)) || (self.p(6).to_s.downcase == "true"))
                
        when "Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween"
                @state.tweens.startScale(layer, self.s(2), self.n(3), self.n(4), self.s(5), @state.sceneTime(), (self.n(6) * (((@type.end_with?("Tween2") ? 1000 : 1))).to_f).java_round, ("yes" == self.p(7)) || ("oui" == self.p(7)) || (self.p(7).to_s.downcase == "true"))
                
        when "Tween::AddObjectAngleTween"
                @state.tweens.startAngle(layer, self.s(2), self.n(3), self.s(4), @state.sceneTime(), (self.n(5)).java_d2l, ("yes" == self.p(6)) || ("oui" == self.p(6)))
                
        when "Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween"
                @state.tweens.startPosition(layer, self.s(2), self.n(3), self.n(4), self.s(5), @state.sceneTime(), ((self.n(6) * (((@type.end_with?("Tween2") ? 1000 : 1))).to_f)).java_d2l, ("yes" == self.p(7)) || ("oui" == self.p(7)))
                
        when "Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2"
                @state.tweens.start(layer, self.s(2), @type.end_with?("XTween2"), self.n(3), self.s(4), @state.sceneTime(), ((self.n(5) * 1000.0)).java_d2l, ("yes" == self.p(6)) || ("oui" == self.p(6)) || (self.p(6).to_s.downcase == "true"))
                
        when "Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween"
                @state.tweens.start(layer, self.s(2), @type.end_with?("XTween"), self.n(3), self.s(4), @state.sceneTime(), (self.n(5)).java_d2l, ("yes" == self.p(6)) || ("oui" == self.p(6)))
                
        when "SetCenter", "SetCenterX", "SetCenterY"
                x = ((@type == "SetCenterY") ? layer.getXP() : self.centerPosition(layer.getXP(), layer.gdObject.width, 1))
                y = ((@type == "SetCenterX") ? layer.getYP() : self.centerPosition(layer.getYP(), layer.gdObject.height, ((@type == "SetCenter") ? 3 : 1)))
                layer.setPosition(x, y, layer.getZP())
                layer.updateGDObject(0)
                
        when "PlatformBehavior::MaxSpeed"
                @state.platforms.setMaximumSpeed(layer, self.speedValue(@state.platforms.maximumSpeed(layer), 2))
                
        when "SpineObject::SpineObject::SetAnimation"
                duration = self.adjusted(layer.gdObject.animationMixingDuration, 1)
                if Float.isFinite(duration)
                    layer.gdObject.animationMixingDuration = (0.0).java_max(duration)
                end
                
        when "ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale"
                layer.gdObject.timeScale = self.speedValue(layer.gdObject.timeScale, (("ChangeAnimationSpeedScale" == @type) ? 1 : 2))
                
        when "Show", "Hide"
                layer.setVisible((@type == "Show"))
                
        when "PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation"
                layer.pauseAnimation()
                
        when "PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation"
                layer.animationPaused = false
                
        when "ChangeSprite"
                layer.changeFrame((self.n(2)).java_d2i)
                
        when "ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex"
                animationOperand = (("ChangeAnimation" == @type) ? 2 : 3)
                if ("=" == self.p(((((animationOperand - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) && self.p(animationOperand).startsWith("\"")
                    if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(animationOperand)))
                        layer.resetAnimation()
                    end
                    throw :jbN234829
                end
                oldAnimation = layer.gdObject.animation
                change = (self.n(animationOperand)).java_d2i
                nextAnimation = 0
                case self.p(((((animationOperand - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                when "+"
                        nextAnimation = ((((oldAnimation + change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        
                when "-"
                        nextAnimation = ((((oldAnimation - change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        
                when "*"
                        nextAnimation = ((((oldAnimation * change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        
                when "/"
                        if change == 0
                            return
                        end
                        nextAnimation = (oldAnimation).java_idiv(change)
                        
                else
                        nextAnimation = change
                end
                if layer.gdObject.setAnimationByIndex(nextAnimation)
                    layer.resetAnimation()
                end
                
        when "AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName"
                nameIndex = ((@type == "SetAnimationName") ? 1 : 3)
                if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(nameIndex)))
                    layer.resetAnimation()
                end
                
        when "TextContainerCapability::TextContainerBehavior::SetValue"
                layer.setText(self.s(3))
                
        when "TextInput::TextInputObject::SetText", "TextObject::String"
                layer.setText((("+" == self.p(1)) ? (layer.Text()).java_text + (self.s(2)).java_text : self.s(2)))
                
        when "PlatformBehavior::JumpSpeed"
                @state.platforms.jumpSpeed(layer, self.adjusted(@state.platforms.jumpSpeed(layer), 2))
                
        when "PlatformBehavior::Gravity"
                @state.platforms.gravity(layer, self.adjusted(@state.platforms.gravity(layer), 2))
                
        when "PlatformBehavior::MaxFallingSpeed"
                @state.platforms.maxFall(layer, self.adjusted(@state.platforms.maxFall(layer), 2))
                
        when "PlatformBehavior::JumpSustainTime"
                @state.platforms.sustain(layer, self.adjusted(@state.platforms.sustain(layer), 2))
                
        when "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"
                @state.platforms.jumpHeight(layer, self.n(2))
                
        when "PlatformerTrajectory::PlatformerEvaluator::DrawJump"
                begin
                    jumpPainters = ::Java::Util::ArrayList.new()
                    self.collect(self.p(2), jumpPainters)
                    (jumpPainters).java_for_each do |jumpPainter|
                        if jumpPainter.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                            @state.platforms.drawJump(layer, jumpPainter.primitiveDrawing)
                        end
                    end
                    
                end
        when "PrimitiveDrawing::Drawer::ClearShapes"
                if layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing)
                    (layer.primitiveDrawing).clearShapes()
                end
                
        when "PlatformBehavior::SetCanJump"
                @state.platforms.allowJump(layer)
                
        when "PlatformBehavior::SimulateControl"
                @state.platforms.control(layer, self.s(2))
                
        when "ChangeLayer"
                begin
                    destination = self.s(1)
                    anyType = layer.gdObject
                    if destination.equals(anyType.gdLayerName)
                        throw :jbN234829
                    end
                    offset = @state.layerDepthOffset(destination)
                    anyType.gdLayerName = destination
                    if offset > 200 || anyType.placementDepthBase > 200
                        logical = anyType.zOrder - anyType.placementDepthBase
                        anyType.placementDepthBase = offset
                        anyType.zOrder = ((((logical + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if layer.getZP() != anyType.zOrder
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder)
                            @state.updateDepth(layer)
                        end
                    end
                    
                end
        when "SetXY", "MettreXY"
                if ("+" == self.p(1)) && ("+" == self.p(3))
                    @state.eventForces.moveBy(layer, self.n(2), self.n(4), @util.globalsGameTickTimeDelayHelper.timeDelta)
                    throw :jbN234829
                end
                nextX = (((self.n(2) * ((("*" == self.p(1)) ? layer.gdObject.X() : 1)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                nextY = (((self.n(4) * ((("*" == self.p(3)) ? layer.gdObject.Y() : 1)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                layer.gdObject.setX(nextX)
                layer.gdObject.setY(nextY)
                layer.updatePosition()
                
        when "SetX", "SetY", "MettreX", "MettreY"
                horizontal = (@type == "MettreX") || (@type == "SetX")
                current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y())
                operand = self.n(2)
                result = 0
                case self.p(1)
                when "=", ""
                        result = (operand).java_d2i
                        
                when "+"
                        result = (((current).to_f + operand)).java_d2i
                        
                when "-"
                        result = (((current).to_f - operand)).java_d2i
                        
                when "*"
                        result = (((current).to_f * operand)).java_d2i
                        
                when "/"
                        if operand == 0.0
                            return
                        end
                        result = (((current).to_f / operand)).java_d2i
                        
                else
                        raise ::Java::Lang::IllegalArgumentException.new(self.p(1))
                end
                if horizontal
                    layer.gdObject.setX(result)
                else
                    layer.gdObject.setY(result)
                end
                layer.updatePosition()
                
        when "VideoAction::Play"
                layer.gdObject.video.play()
                
        when "VideoAction::Pause"
                layer.gdObject.video.pause()
                
        when "VideoAction::Mute"
                layer.gdObject.video.mute("yes".casecmp?(self.p(1)) || "true".casecmp?(self.p(1)))
                
        when "VideoAction::Loop"
                layer.gdObject.video.loop("yes".casecmp?(self.p(1)) || "true".casecmp?(self.p(1)))
                
        when "VideoAction::SetVolume"
                layer.gdObject.video.volume(self.adjusted(layer.gdObject.video.volume(), 1))
                
        when "VideoAction::SetTime"
                layer.gdObject.video.seek(self.adjusted(layer.gdObject.video.time(), 1))
                
        when "ModVarObjet", "SetNumberObjectVariable"
                field = (self.p(1).contains("[") ? self.structurePath(self.p(1)) : self.p(1))
                number = self.n(3)
                priorNumber = (("=" == self.p(2)) || !(@variables.has(layer.gdObject, field)) ? 0 : (@variables.get(layer.gdObject, field)).to_f)
                updated = 0.0
                case self.p(2)
                when "+"
                        updated = priorNumber + number
                        
                when "-"
                        updated = priorNumber - number
                        
                when "*"
                        updated = priorNumber * number
                        
                when "/"
                        if number == 0.0
                            return
                        end
                        updated = priorNumber / number
                        
                else
                        updated = number
                end
                @variables.set(layer.gdObject, field, updated)
                
        when "Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically"
                self.bounce(layer)
                
        when "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"
                layer.control().setMaximum(self.adjusted(layer.control().maximum(), 1))
                
        when "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"
                if layer.viewControl.isMeter()
                    layer.control().setValue(self.adjusted(layer.control().value(), 1))
                    throw :jbN234829
                end
                layer.setBarValue(self.adjusted(layer.barValue(), 1))
                
        when "ResourceBar::ResourceBar::SetValue"
                layer.setBarValue(self.adjusted(layer.barValue(), 1))
                
        when "AbilityBar::AbilityBar::AddAbility"
                layer.abilities.add(self.s(1), self.s(2), self.s(3), self.s(4), self.n(5), (self.n(6)).java_d2i)
                
        when "AbilityBar::AbilityBar::SetLocked"
                layer.abilities.lock(self.s(1), ("yes" == self.p(2)) || ("oui" == self.p(2)) || (self.p(2).to_s.downcase == "true"))
                
        when "AbilityBar::AbilityBar::SetHighlighted"
                layer.abilities.highlight(self.s(1), ("yes" == self.p(2)) || ("oui" == self.p(2)) || (self.p(2).to_s.downcase == "true"))
                
        when "AbilityBar::AbilityBar::ResetAllCooldowns"
                layer.abilities.reset()
                
        when "ScoreCounter::ScoreCounter::SetScore"
                layer.setScore(self.adjusted(layer.score(), 1))
                
        when "PanelSpriteButton::PanelSpriteButton::SetLabelText"
                if layer.gdObject.setAnimation(layer.gdObject.getAnimation(self.s(1)))
                    layer.resetAnimation()
                end
                
        when "TextObject::Text::SetFontSize"
                (java_oN262282 = layer.textStyle(); java_oN262282.fontPixels = self.adjusted(layer.textStyle().fontPixels, 1))
                layer.textStyle().refreshDimensions()
                
        when "TextObject::Scale"
                (java_oN262404 = layer.textStyle(); java_oN262404.fontScale = (self.adjusted(layer.textStyle().fontScale, 1)).abs)
                layer.textStyle().refreshDimensions()
                
        when "TextObject::WrappingWidth"
                (java_oN262545 = layer.textStyle(); java_oN262545.naturalWrap = self.adjusted(layer.textStyle().naturalWrap, 1))
                layer.textStyle().refreshDimensions()
                
        when "BBText::SetWrappingWidth"
                (java_oN262667 = layer.textStyle(); java_oN262667.wrap = [0, (self.adjusted(layer.textStyle().wrap, 1)).java_d2i].max)
                
        when "BBText::SetColor"
                (java_oN262792 = layer.textStyle(); java_oN262792.color = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.s(1)))
                
        when "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"
                self.orbit(layer)
                
        when "ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight"
                layer.gdObject.scaleY = (0).java_max(self.adjusted(layer.gdObject.scaleY, ((@type == "ChangeScaleHeight") ? 1 : 2)))
                layer.setScalable()
                layer.updateGDObject(0)
                layer.updateSize()
                
        when "ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth"
                layer.setScaleWidth((0).java_max(self.adjusted(layer.gdObject.scaleX, ((@type == "ChangeScaleWidth") ? 1 : 2))))
                
        when "ChangeScale"
                scaleValue = self.n(2)
                layer.gdObject.scaleX = scaleValue
                layer.gdObject.scaleY = scaleValue
                layer.updateSize()
                
        when "LevelSelector::LevelSelector::SetUnlockedLevelCount"
                layer.selector.unlocked = (self.adjusted(layer.selector.unlocked, 1)).java_d2i
                
        when "LevelSelector::LevelSelector::SetStarsFromArray"
                starPath = self.structurePath(self.p(1))
                stars = @variables.get(self.owner(starPath), starPath)
                if stars.is_a?(Array)
                    layer.selector.setStars(stars)
                end
                
        when "LevelSelector::LevelSelector::GoToPageOfLevel"
                layer.selector.goToLevel((self.n(1)).java_d2i)
                
        when "SetZOrder", "ChangePlan"
                operandZ = self.n(2)
                layer.gdObject.zOrder = ((((("+" == self.p(1)) ? layer.gdObject.zOrder + operandZ : (("-" == self.p(1)) ? layer.gdObject.zOrder - operandZ : operandZ)))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                if ("=" == self.p(1))
                    layer.gdObject.zOrder += layer.gdObject.placementDepthBase
                end
                if layer.getZP() != layer.gdObject.zOrder
                    layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP())
                    @state.updateDepth(layer)
                end
                
        when "Health::Health::Hit"
                hitArgs = [@healthDefaults, layer, self.p(1), self.n(2), self.p(3), self.p(4)]
                @behaviorExpressions.get(@type).processExtensionParams(hitArgs, (Array.new(6, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(6, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(6, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
                
        when "Health::Health::SetHealth"
                healthArgs = ["", layer, self.p(1), self.n(2)]
                @behaviorExpressions.get(@type).processExtensionParams(healthArgs, (Array.new(4, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, (Array.new(4, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }, (Array.new(4, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) })
                
        when "Turret::Turret::MoveClockwise"
                layer.gdObject.turret(self.p(1)).moveClockwise()
                
        when "Turret::Turret::MoveCounterClockwise"
                layer.gdObject.turret(self.p(1)).moveCounterClockwise()
                
        when "Turret::Turret::MoveToward"
                layer.gdObject.turret(self.p(1)).moveToward(layer.gdObject, self.n(2), self.n(3), self.n(4))
                
        when "Turret::Turret::SetAimingAngleToward"
                layer.gdObject.turret(self.p(1)).aimToward(layer, self.n(2), self.n(3))
                
        when "Turret::Turret::SetAimingAngle"
                layer.gdObject.turret(self.p(1)).aim(layer, self.n(2))
                
        when "PutAroundObject"
                begin
                    centers = ::Java::Util::ArrayList.new()
                    self.collect(self.p(1), centers)
                    if centers.isEmpty()
                        throw :jbN234829
                    end
                    pivot = self.sourceLayer(centers).gdObject
                    radius = self.n(2)
                    bearing = ((self.n(3)) * Math::PI / 180)
                    layer.setPosition((((pivot.CenterX() + radius * Math.cos(bearing)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) - (layer.gdObject.width).java_div(2), (((pivot.CenterY() + radius * Math.sin(bearing)).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) - (layer.gdObject.height).java_div(2), layer.getZP())
                    layer.updateGDObject(0)
                    
                end
        when "PutAroundPosition"
                begin
                    radius = self.n(3)
                    bearing = ((self.n(4)) * Math::PI / 180)
                    layer.setPosition((((((self.n(1) + radius * Math.cos(bearing)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (layer.gdObject.width).java_div(2), (((((self.n(2) + radius * Math.sin(bearing)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (layer.gdObject.height).java_div(2), layer.getZP())
                    layer.updateGDObject(0)
                    
                end
        when "MagneticEffect::MagneticEffect::StopAttraction"
                @state.attracted.remove(layer)
                
        when "MagneticEffect::MagneticEffect::Attraction"
                magnets = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), magnets)
                if magnets.isEmpty()
                    throw :jbN234829
                end
                magnet = self.sourceLayer(magnets)
                magneticX = magnet.gdObject.CenterX() - layer.gdObject.CenterX()
                magneticY = magnet.gdObject.CenterY() - layer.gdObject.CenterY()
                separation = Math.hypot(magneticX, magneticY)
                if separation < self.n(3)
                    @state.attracted.put(layer, true)
                end
                if @state.attracted.containsKey(layer)
                    if separation == 0.0 || GDInstruction.intersects(layer, magnet)
                        @state.eventForces.stop(layer)
                    else
                        speed = self.n(4)
                        if Double.isFinite(speed)
                            @state.eventForces.impulse(layer, ((Math.atan2(magneticY, magneticX)) * 180 / Math::PI), speed, @util.globalsGameTickTimeDelayHelper.timeDelta)
                        end
                    end
                    if !(("yes" == self.p(5))) && !((self.p(5).to_s.downcase == "true")) && separation >= self.n(3)
                        @state.attracted.remove(layer)
                    end
                end
                
        when "RectangleMovement::RectangleMovement::ToogleClockwise"
                layer.rectanglePath.toggle()
                
        when "RectangleMovement::RectangleMovement::TeleportToCorner"
                layer.rectanglePath.corner(self.s(2))
                
        when "RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"
                layer.rectanglePath.set(@type[@type.lastIndexOf(":") + 1..], self.n(2))
                
        when "CurvedMovement::SpeedPathMovement::SetPath"
                @state.curves.assign(layer, self.s(2), ("yes" == self.p(4)) || ("true" == self.p(4)))
                
        when "CurvedMovement::SpeedPathMovement::SetPositionOnPath"
                @state.curves.position(layer, self.n(3))
                
        when "CurvedMovement::SpeedPathMovement::AccelarateAt"
                @state.curves.accelerate(layer, self.n(2), self.n(3))
                
        when "TourneVers", "AddForceTowardObject", "AddForceVers"
                destinations = ::Java::Util::ArrayList.new()
                self.collect(self.p(1), destinations)
                if destinations.isEmpty()
                    throw :jbN234829
                end
                target = destinations.get(0).gdObject
                heading = ((Math.atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX())) * 180 / Math::PI)
                if ("TourneVers" == @type)
                    if target.CenterX() != layer.gdObject.CenterX() || target.CenterY() != layer.gdObject.CenterY()
                        layer.gdObject.setAngle(((((heading).java_round).to_i + 32768) % 65536 - 32768), layer)
                    end
                    throw :jbN234829
                end
                if self.n(3) == 0.0
                    @state.eventForces.impulse(layer, heading, self.n(2), @util.globalsGameTickTimeDelayHelper.timeDelta)
                elsif (@type == "AddForceTowardObject") && ("1" == self.p(3))
                    @state.eventForces.add(layer, heading, self.n(2))
                else
                    layer.AddForceUsingPolarCoordinates(heading, self.n(2), self.n(3))
                end
                
        when "AddForceAL"
                if (@accumulatedForce || @createdOrbitTarget || self.p(2).contains(".Value(")) && self.n(3) != 0.0
                    @state.eventForces.add(layer, self.n(1), self.n(2))
                elsif self.n(3) == 0.0 && !(self.p(1).contains("LinearVelocityAngle("))
                    @state.eventForces.impulse(layer, self.n(1), self.n(2), @util.globalsGameTickTimeDelayHelper.timeDelta)
                else
                    layer.AddForceUsingPolarCoordinates((self.p(1).contains("LinearVelocityAngle(") ? layer.linearVelocityAngle() : self.n(1)), self.n(2), self.n(3))
                end
                
        when "AddForceXY"
                forceX = self.n(1)
                forceY = self.n(2)
                if ("1" == self.p(3))
                    @state.eventForces.setVelocity(layer, forceX, forceY)
                else
                    @state.eventForces.impulseXY(layer, forceX, forceY, @util.globalsGameTickTimeDelayHelper.timeDelta, @state.frameIndex())
                end
                
        when "Delete"
                if @unlinkOnDelete
                    GDInstruction.unlinkAll(layer)
                end
                @state.forgetStroke(layer)
                @state.flock.remove(layer)
                layer.setDestroyed(true)
                
        when "PauseObjectTimer", "UnPauseObjectTimer"
                @state.pauseObjectTimer(layer, self.s(1), ("PauseObjectTimer" == @type))
                
        when "RemoveObjectTimer"
                @state.removeObjectTimer(layer, self.s(1))
                
        when "ResetObjectTimer"
                @state.resetObjectTimer(layer, self.s(1))
                
        when "DrawPathfinding::DrawPathfinding::DrawPathfinding"
                layer.pathOverlay = @state.paths
                
        when "PathfindingBehavior::MaxSpeed"
                @state.paths.setSpeedLimit(layer, self.adjusted(@state.paths.limit(layer), 2))
                
        when "CharacterMovement::ChooseAnimationDirection"
                walking = @state.topDown.moving(layer)
                navigating = @state.enabled(layer, self.p(2)) && @state.navigation.distanceSquared(layer) > 9
                @state.enableBehavior(layer, self.p(4), walking)
                @state.enableBehavior(layer, self.p(5), navigating)
                if !(walking) && !(navigating) && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))
                    layer.resetAnimation()
                end
                
        when "NavMeshPathfinding::MoveTo"
                if @state.enabled(layer, self.p(1))
                    @state.navigation.destination(layer, (((((self.n(2)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((self.n(3)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                end
                
        when "PathfindingBehavior::SetDestination"
                @state.paths.destination(layer, (self.n(3)).java_d2i, (self.n(4)).java_d2i)
                
        when "MultitouchJoystick::MultitouchJoystick::ActivateJoystick"
                if !(@creationBindings.isEmpty())
                    @state.activateJoystick(layer, @creationBindings.get(0))
                end
                
        when "RotateTowardAngle"
                fromAngle = layer.gdObject.Angle()
                angleDistance = Math.IEEEremainder(self.n(1) - fromAngle, 360)
                turnLimit = (self.n(2) == 0.0 ? 180 : (self.n(2)).abs * @util.TimeDelta())
                layer.gdObject.setAngle(((((fromAngle + (-turnLimit).java_max((turnLimit).java_min(angleDistance))).java_round).to_i + 32768) % 65536 - 32768), layer)
                
        when "TiledUnitsBar::TiledUnitsBar::SetValue"
                layer.setUnits(self.n(2))
                
        when "TiledSpriteObject::XOffset"
                layer.textureOffsetX = self.adjusted(layer.textureOffsetX, 1)
                
        when "TiledSpriteObject::YOffset"
                layer.textureOffsetY = self.adjusted(layer.textureOffsetY, 1)
                
        when "SeparateFromObjects"
                barriers = ::Java::Util::ArrayList.new()
                self.collect(self.p(1), barriers)
                (barriers).java_for_each do |barrier|
                    if barrier != layer && !(barrier.isDestroyed())
                        if @state.navigation.containsObstacle(barrier)
                            @state.topDown.useNavigationCollision(layer)
                        else
                            @state.topDown.separate(layer, barrier)
                        end
                    end
                end
                
        when "AddForceTowardPosition"
                aimX = self.n(1) - layer.gdObject.CenterX()
                aimY = self.n(2) - layer.gdObject.CenterY()
                if aimX != 0.0 || aimY != 0.0
                    targetHeading = ((Math.atan2(aimY, aimX)) * 180 / Math::PI)
                    if ("1" == self.p(4))
                        @state.eventForces.add(layer, targetHeading, self.n(3))
                    else
                        @state.eventForces.impulse(layer, targetHeading, self.n(3), @util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
                
        when "TourneVersPos", "RotateTowardPosition"
                dx = self.n(1) - layer.gdObject.X() - layer.gdObject.width * 0.5
                dy = self.n(2) - layer.gdObject.Y() - layer.gdObject.height * 0.5
                if dx != 0.0 || dy != 0.0
                    destination = ((Math.atan2(dy, dx)) * 180 / Math::PI)
                    speed = (self.n(3)).abs
                    limit = (speed == 0.0 ? 180 : speed * @util.TimeDelta())
                    rotation = Math.IEEEremainder(destination - layer.gdObject.Angle(), 360)
                    angle = layer.gdObject.Angle() + (-limit).java_max((limit).java_min(rotation))
                    layer.gdObject.setAngle(((((angle).java_round).to_i + 32768) % 65536 - 32768), layer)
                end
                
        when "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"
                setting = (@parameters.length > 2 && !(self.p(2).isEmpty()) ? self.p(2) : self.p(1))
                @state.setSwitch(layer, "yes".casecmp?(setting) || (setting.to_s.downcase == "true"))
                
        when "DraggablePhysics::DraggablePhysics::SetMouseButton"
                @state.physics().dragButton(layer, self.s(3))
                
        when "DraggablePhysics::DraggablePhysics::ReleaseDrag"
                @state.physics().release(layer)
                
        when "DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping"
                @state.physics().dragSetting(layer, @type[@type.lastIndexOf("::") + 2..], self.n(3))
                
        when "FaceForward::FaceForward::SetRotationSpeed"
                @variables.set(layer.gdObject, "__behavior." + (self.p(1)).java_text + ".RotationSpeed", self.n(2))
                
        when "PanelSpriteSlider::PanelSpriteSlider::SetValue"
                @state.panelControls.set(layer, self.n(2))
                
        when "PanelSpriteSlider::PanelSpriteSlider::Activate"
                @state.enableBehavior(layer, "PanelSpriteSlider", ("yes" == self.p(1)) || ("oui" == self.p(1)) || (self.p(1).to_s.downcase == "true"))
                
        when "Checkbox::Checkbox::SetChecked"
                layer.control().setChecked(self.copySetting(2))
                
        when "DraggableSliderControl::DraggableSliderControl::SetValue"
                inputValue = (self.n(2)).java_min(@state.sliderMaximum.getOrDefault(layer, Float::MAX))
                @state.sliderValues.put(layer, inputValue)
                if @state.hasViewControl(layer)
                    layer.control().setValue(inputValue)
                end
                
        when "DraggableSliderControl::DraggableSliderControl::SetValueMax"
                begin
                    maximum = self.n(2)
                    @state.sliderMaximum.put(layer, maximum)
                    @state.sliderValues.put(layer, (maximum).java_min(@state.sliderValues.getOrDefault(layer, 0.0)))
                    if @state.hasViewControl(layer)
                        layer.control().setMaximum(maximum)
                    end
                    
                end
        when "BitmapText::SetTint"
                layer.bitmapText.setTint(GDInstruction.tintColor(self.s(1)))
                
        when "BitmapText::BitmapTextObject::SetText"
                layer.bitmapText.setText((((("+" == self.p(1)) ? layer.bitmapText.text() : ""))).java_text + (self.s(2)).java_text)
                
        when "BehaviorRemapper::RemapForPlatformer::SetCustom"
                @state.platforms.mapControls(layer, self.p(2), self.p(3), self.p(4), self.p(5), self.p(6))
                
        when "Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize"
                self.recolor(layer)
                
        when "Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor"
                layer.recolorizer = GDRecolorizer::EMPTY
                
        when "ChangeColor"
                tint = (self.p(1).contains("RandomColor::") ? ((0xff000000 - 0x100000000) | @util.Random(0xffffff)) : GDInstruction.tintColor(self.s(1)))
                layer.gdObject.basicColor = @util.createTint(tint)
                layer.setBasicColor(layer.gdObject.basicColor)
                
        when "ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight"
                changeWidth = @type.end_with?("::SetWidth")
                dimension = [0, (((((self.adjusted((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension))
                layer.updateSize()
                
        when "TiledSpriteObject::Width"
                layer.gdObject.updateSize([0, (((((self.adjusted(layer.gdObject.width, 1)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max, layer.gdObject.height)
                layer.updateSize()
                
        when "OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity"
                operatorIndex = ((@type == "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1)
                value = self.n(((((operatorIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                opacity = 0.0
                case self.p(operatorIndex)
                when "+"
                        opacity = layer.gdObject.opacity + value
                        
                when "-"
                        opacity = layer.gdObject.opacity - value
                        
                when "*"
                        opacity = layer.gdObject.opacity * value
                        
                when "/"
                        opacity = (value == 0.0 ? layer.gdObject.opacity : layer.gdObject.opacity / value)
                        
                else
                        opacity = value
                end
                layer.gdObject.opacity = ((0).java_max((255).java_min(opacity))).to_f
                layer.updateGDObject(@util.globalsGameTickTimeDelayHelper.timeDelta)
                
        when "ScalableCapability::ScalableBehavior::SetValue"
                scale = self.adjusted(layer.gdObject.scaleX, 2)
                layer.gdObject.scaleX = scale
                layer.gdObject.scaleY = scale
                layer.setScalable()
                layer.updateGDObject(@util.globalsGameTickTimeDelayHelper.timeDelta)
                
        when "Rotate"
                @state.eventForces.rotate(layer, self.n(1) * @util.TimeDelta())
                
        when "ChangeDirection", "SetAngle"
                delta = self.n(2)
                previous = layer.gdObject.Angle()
                layer.gdObject.setAngle((((((((("+" == self.p(1)) ? (previous).to_f + delta : (("-" == self.p(1)) ? (previous).to_f - delta : delta)))).java_d2i) + 0x8000) & 0xFFFF) - 0x8000), layer)
                
        when "Arreter", "ClearForces"
                @state.eventForces.stop(layer)
                
        when "SetStringObjectVariable"
                prefix = (("+" == self.p(2)) && @variables.has(layer.gdObject, self.p(1)) ? @variables.get(layer.gdObject, self.p(1)).to_s : "")
                @variables.set(layer.gdObject, self.p(1), (prefix).java_text + (self.s(3)).java_text)
                
        when "CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"
                if @selection.size() == 1 || @state.dropped(layer)
                    milliseconds = self.n(2) * (((@type.end_with?("DraggingS") ? 1000 : 1))).to_f
                    @state.cancelDrag(layer, (milliseconds).java_round, self.s(3))
                end
                
        when "Sticker::Sticker::Unstick"
                @state.unstick(layer)
                
        when "Sticker::Sticker::Stick"
                bases = ::Java::Util::ArrayList.new()
                self.collect(self.p(2), bases)
                if !(bases.isEmpty())
                    base = self.sourceLayer(bases)
                    if @instanceFilters.length > 0 && bases.size() > 1
                        (bases).java_for_each do |candidate|
                            if GDInstruction.intersects(layer, candidate)
                                base = candidate
                                break
                            end
                        end
                    end
                    @state.stick(layer, base)
                end
                
        when "SetObjectVariableAsBoolean", "SetBooleanObjectVariable"
                if "Toggle".casecmp?(self.p(2))
                    self.toggle(layer.gdObject, self.p(1))
                else
                    @variables.set(layer.gdObject, self.p(1), (self.p(2).to_s.downcase == "true") || ("yes" == self.p(2)))
                end
                
        when "ToggleObjectVariableAsBoolean"
                self.toggle(layer.gdObject, self.p(1))
                
        when "PushStringToObjectVariable"
                @variables.pushString(layer.gdObject, self.p(1), self.s(2))
                
        when "ObjectVariableRemoveAt"
                @variables.resize(layer.gdObject, self.p(1), (self.n(2)).java_d2i, 0, false)
                
        when "PushNumberToObjectVariable"
                @variables.resize(layer.gdObject, self.p(1), 0, self.n(2), true)
                
        else
                effect = self.s(1)
                if !(layer.gdObject.hasEffect(effect))
                    return
                end
                effects = @state.effects(layer)
                if (@type == "EnableEffect")
                    effects.put(effect, (("yes" == self.p(2)) || ("oui" == self.p(2))).java_text)
                else
                    effects.put((effect).java_text + "/" + (self.s(2)).java_text, ((@type == "SetEffectDoubleParameter") ? (self.n(3)).java_text : self.s(3)))
                end
                self.applyEffectColor(layer, effect, effects)
        end
        end
    end
    java_overload :change, 1, -> { [::Org::Allbinary::Game::Layer::GDGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) end
    

    def self.tintColor(color)
        if color.length() == 7 && color.startsWith("#")
            return (0xff000000 - 0x100000000) | JavaSemanticsText.parse_int(color.substring(1), 16, 32)
        end
        first = color.indexOf(";")
        last = color.lastIndexOf(";")
        if first < 1 || last <= first
            raise ::Java::Lang::NumberFormatException.new(color)
        end
        return ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance().getARGB(255, JavaSemanticsText.parse_int(color.substring(0, first).strip, 10, 32), JavaSemanticsText.parse_int(color.substring(((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last).strip, 10, 32), JavaSemanticsText.parse_int(color.substring(((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).strip, 10, 32))
    end
    

    def applyEffectColor(layer, effect, effects)
        color = effects.getOrDefault((effect).java_text + "/color", "")
        if ("false" == effects.get(effect))
            if (effect == effects.get("/activeColor")) && @state.originalColors.containsKey(layer)
                layer.gdObject.basicColor = @state.originalColors.remove(layer)
                layer.setBasicColor(layer.gdObject.basicColor)
                effects.remove("/activeColor")
            end
            return
        end
        if color.isEmpty()
            return
        end
        argb = 0
        begin
            argb = GDInstruction.tintColor(color)
        rescue ::Java::Lang::NumberFormatException => invalidColor
            return
        end
        if !(@state.originalColors.containsKey(layer))
            @state.originalColors.put(layer, layer.gdObject.basicColor)
        end
        effects.put("/activeColor", effect)
        layer.gdObject.basicColor = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb)
        layer.setBasicColor(layer.gdObject.basicColor)
    end
    java_overload :applyEffectColor, 3, -> { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, ::Java::Util::HashMap] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Java::Util::HashMap)) end
    

    def self.clamp(offset, min, max, size)
        if ((((max - min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < size
            return ((((min + ((((((max - min - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return [min, [offset, ((((max - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min].max
    end
    

    def expressionProperty(anyType, name)
        if ("ClampCamera" == @type) || ("SetCameraCenterX" == @type) || ("SetCameraCenterY" == @type)
            if ("X" == name)
                return anyType.X() + @state.cameraLeft(anyType.gdLayerName) - @state.projectedOrigin(anyType.gdLayerName, true)
            end
            if ("Y" == name)
                return anyType.Y() + @state.cameraTop(anyType.gdLayerName) - @state.projectedOrigin(anyType.gdLayerName, false)
            end
        end
        return GDInstruction.superclass.java_super_method(:expressionProperty, 2).bind(self).call(anyType, name)
    end
    java_overload :expressionProperty, 2, -> { [::Org::Allbinary::Game::Layout::GDObject, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String)) end
    

    def pickedViewLayer()
        (@context).java_for_each do |layer|
            if layer != nil && @selection.contains(layer)
                return layer
            end
        end
        return @selection.get(0)
    end
    java_overload :pickedViewLayer, 0
    

    # throws Exception
    def clampCamera()
        name = self.s(5)
        width = @util.SceneWindowWidth()
        height = @util.SceneWindowHeight()
        zoom = @state.cameraZoom(name)
        visibleWidth = [1, ((((((width).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
        visibleHeight = [1, ((((((height).to_f / zoom).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
        dx = ((((((width - visibleWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)
        dy = ((((((height - visibleHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)
        left = (((((self.n(1)).java_d2i - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = (((((self.n(2)).java_d2i - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        right = (((((self.n(3)).java_d2i - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        bottom = (((((self.n(4)).java_d2i - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        self.setCameraOrigin(name, GDInstruction.clamp(@state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(@state.cameraTop(name), top, bottom, visibleHeight))
    end
    java_overload :clampCamera, 0
    

    # throws Exception
    def moveCamera(horizontal)
        name = self.s(3)
        left = @state.cameraLeft(name)
        top = @state.cameraTop(name)
        halfSize = (((horizontal ? @util.SceneWindowWidth() : @util.SceneWindowHeight()))).java_div(2)
        center = ((((((horizontal ? left : top)) + halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        operand = self.n(2)
        next_ = 0
        case self.p(1)
        when "+"
                next_ = (((center).to_f + operand)).java_d2i
                
        when "-"
                next_ = (((center).to_f - operand)).java_d2i
                
        when "*"
                next_ = (((center).to_f * operand)).java_d2i
                
        when "/"
                if operand == 0.0
                    return false
                end
                next_ = (((center).to_f / operand)).java_d2i
                
        when "=", ""
                next_ = (operand).java_d2i
                
        else
                raise ::Java::Lang::IllegalArgumentException.new("Camera operator " + (self.p(1)).java_text)
        end
        if @roomView
            @state.centerWorldView(name, (horizontal ? ((((next_ - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : left), (horizontal ? top : ((((next_ - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        else
            self.setCameraOrigin(name, (horizontal ? ((((next_ - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : left), (horizontal ? top : ((((next_ - halfSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        end
        return true
    end
    java_overload :moveCamera, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    # throws Exception
    def setCameraOrigin(name, nextX, nextY)
        if @state.hasPhysics() || @state.platforms.hasBodies()
            @state.centerWorldView(name, nextX, nextY)
            return
        end
        deltaX = @state.cameraLeft(name) - nextX
        deltaY = @state.cameraTop(name) - nextY
        if deltaX == 0 && deltaY == 0
            return
        end
        manager = @state.layerManager
        if manager != nil
            i = 0
            while i < manager.getSize()
                if manager.getLayerAt(i).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                    layer = manager.getLayerAt(i)
                    if (name == layer.gdObject.gdLayerName)
                        layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP())
                        layer.updateGDObject(@util.globalsGameTickTimeDelayHelper.timeDelta)
                    end
                end
                i += 1
            end
        end
        @state.cameraX.put(name, nextX)
        @state.cameraY.put(name, nextY)
    end
    java_overload :setCameraOrigin, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def self.hit(x, y, dx, dy, left, top, right, bottom, far)
        x = x.to_f
        y = y.to_f
        dx = dx.to_f
        dy = dy.to_f
        left = left.to_f
        top = top.to_f
        right = right.to_f
        bottom = bottom.to_f
        enter = 0.0
        exit = 1.0
        if dx == 0.0
            if x < left || x > right
                return Float::NAN
            end
        else
            enter = (enter).java_max((((dx > 0.0 ? left : right)) - x) / dx)
            exit = (exit).java_min((((dx > 0.0 ? right : left)) - x) / dx)
        end
        if dy == 0.0
            if y < top || y > bottom
                return Float::NAN
            end
        else
            enter = (enter).java_max((((dy > 0.0 ? top : bottom)) - y) / dy)
            exit = (exit).java_min((((dy > 0.0 ? bottom : top)) - y) / dy)
        end
        return (enter > exit ? Float::NAN : (far ? exit : enter))
    end
    

    def self.boxHit(state, distance, left, top, right, bottom, z, depth)
        distance = distance.to_f
        left = left.to_f
        top = top.to_f
        right = right.to_f
        bottom = bottom.to_f
        z = z.to_f
        depth = depth.to_f
        dx = state.rayDX * distance
        dy = state.rayDY * distance
        entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        dz = state.rayDZ * distance
        if dz == 0.0
            if state.rayZ < z || state.rayZ > z + depth
                return Float::NAN
            end
        else
            entry = (entry).java_max((((dz > 0.0 ? z : z + depth)) - state.rayZ) / dz)
            exit = (exit).java_min((((dz > 0.0 ? z + depth : z)) - state.rayZ) / dz)
        end
        return (entry <= exit ? entry * distance : Float::NAN)
    end
    

    # throws Exception
    def castViewRay(picked)
        if !(@state.hasViewRay)
            raise ::Java::Lang::IllegalStateException.new("Camera view ray unavailable")
        end
        range = self.n(2)
        if !(range > 0.0)
            return false
        end
        self.collect(self.p(1), @selection)
        best = -1
        nearest = Float::INFINITY
        index = 0
        while index < @selection.size()
            layer = @selection.get(index)
            if layer.isDestroyed()
                index += 1; next
            end
            anyType = layer.gdObject
            if !(@variables.has(anyType, "ProjectionDepth"))
                index += 1; next
            end
            z = (@variables.get(anyType, "ProjectionZ")).to_f
            depth = (@variables.get(anyType, "ProjectionDepth")).to_f
            hit = GDInstruction.boxHit(@state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth)
            if hit < nearest
                nearest = hit
                best = index
            end
            index += 1
        end
        if best < 0
            return false
        end
        @state.intersectionX = @state.rayX + nearest * @state.rayDX
        @state.intersectionY = @state.rayY + nearest * @state.rayDY
        self.pick(picked, @selection.get(best))
        return true
    end
    java_overload :castViewRay, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def withRayMask(name, animation, polygons)
        masks = Array.new(((((@rayMasks.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        ::Java::Lang::System.arraycopy(@rayMasks, 0, masks, 0, @rayMasks.length)
        masks[@rayMasks.length] = RayMask.new(name, animation, polygons)
        @rayMasks = masks
        return self
    end
    java_overload :withRayMask, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && java_overload_args[1].is_a?(::Integer) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || (java_overload_args[2][0].nil? || java_overload_args[2][0].is_a?(::Array))))) end
    

    def self.hitPolygon(points, x, y, dx, dy, far)
        x = x.to_f
        y = y.to_f
        dx = dx.to_f
        dy = dy.to_f
        best = Float::NAN
        i = 0
        while i < points.length
            next_ = ((((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(points.length)
            edgeX = points[next_] - points[i]
            edgeY = points[next_ + 1] - points[i + 1]
            cross = dx * edgeY - dy * edgeX
            if (cross).abs < 1e-10
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            px = points[i] - x
            py = points[i + 1] - y
            t = (px * edgeY - py * edgeX) / cross
            u = (px * dy - py * dx) / cross
            if u < 0.0 || u > 1.0 || t < 0.0 || t > 1.0
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            if (best).nan? || ((far ? t > best : t < best))
                best = t
            end
            i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return best
    end
    

    def spriteHit(anyType, x, y, dx, dy, far)
        x = x.to_f
        y = y.to_f
        dx = dx.to_f
        dy = dy.to_f
        jfaN292233 = @rayMasks
        jfiN292233 = 0
        while jfiN292233 < jfaN292233.length
            mask = jfaN292233[jfiN292233]
            jfiN292233 += 1
            if !(mask.name.equals(anyType.name)) || mask.animation != anyType.animation
                next
            end
            if anyType.scaleX == 0 || anyType.scaleY == 0
                return Float::NAN
            end
            originX = (anyType.scaleX < 0 ? anyType.X2() : anyType.X())
            originY = (anyType.scaleY < 0 ? anyType.Y2() : anyType.Y())
            best = Float::NAN
            jfaN292652 = mask.polygons
            jfiN292652 = 0
            while jfiN292652 < jfaN292652.length
                polygon = jfaN292652[jfiN292652]
                jfiN292652 += 1
                t = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.scaleX, (y - originY) / anyType.scaleY, dx / anyType.scaleX, dy / anyType.scaleY, far)
                if (best).nan? || ((far ? t > best : t < best))
                    best = t
                end
            end
            return best
        end
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far)
    end
    java_overload :spriteHit, 6, -> { [::Org::Allbinary::Game::Layout::GDObject, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && java_overload_args[1].is_a?(::Numeric) && java_overload_args[2].is_a?(::Numeric) && java_overload_args[3].is_a?(::Numeric) && java_overload_args[4].is_a?(::Numeric) && (java_overload_args[5] == true || java_overload_args[5] == false) end
    

    # throws Exception
    def raycast(picked)
        x = self.n(1)
        y = self.n(2)
        polar = (@type == "Raycast")
        first = self.n(3)
        second = self.n(4)
        dx = (polar ? Math.cos(((first) * Math::PI / 180)) * second : first - x)
        dy = (polar ? Math.sin(((first) * Math::PI / 180)) * second : second - y)
        far = @inverted
        best = ((far ? -1 : 2)).to_f
        found = -1
        i = 0
        while i < @selection.size()
            anyType = @selection.get(i).gdObject
            radians = (((polar ? anyType.Angle() : 0)) * Math::PI / 180)
            cos = Math.cos(radians)
            sin = Math.sin(radians)
            ox = x + @originX * (anyType.scaleX).abs - anyType.CenterX()
            oy = y + @originY * (anyType.scaleY).abs - anyType.CenterY()
            fraction = self.spriteHit(anyType, anyType.CenterX() + ox * cos + oy * sin, anyType.CenterY() + oy * cos - ox * sin, dx * cos + dy * sin, dy * cos - dx * sin, far)
            if (far ? fraction >= best : fraction <= best)
                best = fraction
                found = i
            end
            i += 1
        end
        if found < 0
            return false
        end
        @variables.set(@scene, self.p(5), x + best * dx)
        @variables.set(@scene, self.p(6), y + best * dy)
        if @resultNode >= 0
            hits = @state.picks(@resultNode)
            (@selection).java_for_each do |target|
                hits.consider(target)
            end
            hits.include(@selection.get(found))
        end
        self.pick(picked, @selection.get(found))
        return true
    end
    java_overload :raycast, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:BOMB_CELL, 48)
        const_set(:BOMB_CLEARANCE, 59)
        const_set(:BOMB_DEPTH, 10)
        begin
            const_set(:NO_PICK, Array.new(0, nil))
            const_set(:NO_ORBIT, GDInstructionState::Orbit.new())
            const_set(:NO_RECOLOR_IMAGES, Array.new(0) { Array.new(0, nil) })
            const_set(:NO_RECOLOR_NAMES, Array.new(0) { Array.new(0, nil) })
            const_set(:NO_SAVE_BINDINGS, GDSceneSave::Definition.new())
            const_set(:NO_TESTER_CONTROLS, Array.new(0) { Array.new(0, nil) })
            const_set(:NO_DEFAULTS, Array.new(0, nil))
            const_set(:NO_HEALTH_DEFAULTS, Array.new(0) { Array.new(0, nil) })
            const_set(:NO_CONTACT, (Array.new(0, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) })
            const_set(:NO_MASKS, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_PICK, :NO_ORBIT, :NO_RECOLOR_IMAGES, :NO_RECOLOR_NAMES, :NO_SAVE_BINDINGS, :NO_TESTER_CONTROLS, :NO_DEFAULTS, :NO_HEALTH_DEFAULTS, :NO_CONTACT, :BOMB_CELL, :BOMB_CLEARANCE, :BOMB_DEPTH, :NO_MASKS].include?(name)
            GDInstruction.java_static_fields
            return GDInstruction.const_get(name, false) if GDInstruction.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Configuration; module Persistance; autoload :GDStructure, "org/allbinary/game/configuration/persistance/GDStructure" unless const_defined?(:GDStructure, false); end; end; end; end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDMarchingField, "org/allbinary/game/layer/GDMarchingField" unless const_defined?(:GDMarchingField, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRectanglePath, "org/allbinary/game/layer/GDRectanglePath" unless const_defined?(:GDRectanglePath, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDStrokeSurface, "org/allbinary/game/layer/GDStrokeSurface" unless const_defined?(:GDStrokeSurface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRenderView, "org/allbinary/game/layer/GDRenderView" unless const_defined?(:GDRenderView, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDChatBubble, "org/allbinary/game/layer/GDChatBubble" unless const_defined?(:GDChatBubble, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SoftJoystickInterface, "org/allbinary/game/layer/SoftJoystickInterface" unless const_defined?(:SoftJoystickInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDScreenshot, "org/allbinary/game/layout/GDScreenshot" unless const_defined?(:GDScreenshot, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDPointer, "org/allbinary/game/layout/GDPointer" unless const_defined?(:GDPointer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :TouchScreenFactory, "org/allbinary/input/motion/button/TouchScreenFactory" unless const_defined?(:TouchScreenFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :TouchScreenTypesFactory, "org/allbinary/input/motion/button/TouchScreenTypesFactory" unless const_defined?(:TouchScreenTypesFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONArray, "org/json/me/JSONArray" unless const_defined?(:JSONArray, false); end; end; end
module ::Org; module Json; module Me; autoload :JSONObject, "org/json/me/JSONObject" unless const_defined?(:JSONObject, false); end; end; end
autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false)
autoload :GDAbsorbus, "org/allbinary/game/canvas/GDAbsorbus" unless const_defined?(:GDAbsorbus, false)
autoload :GDCharacterSelector, "org/allbinary/game/canvas/GDCharacterSelector" unless const_defined?(:GDCharacterSelector, false)
autoload :GDDialogueBox, "org/allbinary/game/canvas/GDDialogueBox" unless const_defined?(:GDDialogueBox, false)
autoload :GDDirectories, "org/allbinary/game/canvas/GDDirectories" unless const_defined?(:GDDirectories, false)
autoload :GDDungeonGenerator, "org/allbinary/game/canvas/GDDungeonGenerator" unless const_defined?(:GDDungeonGenerator, false)
autoload :GDExtensionExpression, "org/allbinary/game/canvas/GDExtensionExpression" unless const_defined?(:GDExtensionExpression, false)
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDFieldPath, "org/allbinary/game/canvas/GDFieldPath" unless const_defined?(:GDFieldPath, false)
autoload :GDFlash, "org/allbinary/game/canvas/GDFlash" unless const_defined?(:GDFlash, false)
autoload :GDFlashTransition, "org/allbinary/game/canvas/GDFlashTransition" unless const_defined?(:GDFlashTransition, false)
autoload :GDGameInputProcessor, "org/allbinary/game/canvas/GDGameInputProcessor" unless const_defined?(:GDGameInputProcessor, false)
autoload :GDGameOverDialog, "org/allbinary/game/canvas/GDGameOverDialog" unless const_defined?(:GDGameOverDialog, false)
autoload :GDGamepadTester, "org/allbinary/game/canvas/GDGamepadTester" unless const_defined?(:GDGamepadTester, false)
autoload :GDGlobals, "org/allbinary/game/canvas/GDGlobals" unless const_defined?(:GDGlobals, false)
autoload :GDInstanceSelection, "org/allbinary/game/canvas/GDInstanceSelection" unless const_defined?(:GDInstanceSelection, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDJointConnector, "org/allbinary/game/canvas/GDJointConnector" unless const_defined?(:GDJointConnector, false)
autoload :GDLinkedGrid, "org/allbinary/game/canvas/GDLinkedGrid" unless const_defined?(:GDLinkedGrid, false)
autoload :GDObjectSpawner, "org/allbinary/game/canvas/GDObjectSpawner" unless const_defined?(:GDObjectSpawner, false)
autoload :GDPhysicsWorld, "org/allbinary/game/canvas/GDPhysicsWorld" unless const_defined?(:GDPhysicsWorld, false)
autoload :GDRecolorizer, "org/allbinary/game/canvas/GDRecolorizer" unless const_defined?(:GDRecolorizer, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDSceneSave, "org/allbinary/game/canvas/GDSceneSave" unless const_defined?(:GDSceneSave, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)
autoload :GDShopDialog, "org/allbinary/game/canvas/GDShopDialog" unless const_defined?(:GDShopDialog, false)
autoload :GDTitleMenu, "org/allbinary/game/canvas/GDTitleMenu" unless const_defined?(:GDTitleMenu, false)
autoload :GDUpgradePicker, "org/allbinary/game/canvas/GDUpgradePicker" unless const_defined?(:GDUpgradePicker, false)
autoload :GDWeaponHud, "org/allbinary/game/canvas/GDWeaponHud" unless const_defined?(:GDWeaponHud, false)
require "java/lang/Runnable"
require "java/lang/System"

begin
    GDInstruction.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

