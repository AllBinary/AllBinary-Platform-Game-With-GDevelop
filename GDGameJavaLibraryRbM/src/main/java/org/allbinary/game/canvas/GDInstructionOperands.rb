# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"
# require "java/lang/reflect/Array"
# require "java/text/NumberFormat"

module ::Org; module Allbinary; module Game; module Canvas

# Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands
    attr_accessor :scene, :game, :state, :variables, :util, :arguments, :selection, :other, :context, :selected, :nearestNode, :instanceFilters, :pointerSource, :pointerSelection, :countLayers, :positionFilters, :pointOffsetX, :pointOffsetY
    class PositionFilter
        attr_accessor :target, :horizontal, :op, :threshold, :inverted

        def jfields_org_allbinary_game_canvas_GDInstructionOperands_PositionFilter
            @target = nil unless instance_variable_defined?(:@target)
            @horizontal = false unless instance_variable_defined?(:@horizontal)
            @op = nil unless instance_variable_defined?(:@op)
            @threshold = nil unless instance_variable_defined?(:@threshold)
            @inverted = false unless instance_variable_defined?(:@inverted)
        end
        

        def initialize(target, horizontal, op, threshold, inverted)
            jfields_org_allbinary_game_canvas_GDInstructionOperands_PositionFilter
            @target = target
            @horizontal = horizontal
            @op = op
            @threshold = threshold
            @inverted = inverted
        end
    end

    def jfields_org_allbinary_game_canvas_GDInstructionOperands
        @scene = nil unless instance_variable_defined?(:@scene)
        @game = nil unless instance_variable_defined?(:@game)
        @state = nil unless instance_variable_defined?(:@state)
        @variables = nil unless instance_variable_defined?(:@variables)
        @util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
        @arguments = ::Java::Util::HashMap.new()
        @selection = ::Java::Util::ArrayList.new()
        @other = ::Java::Util::ArrayList.new()
        @context = Array.new(0, nil)
        @selected = 0 unless instance_variable_defined?(:@selected)
        @nearestNode = -1
        @instanceFilters = NO_FILTERS
        @pointerSource = false unless instance_variable_defined?(:@pointerSource)
        @pointerSelection = ""
        @countLayers = ::Java::Util::ArrayList.new()
        @positionFilters = ::Java::Util::ArrayList.new()
        @pointOffsetX = 0 unless instance_variable_defined?(:@pointOffsetX)
        @pointOffsetY = 0 unless instance_variable_defined?(:@pointOffsetY)
    end
    

    def self.cardColor(id)
        id = id.to_f
        return (id <= (((((2 * RANKS_PER_SUIT - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f ? "Red" : "Black")
    end
    

    # throws Exception
    def cardId(layer, behavior)
        path = "__behavior." + (behavior).java_text + ".CardId"
        if !(@variables.has(layer.gdObject, path))
            return 0.0
        end
        return self.numericVariable(layer.gdObject, path)
    end
    

    # throws Exception
    def setCardId(layer, behavior, id)
        id = id.to_f
        @variables.set(layer.gdObject, "__behavior." + (behavior).java_text + ".CardId", id)
    end
    

    def self.cardNumber(id, member)
        id = id.to_f
        if ("Value" == member)
            return (id).java_rem((RANKS_PER_SUIT).to_f)
        end
        if ("SuiteId" == member)
            return (id / (RANKS_PER_SUIT).to_f).floor
        end
        if ("Id" == member)
            return id
        end
        raise ::Java::Lang::IllegalArgumentException.new("Unknown card property " + (member).java_text)
    end
    

    # throws Exception
    def checkCard(layer, type, behavior, expression)
        id = self.cardId(layer, behavior)
        if type.end_with?("::CheckColor")
            return GDInstructionOperands.cardColor(id).equals(self.text(expression))
        end
        return GDInstructionOperands.cardNumber(id, type[type.lastIndexOf("::Check") + 7..]) == self.number(expression)
    end
    

    def sourceLayer(candidates)
        if @pointerSource
            (candidates).java_for_each do |candidate|
                if @state.overPointer(candidate, @util.MouseX(), @util.MouseY())
                    return candidate
                end
            end
        end
        if @nearestNode >= 0 && @state.nearestByNode.containsKey(@nearestNode)
            nearest = @state.nearestByNode.get(@nearestNode)
            if candidates.contains(nearest)
                return nearest
            end
        end
        if @selected < @selection.size() && candidates.contains(@selection.get(@selected))
            return @selection.get(@selected)
        end
        jfaN68313 = @context
        jfiN68313 = 0
        while jfiN68313 < jfaN68313.length
            candidate = jfaN68313[jfiN68313]
            jfiN68313 += 1
            if candidate != nil && candidates.contains(candidate)
                return candidate
            end
        end
        return candidates.get(0)
    end
    

    def addPositionFilter(target, horizontal, op, threshold, inverted)
        @positionFilters.add(PositionFilter.new(target, horizontal, op, threshold, inverted))
    end
    

    # throws Exception
    def pickedCount(target, candidates)
        if @positionFilters.isEmpty()
            return candidates.size()
        end
        count = 0
        (candidates).java_for_each do |candidate|
            picked = true
            (@positionFilters).java_for_each do |filter|
                if filter.target.equals(target)
                    position = (filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y())
                    if filter.inverted == GDInstructionOperands.compare(position, filter.op, self.number(filter.threshold))
                        picked = false
                        break
                    end
                end
            end
            if picked
                count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return count
    end
    

    # throws Exception
    def countInstances(target, picked)
        if picked
            self.collect(target, @countLayers)
        else
            self.collectScene(target, @countLayers)
        end
        return (picked ? self.pickedCount(target, @countLayers) : @countLayers.size())
    end
    

    def initialize(scene, game)
        jfields_org_allbinary_game_canvas_GDInstructionOperands
        @scene = scene
        @game = game
        @state = scene.instructions
        @variables = @state.variables
    end
    

    # throws Exception
    def collect(name, list)
        self.collectScene(name, list)
        if !(@pointerSelection.empty?) && (@pointerSelection == name)
            n = ((((list.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while n >= 0
                if !(@state.overPointer(list.get(n), @util.MouseX(), @util.MouseY()))
                    list.remove(n)
                end
                n = ((((n - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        jfaN70684 = @instanceFilters
        jfiN70684 = 0
        while jfiN70684 < jfaN70684.length
            node = jfaN70684[jfiN70684]
            jfiN70684 += 1
            @state.picks(node).restrict(list)
        end
    end
    

    # throws Exception
    def copyGridFields(source, target, fields)
        if source == nil || target == nil || source.isDestroyed() || target.isDestroyed()
            return false
        end
        jfaN70974 = fields
        jfiN70974 = 0
        while jfiN70974 < jfaN70974.length
            field = jfaN70974[jfiN70974]
            jfiN70974 += 1
            if !(source.gdObject.name.equals(field[0]))
                next
            end
            path = field[1]
            value = (@variables.has(source.gdObject, path) ? @variables.get(source.gdObject, path) : field[2])
            @variables.set(target.gdObject, path, value)
        end
        return true
    end
    

    # throws Exception
    def collectScene(name, list)
        list.clear()
        if @state.releasedGroups.containsKey(name)
            picked = @state.releasedGroups.get(name)
            if !(picked.isDestroyed())
                list.add(picked)
            end
            return
        end
        @variables.collect(@scene, name, list)
        if list.isEmpty()
            @variables.collect(@game, name, list)
        end
    end
    

    # throws Exception
    def owner(path)
        dot = path.indexOf(".")
        bracket = path.indexOf("[")
        end_ = (bracket < 0 ? dot : (dot < 0 ? bracket : [dot, bracket].min))
        root = (end_ < 0 ? path : path[0...end_])
        if !(@variables.has(@scene, root)) && @variables.has(@game, root)
            return @game
        end
        return @scene
    end
    

    def self.unquote(value)
        if value.length() >= 2 && value.startsWith("\"") && value.endsWith("\"")
            literal = value.substring(1, ((((value.length() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if literal.indexOf("\\") < 0
                return literal
            end
            text = ::Java::Lang::StringBuilder.new()
            i = 0
            while i < literal.length
                ch = literal[i]
                if ch == "\\" && ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < literal.length
                    escaped = literal[(i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))]
                    if escaped != "\\" && escaped != "\""
                        text.append("\\")
                    end
                    text.append(escaped)
                else
                    text.append(ch)
                end
                i += 1
            end
            return text.to_s
        end
        return value
    end
    

    def self.compare(left, op, right)
        left = left.to_f
        right = right.to_f
        case op
        when "=", "=="
                return left == right
        when "!=", "<>"
                return left != right
        when "<"
                return left < right
        when "<="
                return left <= right
        when ">"
                return left > right
        when ">="
                return left >= right
        else
                raise ::Java::Lang::IllegalArgumentException.new("Comparison " + (op).java_text)
        end
    end
    

    def expressionProperty(anyType, name)
        return GDInstructionOperands.property(anyType, name)
    end
    

    def self.halfExtent(anyType, horizontal)
        width = (horizontal ? anyType.width : anyType.height)
        height = (horizontal ? anyType.height : anyType.width)
        angle = (anyType.Angle()).remainder(180)
        if angle == 0
            return width * 0.5
        end
        if (angle).abs == 90
            return height * 0.5
        end
        radians = ((angle) * Math::PI / 180)
        return ((Math.cos(radians)).abs * width + (Math.sin(radians)).abs * height) * 0.5
    end
    

    def self.edgeCoordinate(layer, side)
        horizontal = ("BoundingBoxLeft" == side) || ("BoundingBoxRight" == side)
        return GDInstructionOperands.property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()))
    end
    

    def self.movingCenter(layer, horizontal)
        origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY())
        if origin == 0
            return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"))
        end
        return ((horizontal ? layer.gdObject.X() + layer.gdObject.width * 0.5 : layer.gdObject.Y() + layer.gdObject.height * 0.5)) - origin
    end
    

    def self.distanceToClosestEdge(center, moving)
        x = GDInstructionOperands.movingCenter(moving, true)
        y = GDInstructionOperands.movingCenter(moving, false)
        left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if x >= left && x <= right && y >= top && y <= bottom
            return ((x - left).java_min(right - x)).java_min((y - top).java_min(bottom - y))
        end
        return Math.hypot(x - (left).java_max((right).java_min(x)), y - (top).java_max((bottom).java_min(y)))
    end
    

    # throws Exception
    def rectangleObjects(name)
        if @arguments.get(name).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
            @other.clear()
            @other.add(@arguments.get(name))
        else
            self.collect(name, @other)
        end
    end
    

    def self.property(anyType, name)
        case name
        when "Opacity"
                return anyType.opacity
        when "CurrentTime"
                return anyType.video.time()
        when "Duration"
                return anyType.video.duration()
        when "Volume"
                return anyType.video.volume()
        when "PlaybackSpeed"
                return 1.0
        when "Width"
                return anyType.width
        when "Height"
                return anyType.height
        when "X"
                return anyType.X()
        when "Y"
                return anyType.Y()
        when "BoundingBoxLeft"
                return anyType.X() + anyType.width * 0.5 - GDInstructionOperands.halfExtent(anyType, true)
        when "BoundingBoxTop"
                return anyType.Y() + anyType.height * 0.5 - GDInstructionOperands.halfExtent(anyType, false)
        when "CenterX", "BoundingBoxCenterX"
                return anyType.X() + anyType.width * (0.5 - anyType.maskAnchorX)
        when "CenterY", "BoundingBoxCenterY"
                return anyType.Y() + anyType.height * (0.5 - anyType.maskAnchorY)
        when "BoundingBoxRight"
                return anyType.X() + anyType.width * 0.5 + GDInstructionOperands.halfExtent(anyType, true)
        when "BoundingBoxBottom"
                return anyType.Y() + anyType.height * 0.5 + GDInstructionOperands.halfExtent(anyType, false)
        when "Animation"
                return anyType.animation
        when "AnimationSpeedScale"
                return anyType.timeScale
        when "SpineObject::Animation", "SpineObject::SpineObject::Animation"
                return anyType.animationMixingDuration
        when "ZOrder"
                return anyType.zOrder - anyType.placementDepthBase
        when "Direction"
                return anyType.directionOrAngle()
        when "ScaleX"
                return anyType.scaleX
        when "ScaleY"
                return anyType.scaleY
        when "Angle"
                return anyType.Angle()
        else
                raise ::Java::Lang::IllegalArgumentException.new("Object property " + (name).java_text)
        end
    end
    

    def self.operator(expression, operators)
        depth = 0
        last = -1
        quoted = false
        i = 0
        while i < expression.length
            ch = expression[i]
            if quoted && ch == "\\"
                i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                i += 1; next
            end
            if ch == "\""
                quoted = !(quoted)
            end
            if quoted
                i += 1; next
            end
            if ch == "(" || ch == "["
                depth = ((((depth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if ch == ")" || ch == "]"
                depth = ((((depth - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if depth < 0
                raise ::Java::Lang::IllegalArgumentException.new("Unbalanced expression " + (expression).java_text)
            end
            if depth == 0 && operators.indexOf(ch) >= 0
                previous = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while previous >= 0 && (expression[previous]).match?(/\s/)
                    previous = ((((previous - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                if previous < 0 || "+-*/(".indexOf(expression[previous]) >= 0
                    i += 1; next
                end
                if previous > 0 && "eE".indexOf(expression[previous]) >= 0 && (expression[((((previous - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]).match?(/\d/) && (ch == "+" || ch == "-")
                    i += 1; next
                end
                last = i
            end
            i += 1
        end
        if depth != 0 || quoted
            raise ::Java::Lang::IllegalArgumentException.new("Unbalanced expression " + (expression).java_text)
        end
        return last
    end
    

    def self.term(value)
        term = value.trim()
        if term.start_with?("this.gdUtil.")
            return term["this.gdUtil.".length..]
        end
        if term.start_with?("gdUtil.")
            return term["gdUtil.".length..]
        end
        return term
    end
    

    def self.path(value)
        name = value.trim()
        if name.start_with?("this.globals.")
            return name["this.globals.".length..]
        end
        if name.start_with?("this.gameGlobals.")
            return name["this.gameGlobals.".length..]
        end
        if name.start_with?("globals.")
            return name["globals.".length..]
        end
        if name.start_with?("gameGlobals.")
            return name["gameGlobals.".length..]
        end
        if name.start_with?("this.")
            return name["this.".length..]
        end
        return name
    end
    

    # throws Exception
    def scope(expression)
        if expression.start_with?("this.gameGlobals.") || expression.start_with?("gameGlobals.")
            return @game
        end
        if expression.start_with?("this.") || expression.start_with?("globals.")
            return @scene
        end
        return self.owner(expression)
    end
    

    def self.stringValue(value)
        if value.is_a?(Number)
            number = value
            if number.to_f == (number.to_i).to_f
                return (number.to_i).to_s
            end
        end
        return (value).java_text
    end
    

    # throws Exception
    def variableText(owner, path)
        open = path.indexOf("[")
        if open > 0 && path.end_with?("]") && !(path.include?("]["))
            base = path[0...open]
            if @variables.has(owner, base)
                array = @variables.get(owner, base)
                if array.class.isArray()
                    index = (self.number(path[((((open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((path.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])).java_d2i
                    if index < 0 || index >= Array.getLength(array)
                        return ""
                    end
                    return GDInstructionOperands.stringValue(Array.get(array, index))
                end
            end
        end
        if !(@variables.has(owner, path))
            return ""
        end
        return GDInstructionOperands.stringValue(@variables.get(owner, path))
    end
    

    def self.channel(hue, saturation, lightness, offset)
        hue = hue.to_f
        saturation = saturation.to_f
        lightness = lightness.to_f
        k = (((offset).to_f + hue / 30.0)).java_rem(12.0)
        amplitude = saturation * (lightness).java_min(1.0 - lightness)
        factor = (-1).java_max((1).java_min((k - 3.0).java_min(9.0 - k)))
        return (((((255.0 * (lightness - amplitude * factor)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    # throws Exception
    def rgbMean(arguments)
        last = GDInstructionOperands.operator(arguments, ",")
        first = GDInstructionOperands.operator(arguments.substring(0, last), ",")
        low = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.text(arguments.substring(0, first)))
        high = ::Org::Allbinary::Game::Layer::GDRichText.rgb(self.text(arguments.substring(((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)))
        ratio = self.number(arguments.substring(((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        color = ::Java::Lang::StringBuilder.new()
        shift = 16
        while shift >= 0
            if shift < 16
                color.append(";")
            end
            a = (((((low) & 0xFFFFFFFF) >> ((shift) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
            b = (((((high) & 0xFFFFFFFF) >> ((shift) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
            color.append([0, [255, ((((((a).to_f + ratio * ((((((b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min].max)
            shift = ((((shift - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return color.to_s
    end
    

    # throws Exception
    def hslToRgb(arguments)
        last = GDInstructionOperands.operator(arguments, ",")
        if last <= 0
            raise ::Java::Lang::IllegalArgumentException.new("Expected HSL components")
        end
        first = GDInstructionOperands.operator(arguments.substring(0, last), ",")
        if first <= 0 || GDInstructionOperands.operator(arguments.substring(0, first), ",") >= 0
            raise ::Java::Lang::IllegalArgumentException.new("Expected three HSL components")
        end
        hue = (((self.number(arguments.substring(0, first))).java_rem(360.0) + 360.0)).java_rem(360.0)
        saturation = (0).java_max((100).java_min(self.number(arguments.substring(((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)))) / 100.0
        lightness = (0).java_max((100).java_min(self.number(arguments.substring(((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) / 100.0
        return (GDInstructionOperands.channel(hue, saturation, lightness, 0)).to_s + ";" + (GDInstructionOperands.channel(hue, saturation, lightness, 8)).to_s + ";" + (GDInstructionOperands.channel(hue, saturation, lightness, 4)).to_s
    end
    

    # throws Exception
    def cameraLayer(arguments)
        comma = GDInstructionOperands.operator(arguments, ",")
        return self.text((comma < 0 ? arguments : arguments.substring(0, comma)))
    end
    

    # throws Exception
    def structurePath(raw)
        path = GDInstructionOperands.path(raw)
        result = ::Java::Lang::StringBuilder.new()
        start = 0
        open = path.indexOf("[")
        while open >= 0
            end_ = path.indexOf("]", open)
            if end_ == -1
                return path
            end
            identifier = path[((((open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...end_]
            base = path[0...open]
            arrayOwner = self.owner(base)
            if start == 0 && @variables.has(arrayOwner, base) && @variables.get(arrayOwner, base).class.isArray()
                result.append(base).append(".").append((self.number(identifier)).java_d2i)
            elsif identifier.indexOf(".") > 0 && !(identifier.start_with?("\""))
                result.append(path, start, open).append(".").append(self.text(identifier))
            elsif @arguments.containsKey(identifier)
                result.append(path, start, open).append(".").append(@arguments.get(identifier))
            elsif identifier.start_with?("\"") || identifier.end_with?(")")
                result.append(path, start, open).append(".").append(self.text(identifier))
            else
                result.append(path, start, open).append(".").append(identifier)
            end
            start = ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            open = path.indexOf("[", start)
        end
        return result.append(path[start..]).to_s
    end
    

    # throws Exception
    def objectText(name, field)
        self.collect(name, @other)
        if @other.isEmpty()
            return ""
        end
        owner = self.sourceLayer(@other).gdObject
        return (@variables.has(owner, field) ? self.variableText(owner, field) : "")
    end
    

    # throws Exception
    def choose(argument)
        choices = self.text(argument).split(",", -1)
        return choices[@util.Random(((((choices.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))]
    end
    

    def self.parseChoice(raw)
        value = raw.strip
        index = (value.startsWith("+") || value.startsWith("-") ? 1 : 0)
        start = index
        while index < value.length() && value.charAt(index) >= "0" && value.charAt(index) <= "9"
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        digits = ((((index - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if index < value.length() && value.charAt(index) == "."
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index < value.length() && value.charAt(index) >= "0" && value.charAt(index) <= "9"
                index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                digits = ((((digits + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if digits == 0
            return Float::NAN
        end
        if index < value.length() && (value.charAt(index) == "E" || value.charAt(index) == "e")
            exp = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)
            if index < value.length() && (value.charAt(index) == "-" || value.charAt(index) == "+")
                index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            after = index
            while index < value.length() && value.charAt(index) >= "0" && value.charAt(index) <= "9"
                index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if index == after
                index = exp
            end
        end
        return JavaSemanticsText.parse_float(value.substring(0, index))
    end
    

    def digits(value, size)
        text = (value).to_s
        return (text.length() < size ? "000"[0...((((size - text.length()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + (text).java_text : text)
    end
    

    # throws Exception
    def text(value)
        expression = GDInstructionOperands.term(value)
        if expression.empty? || (expression == "EMPTY_STRING")
            return ""
        end
        plus = GDInstructionOperands.operator(expression, "+")
        if plus > 0
            return (self.text(expression[0...plus])).java_text + (self.text(expression[((((plus + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_text
        end
        if expression.start_with?("\"")
            return GDInstructionOperands.unquote(expression)
        end
        if expression.end_with?(".ClickedButtonId()")
            objectName = GDInstructionOperands.path(expression[0...(expression.index(".ClickedButtonId()") || -1)])
            return @state.titleClicks.getOrDefault(objectName, "")
        end
        open = expression.indexOf("(")
        if open >= 0 && expression.end_with?(")")
            function = expression[0...open]
            arg = expression[((((open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].strip
            if function.start_with?("DialogueTree::")
                operation = GDInstructionOperands.term(function["DialogueTree::".length..])
                if ("Option" == operation)
                    return @state.dialogue.option((self.number(arg)).java_d2i)
                end
                if ("OptionsCount" == operation)
                    return (@state.dialogue.optionCount()).to_s
                end
                return @state.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
            end
            if function.end_with?(".PickedChoice") || function.end_with?(".FocusedChoice") || function.end_with?(".Speaker") || function.end_with?(".Portrait")
                self.collect(function[0...function.indexOf(".")], @other)
                if !(@other.isEmpty())
                    box = self.sourceLayer(@other).dialogueBox
                    if box != GDDialogueBox::EMPTY
                        if function.end_with?(".PickedChoice")
                            return box.picked(@state.frameIndex())
                        end
                        if function.end_with?(".FocusedChoice")
                            return box.focusedChoice()
                        end
                        if function.end_with?(".Speaker")
                            return box.speaker()
                        end
                        return box.portrait()
                    end
                end
            end
            if function.end_with?(".SelectedItem") || function.end_with?(".LockedItemChoice") || function.end_with?(".FocusedItem")
                self.collect(function[0...function.indexOf(".")], @other)
                if @other.isEmpty()
                    return ""
                end
                owner = self.sourceLayer(@other)
                if owner.characterSelector != GDCharacterSelector::EMPTY
                    if function.end_with?(".LockedItemChoice")
                        return owner.characterSelector.lockedChoice()
                    end
                    if function.end_with?(".FocusedItem")
                        return owner.characterSelector.focused()
                    end
                    return owner.characterSelector.selected()
                end
                return self.variableText(owner.gdObject, "SelectedItemId")
            end
            if function.end_with?(".ItemIcon") || function.end_with?(".EquippedItem") || function.end_with?(".FailureReason")
                self.collect(function[0...function.indexOf(".")], @other)
                if @other.isEmpty()
                    return ""
                end
                shop = @other.get(0).shop
                if function.end_with?(".FailureReason")
                    return shop.failure()
                end
                return (function.end_with?(".ItemIcon") ? shop.image(self.text(arg)) : shop.equipped(self.text(arg)))
            end
            if (function == "SettingsDialog::ChoiceValue") || (function == "SettingsDialog::this.gdUtil.ChoiceValue")
                return @state.dialogs.label(self.text(arg))
            end
            if function.include?(".Swipe::") && function.end_with?("Average4Direction")
                return @state.objectSwipe.average(false)
            end
            if function.include?(".Swipe::") && function.end_with?("Average8Direction")
                return @state.objectSwipe.average(true)
            end
            case function
            when ""
                    return self.text(arg)
            when "FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath"
                    return GDDirectories.getInstance().desktopPath()
            when "FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath"
                    return GDDirectories.getInstance().documentsPath()
            when "FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter"
                    return (::Org::Allbinary::Logic::Io::FilePackage::FileSystem.PathDelimiter()).java_text
            when "LastPressedKey"
                    return @state.lastPressedKey()
            when "Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool"
                    return @state.selectedTool
            when "NewLine"
                    return "\n"
            when "GetArgumentAsString"
                    return GDInstructionOperands.stringValue(@arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
            when "VariableString"
                    return self.variableText(self.scope(arg), (arg.include?("[") ? self.structurePath(arg) : GDInstructionOperands.path(arg)))
            when "GlobalVariableString"
                    globalTextPath = (arg.include?("][") || arg.include?(".") ? self.structurePath(arg) : GDInstructionOperands.path(arg))
                    if @game.implicitStructureStrings.containsKey(globalTextPath)
                        return @game.implicitStructureStrings.get(globalTextPath)
                    end
                    return self.variableText(@game, globalTextPath)
            when "Choose::RandomString", "Choose::this.gdUtil.RandomString"
                    return self.choose(arg)
            when "ArrayTools::Join", "ArrayTools::this.gdUtil.Join"
                    comma = GDInstructionOperands.operator(arg, ",")
                    source = arg[0...comma].strip
                    values = @variables.get(self.scope(source), GDInstructionOperands.path(source))
                    if !(values.is_a?(Array))
                        return ""
                    end
                    return String.join(self.text(arg[((((comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]), values)
            when "SubStr"
                    end_ = GDInstructionOperands.operator(arg, ",")
                    split = GDInstructionOperands.operator(arg[0...end_], ",")
                    original = self.text(arg[0...split])
                    begin_ = [original.length, [0, (self.number(arg[((((split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...end_])).java_d2i].max].min
                    length = [0, (self.number(arg[((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_d2i].max
                    return original[begin_...((((begin_ + [length, ((((original.length - begin_) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            when "VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus"
                    return @state.voiceRecognition.status()
            when "VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError"
                    return @state.voiceRecognition.error()
            when "VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText"
                    return @state.voiceRecognition.result()
            when "Gamepads::this.gdUtil.GamepadType"
                    return @state.gamepadType((self.number(arg)).java_d2i)
            when "Gamepads::this.gdUtil.LastButtonString"
                    layoutComma = GDInstructionOperands.operator(arg, ",")
                    return @state.lastGamepadButton((self.number(arg[0...layoutComma])).java_d2i, self.text(arg[((((layoutComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
            when "CommonUtils::this.gdUtil.ToLocaleString"
                    return NumberFormat.getNumberInstance().format(self.number(arg))
            when "TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime"
                    begin
                        seconds = [0, (self.number(arg)).java_round].max
                        partial = (self.digits(((seconds).java_div(60)).remainder(60), 2)).java_text + ":" + (self.digits((seconds).remainder(60), 2)).java_text
                        return (seconds < 3600 ? partial : (self.digits((seconds).java_div(3600), 2)).java_text + ":" + (partial).java_text)
                    end
            when "TimeFormatter::this.gdUtil.SecondsToHHMMSS000"
                    millis = Math.floorMod(((self.number(arg) * 1000.0)).java_d2l, 86400000)
                    clock = (self.digits((millis).java_div(3600000), 2)).java_text + ":" + (self.digits(((millis).java_div(60000)).remainder(60), 2)).java_text + ":" + (self.digits(((millis).java_div(1000)).remainder(60), 2)).java_text + "." + (self.digits((millis).remainder(1000), 3)).java_text
                    return (millis < 3600000 ? clock[3..] : clock)
            when "PlayerAuthentication::this.gdUtil.Username"
                    return ""
            when "SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer"
                    return @state.swipe.layer
            when "LargeNumberToString", "ToString"
                    return GDInstructionOperands.stringValue(self.number(arg))
            when "PlayingCard::Color", "PlayingCard::this.gdUtil.Color"
                    return GDInstructionOperands.cardColor(self.number(arg))
            when "ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb"
                    return self.hslToRgb(arg)
            when "ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean"
                    return self.rgbMean(arg)
            else
                    if function.end_with?(".VariableString") && @selected < @selection.size()
                        anyType = @selection.get(@selected).gdObject
                        if (function == (anyType.name).java_text + ".VariableString")
                            return self.variableText(anyType, GDInstructionOperands.path(arg))
                        end
                    end
                    if function.end_with?(".AnimationName")
                        self.collect(function[0...((((function.length - ".AnimationName".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        if @other.isEmpty()
                            return ""
                        end
                        anyType = self.sourceLayer(@other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    end
                    if function.end_with?(".ObjectName")
                        self.collect(function[0...((((function.length - ".ObjectName".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        return (@other.isEmpty() ? "" : @other.get(0).gdObject.name)
                    end
                    if function.end_with?(".String")
                        self.collect(function[0...((((function.length - ".String".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        return (@other.isEmpty() ? "" : @other.get(0).Text())
                    end
                    if function.end_with?("GDGameLayer.Text")
                        self.collect(function[0...((((function.length - "GDGameLayer.Text".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        return (@other.isEmpty() ? "" : self.sourceLayer(@other).Text())
                    end
                    if function.end_with?(".VariableString")
                        return self.objectText(function[0...function.indexOf(".")], arg)
                    end
                    if function.end_with?(".Animation::Name") || function.end_with?(".Animation::this.gdUtil.Name")
                        self.collect(function[0...function.indexOf(".")], @other)
                        if @other.isEmpty()
                            return ""
                        end
                        animated = self.sourceLayer(@other).gdObject
                        return animated.getAnimationFromIndex(animated.animation)
                    end
                    if function.end_with?(".AnimationName")
                        self.collect(function[0...((((function.length - ".AnimationName".length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        if @other.isEmpty()
                            return ""
                        end
                        anyType = self.sourceLayer(@other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    end
                    if function.end_with?(".ObjectName")
                        if !(@state.clickedObject.isEmpty())
                            return @state.clickedObject
                        end
                        self.collect(function[0...((((function.length - 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], @other)
                        return (@other.isEmpty() ? "" : @other.get(0).gdObject.name)
                    end
                    if function.end_with?(".Layer")
                        name = function[0...((((function.length - 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        if @arguments.get(name).is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)
                            return (@arguments.get(name)).gdObject.gdLayerName
                        end
                        if @selected < @selection.size() && (name == @selection.get(@selected).gdObject.name)
                            return @selection.get(@selected).gdObject.gdLayerName
                        end
                        self.collect(name, @other)
                        return (@other.isEmpty() ? "" : @other.get(0).gdObject.gdLayerName)
                    end
                    return GDInstructionOperands.stringValue(self.number(expression))
            end
        end
        if @state.eventNumbers.containsKey(expression)
            return GDInstructionOperands.stringValue(@state.eventNumbers.get(expression))
        end
        if @arguments.containsKey(expression)
            return GDInstructionOperands.stringValue(@arguments.get(expression))
        end
        name = GDInstructionOperands.path(expression)
        separator = expression.indexOf(".")
        if separator > 0 && !(expression.start_with?("this.")) && !(expression.start_with?("globals.")) && !(expression.start_with?("gameGlobals."))
            self.collect(expression[0...separator], @other)
            if !(@other.isEmpty())
                data = self.sourceLayer(@other).gdObject
                property = expression[((((separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
                arrayStart = property.indexOf("[")
                if arrayStart > 0 && property.end_with?("]") && @variables.has(data, property[0...arrayStart])
                    return self.variableText(data, property)
                end
                if @variables.has(data, property)
                    return self.variableText(data, property)
                end
            end
        end
        bracket = name.indexOf("[")
        if bracket > 0 && name.end_with?("]") && @variables.has(self.owner(name), name[0...bracket])
            return self.variableText(self.owner(name), name)
        end
        close = name.indexOf("].", ((((bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if bracket > 0 && close > bracket
            index = (self.number(name[((((bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...close])).java_d2i
            field = name[0...((((bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] + (index).to_s + name[close..]
            if @state.structureStrings.containsKey(field)
                return @state.structureStrings.get(field)
            end
            childPath = self.structurePath(field)
            childOwner = self.scope(expression)
            if @variables.has(childOwner, childPath)
                return self.variableText(childOwner, childPath)
            end
        end
        scope = self.scope(expression)
        if @variables.has(scope, name)
            return self.variableText(scope, name)
        end
        field = expression.indexOf(".")
        if field > 0 && Character.isJavaIdentifierStart(expression[0])
            return self.objectText(expression[0...field], expression[(field).java_text + (1).to_s..])
        end
        return expression
    end
    

    # throws Exception
    def numericVariable(scope, path)
        if scope == @scene && @state.sliderNumbers.containsKey(path)
            return @state.sliderNumbers.get(path)
        end
        if !(@variables.has(scope, path))
            return 0.0
        end
        value = @variables.get(scope, path)
        if value.is_a?(Number)
            return (value).to_f
        end
        if value.is_a?(Object)
            return ((true.equals(value) ? 1 : 0)).to_f
        end
        literal = value.to_s.strip
        if literal.empty?
            return 0.0
        end
        return JavaSemanticsText.parse_float(literal)
    end
    

    # throws Exception
    def behaviorValue(layer, function, argument)
        method = function.gsub("::this.gdUtil.", "::")
        if method.include?(".PlayingCard::")
            return GDInstructionOperands.cardNumber(self.cardId(layer, "PlayingCard"), method[method.lastIndexOf("::") + 2..])
        end
        if method.end_with?("::AimingAngle")
            return layer.gdObject.turret(method[method.indexOf(".") + 1...(method.index("::") || -1)]).angle()
        end
        if method.end_with?(".PathPainter::IntersectionX") || method.end_with?(".PathPainter::IntersectionY")
            if @state.fieldPaths.containsKey(layer)
                path = @state.fieldPaths.get(layer)
                return (method.end_with?("IntersectionX") ? path.hitX : path.hitY)
            end
            field = "__behavior.PathPainter.MarchingSquare" + method[(method.index("::") || -1) + 2..]
            if @variables.has(layer.gdObject, field)
                return self.numericVariable(layer.gdObject, field)
            end
        end
        raise ::Java::Lang::IllegalArgumentException.new("Unknown behavior expression " + (function).java_text)
    end
    

    # throws Exception
    def groupCenter(group, horizontal)
        layers = ::Java::Util::ArrayList.new()
        self.collect(group.strip, layers)
        min = Float::INFINITY
        max = (-Float::INFINITY)
        (layers).java_for_each do |layer|
            if layer.isDestroyed()
                next
            end
            min = (min).java_min(GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")))
            max = (max).java_max(GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")))
        end
        return (min <= max ? (min + max) * 0.5 : 0)
    end
    

    # throws Exception
    def betweenPositions(coordinates, distance)
        third = GDInstructionOperands.operator(coordinates, ",")
        second = GDInstructionOperands.operator(coordinates[0...third], ",")
        first = GDInstructionOperands.operator(coordinates[0...second], ",")
        x1 = self.number(coordinates[0...first])
        y1 = self.number(coordinates[((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...second])
        x2 = self.number(coordinates[((((second + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...third])
        y2 = self.number(coordinates[((((third + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
        if distance
            return Math.hypot(x2 - x1, y2 - y1)
        end
        return ((Math.atan2(y2 - y1, x2 - x1)) * 180 / Math::PI)
    end
    

    # throws Exception
    def number(value)
        expression = GDInstructionOperands.term(value)
        if expression.empty?
            return 0.0
        end
        if (expression == "gameTickTimeDelayHelper.startTime") || (expression == "this.gameTickTimeDelayHelper.startTime")
            return @util.globalsGameTickTimeDelayHelper.startTime
        end
        begin
            return JavaSemanticsText.parse_float(expression)
        rescue ::Java::Lang::NumberFormatException => notLiteral
        end
        split = GDInstructionOperands.operator(expression, "+-")
        if split < 0
            split = GDInstructionOperands.operator(expression, "*/")
        end
        if split > 0
            left = self.number(expression[0...split])
            right = self.number(expression[((((split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
            case expression[split]
            when "+"
                    return left + right
            when "-"
                    return left - right
            when "*"
                    return left * right
            else
                    return left / right
            end
        end
        if expression.start_with?("-")
            return -self.number(expression[1..])
        end
        open = expression.indexOf("(")
        if open >= 0 && expression.end_with?(")")
            function = expression[0...open]
            arg = expression[((((open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            if function.include?(".Swipe::")
                return @state.objectSwipe.measure(function)
            end
            if function.start_with?("SwipeGesture::")
                return @state.swipe.value(function, @state.sceneTime())
            end
            case function
            when "Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount"
                    return @state.gamepadCount()
            when "SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce"
                    begin
                        separator = GDInstructionOperands.operator(arg, ",")
                        if separator < 0
                            return 0.0
                        end
                        return @state.touchStick((self.number(arg[0...separator])).java_d2i, self.text(arg[((((separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]), function.end_with?("StickAngle"))
                    end
            when "Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce"
                    begin
                        stickComma = GDInstructionOperands.operator(arg, ",")
                        return @state.stick((self.number(arg[0...stickComma])).java_d2i, self.text(arg[((((stickComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]), function.end_with?("StickAngle"))
                    end
            when "Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID"
                    return @state.lastButtonId((self.number(arg)).java_d2i)
            when "Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue"
                    begin
                        lastComma = GDInstructionOperands.operator(arg, ",")
                        firstComma = GDInstructionOperands.operator(arg[0...lastComma], ",")
                        return @state.axisValue((self.number(arg[0...firstComma])).java_d2i, self.text(arg[((((firstComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...lastComma]), self.text(arg[((((lastComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                    end
            when "SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue"
                    return @state.dialogs.number(self.text(arg))
            when "StrFind"
                    begin
                        separator = GDInstructionOperands.operator(arg, ",")
                        if separator < 0
                            return (-1).to_f
                        end
                        searched = self.text(arg[0...separator])
                        return searched.indexOf(self.text(arg[((((separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                    end
            when "StrLength"
                    return (self.text(arg).length()).to_f
            when "DistanceBetweenPositions"
                    return self.betweenPositions(arg, true)
            when "DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha"
                    return @state.orientationAlpha()
            when "DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta"
                    return @state.orientationBeta()
            when "DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma"
                    return @state.orientationGamma()
            when "SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave"
                    return @state.saves.elapsed(true, @state.sceneTime())
            when "SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad"
                    return @state.saves.elapsed(false, @state.sceneTime())
            when "ToRad"
                    return ((self.number(arg)) * Math::PI / 180)
            when "ToDeg"
                    return ((self.number(arg)) * 180 / Math::PI)
            when "cos"
                    return Math.cos(self.number(arg))
            when "sign"
                    return Math.signum(self.number(arg))
            when "sin"
                    return Math.sin(self.number(arg))
            when "atan2"
                    axes = GDInstructionOperands.operator(arg, ",")
                    return Math.atan2(self.number(arg[0...axes]), self.number(arg[((((axes + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
            when "AngleBetweenPositions"
                    return self.betweenPositions(arg, false)
            when "FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY"
                    begin
                        self.collect(GDInstructionOperands.path(arg), @other)
                        horizontal = function.end_with?("X")
                        min = 2147483647
                        max = (-2147483648)
                        (@other).java_for_each do |item|
                            if !(item.isDestroyed())
                                min = (min).java_min((horizontal ? item.getXP() : item.getYP()))
                                max = (max).java_max((horizontal ? item.getX2() : item.getY2()))
                            end
                        end
                        if max < min
                            return ((horizontal ? @state.cameraLeft("") + (@util.SceneWindowWidth()).java_div(2) : @state.cameraTop("") + (@util.SceneWindowHeight()).java_div(2)))
                        end
                        return ((max).to_f + (min).to_f) / 2.0
                    end
            when "DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount"
                    self.collect(GDInstructionOperands.path(arg), @other)
                    return (@other.isEmpty() ? 0 : self.numericVariable(self.sourceLayer(@other).gdObject, (function.end_with?("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")))
            when "MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount"
                    self.collect(GDInstructionOperands.path(arg), @other)
                    return (@other.isEmpty() ? 0 : self.numericVariable(self.sourceLayer(@other).gdObject, GDInstructionOperands::GRID_NEIGHBORS))
            when "Count"
                    return (self.countInstances(GDInstructionOperands.path(arg), true)).to_f
            when "", "Variable", "VariableNumber"
                    if arg.include?("][") || arg.include?("].") || arg.include?(".VariableString(") || arg.include?("[\"")
                        return self.numericVariable(self.scope(arg), self.structurePath(arg))
                    end
                    return self.number(arg)
            when "GlobalVariable"
                    return self.numericVariable(@game, GDInstructionOperands.path(arg))
            when "GetArgumentAsNumber"
                    begin
                        argument = @arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0).to_s.strip
                        return (argument.empty? ? 0.0 : JavaSemanticsText.parse_float(argument))
                    end
            when "SceneWindowWidth", "CameraWidth"
                    return @util.SceneWindowWidth()
            when "ScreenHeight", "SceneWindowHeight", "CameraHeight"
                    return @util.SceneWindowHeight()
            when "MouseX", "CursorX"
                    centerX = @util.SceneWindowWidth() / 2.0
                    mouseLayerX = self.cameraLayer(arg)
                    return @state.projectedOrigin(mouseLayerX, true) + centerX + ((@util.MouseX() - centerX)).java_div(@state.cameraZoom(mouseLayerX))
            when "MouseY", "CursorY"
                    centerY = @util.SceneWindowHeight() / 2.0
                    mouseLayerY = self.cameraLayer(arg)
                    return @state.projectedOrigin(mouseLayerY, false) + centerY + ((@util.MouseY() - centerY)).java_div(@state.cameraZoom(mouseLayerY))
            when "min", "max"
                    divider = GDInstructionOperands.operator(arg, ",")
                    lhs = self.number(arg[0...divider])
                    rhs = self.number(arg[((((divider + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                    return (("min" == function) ? (lhs).java_min(rhs) : (lhs).java_max(rhs))
            when "lerp"
                    weight = GDInstructionOperands.operator(arg, ",")
                    boundary = GDInstructionOperands.operator(arg[0...weight], ",")
                    from = self.number(arg[0...boundary])
                    return from + (self.number(arg[((((boundary + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...weight]) - from) * self.number(arg[((((weight + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
            when "clamp"
                    last = GDInstructionOperands.operator(arg, ",")
                    first = GDInstructionOperands.operator(arg[0...last], ",")
                    return (self.number(arg[((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...last])).java_max((self.number(arg[((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_min(self.number(arg[0...first])))
            when "PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX"
                    return @state.pinchCenter(true, self.text(arg))
            when "PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY"
                    return @state.pinchCenter(false, self.text(arg))
            when "StartedTouchOrMouseCount", "StartedTouchCount"
                    return @state.startedTouches()
            when "StartedTouchOrMouseId", "StartedTouchId"
                    return @state.startedId((self.number(arg)).java_d2i)
            when "TouchX", "TouchY"
                    idExpression = arg
                    touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    while touchSeparator >= 0
                        idExpression = idExpression[0...touchSeparator]
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    end
                    touchId = (self.number(idExpression)).java_d2i
                    return @state.touchCoordinate(touchId, ("TouchX" == function))
            when "ToNumber"
                    begin
                        return JavaSemanticsText.parse_float(self.text(arg))
                    rescue ::Java::Lang::NumberFormatException => invalid
                        return 0.0
                    end
                    return Math.sqrt(self.number(arg))
            when "sqrt"
                    return Math.sqrt(self.number(arg))
            when "mod"
                    moduloComma = GDInstructionOperands.operator(arg, ",")
                    divisor = self.number(arg[((((moduloComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                    return (divisor == 0.0 ? 0 : (self.number(arg[0...moduloComma])).java_rem(divisor))
            when "pow"
                    powerComma = GDInstructionOperands.operator(arg, ",")
                    return ((self.number(arg[0...powerComma])) ** (self.number(arg[((((powerComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])))
            when "floor"
                    return (self.number(arg)).floor
            when "ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha"
                    pixelComma = GDInstructionOperands.operator(arg, ",")
                    px = (self.number(arg[0...pixelComma])).java_d2i
                    py = (self.number(arg[((((pixelComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_d2i
                    return @state.channel(function, px, py)
            when "roundTo"
                    roundSeparator = GDInstructionOperands.operator(arg, ",")
                    precision = ((10) ** (self.number(arg[((((roundSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])))
                    return (self.number(arg[0...roundSeparator]) * precision + 0.5).floor / precision
            when "round"
                    return (self.number(arg) + 0.5).floor
            when "ceil"
                    return (self.number(arg)).ceil
            when "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY"
                    return self.groupCenter(arg, function.end_with?("X"))
            when "PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId"
                    return GDInstructionOperands.cardNumber(self.number(arg), function[function.lastIndexOf("::") + 2..].gsub("this.gdUtil.", ""))
            when "PlayingCard::Count", "PlayingCard::this.gdUtil.Count"
                    return (((((RANKS_PER_SUIT * SUITS) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            when "RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge"
                    begin
                        edgeSeparator = GDInstructionOperands.operator(arg, ",")
                        if edgeSeparator < 0
                            return 0.0
                        end
                        self.rectangleObjects(arg[0...edgeSeparator].strip)
                        if @other.isEmpty()
                            return 0.0
                        end
                        center = self.sourceLayer(@other)
                        self.rectangleObjects(arg[((((edgeSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].strip)
                        if @other.isEmpty()
                            return 0.0
                        end
                        return GDInstructionOperands.distanceToClosestEdge(center, self.sourceLayer(@other))
                    end
            when "PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue"
                    return (((((RANKS_PER_SUIT - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            when "CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY"
                    return @state.curves.endpoint(self.text(arg), function.end_with?("X"))
            when "XFromAngleAndDistance", "YFromAngleAndDistance"
                    begin
                        splitAt = GDInstructionOperands.operator(arg, ",")
                        if splitAt < 0
                            raise ::Java::Lang::IllegalArgumentException.new("Expected angle and distance")
                        end
                        radians = ((self.number(arg[0...splitAt])) * Math::PI / 180)
                        distance = self.number(arg[((((splitAt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                        return distance * ((function.start_with?("X") ? Math.cos(radians) : Math.sin(radians)))
                    end
            when "Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber"
                    return GDInstructionOperands.parseChoice(self.choose(arg))
            when "RandomWithStep"
                    stepSeparator = GDInstructionOperands.operator(arg, ",")
                    limitSeparator = GDInstructionOperands.operator(arg[0...stepSeparator], ",")
                    return @util.RandomWithStep((self.number(arg[0...limitSeparator])).java_d2i, (self.number(arg[((((limitSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...stepSeparator])).java_d2i, (self.number(arg[((((stepSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_d2i)
            when "Noise::Seed", "Noise::this.gdUtil.Seed"
                    return @state.noise.seed()
            when "Noise::Simplex2", "Noise::this.gdUtil.Simplex2"
                    begin
                        noiseSeparator = GDInstructionOperands.operator(arg, ",")
                        return @state.noise2d("", self.number(arg[0...noiseSeparator]), self.number(arg[((((noiseSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                    end
            when "Noise::Noise2d", "Noise::this.gdUtil.Noise2d"
                    begin
                        noiseSecondComma = GDInstructionOperands.operator(arg, ",")
                        noiseFirstComma = GDInstructionOperands.operator(arg[0...noiseSecondComma], ",")
                        generator = self.text(arg[0...noiseFirstComma])
                        return @state.noise2d(generator, self.number(arg[((((noiseFirstComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...noiseSecondComma]), self.number(arg[((((noiseSecondComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                    end
            when "ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map"
                    begin
                        numbers = (Array.new(5, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
                        end_ = arg.length
                        index = 4
                        while index >= 0
                            start = GDInstructionOperands.operator(arg[0...end_], ",")
                            numbers[index] = self.number(arg[((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...end_])
                            end_ = start
                            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        end
                        if numbers[2] == numbers[1]
                            return numbers[3]
                        end
                        return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1])
                    end
            when "RandomFloat"
                    return @util.RandomFloat(self.number(arg))
            when "RandomFloatInRange"
                    floatComma = GDInstructionOperands.operator(arg, ",")
                    return @util.RandomFloatInRange(self.number(arg[0...floatComma]), self.number(arg[((((floatComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
            when "RandomInRange"
                    comma = GDInstructionOperands.operator(arg, ",")
                    return @util.RandomInRange((self.number(arg[0...comma])).java_d2i, (self.number(arg[((((comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])).java_d2i)
            when "Random"
                    return @util.Random((self.number(arg)).java_d2i)
            when "DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount"
                    return @state.dialogue.optionCount()
            when "AngleDifference"
                    angleSeparator = GDInstructionOperands.operator(arg, ",")
                    return Math.IEEEremainder(self.number(arg[0...angleSeparator]) - self.number(arg[((((angleSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]), 360.0)
            when "exp"
                    return Math.exp(self.number(arg))
            when "abs"
                    return (self.number(arg)).abs
            when "MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY"
                    @state.relativePointer.hover(@util.MouseX(), @util.MouseY())
                    return (function.end_with?("MovementX") ? @state.relativePointer.dx : @state.relativePointer.dy)
            when "MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor"
                    return @state.relativePointer.touchSpeed
            when "MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY"
                    return @state.touchCoordinate((self.number(arg)).java_d2i, function.end_with?("TouchX"))
            when "WithThreeJS::this.gdUtil.CameraAngle"
                    axis = self.text(arg)
                    if ("X" == axis)
                        return -Math.IEEEremainder(@state.cameraPitch, 360)
                    end
                    if ("Y" == axis)
                        return Math.IEEEremainder(@state.cameraYaw, 360)
                    end
                    raise ::Java::Lang::UnsupportedOperationException.new("Camera axis " + (axis).java_text)
            when "TimerElapsedTime"
                    return @state.timerSeconds(self.text(arg))
            when "Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX"
                    return @state.intersectionX
            when "Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY"
                    return @state.intersectionY
            when "ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue"
                    return GDRecolorizer::Hsl.new(GDInstruction.tintColor(self.text(arg))).hue * 360
            when "ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation"
                    return GDRecolorizer::Hsl.new(GDInstruction.tintColor(self.text(arg))).saturation * 100
            when "ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness"
                    return GDRecolorizer::Hsl.new(GDInstruction.tintColor(self.text(arg))).lightness * 100
            when "LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum"
                    self.collect(arg.strip, @other)
                    if @other.isEmpty()
                        return 0.0
                    end
                    return self.numericVariable(self.sourceLayer(@other).gdObject, GDLinkedGrid::DISTANCE)
            when "FPS::FPS", "FPS::PreciseFPS"
                    return @state.frameRate()
            when "TimeDelta"
                    return @util.TimeDelta()
            when "SoundChannelVolume", "MusicChannelVolume"
                    begin
                        volumeChannel = ((("SoundChannelVolume" == function) ? @game.soundChannels : @game.musicChannels)).get((self.number(arg)).java_d2i)
                        return (volumeChannel == nil ? 0 : volumeChannel.volume + volumeChannel.volumeFraction)
                    end
            when "MusicChannelPlayingOffset"
                    music = @game.musicChannels.get((self.number(arg)).java_d2i)
                    return (music == nil ? 0 : music.player.getMediaTime() / 1000000.0)
            when "TimeFromStart"
                    return @state.sceneTime() * 0.001
            when "TimeScale"
                    return @state.timeScale
            when "LayerTimeScale"
                    return @state.layerTimeScale.getOrDefault(self.text(arg), 1.0)
            when "Time"
                    return @util.Time(self.text(arg))
            when "CameraZoom"
                    return @state.cameraZoom(self.cameraLayer(arg))
            when "CameraX", "CameraCenterX"
                    return @state.cameraLeft(self.cameraLayer(arg)) + @util.SceneWindowWidth() / 2.0
            when "CameraY", "CameraCenterY"
                    return @state.cameraTop(self.cameraLayer(arg)) + @util.SceneWindowHeight() / 2.0
            when "CameraRotation", "VueRotation", "CameraAngle"
                    return @state.cameraAngles.getOrDefault(self.cameraLayer(arg), 0.0)
            when "CameraBorderLeft"
                    return @state.cameraLeft(self.cameraLayer(arg))
            when "CameraBorderTop"
                    return @state.cameraTop(self.cameraLayer(arg))
            when "CameraBorderRight"
                    return @state.cameraLeft(self.cameraLayer(arg)) + @util.SceneWindowWidth()
            when "CameraBorderBottom"
                    return @state.cameraTop(self.cameraLayer(arg)) + @util.SceneWindowHeight()
            when "ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf"
                    splitAt = GDInstructionOperands.operator(arg, ",")
                    if splitAt < 0
                        return (-1).to_f
                    end
                    sourceName = GDInstructionOperands.path(arg[0...splitAt].strip)
                    items = @variables.get(self.scope(sourceName), sourceName)
                    if !(items.class.isArray())
                        return (-1).to_f
                    end
                    sought = self.number(arg[((((splitAt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                    at = 0
                    while at < Array.getLength(items)
                        item = Array.get(items, at)
                        if item.is_a?(Number) && (item).to_f == sought
                            return (at).to_f
                        end
                        at += 1
                    end
                    return (-1).to_f
            when "Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity"
                    separator = GDInstructionOperands.operator(arg, ",")
                    if separator < 0
                        return 0.0
                    end
                    inventoryName = self.text(arg[0...separator])
                    itemName = self.text(arg[((((separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                    if itemName.empty?
                        return 0.0
                    end
                    return self.numericVariable(@scene, "Inventories." + (inventoryName).java_text + "." + (itemName).java_text + (((function.end_with?("ItemCapacity") ? ".Capacity" : ".Count"))).java_text)
            when "SceneInstancesCount"
                    return (self.countInstances(GDInstructionOperands.path(arg), false)).to_f
            when "PickedInstancesCount"
                    return (self.countInstances(GDInstructionOperands.path(arg), true)).to_f
            when "VariableChildCount"
                    return @variables.count(self.scope(arg), (arg.include?("][") ? self.structurePath(arg) : GDInstructionOperands.path(arg)))
            when "GlobalVariableChildCount"
                    return @variables.count(@game, GDInstructionOperands.path(arg))
            else
                    dot = function.indexOf(".")
                    if dot > 0
                        name = function[0...dot]
                        method = function[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
                        layer = nil
                        if @selected < @selection.size() && (name == @selection.get(@selected).gdObject.name)
                            layer = @selection.get(@selected)
                        else
                            self.collect(name, @other)
                            if @other.isEmpty()
                                return 0.0
                            end
                            layer = self.sourceLayer(@other)
                        end
                        behaviorSeparator = (method.index("::") || -1)
                        if layer.dialogueBox != GDDialogueBox::EMPTY
                            if (method == "LineCount")
                                return layer.dialogueBox.lineCount()
                            end
                            if (method == "CurrentLineIndex")
                                return layer.dialogueBox.lineIndex()
                            end
                        end
                        if layer.weaponHud != GDWeaponHud::EMPTY && (method == "ActiveSlot")
                            return layer.weaponHud.selected()
                        end
                        if method.start_with?("FireBullet::")
                            stat = GDInstructionOperands.term(method["FireBullet::".length..])
                            if (stat == "ReloadTimeLeft")
                                return (0).java_max(self.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - @state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            end
                            if (stat == "ShotsPerReload") || (stat == "ShotsBeforeNextReload") || (stat == "AmmoQuantity") || (stat == "ReloadDuration")
                                return self.numericVariable(layer.gdObject, "__behavior.FireBullet." + (stat).java_text)
                            end
                        end
                        if layer.upgradePicker != GDUpgradePicker::EMPTY
                            if (method == "RerollCount") || (method == "this.gdUtil.RerollCount")
                                return layer.upgradePicker.rerolls
                            end
                            if (method == "CardCount") || (method == "this.gdUtil.CardCount")
                                return layer.upgradePicker.count()
                            end
                        end
                        if method.start_with?("PlayingCard::")
                            return self.behaviorValue(layer, function, arg)
                        end
                        if behaviorSeparator > 0 && method.end_with?("Id") && arg.empty?
                            behavior = method[0...((((behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                            property = GDInstructionOperands.term(method[((((behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..])
                            return self.numericVariable(layer.gdObject, (behavior).java_text + (property).java_text)
                        end
                        if (method == "TweenBehavior::Progress") || (method == "TweenBehavior::this.gdUtil.Progress")
                            return @state.tweens.progress(layer, self.text(arg), @state.sceneTime())
                        end
                        if ("JoystickAngle" == method) || ("JoystickForce" == method) || ("StickAngle" == method)
                            return @state.joystick(layer, !(("JoystickForce" == method)))
                        end
                        if ("StickForce" == method) && layer.gdObject.is_a?(::Org::Allbinary::Game::Layer::SoftJoystickInterface)
                            return @state.joystick(layer, false)
                        end
                        if (method == "PlatformerObject::MaxSpeed") || (method == "PlatformerObject::this.gdUtil.MaxSpeed")
                            return @state.platforms.maximumSpeed(layer)
                        end
                        if method.start_with?("PlatformerObject::")
                            setting = method[((((behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].gsub("this.gdUtil.", "")
                            case setting
                            when "Gravity"
                                    return @state.platforms.gravity(layer)
                            when "MaxFallingSpeed"
                                    return @state.platforms.maxFall(layer)
                            when "JumpSustainTime"
                                    return @state.platforms.sustain(layer)
                            when "JumpSpeed"
                                    return @state.platforms.jumpSpeed(layer)
                            end
                        end
                        if method.start_with?("PlatformerEvaluator::")
                            measurement = method[((((behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..].gsub("this.gdUtil.", "")
                            jumpSeparator = GDInstructionOperands.operator(arg, ",")
                            if (measurement == "JumpPeakY") || (measurement == "JumpPeakTime")
                                return @state.platforms.evaluateJump(layer, measurement, 0, self.number(arg))
                            end
                            if jumpSeparator >= 0 && ((measurement == "JumpY") || (measurement == "JumpUpTime") || (measurement == "JumpDownTime"))
                                return @state.platforms.evaluateJump(layer, measurement, self.number(arg[0...jumpSeparator]), self.number(arg[((((jumpSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                            end
                        end
                        if method.end_with?("::CurrentSpeed") || method.end_with?("::this.gdUtil.CurrentSpeed")
                            return @state.platforms.horizontalSpeed(layer)
                        end
                        if method.start_with?("Physics2::") || method.start_with?("Physics2Behavior::")
                            property = method[(method.index("::") || -1) + 2..].gsub("this.gdUtil.", "")
                            if (property == "TimeScale")
                                return @state.physics().timeScale()
                            end
                            if property.include?("Joint") && !((property == "JointReactionForce"))
                                return @state.physics().jointValue(property, (self.number(arg)).java_d2i)
                            end
                            if (property == "Mass")
                                return @state.physics().mass(layer)
                            end
                            if (property == "MassCenterX")
                                return @state.physics().massCenter(layer, true)
                            end
                            if (property == "MassCenterY")
                                return @state.physics().massCenter(layer, false)
                            end
                            if (property == "LinearVelocityAngle")
                                if !(@state.physics().ready())
                                    return 0.0
                                end
                                return ((Math.atan2(@state.physics().velocity(layer, false), @state.physics().velocity(layer, true))) * 180 / Math::PI)
                            end
                            if (property == "LinearVelocity") || (property == "LinearVelocityLength")
                                if !(@state.physics().ready())
                                    return 0.0
                                end
                                return Math.hypot(@state.physics().velocity(layer, true), @state.physics().velocity(layer, false))
                            end
                            if (property == "LinearVelocityX") || (property == "LinearVelocityY")
                                if @state.physics().ready()
                                    return @state.physics().velocity(layer, property.end_with?("X"))
                                end
                            end
                        end
                        if method.end_with?("::JointReactionForce") || method.end_with?("::this.gdUtil.JointReactionForce")
                            return @state.physics().reactionForce((self.number(arg)).java_d2i)
                        end
                        if method.start_with?("RectangleMovement::")
                            return layer.rectanglePath.value(method[method.lastIndexOf(":") + 1..].gsub("this.gdUtil.", ""))
                        end
                        if method.start_with?("SpeedPathMovement::") && method.end_with?("MovementAngle")
                            return @state.curves.angle(layer)
                        end
                        if method.start_with?("SpeedPathMovement::") && method.end_with?("Speed")
                            return @state.curves.speed(layer)
                        end
                        if ("TopDownMovement::Angle" == method) || ("TopDownMovement::this.gdUtil.Angle" == method)
                            return @state.topDown.angle(layer)
                        end
                        if (method == "Territory::Completion") || (method == "Territory::this.gdUtil.Completion")
                            return layer.field.completion()
                        end
                        if method.start_with?("MarchingSquaresBehavior::")
                            fieldMethod = GDInstructionOperands.term(method[(method.index("::") || -1) + 2..])
                            if ("CellWidth" == fieldMethod)
                                return layer.field.cellWidth()
                            end
                            if ("CellHeight" == fieldMethod)
                                return layer.field.cellHeight()
                            end
                            if ("ContourThreshold" == fieldMethod)
                                return layer.field.threshold()
                            end
                            if ("DimensionX" == fieldMethod)
                                return layer.field.columns()
                            end
                            if ("DimensionY" == fieldMethod)
                                return layer.field.rows()
                            end
                            if ("AreaLeft" == fieldMethod) || ("AreaTop" == fieldMethod)
                                return 0.0
                            end
                            if ("AreaRight" == fieldMethod)
                                return layer.field.width()
                            end
                            if ("AreaBottom" == fieldMethod)
                                return layer.field.height()
                            end
                            if ("NormalX" == fieldMethod) || ("NormalY" == fieldMethod) || ("NormalZ" == fieldMethod)
                                normalSeparator = GDInstructionOperands.operator(arg, ",")
                                return layer.field.normal(self.number(arg[0...normalSeparator]), self.number(arg[((((normalSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]), (fieldMethod[6]).ord - ("X").ord)
                            end
                            if ("FieldValue" == fieldMethod)
                                pointComma = GDInstructionOperands.operator(arg, ",")
                                return layer.field.valueAt(self.number(arg[0...pointComma]), self.number(arg[((((pointComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]))
                            end
                        end
                        if method.include?("::") && !(method.start_with?("DraggableSliderControl::")) && !(method.start_with?("Physics2::this.gdUtil.LinearVelocity"))
                            return self.behaviorValue(layer, function, arg)
                        end
                        if (method == "Charges") || (method == "this.gdUtil.Charges")
                            return layer.abilities.charges(self.text(arg))
                        end
                        if (method == "ForceLength")
                            return @state.eventForces.speed(layer)
                        end
                        if (method == "ForceX") || (method == "ForceY")
                            return @state.eventForces.component(layer, (method == "ForceX"), @state.frameIndex())
                        end
                        if (method == "ForceAngle")
                            return @state.eventForces.angle(layer)
                        end
                        if (method == "ObjectTimerElapsedTime")
                            return @state.readObjectTimer(layer, self.text(arg))
                        end
                        if (method == "AngleToObject")
                            self.collect(arg.strip, @other)
                            if @other.isEmpty()
                                return 0.0
                            end
                            center = self.sourceLayer(@other).gdObject
                            return ((Math.atan2(center.CenterY() - layer.gdObject.CenterY(), center.CenterX() - layer.gdObject.CenterX())) * 180 / Math::PI)
                        end
                        if (method == "AngleToPosition")
                            angleSeparatorForPoint = GDInstructionOperands.operator(arg, ",")
                            return ((Math.atan2(self.number(arg[((((angleSeparatorForPoint + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]) - layer.gdObject.CenterY(), self.number(arg[0...angleSeparatorForPoint]) - layer.gdObject.CenterX())) * 180 / Math::PI)
                        end
                        if (method == "VariableChildCount")
                            return @variables.count(layer.gdObject, GDInstructionOperands.path(arg))
                        end
                        if (method == "Sprite")
                            return layer.getIndexedAnimationInterface().getFrame()
                        end
                        if (method == "XOffset")
                            return layer.textureOffsetX
                        end
                        if (method == "YOffset")
                            return layer.textureOffsetY
                        end
                        if (method == "ClaimedReward")
                            return self.numericVariable(layer.gdObject, "ClaimedAmount")
                        end
                        if (method == "ActiveSlot")
                            return self.numericVariable(layer.gdObject, "ActiveSlotNum")
                        end
                        if (method == "Variable")
                            return self.numericVariable(layer.gdObject, arg)
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityX" == method)
                            return layer.isMovingX()
                        end
                        if ("Physics2::this.gdUtil.LinearVelocityY" == method)
                            return layer.isMovingY()
                        end
                        if ("DistanceToPosition" == method)
                            distanceComma = GDInstructionOperands.operator(arg, ",")
                            return Math.hypot(self.number(arg[0...distanceComma]) - layer.gdObject.CenterX(), self.number(arg[((((distanceComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]) - layer.gdObject.CenterY())
                        end
                        if ("Distance" == method)
                            self.collect(arg, @other)
                            if @other.isEmpty()
                                return 0.0
                            end
                            target = @other.get(0).gdObject
                            return Math.hypot(target.CenterX() - layer.gdObject.CenterX(), target.CenterY() - layer.gdObject.CenterY())
                        end
                        if ("ChosenLevel" == method)
                            return layer.selector.chosen
                        end
                        if ("ItemLevel" == method)
                            return layer.shop.level(self.text(arg))
                        end
                        if ("Money" == method)
                            return layer.shop.money(self.text(arg))
                        end
                        if ("Scale::Value" == method) || ("Scale::this.gdUtil.Value" == method)
                            return layer.gdObject.scaleX
                        end
                        if ("Value" == method) || ("this.gdUtil.Value" == method)
                            return @state.panelControls.get(layer)
                        end
                        if ("DraggableSliderControl::this.gdUtil.Value" == method) || ("DraggableSliderControl::Value" == method)
                            return @state.sliderValues.getOrDefault(layer, 0.0)
                        end
                        if (("PointX" == method) || ("PointY" == method)) && @state.hasPhysics() && @state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))
                            return @state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), ("PointX" == method))
                        end
                        if ("PointX" == method) || ("PointY" == method)
                            horizontal = ("PointX" == method)
                            point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if @state.hasOffsetOrigin(layer.gdObject, point) && !(@state.platforms.usesLayerBounds(layer))
                                return @state.spriteWorldPoint(layer.gdObject, point, horizontal)
                            end
                            coordinate = @state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? @pointOffsetX : @pointOffsetY))
                            scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY)
                            offset = ((scale).abs * (coordinate).to_f).java_round_i
                            dimension = (horizontal ? layer.gdObject.width : layer.gdObject.height)
                            return ((horizontal ? layer.getXP() : layer.getYP())) + ((scale < 0.0 ? ((((dimension - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : offset))
                        end
                        return self.expressionProperty(layer.gdObject, method)
                    end
            end
            raise ::Java::Lang::IllegalArgumentException.new("Unsupported numeric expression " + (expression).java_text)
        end
        if @arguments.containsKey(expression)
            return JavaSemanticsText.parse_float(@arguments.get(expression).to_s)
        end
        if @state.eventNumbers.containsKey(expression)
            return @state.eventNumbers.get(expression)
        end
        arrayStart = expression.indexOf("[")
        arrayEnd = expression.indexOf("].", ((((arrayStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if arrayStart > 0 && arrayEnd > arrayStart && !(@state.structureStrings.isEmpty())
            arrayName = GDInstructionOperands.path(expression[0...arrayStart])
            item = (self.number(expression[((((arrayStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...arrayEnd])).java_d2i
            key = (arrayName).java_text + "[" + (item).java_text + expression[arrayEnd..]
            if @state.structureStrings.containsKey(key)
                valueText = @state.structureStrings.get(key)
                return (valueText.empty? ? 0 : JavaSemanticsText.parse_float(valueText))
            end
        end
        dot = expression.indexOf(".")
        if dot > 0 && !(expression.start_with?("this."))
            self.collect(expression[0...dot], @other)
            if !(@other.isEmpty())
                owner = self.sourceLayer(@other).gdObject
                path = expression[((((dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
                bracket = path.indexOf("[")
                if bracket > 0 && path.end_with?("]")
                    fieldName = path[0...bracket]
                    if !(@variables.has(owner, fieldName))
                        return 0.0
                    end
                    array = @variables.get(owner, fieldName)
                    index = (self.number(path[((((bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((path.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])).java_d2i
                    if !(array.class.isArray()) || index < 0 || index >= Array.getLength(array)
                        return 0.0
                    end
                    return JavaSemanticsText.parse_float(Array.get(array, index).to_s)
                end
                return self.numericVariable(owner, path)
            end
        end
        bracketStart = expression.indexOf("[")
        if bracketStart > 0 && expression.end_with?("]")
            container = expression[0...bracketStart]
            parent = self.scope(container)
            field = GDInstructionOperands.path(container)
            if !(@variables.has(parent, field))
                return 0.0
            end
            values = @variables.get(parent, field)
            if !(values.class.isArray()) && expression[bracketStart..].include?(".")
                return self.numericVariable(parent, self.structurePath(expression))
            end
            nested = expression.indexOf("][", ((((bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if nested > 0 && values.is_a?(Array)
                row = (self.number(expression[((((bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...nested])).java_d2i
                col = (self.number(expression[((((nested + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])).java_d2i
                rows = values
                if row < 0 || row >= rows.length || col < 0 || col >= rows[row].length
                    return 0.0
                end
                return JavaSemanticsText.parse_float(rows[row][col])
            end
            index = (self.number(expression[((((bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...((((expression.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])).java_d2i
            if !(values.class.isArray()) || index < 0 || index >= Array.getLength(values)
                return 0.0
            end
            entry = Array.get(values, index)
            if entry == nil
                return 0.0
            end
            if entry.is_a?(Number)
                return (entry).to_f
            end
            return JavaSemanticsText.parse_float(entry.to_s)
        end
        return self.numericVariable(self.scope(expression), GDInstructionOperands.path(expression))
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RANKS_PER_SUIT, 13)
        const_set(:SUITS, 4)
        const_set(:GRID_NEIGHBORS, "__Minesweeper.Neighbors")
        begin
            const_set(:NO_FILTERS, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RANKS_PER_SUIT, :SUITS, :GRID_NEIGHBORS, :NO_FILTERS].include?(name)
            GDInstructionOperands.java_static_fields
            return GDInstructionOperands.const_get(name, false) if GDInstructionOperands.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :FileSystem, "org/allbinary/logic/io/file/FileSystem" unless const_defined?(:FileSystem, false); end; end; end; end; end
module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SoftJoystickInterface, "org/allbinary/game/layer/SoftJoystickInterface" unless const_defined?(:SoftJoystickInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
autoload :GDCharacterSelector, "org/allbinary/game/canvas/GDCharacterSelector" unless const_defined?(:GDCharacterSelector, false)
autoload :GDDialogueBox, "org/allbinary/game/canvas/GDDialogueBox" unless const_defined?(:GDDialogueBox, false)
autoload :GDDirectories, "org/allbinary/game/canvas/GDDirectories" unless const_defined?(:GDDirectories, false)
autoload :GDFieldPath, "org/allbinary/game/canvas/GDFieldPath" unless const_defined?(:GDFieldPath, false)
autoload :GDGlobals, "org/allbinary/game/canvas/GDGlobals" unless const_defined?(:GDGlobals, false)
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDInstructionVariables, "org/allbinary/game/canvas/GDInstructionVariables" unless const_defined?(:GDInstructionVariables, false)
autoload :GDLinkedGrid, "org/allbinary/game/canvas/GDLinkedGrid" unless const_defined?(:GDLinkedGrid, false)
autoload :GDRecolorizer, "org/allbinary/game/canvas/GDRecolorizer" unless const_defined?(:GDRecolorizer, false)
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDShopDialog, "org/allbinary/game/canvas/GDShopDialog" unless const_defined?(:GDShopDialog, false)
autoload :GDUpgradePicker, "org/allbinary/game/canvas/GDUpgradePicker" unless const_defined?(:GDUpgradePicker, false)
autoload :GDWeaponHud, "org/allbinary/game/canvas/GDWeaponHud" unless const_defined?(:GDWeaponHud, false)

begin
    GDInstructionOperands.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

