// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, UnsupportedOperationException, NumberFormatException

// Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionOperands" }

    static RANKS_PER_SUIT { 13 }
    static SUITS { 4 }
    static GRID_NEIGHBORS { "__Minesweeper.Neighbors" }
    static NO_FILTERS {
    if (__NO_FILTERS_set == null) {
      __NO_FILTERS_set = true
      __NO_FILTERS = List.filled(0, 0)
    }
    return __NO_FILTERS
  }
  static NO_FILTERS=(value) {
    __NO_FILTERS_set = true
    __NO_FILTERS = value
  }
  scene { _scene }
  scene=(value) { _scene = value }
  game { _game }
  game=(value) { _game = value }
  state { _state }
  state=(value) { _state = value }
  variables { _variables }
  variables=(value) { _variables = value }
  util { _util }
  util=(value) { _util = value }
  arguments { _arguments }
  arguments=(value) { _arguments = value }
  selection { _selection }
  selection=(value) { _selection = value }
  other { _other }
  other=(value) { _other = value }
  context { _context }
  context=(value) { _context = value }
  selected { _selected }
  selected=(value) { _selected = value }
  nearestNode { _nearestNode }
  nearestNode=(value) { _nearestNode = value }
  instanceFilters { _instanceFilters }
  instanceFilters=(value) { _instanceFilters = value }
  pointerSource { _pointerSource }
  pointerSource=(value) { _pointerSource = value }
  pointerSelection { _pointerSelection }
  pointerSelection=(value) { _pointerSelection = value }
  countLayers { _countLayers }
  countLayers=(value) { _countLayers = value }
  positionFilters { _positionFilters }
  positionFilters=(value) { _positionFilters = value }
  pointOffsetX { _pointOffsetX }
  pointOffsetX=(value) { _pointOffsetX = value }
  pointOffsetY { _pointOffsetY }
  pointOffsetY=(value) { _pointOffsetY = value }

  initZeroes_GDInstructionOperands() {
    _scene = null
    _game = null
    _state = null
    _variables = null
    _util = null
    _arguments = null
    _selection = null
    _other = null
    _context = null
    _selected = 0
    _nearestNode = 0
    _instanceFilters = null
    _pointerSource = false
    _pointerSelection = null
    _countLayers = null
    _positionFilters = null
    _pointOffsetX = 0
    _pointOffsetY = 0
  }
  initFields_GDInstructionOperands() {
        
        
        
        
        _util = GDUtil.getInstance()
        _arguments = HashMap.new()
        _selection = ArrayList.new()
        _other = ArrayList.new()
        _context = List.filled(0, null)
        
        _nearestNode = -1
        _instanceFilters = GDInstructionOperands.NO_FILTERS
        
        _pointerSelection = ""
        _countLayers = ArrayList.new()
        _positionFilters = ArrayList.new()
        
        
  }
    

    static cardColor(id) {
        return ((id <= JR.i32(JR.imul(2, GDInstructionOperands.RANKS_PER_SUIT) - 1)) ? "Red" : "Black")
    }
    

    cardId(layer, behavior) {
        var path = JR.str("__behavior." + JR.str(behavior)) + ".CardId"
        if (!_variables.has(layer.gdObject, path)) {
            return 0
        }
        return this.numericVariable(layer.gdObject, path)
    }
    

    setCardId(layer, behavior, id) {
        _variables.set(layer.gdObject, JR.str("__behavior." + JR.str(behavior)) + ".CardId", id)
    }
    

    static cardNumber(id, member) {
        if (JR.objectEquals("Value", member)) {
            return (id % GDInstructionOperands.RANKS_PER_SUIT)
        }
        if (JR.objectEquals("SuiteId", member)) {
            return ((id / GDInstructionOperands.RANKS_PER_SUIT)).floor
        }
        if (JR.objectEquals("Id", member)) {
            return id
        }
        Fiber.abort(JR.exception("IllegalArgumentException", "Unknown card property " + JR.str(member)))
    }
    

    checkCard(layer, type, behavior, expression) {
        var id = this.cardId(layer, behavior)
        if (type.endsWith("::CheckColor")) {
            return JR.objectEquals(GDInstructionOperands.cardColor(id), this.text(expression))
        }
        return (GDInstructionOperands.cardNumber(id, JR.substring(type, JR.i32(JR.lastIndexOf(type, "::Check") + 7))) == this.number(expression))
    }
    

    sourceLayer(candidates) {
        if (_pointerSource) {
            for (candidate in JR.iterable(candidates)) {
                if (_state.overPointer(candidate, _util.MouseX(), _util.MouseY())) {
                    return candidate
                }
            }
        }
        if (((_nearestNode >= 0) && _state.nearestByNode.containsKey(_nearestNode))) {
            var nearest = _state.nearestByNode.get(_nearestNode)
            if (candidates.contains(nearest)) {
                return nearest
            }
        }
        if (((_selected < _selection.size()) && candidates.contains(_selection.get(_selected)))) {
            return _selection.get(_selected)
        }
        for (candidate in JR.iterable(_context)) {
            if (((candidate != null) && candidates.contains(candidate))) {
                return candidate
            }
        }
        return candidates.get(0)
    }
    

    addPositionFilter(target, horizontal, op, threshold, inverted) {
        _positionFilters.add(GDInstructionOperands_PositionFilter.new(target, horizontal, op, threshold, inverted))
    }
    

    pickedCount(target, candidates) {
        if (_positionFilters.isEmpty()) {
            return candidates.size()
        }
        var count = 0
        for (candidate in JR.iterable(candidates)) {
            var picked = true
            for (filter in JR.iterable(_positionFilters)) {
                if (JR.objectEquals(filter.target, target)) {
                    var position = (filter.horizontal ? candidate.gdObject.X() : candidate.gdObject.Y())
                    if ((filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold)))) {
                        picked = false
                        break
                    }
                }
            }
            if (picked) {
                count = JR.i32(count + 1)
            }
        }
        return count
    }
    

    countInstances(target, picked) {
        if (picked) {
            this.collect(target, _countLayers)
        } else {
            this.collectScene(target, _countLayers)
        }
        return (picked ? this.pickedCount(target, _countLayers) : _countLayers.size())
    }
    
    construct new(scene, game) {
    initZeroes_GDInstructionOperands()
        super()
        initFields_GDInstructionOperands()
        _scene = scene
        _game = game
        _state = scene.instructions
        _variables = _state.variables
    }
    

    collect(name, list) {
        this.collectScene(name, list)
        if ((!_pointerSelection.isEmpty && JR.objectEquals(_pointerSelection, name))) {
            if (true) {
                var n = JR.i32(list.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        n = JR.i32(n - 1)
                    }
                    jfirst = false
                    if (!((n >= 0))) break
                if (!_state.overPointer(list.get(n), _util.MouseX(), _util.MouseY())) {
                    list.remove(n)
                }
                }
            }
        }
        for (node in JR.iterable(_instanceFilters)) {
            _state.picks(node).restrict(list)
        }
    }
    

    copyGridFields(source, target, fields) {
        if (((((source == null) || (target == null)) || source.isDestroyed()) || target.isDestroyed())) {
            return false
        }
        for (field in JR.iterable(fields)) {
            if (!JR.objectEquals(source.gdObject.name, field[0])) {
                continue
            }
            var path = field[1]
            var value = (_variables.has(source.gdObject, path) ? _variables.get(source.gdObject, path) : field[2])
            _variables.set(target.gdObject, path, value)
        }
        return true
    }
    

    collectScene(name, list) {
        list.clear()
        if (_state.releasedGroups.containsKey(name)) {
            var picked = _state.releasedGroups.get(name)
            if (!picked.isDestroyed()) {
                list.add(picked)
            }
            return
        }
        _variables.collect(_scene, name, list)
        if (list.isEmpty()) {
            _variables.collect(_game, name, list)
        }
    }
    

    owner(path) {
        var dot = JR.indexOf(path, ".".bytes[0])
        var bracket = JR.indexOf(path, "[".bytes[0])
        var end = ((bracket < 0) ? dot : ((dot < 0) ? bracket : (dot).min(bracket)))
        var root = ((end < 0) ? path : JR.substring(path, 0, end))
        if ((!_variables.has(_scene, root) && _variables.has(_game, root))) {
            return _game
        }
        return _scene
    }
    

    static unquote(value) {
        if ((((JR.length(value) >= 2) && value.startsWith("\"")) && value.endsWith("\""))) {
            var literal = JR.substring(value, 1, JR.i32(JR.length(value) - 1))
            if ((JR.indexOf(literal, "\\".bytes[0]) < 0)) {
                return literal
            }
            var text = StringBuilder.new()
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < JR.length(literal)))) break
                var ch = JR.charAt(literal, i)
                if (((ch == "\\".bytes[0]) && (JR.i32(i + 1) < JR.length(literal)))) {
                    var escaped = JR.charAt(literal, Fn.new {
i = JR.i32(i + 1)
return i
}.call())
                    if (((escaped != "\\".bytes[0]) && (escaped != "\"".bytes[0]))) {
                        text.append(JR.chr("\\".bytes[0]))
                    }
                    text.append(JR.chr(escaped))
                } else {
                    text.append(JR.chr(ch))
                }
                }
            }
            return JR.objectString(text)
        }
        return value
    }
    

    static compare(left, op, right) {
        var jswitch0 = op
        if (jswitch0 == "=" || jswitch0 == "==") {
                return (left == right)
        } else if (jswitch0 == "!=" || jswitch0 == "<>") {
                return (left != right)
        } else if (jswitch0 == "<") {
                return (left < right)
        } else if (jswitch0 == "<=") {
                return (left <= right)
        } else if (jswitch0 == ">") {
                return (left > right)
        } else if (jswitch0 == ">=") {
                return (left >= right)
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", "Comparison " + JR.str(op)))
        }
    }
    

    expressionProperty(anyType, name) {
        return GDInstructionOperands.property(anyType, name)
    }
    

    static halfExtent(anyType, horizontal) {
        var width = (horizontal ? anyType.width : anyType.height)
        var height = (horizontal ? anyType.height : anyType.width)
        var angle = JR.irem(JR.i32(anyType.Angle()), 180)
        if ((angle == 0)) {
            return (width * 0.5)
        }
        if ((JR.i32((angle).abs) == 90)) {
            return (height * 0.5)
        }
        var radians = ((angle) * Num.pi / 180)
        return ((((((radians).cos).abs * width) + (((radians).sin).abs * height))) * 0.5)
    }
    

    static edgeCoordinate(layer, side) {
        var horizontal = (JR.objectEquals("BoundingBoxLeft", side) || JR.objectEquals("BoundingBoxRight", side))
        return (GDInstructionOperands.property(layer.gdObject, side) - ((horizontal ? layer.spriteOriginX() : layer.spriteOriginY())))
    }
    

    static movingCenter(layer, horizontal) {
        var origin = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY())
        if ((origin == 0)) {
            return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"))
        }
        return (((horizontal ? (layer.gdObject.X() + (layer.gdObject.width * 0.5)) : (layer.gdObject.Y() + (layer.gdObject.height * 0.5)))) - origin)
    }
    

    static distanceToClosestEdge(center, moving) {
        var x = GDInstructionOperands.movingCenter(moving, true)
        var y = GDInstructionOperands.movingCenter(moving, false)
        var left = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
        var right = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
        var top = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
        var bottom = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
        if (((((x >= left) && (x <= right)) && (y >= top)) && (y <= bottom))) {
            return JR.dmin(JR.dmin((x - left), (right - x)), JR.dmin((y - top), (bottom - y)))
        }
        return JR.hypot((x - JR.dmax(left, JR.dmin(right, x))), (y - JR.dmax(top, JR.dmin(bottom, y))))
    }
    

    rectangleObjects(name) {
        if ((_arguments.get(name) is GDGameLayer)) {
            _other.clear()
            _other.add(_arguments.get(name))
        } else {
            this.collect(name, _other)
        }
    }
    

    static property(anyType, name) {
        var jswitch1 = name
        if (jswitch1 == "Opacity") {
                return anyType.opacity
        } else if (jswitch1 == "CurrentTime") {
                return anyType.video.time()
        } else if (jswitch1 == "Duration") {
                return anyType.video.duration()
        } else if (jswitch1 == "Volume") {
                return anyType.video.volume()
        } else if (jswitch1 == "PlaybackSpeed") {
                return 1
        } else if (jswitch1 == "Width") {
                return anyType.width
        } else if (jswitch1 == "Height") {
                return anyType.height
        } else if (jswitch1 == "X") {
                return anyType.X()
        } else if (jswitch1 == "Y") {
                return anyType.Y()
        } else if (jswitch1 == "BoundingBoxLeft") {
                return ((anyType.X() + (anyType.width * 0.5)) - GDInstructionOperands.halfExtent(anyType, true))
        } else if (jswitch1 == "BoundingBoxTop") {
                return ((anyType.Y() + (anyType.height * 0.5)) - GDInstructionOperands.halfExtent(anyType, false))
        } else if (jswitch1 == "CenterX" || jswitch1 == "BoundingBoxCenterX") {
                return (anyType.X() + (anyType.width * ((0.5 - anyType.maskAnchorX))))
        } else if (jswitch1 == "CenterY" || jswitch1 == "BoundingBoxCenterY") {
                return (anyType.Y() + (anyType.height * ((0.5 - anyType.maskAnchorY))))
        } else if (jswitch1 == "BoundingBoxRight") {
                return ((anyType.X() + (anyType.width * 0.5)) + GDInstructionOperands.halfExtent(anyType, true))
        } else if (jswitch1 == "BoundingBoxBottom") {
                return ((anyType.Y() + (anyType.height * 0.5)) + GDInstructionOperands.halfExtent(anyType, false))
        } else if (jswitch1 == "Animation") {
                return anyType.animation
        } else if (jswitch1 == "AnimationSpeedScale") {
                return anyType.timeScale
        } else if (jswitch1 == "SpineObject::Animation" || jswitch1 == "SpineObject::SpineObject::Animation") {
                return anyType.animationMixingDuration
        } else if (jswitch1 == "ZOrder") {
                return JR.i32(anyType.zOrder - anyType.placementDepthBase)
        } else if (jswitch1 == "Direction") {
                return anyType.directionOrAngle()
        } else if (jswitch1 == "ScaleX") {
                return anyType.scaleX
        } else if (jswitch1 == "ScaleY") {
                return anyType.scaleY
        } else if (jswitch1 == "Angle") {
                return anyType.Angle()
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", "Object property " + JR.str(name)))
        }
    }
    

    static operator(expression, operators) {
        var depth = 0
        var last = -1
        var quoted = false
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(expression)))) break
            var ch = JR.charAt(expression, i)
            if ((quoted && (ch == "\\".bytes[0]))) {
                i = JR.i32(i + 1)
                continue
            }
            if ((ch == "\"".bytes[0])) {
                quoted = !quoted
            }
            if (quoted) {
                continue
            }
            if (((ch == "(".bytes[0]) || (ch == "[".bytes[0]))) {
                depth = JR.i32(depth + 1)
            }
            if (((ch == ")".bytes[0]) || (ch == "]".bytes[0]))) {
                depth = JR.i32(depth - 1)
            }
            if ((depth < 0)) {
                Fiber.abort(JR.exception("IllegalArgumentException", "Unbalanced expression " + JR.str(expression)))
            }
            if (((depth == 0) && (JR.indexOf(operators, ch) >= 0))) {
                var previous = JR.i32(i - 1)
                while (((previous >= 0) && Character.isWhitespace(JR.charAt(expression, previous)))) {
                    previous = JR.i32(previous - 1)
                }
                if (((previous < 0) || (JR.indexOf("+-*/(", JR.charAt(expression, previous)) >= 0))) {
                    continue
                }
                if (((((previous > 0) && (JR.indexOf("eE", JR.charAt(expression, previous)) >= 0)) && Character.isDigit(JR.charAt(expression, JR.i32(previous - 1)))) && (((ch == "+".bytes[0]) || (ch == "-".bytes[0]))))) {
                    continue
                }
                last = i
            }
            }
        }
        if (((depth != 0) || quoted)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Unbalanced expression " + JR.str(expression)))
        }
        return last
    }
    

    static term(value) {
        var term = value.trim()
        if (term.startsWith("this.gdUtil.")) {
            return JR.substring(term, JR.length("this.gdUtil."))
        }
        if (term.startsWith("gdUtil.")) {
            return JR.substring(term, JR.length("gdUtil."))
        }
        return term
    }
    

    static path(value) {
        var name = value.trim()
        if (name.startsWith("this.globals.")) {
            return JR.substring(name, JR.length("this.globals."))
        }
        if (name.startsWith("this.gameGlobals.")) {
            return JR.substring(name, JR.length("this.gameGlobals."))
        }
        if (name.startsWith("globals.")) {
            return JR.substring(name, JR.length("globals."))
        }
        if (name.startsWith("gameGlobals.")) {
            return JR.substring(name, JR.length("gameGlobals."))
        }
        if (name.startsWith("this.")) {
            return JR.substring(name, JR.length("this."))
        }
        return name
    }
    

    scope(expression) {
        if ((expression.startsWith("this.gameGlobals.") || expression.startsWith("gameGlobals."))) {
            return _game
        }
        if ((expression.startsWith("this.") || expression.startsWith("globals."))) {
            return _scene
        }
        return this.owner(expression)
    }
    

    static stringValue(value) {
        if ((value is Num)) {
            var number = value
            if ((JR.doubleValue(number) == JR.longValue(number))) {
                return JR.lstr(JR.longValue(number))
            }
        }
        return JR.str(value)
    }
    

    variableText(owner, path) {
        var open = JR.indexOf(path, "[".bytes[0])
        if ((((open > 0) && path.endsWith("]")) && !path.contains("]["))) {
            var base = JR.substring(path, 0, open)
            if (_variables.has(owner, base)) {
                var array = _variables.get(owner, base)
                if (JR.className(array).isArray()) {
                    var index = JR.d2i(this.number(JR.substring(path, JR.i32(open + 1), JR.i32(JR.length(path) - 1))))
                    if (((index < 0) || (index >= Array.getLength(array)))) {
                        return ""
                    }
                    return GDInstructionOperands.stringValue(Array.get(array, index))
                }
            }
        }
        if (!_variables.has(owner, path)) {
            return ""
        }
        return GDInstructionOperands.stringValue(_variables.get(owner, path))
    }
    

    static channel(hue, saturation, lightness, offset) {
        var k = (((offset + (hue / 30))) % 12)
        var amplitude = (saturation * JR.dmin(lightness, (1 - lightness)))
        var factor = JR.dmax(-1, JR.dmin(1, JR.dmin((k - 3), (9 - k))))
        return JR.i32(JR.round((255 * ((lightness - (amplitude * factor))))))
    }
    

    rgbMean(arguments) {
        var last = GDInstructionOperands.operator(arguments, ",")
        var first = GDInstructionOperands.operator(JR.substring(arguments, 0, last), ",")
        var low = GDRichText.rgb(this.text(JR.substring(arguments, 0, first)))
        var high = GDRichText.rgb(this.text(JR.substring(arguments, JR.i32(first + 1), last)))
        var ratio = this.number(JR.substring(arguments, JR.i32(last + 1)))
        var color = StringBuilder.new()
        if (true) {
            var shift = 16
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    shift = JR.i32(shift - 8)
                }
                jfirst = false
                if (!((shift >= 0))) break
            if ((shift < 16)) {
                color.append(JR.chr(";".bytes[0]))
            }
            var a = JR.and((JR.ushr(low, shift)), 255)
            var b = JR.and((JR.ushr(high, shift)), 255)
            color.append((0).max((255).min(JR.i32(JR.round((a + (ratio * (JR.i32(b - a)))))))))
            }
        }
        return JR.objectString(color)
    }
    

    hslToRgb(arguments) {
        var last = GDInstructionOperands.operator(arguments, ",")
        if ((last <= 0)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Expected HSL components"))
        }
        var first = GDInstructionOperands.operator(JR.substring(arguments, 0, last), ",")
        if (((first <= 0) || (GDInstructionOperands.operator(JR.substring(arguments, 0, first), ",") >= 0))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Expected three HSL components"))
        }
        var hue = ((((this.number(JR.substring(arguments, 0, first)) % 360) + 360)) % 360)
        var saturation = (JR.dmax(0, JR.dmin(100, this.number(JR.substring(arguments, JR.i32(first + 1), last)))) / 100)
        var lightness = (JR.dmax(0, JR.dmin(100, this.number(JR.substring(arguments, JR.i32(last + 1))))) / 100)
        return JR.str(JR.str(JR.str(JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 0)) + ";") + JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 8))) + ";") + JR.str(GDInstructionOperands.channel(hue, saturation, lightness, 4))
    }
    

    cameraLayer(arguments) {
        var comma = GDInstructionOperands.operator(arguments, ",")
        return this.text(((comma < 0) ? arguments : JR.substring(arguments, 0, comma)))
    }
    

    structurePath(raw) {
        var path = GDInstructionOperands.path(raw)
        var result = StringBuilder.new()
        var start = 0
        var open = JR.indexOf(path, "[".bytes[0])
        while ((open >= 0)) {
            var end = JR.indexOf(path, "]".bytes[0], open)
            if ((end == -1)) {
                return path
            }
            var identifier = JR.substring(path, JR.i32(open + 1), end)
            var base = JR.substring(path, 0, open)
            var arrayOwner = this.owner(base)
            if ((((start == 0) && _variables.has(arrayOwner, base)) && JR.className(_variables.get(arrayOwner, base)).isArray())) {
                result.append(base).append(JR.chr(".".bytes[0])).append(JR.d2i(this.number(identifier)))
            } else if (((JR.indexOf(identifier, ".".bytes[0]) > 0) && !identifier.startsWith("\""))) {
                result.append(path, start, open).append(JR.chr(".".bytes[0])).append(this.text(identifier))
            } else if (_arguments.containsKey(identifier)) {
                result.append(path, start, open).append(JR.chr(".".bytes[0])).append(_arguments.get(identifier))
            } else if ((identifier.startsWith("\"") || identifier.endsWith(")"))) {
                result.append(path, start, open).append(JR.chr(".".bytes[0])).append(this.text(identifier))
            } else {
                result.append(path, start, open).append(JR.chr(".".bytes[0])).append(identifier)
            }
            start = JR.i32(end + 1)
            open = JR.indexOf(path, "[".bytes[0], start)
        }
        return JR.objectString(result.append(JR.substring(path, start)))
    }
    

    objectText(name, field) {
        this.collect(name, _other)
        if (_other.isEmpty()) {
            return ""
        }
        var owner = this.sourceLayer(_other).gdObject
        return (_variables.has(owner, field) ? this.variableText(owner, field) : "")
    }
    

    choose(argument) {
        var choices = JR.split(this.text(argument), ",", -1)
        return choices[_util.Random(JR.i32(choices.count - 1))]
    }
    

    static parseChoice(raw) {
        var value = raw.trim()
        var index = ((value.startsWith("+") || value.startsWith("-")) ? 1 : 0)
        var start = index
        while ((((index < JR.length(value)) && (JR.charAt(value, index) >= "0".bytes[0])) && (JR.charAt(value, index) <= "9".bytes[0]))) {
            index = JR.i32(index + 1)
        }
        var digits = JR.i32(index - start)
        if (((index < JR.length(value)) && (JR.charAt(value, index) == ".".bytes[0]))) {
            index = JR.i32(index + 1)
            while ((((index < JR.length(value)) && (JR.charAt(value, index) >= "0".bytes[0])) && (JR.charAt(value, index) <= "9".bytes[0]))) {
                index = JR.i32(index + 1)
                digits = JR.i32(digits + 1)
            }
        }
        if ((digits == 0)) {
            return Double.NaN
        }
        if (((index < JR.length(value)) && (((JR.charAt(value, index) == "E".bytes[0]) || (JR.charAt(value, index) == "e".bytes[0]))))) {
            var exp = Fn.new {
var jold = index
index = JR.i32(jold + 1)
return jold
}.call()
            if (((index < JR.length(value)) && (((JR.charAt(value, index) == "-".bytes[0]) || (JR.charAt(value, index) == "+".bytes[0]))))) {
                index = JR.i32(index + 1)
            }
            var after = index
            while ((((index < JR.length(value)) && (JR.charAt(value, index) >= "0".bytes[0])) && (JR.charAt(value, index) <= "9".bytes[0]))) {
                index = JR.i32(index + 1)
            }
            if ((index == after)) {
                index = exp
            }
        }
        return JR.parseDouble(JR.substring(value, 0, index))
    }
    

    digits(value, size) {
        var text = JR.lstr(value)
        return ((JR.length(text) < size) ? JR.str(JR.substring("000", 0, JR.i32(size - JR.length(text)))) + JR.str(text) : text)
    }
    

    text(value) {
        var expression = GDInstructionOperands.term(value)
        if ((expression.isEmpty || JR.objectEquals(expression, "EMPTY_STRING"))) {
            return ""
        }
        var plus = GDInstructionOperands.operator(expression, "+")
        if ((plus > 0)) {
            return JR.str(this.text(JR.substring(expression, 0, plus))) + JR.str(this.text(JR.substring(expression, JR.i32(plus + 1))))
        }
        if (expression.startsWith("\"")) {
            return GDInstructionOperands.unquote(expression)
        }
        if (expression.endsWith(".ClickedButtonId()")) {
            var objectName = GDInstructionOperands.path(JR.substring(expression, 0, JR.indexOf(expression, ".ClickedButtonId()")))
            return _state.titleClicks.getOrDefault(objectName, "")
        }
        var open = JR.indexOf(expression, "(".bytes[0])
        if (((open >= 0) && expression.endsWith(")"))) {
            var function = JR.substring(expression, 0, open)
            var arg = JR.substring(expression, JR.i32(open + 1), JR.i32(JR.length(expression) - 1)).trim()
            if (function.startsWith("DialogueTree::")) {
                var operation = GDInstructionOperands.term(JR.substring(function, JR.length("DialogueTree::")))
                if (JR.objectEquals("Option", operation)) {
                    return _state.dialogue.option(JR.d2i(this.number(arg)))
                }
                if (JR.objectEquals("OptionsCount", operation)) {
                    return JR.str(_state.dialogue.optionCount())
                }
                return _state.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
            }
            if ((((function.endsWith(".PickedChoice") || function.endsWith(".FocusedChoice")) || function.endsWith(".Speaker")) || function.endsWith(".Portrait"))) {
                this.collect(JR.substring(function, 0, JR.indexOf(function, ".".bytes[0])), _other)
                if (!_other.isEmpty()) {
                    var box = this.sourceLayer(_other).dialogueBox
                    if ((box != GDDialogueBox.EMPTY)) {
                        if (function.endsWith(".PickedChoice")) {
                            return box.picked(_state.frameIndex())
                        }
                        if (function.endsWith(".FocusedChoice")) {
                            return box.focusedChoice()
                        }
                        if (function.endsWith(".Speaker")) {
                            return box.speaker()
                        }
                        return box.portrait()
                    }
                }
            }
            if (((function.endsWith(".SelectedItem") || function.endsWith(".LockedItemChoice")) || function.endsWith(".FocusedItem"))) {
                this.collect(JR.substring(function, 0, JR.indexOf(function, ".".bytes[0])), _other)
                if (_other.isEmpty()) {
                    return ""
                }
                var owner = this.sourceLayer(_other)
                if ((owner.characterSelector != GDCharacterSelector.EMPTY)) {
                    if (function.endsWith(".LockedItemChoice")) {
                        return owner.characterSelector.lockedChoice()
                    }
                    if (function.endsWith(".FocusedItem")) {
                        return owner.characterSelector.focused()
                    }
                    return owner.characterSelector.selected()
                }
                return this.variableText(owner.gdObject, "SelectedItemId")
            }
            if (((function.endsWith(".ItemIcon") || function.endsWith(".EquippedItem")) || function.endsWith(".FailureReason"))) {
                this.collect(JR.substring(function, 0, JR.indexOf(function, ".".bytes[0])), _other)
                if (_other.isEmpty()) {
                    return ""
                }
                var shop = _other.get(0).shop
                if (function.endsWith(".FailureReason")) {
                    return shop.failure()
                }
                return (function.endsWith(".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)))
            }
            if ((JR.objectEquals(function, "SettingsDialog::ChoiceValue") || JR.objectEquals(function, "SettingsDialog::this.gdUtil.ChoiceValue"))) {
                return _state.dialogs.label(this.text(arg))
            }
            if ((function.contains(".Swipe::") && function.endsWith("Average4Direction"))) {
                return _state.objectSwipe.average(false)
            }
            if ((function.contains(".Swipe::") && function.endsWith("Average8Direction"))) {
                return _state.objectSwipe.average(true)
            }
            if (true) {
            var globalTextPath = null
                    var comma = null
                    var source = null
                    var values = null
                    var last = null
                    var first = null
                    var whole = null
                    var find = null
                    var replacement = null
                    var found = null
                    var end = null
                    var split = null
                    var original = null
                    var begin = null
                    var length = null
                    var layoutComma = null
                    var millis = null
                    var clock = null
                    var jswitch2 = function
            var jcase2 = (jswitch2 == "") ? 0 : (jswitch2 == "FileSystem.DesktopPath" || jswitch2 == "FileSystem::DesktopPath" || jswitch2 == "FileSystem::this.gdUtil.DesktopPath") ? 1 : (jswitch2 == "FileSystem.DocumentsPath" || jswitch2 == "FileSystem::DocumentsPath" || jswitch2 == "FileSystem::this.gdUtil.DocumentsPath") ? 2 : (jswitch2 == "FileSystem.PathDelimiter" || jswitch2 == "FileSystem::PathDelimiter" || jswitch2 == "FileSystem::this.gdUtil.PathDelimiter") ? 3 : (jswitch2 == "FileSystem.UserHomePath" || jswitch2 == "FileSystem::UserHomePath" || jswitch2 == "FileSystem::this.gdUtil.UserHomePath") ? 4 : (jswitch2 == "FileSystem.DirectoryName" || jswitch2 == "FileSystem::DirectoryName" || jswitch2 == "FileSystem::this.gdUtil.DirectoryName") ? 5 : (jswitch2 == "FileSystem.ExtensionName" || jswitch2 == "FileSystem::ExtensionName" || jswitch2 == "FileSystem::this.gdUtil.ExtensionName") ? 6 : (jswitch2 == "LastPressedKey") ? 7 : (jswitch2 == "Toolbar::SelectedTool" || jswitch2 == "Toolbar::this.gdUtil.SelectedTool") ? 8 : (jswitch2 == "NewLine") ? 9 : (jswitch2 == "GetArgumentAsString") ? 10 : (jswitch2 == "VariableString") ? 11 : (jswitch2 == "GlobalVariableString") ? 12 : (jswitch2 == "Choose::RandomString" || jswitch2 == "Choose::this.gdUtil.RandomString") ? 13 : (jswitch2 == "ArrayTools::Join" || jswitch2 == "ArrayTools::this.gdUtil.Join") ? 14 : (jswitch2 == "StrReplaceAll" || jswitch2 == "StrReplaceOne") ? 15 : (jswitch2 == "SubStr") ? 16 : (jswitch2 == "VoiceRecognition::RetrieveStatus" || jswitch2 == "VoiceRecognition::this.gdUtil.RetrieveStatus") ? 17 : (jswitch2 == "VoiceRecognition::RetrieveError" || jswitch2 == "VoiceRecognition::this.gdUtil.RetrieveError") ? 18 : (jswitch2 == "VoiceRecognition::RetrievetResultText" || jswitch2 == "VoiceRecognition::this.gdUtil.RetrievetResultText") ? 19 : (jswitch2 == "Gamepads::this.gdUtil.GamepadType") ? 20 : (jswitch2 == "Gamepads::this.gdUtil.LastButtonString") ? 21 : (jswitch2 == "CommonUtils::this.gdUtil.ToLocaleString") ? 22 : (jswitch2 == "TimeFormatter::ClipTime" || jswitch2 == "TimeFormatter::this.gdUtil.ClipTime") ? 23 : (jswitch2 == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000") ? 24 : (jswitch2 == "PlayerAuthentication::this.gdUtil.Username") ? 25 : (jswitch2 == "SwipeGesture::Layer" || jswitch2 == "SwipeGesture::this.gdUtil.Layer") ? 26 : (jswitch2 == "LargeNumberToString" || jswitch2 == "ToString") ? 27 : (jswitch2 == "PlayingCard::Color" || jswitch2 == "PlayingCard::this.gdUtil.Color") ? 28 : (jswitch2 == "ColorConversion::HslToRgb" || jswitch2 == "ColorConversion::this.gdUtil.HslToRgb") ? 29 : (jswitch2 == "ColorConversion::RgbMean" || jswitch2 == "ColorConversion::this.gdUtil.RgbMean") ? 30 : 31
            while (true) {
                if (jcase2 <= 0) {
                    return this.text(arg)
                }
                if (jcase2 <= 1) {
                    return GDDirectories.getInstance().desktopPath()
                }
                if (jcase2 <= 2) {
                    return GDDirectories.getInstance().documentsPath()
                }
                if (jcase2 <= 3) {
                    return JR.chr(FileSystem.PathDelimiter())
                }
                if (jcase2 <= 4) {
                    return FileSystem.UserHomePath()
                }
                if (jcase2 <= 5) {
                    return FileSystem.DirectoryName(this.text(arg))
                }
                if (jcase2 <= 6) {
                    return FileSystem.ExtensionName(this.text(arg))
                }
                if (jcase2 <= 7) {
                    return _state.lastPressedKey()
                }
                if (jcase2 <= 8) {
                    return _state.selectedTool
                }
                if (jcase2 <= 9) {
                    return "\n"
                }
                if (jcase2 <= 10) {
                    return GDInstructionOperands.stringValue(_arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
                }
                if (jcase2 <= 11) {
                    return this.variableText(this.scope(arg), (arg.contains("[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)))
                }
                if (jcase2 <= 12) {
                    globalTextPath = ((arg.contains("][") || arg.contains(".")) ? this.structurePath(arg) : GDInstructionOperands.path(arg))
                    if (_game.implicitStructureStrings.containsKey(globalTextPath)) {
                        return _game.implicitStructureStrings.get(globalTextPath)
                    }
                    return this.variableText(_game, globalTextPath)
                }
                if (jcase2 <= 13) {
                    return this.choose(arg)
                }
                if (jcase2 <= 14) {
                    comma = GDInstructionOperands.operator(arg, ",")
                    source = JR.substring(arg, 0, comma).trim()
                    values = _variables.get(this.scope(source), GDInstructionOperands.path(source))
                    if (!((values is List))) {
                        return ""
                    }
                    return String.join(this.text(JR.substring(arg, JR.i32(comma + 1))), values)
                }
                if (jcase2 <= 15) {
                    last = GDInstructionOperands.operator(arg, ",")
                    first = GDInstructionOperands.operator(JR.substring(arg, 0, last), ",")
                    whole = this.text(JR.substring(arg, 0, first))
                    find = this.text(JR.substring(arg, JR.i32(first + 1), last))
                    replacement = this.text(JR.substring(arg, JR.i32(last + 1)))
                    if (JR.objectEquals(function, "StrReplaceAll")) {
                        return JR.replace(whole, find, replacement)
                    }
                    found = JR.indexOf(whole, find)
                    return ((found < 0) ? whole : JR.str(JR.str(JR.substring(whole, 0, found)) + JR.str(replacement)) + JR.str(JR.substring(whole, JR.i32(found + JR.length(find)))))
                }
                if (jcase2 <= 16) {
                    end = GDInstructionOperands.operator(arg, ",")
                    split = GDInstructionOperands.operator(JR.substring(arg, 0, end), ",")
                    original = this.text(JR.substring(arg, 0, split))
                    begin = (JR.length(original)).min((0).max(JR.d2i(this.number(JR.substring(arg, JR.i32(split + 1), end)))))
                    length = (0).max(JR.d2i(this.number(JR.substring(arg, JR.i32(end + 1)))))
                    return JR.substring(original, begin, JR.i32(begin + (length).min(JR.i32(JR.length(original) - begin))))
                }
                if (jcase2 <= 17) {
                    return _state.voiceRecognition.status()
                }
                if (jcase2 <= 18) {
                    return _state.voiceRecognition.error()
                }
                if (jcase2 <= 19) {
                    return _state.voiceRecognition.result()
                }
                if (jcase2 <= 20) {
                    return _state.gamepadType(JR.d2i(this.number(arg)))
                }
                if (jcase2 <= 21) {
                    layoutComma = GDInstructionOperands.operator(arg, ",")
                    return _state.lastGamepadButton(JR.d2i(this.number(JR.substring(arg, 0, layoutComma))), this.text(JR.substring(arg, JR.i32(layoutComma + 1))))
                }
                if (jcase2 <= 22) {
                    return NumberFormat.getNumberInstance().format(this.number(arg))
                }
                if (jcase2 <= 23) {
                    if (true) {
                        var seconds = (0).max(JR.round(this.number(arg)))
                        var partial = JR.str(JR.str(this.digits(JR.lrem(JR.ldiv(seconds, 60), 60), 2)) + ":") + JR.str(this.digits(JR.lrem(seconds, 60), 2))
                        return ((seconds < 3600) ? partial : JR.str(JR.str(this.digits(JR.ldiv(seconds, 3600), 2)) + ":") + JR.str(partial))
                    }
                }
                if (jcase2 <= 24) {
                    millis = JR.floorMod(JR.d2l(((this.number(arg) * 1000))), 86400000)
                    clock = JR.str(JR.str(JR.str(JR.str(JR.str(JR.str(this.digits(JR.ldiv(millis, 3600000), 2)) + ":") + JR.str(this.digits(JR.lrem(JR.ldiv(millis, 60000), 60), 2))) + ":") + JR.str(this.digits(JR.lrem(JR.ldiv(millis, 1000), 60), 2))) + ".") + JR.str(this.digits(JR.lrem(millis, 1000), 3))
                    return ((millis < 3600000) ? JR.substring(clock, 3) : clock)
                }
                if (jcase2 <= 25) {
                    return ""
                }
                if (jcase2 <= 26) {
                    return _state.swipe.layer
                }
                if (jcase2 <= 27) {
                    return GDInstructionOperands.stringValue(this.number(arg))
                }
                if (jcase2 <= 28) {
                    return GDInstructionOperands.cardColor(this.number(arg))
                }
                if (jcase2 <= 29) {
                    return this.hslToRgb(arg)
                }
                if (jcase2 <= 30) {
                    return this.rgbMean(arg)
                }
                if (jcase2 <= 31) {
                    if ((function.endsWith(".VariableString") && (_selected < _selection.size()))) {
                        var anyType = _selection.get(_selected).gdObject
                        if (JR.objectEquals(function, JR.str(anyType.name) + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg))
                        }
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - JR.length(".AnimationName"))), _other)
                        if (_other.isEmpty()) {
                            return ""
                        }
                        var anyType = this.sourceLayer(_other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - JR.length(".ObjectName"))), _other)
                        return (_other.isEmpty() ? "" : _other.get(0).gdObject.name)
                    }
                    if (function.endsWith(".String")) {
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - JR.length(".String"))), _other)
                        return (_other.isEmpty() ? "" : _other.get(0).Text())
                    }
                    if (function.endsWith("GDGameLayer.Text")) {
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - JR.length("GDGameLayer.Text"))), _other)
                        return (_other.isEmpty() ? "" : this.sourceLayer(_other).Text())
                    }
                    if (function.endsWith(".VariableString")) {
                        return this.objectText(JR.substring(function, 0, JR.indexOf(function, ".".bytes[0])), arg)
                    }
                    if ((function.endsWith(".Animation::Name") || function.endsWith(".Animation::this.gdUtil.Name"))) {
                        this.collect(JR.substring(function, 0, JR.indexOf(function, ".".bytes[0])), _other)
                        if (_other.isEmpty()) {
                            return ""
                        }
                        var animated = this.sourceLayer(_other).gdObject
                        return animated.getAnimationFromIndex(animated.animation)
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - JR.length(".AnimationName"))), _other)
                        if (_other.isEmpty()) {
                            return ""
                        }
                        var anyType = this.sourceLayer(_other).gdObject
                        return anyType.getAnimationFromIndex(anyType.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        if (!_state.clickedObject.isEmpty) {
                            return _state.clickedObject
                        }
                        this.collect(JR.substring(function, 0, JR.i32(JR.length(function) - 11)), _other)
                        return (_other.isEmpty() ? "" : _other.get(0).gdObject.name)
                    }
                    if (function.endsWith(".Layer")) {
                        var name = JR.substring(function, 0, JR.i32(JR.length(function) - 6))
                        if ((_arguments.get(name) is GDGameLayer)) {
                            return (_arguments.get(name)).gdObject.gdLayerName
                        }
                        if (((_selected < _selection.size()) && JR.objectEquals(name, _selection.get(_selected).gdObject.name))) {
                            return _selection.get(_selected).gdObject.gdLayerName
                        }
                        this.collect(name, _other)
                        return (_other.isEmpty() ? "" : _other.get(0).gdObject.gdLayerName)
                    }
                    return GDInstructionOperands.stringValue(this.number(expression))
                }
                break
            }
            }
        }
        if (_state.eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(_state.eventNumbers.get(expression))
        }
        if (_arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(_arguments.get(expression))
        }
        var name = GDInstructionOperands.path(expression)
        var separator = JR.indexOf(expression, ".".bytes[0])
        if (((((separator > 0) && !expression.startsWith("this.")) && !expression.startsWith("globals.")) && !expression.startsWith("gameGlobals."))) {
            this.collect(JR.substring(expression, 0, separator), _other)
            if (!_other.isEmpty()) {
                var data = this.sourceLayer(_other).gdObject
                var property = JR.substring(expression, JR.i32(separator + 1))
                var arrayStart = JR.indexOf(property, "[".bytes[0])
                if ((((arrayStart > 0) && property.endsWith("]")) && _variables.has(data, JR.substring(property, 0, arrayStart)))) {
                    return this.variableText(data, property)
                }
                if (_variables.has(data, property)) {
                    return this.variableText(data, property)
                }
            }
        }
        var bracket = JR.indexOf(name, "[".bytes[0])
        if ((((bracket > 0) && name.endsWith("]")) && _variables.has(this.owner(name), JR.substring(name, 0, bracket)))) {
            return this.variableText(this.owner(name), name)
        }
        var close = JR.indexOf(name, "].", JR.i32(bracket + 1))
        if (((bracket > 0) && (close > bracket))) {
            var index = JR.d2i(this.number(JR.substring(name, JR.i32(bracket + 1), close)))
            var field = JR.str(JR.str(JR.substring(name, 0, JR.i32(bracket + 1))) + JR.str(index)) + JR.str(JR.substring(name, close))
            if (_state.structureStrings.containsKey(field)) {
                return _state.structureStrings.get(field)
            }
            var childPath = this.structurePath(field)
            var childOwner = this.scope(expression)
            if (_variables.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath)
            }
        }
        var scope = this.scope(expression)
        if (_variables.has(scope, name)) {
            return this.variableText(scope, name)
        }
        var field = JR.indexOf(expression, ".".bytes[0])
        if (((field > 0) && Character.isJavaIdentifierStart(JR.charAt(expression, 0)))) {
            return this.objectText(JR.substring(expression, 0, field), JR.substring(expression, (field + 1)))
        }
        return expression
    }
    

    numericVariable(scope, path) {
        if (((scope == _scene) && _state.sliderNumbers.containsKey(path))) {
            return _state.sliderNumbers.get(path)
        }
        if (!_variables.has(scope, path)) {
            return 0
        }
        var value = _variables.get(scope, path)
        if ((value is Num)) {
            return JR.doubleValue((value))
        }
        if ((value is Boolean)) {
            return (JR.objectEquals(true, value) ? 1 : 0)
        }
        var literal = JR.objectString(value).trim()
        if (literal.isEmpty) {
            return 0
        }
        return JR.parseDouble(literal)
    }
    

    behaviorValue(layer, function, argument) {
        var method = JR.replace(function, "::this.gdUtil.", "::")
        if (method.contains(".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), JR.substring(method, JR.i32(JR.lastIndexOf(method, "::") + 2)))
        }
        if (method.endsWith("::AimingAngle")) {
            return layer.gdObject.turret(JR.substring(method, JR.i32(JR.indexOf(method, ".".bytes[0]) + 1), JR.indexOf(method, "::"))).angle()
        }
        if ((method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY"))) {
            if (_state.fieldPaths.containsKey(layer)) {
                var path = _state.fieldPaths.get(layer)
                return (method.endsWith("IntersectionX") ? path.hitX : path.hitY)
            }
            var field = "__behavior.PathPainter.MarchingSquare" + JR.str(JR.substring(method, JR.i32(JR.indexOf(method, "::") + 2)))
            if (_variables.has(layer.gdObject, field)) {
                return this.numericVariable(layer.gdObject, field)
            }
        }
        Fiber.abort(JR.exception("IllegalArgumentException", "Unknown behavior expression " + JR.str(function)))
    }
    

    groupCenter(group, horizontal) {
        var layers = ArrayList.new()
        this.collect(group.trim(), layers)
        var min = Double.POSITIVE_INFINITY
        var max = Double.NEGATIVE_INFINITY
        for (layer in JR.iterable(layers)) {
            if (layer.isDestroyed()) {
                continue
            }
            min = JR.dmin(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")))
            max = JR.dmax(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")))
        }
        return ((min <= max) ? (((min + max)) * 0.5) : 0)
    }
    

    betweenPositions(coordinates, distance) {
        var third = GDInstructionOperands.operator(coordinates, ",")
        var second = GDInstructionOperands.operator(JR.substring(coordinates, 0, third), ",")
        var first = GDInstructionOperands.operator(JR.substring(coordinates, 0, second), ",")
        var x1 = this.number(JR.substring(coordinates, 0, first))
        var y1 = this.number(JR.substring(coordinates, JR.i32(first + 1), second))
        var x2 = this.number(JR.substring(coordinates, JR.i32(second + 1), third))
        var y2 = this.number(JR.substring(coordinates, JR.i32(third + 1)))
        if (distance) {
            return JR.hypot((x2 - x1), (y2 - y1))
        }
        return ((((y2 - y1)).atan((x2 - x1))) * 180 / Num.pi)
    }
    

    number(value) {
        var expression = GDInstructionOperands.term(value)
        if (expression.isEmpty) {
            return 0
        }
        if ((JR.objectEquals(expression, "gameTickTimeDelayHelper.startTime") || JR.objectEquals(expression, "this.gameTickTimeDelayHelper.startTime"))) {
            return _util.globalsGameTickTimeDelayHelper.startTime
        }
        var jerror0 = Fiber.new {
            return JR.methodReturn(JR.parseDouble(expression))
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "NumberFormatException")) {
                var notLiteral = jcaught0
            } else {
                Fiber.abort(jcaught0)
            }
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        var split = GDInstructionOperands.operator(expression, "+-")
        if ((split < 0)) {
            split = GDInstructionOperands.operator(expression, "*/")
        }
        if ((split > 0)) {
            var left = this.number(JR.substring(expression, 0, split))
            var right = this.number(JR.substring(expression, JR.i32(split + 1)))
            var jswitch3 = JR.charAt(expression, split)
            if (jswitch3 == "+".bytes[0]) {
                    return (left + right)
            } else if (jswitch3 == "-".bytes[0]) {
                    return (left - right)
            } else if (jswitch3 == "*".bytes[0]) {
                    return (left * right)
            } else {
                    return (left / right)
            }
        }
        if (expression.startsWith("-")) {
            return -this.number(JR.substring(expression, 1))
        }
        var open = JR.indexOf(expression, "(".bytes[0])
        if (((open >= 0) && expression.endsWith(")"))) {
            var function = JR.substring(expression, 0, open)
            var arg = JR.substring(expression, JR.i32(open + 1), JR.i32(JR.length(expression) - 1))
            if (function.contains(".Swipe::")) {
                return _state.objectSwipe.measure(function)
            }
            if (function.startsWith("SwipeGesture::")) {
                return _state.swipe.value(function, _state.sceneTime())
            }
            if (true) {
            var axes = null
                    var centerX = null
                    var mouseLayerX = null
                    var centerY = null
                    var mouseLayerY = null
                    var divider = null
                    var lhs = null
                    var rhs = null
                    var weight = null
                    var boundary = null
                    var from = null
                    var last = null
                    var first = null
                    var idExpression = null
                    var touchSeparator = null
                    var touchId = null
                    var moduloComma = null
                    var divisor = null
                    var powerComma = null
                    var pixelComma = null
                    var px = null
                    var py = null
                    var roundSeparator = null
                    var precision = null
                    var stepSeparator = null
                    var limitSeparator = null
                    var floatComma = null
                    var comma = null
                    var angleSeparator = null
                    var axis = null
                    var music = null
                    var splitAt = null
                    var sourceName = null
                    var items = null
                    var sought = null
                    var separator = null
                    var inventoryName = null
                    var itemName = null
                    var dot = null
                    var jswitch4 = function
            var jcase4 = (jswitch4 == "Gamepads::GamepadCount" || jswitch4 == "Gamepads::this.gdUtil.GamepadCount") ? 0 : (jswitch4 == "SpriteMultitouchJoystick::StickAngle" || jswitch4 == "SpriteMultitouchJoystick::this.gdUtil.StickAngle" || jswitch4 == "SpriteMultitouchJoystick::StickForce" || jswitch4 == "SpriteMultitouchJoystick::this.gdUtil.StickForce") ? 1 : (jswitch4 == "Gamepads::StickAngle" || jswitch4 == "Gamepads::this.gdUtil.StickAngle" || jswitch4 == "Gamepads::StickForce" || jswitch4 == "Gamepads::this.gdUtil.StickForce") ? 2 : (jswitch4 == "Gamepads::LastButtonID" || jswitch4 == "Gamepads::this.gdUtil.LastButtonID") ? 3 : (jswitch4 == "Gamepads::AxisValue" || jswitch4 == "Gamepads::this.gdUtil.AxisValue") ? 4 : (jswitch4 == "SettingsDialog::NumberValue" || jswitch4 == "SettingsDialog::this.gdUtil.NumberValue") ? 5 : (jswitch4 == "StrFind") ? 6 : (jswitch4 == "StrLength") ? 7 : (jswitch4 == "DistanceBetweenPositions") ? 8 : (jswitch4 == "DeviceSensors::OrientationAlpha" || jswitch4 == "DeviceSensors::this.gdUtil.OrientationAlpha") ? 9 : (jswitch4 == "DeviceSensors::OrientationBeta" || jswitch4 == "DeviceSensors::this.gdUtil.OrientationBeta") ? 10 : (jswitch4 == "DeviceSensors::OrientationGamma" || jswitch4 == "DeviceSensors::this.gdUtil.OrientationGamma") ? 11 : (jswitch4 == "SaveState::TimeSinceLastSave" || jswitch4 == "SaveState::this.gdUtil.TimeSinceLastSave") ? 12 : (jswitch4 == "SaveState::TimeSinceLastLoad" || jswitch4 == "SaveState::this.gdUtil.TimeSinceLastLoad") ? 13 : (jswitch4 == "ToRad") ? 14 : (jswitch4 == "ToDeg") ? 15 : (jswitch4 == "cos") ? 16 : (jswitch4 == "sign") ? 17 : (jswitch4 == "sin") ? 18 : (jswitch4 == "atan2") ? 19 : (jswitch4 == "AngleBetweenPositions") ? 20 : (jswitch4 == "FindCenterOfObjects::CenterOfObjectsX" || jswitch4 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX" || jswitch4 == "FindCenterOfObjects::CenterOfObjectsY" || jswitch4 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY") ? 21 : (jswitch4 == "DungeonGenerator::RoomID" || jswitch4 == "DungeonGenerator::this.gdUtil.RoomID" || jswitch4 == "DungeonGenerator::NeighborCount" || jswitch4 == "DungeonGenerator::this.gdUtil.NeighborCount") ? 22 : (jswitch4 == "MinesweeperFunctions::NeighborCount" || jswitch4 == "MinesweeperFunctions::this.gdUtil.NeighborCount") ? 23 : (jswitch4 == "Count") ? 24 : (jswitch4 == "" || jswitch4 == "Variable" || jswitch4 == "VariableNumber") ? 25 : (jswitch4 == "GlobalVariable") ? 26 : (jswitch4 == "GetArgumentAsNumber") ? 27 : (jswitch4 == "SceneWindowWidth" || jswitch4 == "CameraWidth") ? 28 : (jswitch4 == "ScreenHeight" || jswitch4 == "SceneWindowHeight" || jswitch4 == "CameraHeight") ? 29 : (jswitch4 == "MouseX" || jswitch4 == "CursorX") ? 30 : (jswitch4 == "MouseY" || jswitch4 == "CursorY") ? 31 : (jswitch4 == "min" || jswitch4 == "max") ? 32 : (jswitch4 == "lerp") ? 33 : (jswitch4 == "clamp") ? 34 : (jswitch4 == "PinchGesture::CurrentCenterX" || jswitch4 == "PinchGesture::this.gdUtil.CurrentCenterX") ? 35 : (jswitch4 == "PinchGesture::CurrentCenterY" || jswitch4 == "PinchGesture::this.gdUtil.CurrentCenterY") ? 36 : (jswitch4 == "StartedTouchOrMouseCount" || jswitch4 == "StartedTouchCount") ? 37 : (jswitch4 == "StartedTouchOrMouseId" || jswitch4 == "StartedTouchId") ? 38 : (jswitch4 == "TouchX" || jswitch4 == "TouchY") ? 39 : (jswitch4 == "ToNumber") ? 40 : (jswitch4 == "sqrt") ? 41 : (jswitch4 == "mod") ? 42 : (jswitch4 == "pow") ? 43 : (jswitch4 == "floor") ? 44 : (jswitch4 == "ReadPixels::this.gdUtil.ReadPixelRed" || jswitch4 == "ReadPixels::this.gdUtil.ReadPixelGreen" || jswitch4 == "ReadPixels::this.gdUtil.ReadPixelBlue" || jswitch4 == "ReadPixels::this.gdUtil.ReadPixelAlpha" || jswitch4 == "ReadPixels::ReadPixelRed" || jswitch4 == "ReadPixels::ReadPixelGreen" || jswitch4 == "ReadPixels::ReadPixelBlue" || jswitch4 == "ReadPixels::ReadPixelAlpha") ? 45 : (jswitch4 == "roundTo") ? 46 : (jswitch4 == "round") ? 47 : (jswitch4 == "ceil") ? 48 : (jswitch4 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX" || jswitch4 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY" || jswitch4 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX" || jswitch4 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY") ? 49 : (jswitch4 == "PlayingCard::Value" || jswitch4 == "PlayingCard::this.gdUtil.Value" || jswitch4 == "PlayingCard::SuiteId" || jswitch4 == "PlayingCard::this.gdUtil.SuiteId") ? 50 : (jswitch4 == "PlayingCard::Count" || jswitch4 == "PlayingCard::this.gdUtil.Count") ? 51 : (jswitch4 == "RectangleMovement::DistanceToClosestEdge" || jswitch4 == "RectangleMovement::this.gdUtil.DistanceToClosestEdge") ? 52 : (jswitch4 == "PlayingCard::MaxValue" || jswitch4 == "PlayingCard::this.gdUtil.MaxValue") ? 53 : (jswitch4 == "CurvedMovement::PathEndX" || jswitch4 == "CurvedMovement::PathEndY" || jswitch4 == "CurvedMovement::this.gdUtil.PathEndX" || jswitch4 == "CurvedMovement::this.gdUtil.PathEndY") ? 54 : (jswitch4 == "XFromAngleAndDistance" || jswitch4 == "YFromAngleAndDistance") ? 55 : (jswitch4 == "Choose::RandomNumber" || jswitch4 == "Choose::this.gdUtil.RandomNumber") ? 56 : (jswitch4 == "RandomWithStep") ? 57 : (jswitch4 == "Noise::Seed" || jswitch4 == "Noise::this.gdUtil.Seed") ? 58 : (jswitch4 == "Noise::Simplex2" || jswitch4 == "Noise::this.gdUtil.Simplex2") ? 59 : (jswitch4 == "Noise::Noise2d" || jswitch4 == "Noise::this.gdUtil.Noise2d") ? 60 : (jswitch4 == "ExtendedMath::Map" || jswitch4 == "ExtendedMath::this.gdUtil.Map") ? 61 : (jswitch4 == "RandomFloat") ? 62 : (jswitch4 == "RandomFloatInRange") ? 63 : (jswitch4 == "RandomInRange") ? 64 : (jswitch4 == "Random") ? 65 : (jswitch4 == "DialogueTree::OptionsCount" || jswitch4 == "DialogueTree::this.gdUtil.OptionsCount") ? 66 : (jswitch4 == "AngleDifference") ? 67 : (jswitch4 == "exp") ? 68 : (jswitch4 == "abs") ? 69 : (jswitch4 == "MousePointerLock::MovementX" || jswitch4 == "MousePointerLock::this.gdUtil.MovementX" || jswitch4 == "MousePointerLock::MovementY" || jswitch4 == "MousePointerLock::this.gdUtil.MovementY") ? 70 : (jswitch4 == "MousePointerLock::TouchSpeedFactor" || jswitch4 == "MousePointerLock::this.gdUtil.TouchSpeedFactor") ? 71 : (jswitch4 == "MousePointerLock::TouchX" || jswitch4 == "MousePointerLock::this.gdUtil.TouchX" || jswitch4 == "MousePointerLock::TouchY" || jswitch4 == "MousePointerLock::this.gdUtil.TouchY") ? 72 : (jswitch4 == "WithThreeJS::this.gdUtil.CameraAngle") ? 73 : (jswitch4 == "TimerElapsedTime") ? 74 : (jswitch4 == "Raycaster3D::IntersectionX" || jswitch4 == "Raycaster3D::this.gdUtil.IntersectionX") ? 75 : (jswitch4 == "Raycaster3D::IntersectionY" || jswitch4 == "Raycaster3D::this.gdUtil.IntersectionY") ? 76 : (jswitch4 == "ColorConversion::Hue" || jswitch4 == "ColorConversion::this.gdUtil.Hue") ? 77 : (jswitch4 == "ColorConversion::Saturation" || jswitch4 == "ColorConversion::this.gdUtil.Saturation") ? 78 : (jswitch4 == "ColorConversion::Lightness" || jswitch4 == "ColorConversion::this.gdUtil.Lightness") ? 79 : (jswitch4 == "LinkTools::CostSum" || jswitch4 == "LinkTools::this.gdUtil.CostSum") ? 80 : (jswitch4 == "FPS::FPS" || jswitch4 == "FPS::PreciseFPS") ? 81 : (jswitch4 == "TimeDelta") ? 82 : (jswitch4 == "SoundChannelVolume" || jswitch4 == "MusicChannelVolume") ? 83 : (jswitch4 == "MusicChannelPlayingOffset") ? 84 : (jswitch4 == "TimeFromStart") ? 85 : (jswitch4 == "TimeScale") ? 86 : (jswitch4 == "LayerTimeScale") ? 87 : (jswitch4 == "Time") ? 88 : (jswitch4 == "CameraZoom") ? 89 : (jswitch4 == "CameraX" || jswitch4 == "CameraCenterX") ? 90 : (jswitch4 == "CameraY" || jswitch4 == "CameraCenterY") ? 91 : (jswitch4 == "CameraRotation" || jswitch4 == "VueRotation" || jswitch4 == "CameraAngle") ? 92 : (jswitch4 == "CameraBorderLeft") ? 93 : (jswitch4 == "CameraBorderTop") ? 94 : (jswitch4 == "CameraBorderRight") ? 95 : (jswitch4 == "CameraBorderBottom") ? 96 : (jswitch4 == "ArrayTools::IndexOf" || jswitch4 == "ArrayTools::this.gdUtil.IndexOf") ? 97 : (jswitch4 == "Inventory::Count" || jswitch4 == "Inventories::ItemCount" || jswitch4 == "Inventories::this.gdUtil.ItemCount" || jswitch4 == "Inventories::ItemCapacity" || jswitch4 == "Inventories::this.gdUtil.ItemCapacity") ? 98 : (jswitch4 == "SceneInstancesCount") ? 99 : (jswitch4 == "PickedInstancesCount") ? 100 : (jswitch4 == "VariableChildCount") ? 101 : (jswitch4 == "GlobalVariableChildCount") ? 102 : 103
            while (true) {
                if (jcase4 <= 0) {
                    return _state.gamepadCount()
                }
                if (jcase4 <= 1) {
                    if (true) {
                        var separator = GDInstructionOperands.operator(arg, ",")
                        if ((separator < 0)) {
                            return 0
                        }
                        return _state.touchStick(JR.d2i(this.number(JR.substring(arg, 0, separator))), this.text(JR.substring(arg, JR.i32(separator + 1))), function.endsWith("StickAngle"))
                    }
                }
                if (jcase4 <= 2) {
                    if (true) {
                        var stickComma = GDInstructionOperands.operator(arg, ",")
                        return _state.stick(JR.d2i(this.number(JR.substring(arg, 0, stickComma))), this.text(JR.substring(arg, JR.i32(stickComma + 1))), function.endsWith("StickAngle"))
                    }
                }
                if (jcase4 <= 3) {
                    return _state.lastButtonId(JR.d2i(this.number(arg)))
                }
                if (jcase4 <= 4) {
                    if (true) {
                        var lastComma = GDInstructionOperands.operator(arg, ",")
                        var firstComma = GDInstructionOperands.operator(JR.substring(arg, 0, lastComma), ",")
                        return _state.axisValue(JR.d2i(this.number(JR.substring(arg, 0, firstComma))), this.text(JR.substring(arg, JR.i32(firstComma + 1), lastComma)), this.text(JR.substring(arg, JR.i32(lastComma + 1))))
                    }
                }
                if (jcase4 <= 5) {
                    return _state.dialogs.number(this.text(arg))
                }
                if (jcase4 <= 6) {
                    if (true) {
                        var separator = GDInstructionOperands.operator(arg, ",")
                        if ((separator < 0)) {
                            return -1
                        }
                        var searched = this.text(JR.substring(arg, 0, separator))
                        return JR.indexOf(searched, this.text(JR.substring(arg, JR.i32(separator + 1))))
                    }
                }
                if (jcase4 <= 7) {
                    return JR.length(this.text(arg))
                }
                if (jcase4 <= 8) {
                    return this.betweenPositions(arg, true)
                }
                if (jcase4 <= 9) {
                    return _state.orientationAlpha()
                }
                if (jcase4 <= 10) {
                    return _state.orientationBeta()
                }
                if (jcase4 <= 11) {
                    return _state.orientationGamma()
                }
                if (jcase4 <= 12) {
                    return _state.saves.elapsed(true, _state.sceneTime())
                }
                if (jcase4 <= 13) {
                    return _state.saves.elapsed(false, _state.sceneTime())
                }
                if (jcase4 <= 14) {
                    return ((this.number(arg)) * Num.pi / 180)
                }
                if (jcase4 <= 15) {
                    return ((this.number(arg)) * 180 / Num.pi)
                }
                if (jcase4 <= 16) {
                    return (this.number(arg)).cos
                }
                if (jcase4 <= 17) {
                    return (this.number(arg)).sign
                }
                if (jcase4 <= 18) {
                    return (this.number(arg)).sin
                }
                if (jcase4 <= 19) {
                    axes = GDInstructionOperands.operator(arg, ",")
                    return (this.number(JR.substring(arg, 0, axes))).atan(this.number(JR.substring(arg, JR.i32(axes + 1))))
                }
                if (jcase4 <= 20) {
                    return this.betweenPositions(arg, false)
                }
                if (jcase4 <= 21) {
                    if (true) {
                        this.collect(GDInstructionOperands.path(arg), _other)
                        var horizontal = function.endsWith("X")
                        var min = Integer.MAX_VALUE
                        var max = Integer.MIN_VALUE
                        for (item in JR.iterable(_other)) {
                            if (!item.isDestroyed()) {
                                min = (min).min((horizontal ? item.getXP() : item.getYP()))
                                max = (max).max((horizontal ? item.getX2() : item.getY2()))
                            }
                        }
                        if ((max < min)) {
                            return ((horizontal ? JR.i32(_state.cameraLeft("") + JR.idiv(_util.SceneWindowWidth(), 2)) : JR.i32(_state.cameraTop("") + JR.idiv(_util.SceneWindowHeight(), 2))))
                        }
                        return (((max + min)) / 2)
                    }
                }
                if (jcase4 <= 22) {
                    this.collect(GDInstructionOperands.path(arg), _other)
                    return (_other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(_other).gdObject, (function.endsWith("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")))
                }
                if (jcase4 <= 23) {
                    this.collect(GDInstructionOperands.path(arg), _other)
                    return (_other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(_other).gdObject, GDInstructionOperands.GRID_NEIGHBORS))
                }
                if (jcase4 <= 24) {
                    return this.countInstances(GDInstructionOperands.path(arg), true)
                }
                if (jcase4 <= 25) {
                    if ((((arg.contains("][") || arg.contains("].")) || arg.contains(".VariableString(")) || arg.contains("[\""))) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg))
                    }
                    return this.number(arg)
                }
                if (jcase4 <= 26) {
                    return this.numericVariable(_game, GDInstructionOperands.path(arg))
                }
                if (jcase4 <= 27) {
                    if (true) {
                        var argument = JR.objectString(_arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)).trim()
                        return (argument.isEmpty ? 0.0 : JR.parseDouble(argument))
                    }
                }
                if (jcase4 <= 28) {
                    return _util.SceneWindowWidth()
                }
                if (jcase4 <= 29) {
                    return _util.SceneWindowHeight()
                }
                if (jcase4 <= 30) {
                    centerX = (_util.SceneWindowWidth() / 2.0)
                    mouseLayerX = this.cameraLayer(arg)
                    return ((_state.projectedOrigin(mouseLayerX, true) + centerX) + (((_util.MouseX() - centerX)) / _state.cameraZoom(mouseLayerX)))
                }
                if (jcase4 <= 31) {
                    centerY = (_util.SceneWindowHeight() / 2.0)
                    mouseLayerY = this.cameraLayer(arg)
                    return ((_state.projectedOrigin(mouseLayerY, false) + centerY) + (((_util.MouseY() - centerY)) / _state.cameraZoom(mouseLayerY)))
                }
                if (jcase4 <= 32) {
                    divider = GDInstructionOperands.operator(arg, ",")
                    lhs = this.number(JR.substring(arg, 0, divider))
                    rhs = this.number(JR.substring(arg, JR.i32(divider + 1)))
                    return (JR.objectEquals("min", function) ? JR.dmin(lhs, rhs) : JR.dmax(lhs, rhs))
                }
                if (jcase4 <= 33) {
                    weight = GDInstructionOperands.operator(arg, ",")
                    boundary = GDInstructionOperands.operator(JR.substring(arg, 0, weight), ",")
                    from = this.number(JR.substring(arg, 0, boundary))
                    return (from + (((this.number(JR.substring(arg, JR.i32(boundary + 1), weight)) - from)) * this.number(JR.substring(arg, JR.i32(weight + 1)))))
                }
                if (jcase4 <= 34) {
                    last = GDInstructionOperands.operator(arg, ",")
                    first = GDInstructionOperands.operator(JR.substring(arg, 0, last), ",")
                    return JR.dmax(this.number(JR.substring(arg, JR.i32(first + 1), last)), JR.dmin(this.number(JR.substring(arg, JR.i32(last + 1))), this.number(JR.substring(arg, 0, first))))
                }
                if (jcase4 <= 35) {
                    return _state.pinchCenter(true, this.text(arg))
                }
                if (jcase4 <= 36) {
                    return _state.pinchCenter(false, this.text(arg))
                }
                if (jcase4 <= 37) {
                    return _state.startedTouches()
                }
                if (jcase4 <= 38) {
                    return _state.startedId(JR.d2i(this.number(arg)))
                }
                if (jcase4 <= 39) {
                    idExpression = arg
                    touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    while ((touchSeparator >= 0)) {
                        idExpression = JR.substring(idExpression, 0, touchSeparator)
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    }
                    touchId = JR.d2i(this.number(idExpression))
                    return _state.touchCoordinate(touchId, JR.objectEquals("TouchX", function))
                }
                if (jcase4 <= 40) {
                    var jerror1 = Fiber.new {
                        return JR.methodReturn(JR.parseDouble(this.text(arg)))
                    }.try()
                    if (jerror1 != null && !JR.isMethodReturn(jerror1)) {
                        var jcaught1 = JR.caught(jerror1)
                        if (JR.isA(jcaught1, "NumberFormatException")) {
                            var invalid = jcaught1
                        return 0
                        } else {
                            Fiber.abort(jcaught1)
                        }
                    }
                    if (JR.isMethodReturn(jerror1)) return jerror1.value
                }
                if (jcase4 <= 41) {
                    return (this.number(arg)).sqrt
                }
                if (jcase4 <= 42) {
                    moduloComma = GDInstructionOperands.operator(arg, ",")
                    divisor = this.number(JR.substring(arg, JR.i32(moduloComma + 1)))
                    return ((divisor == 0) ? 0 : (this.number(JR.substring(arg, 0, moduloComma)) % divisor))
                }
                if (jcase4 <= 43) {
                    powerComma = GDInstructionOperands.operator(arg, ",")
                    return (this.number(JR.substring(arg, 0, powerComma))).pow(this.number(JR.substring(arg, JR.i32(powerComma + 1))))
                }
                if (jcase4 <= 44) {
                    return (this.number(arg)).floor
                }
                if (jcase4 <= 45) {
                    pixelComma = GDInstructionOperands.operator(arg, ",")
                    px = JR.d2i(this.number(JR.substring(arg, 0, pixelComma)))
                    py = JR.d2i(this.number(JR.substring(arg, JR.i32(pixelComma + 1))))
                    return _state.channel(function, px, py)
                }
                if (jcase4 <= 46) {
                    roundSeparator = GDInstructionOperands.operator(arg, ",")
                    precision = (10).pow(this.number(JR.substring(arg, JR.i32(roundSeparator + 1))))
                    return ((((this.number(JR.substring(arg, 0, roundSeparator)) * precision) + 0.5)).floor / precision)
                }
                if (jcase4 <= 47) {
                    return ((this.number(arg) + 0.5)).floor
                }
                if (jcase4 <= 48) {
                    return (this.number(arg)).ceil
                }
                if (jcase4 <= 49) {
                    return this.groupCenter(arg, function.endsWith("X"))
                }
                if (jcase4 <= 50) {
                    return GDInstructionOperands.cardNumber(this.number(arg), JR.replace(JR.substring(function, JR.i32(JR.lastIndexOf(function, "::") + 2)), "this.gdUtil.", ""))
                }
                if (jcase4 <= 51) {
                    return JR.imul(GDInstructionOperands.RANKS_PER_SUIT, GDInstructionOperands.SUITS)
                }
                if (jcase4 <= 52) {
                    if (true) {
                        var edgeSeparator = GDInstructionOperands.operator(arg, ",")
                        if ((edgeSeparator < 0)) {
                            return 0
                        }
                        this.rectangleObjects(JR.substring(arg, 0, edgeSeparator).trim())
                        if (_other.isEmpty()) {
                            return 0
                        }
                        var center = this.sourceLayer(_other)
                        this.rectangleObjects(JR.substring(arg, JR.i32(edgeSeparator + 1)).trim())
                        if (_other.isEmpty()) {
                            return 0
                        }
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(_other))
                    }
                }
                if (jcase4 <= 53) {
                    return JR.i32(GDInstructionOperands.RANKS_PER_SUIT - 1)
                }
                if (jcase4 <= 54) {
                    return _state.curves.endpoint(this.text(arg), function.endsWith("X"))
                }
                if (jcase4 <= 55) {
                    if (true) {
                        var splitAt = GDInstructionOperands.operator(arg, ",")
                        if ((splitAt < 0)) {
                            Fiber.abort(JR.exception("IllegalArgumentException", "Expected angle and distance"))
                        }
                        var radians = ((this.number(JR.substring(arg, 0, splitAt))) * Num.pi / 180)
                        var distance = this.number(JR.substring(arg, JR.i32(splitAt + 1)))
                        return (distance * ((function.startsWith("X") ? (radians).cos : (radians).sin)))
                    }
                }
                if (jcase4 <= 56) {
                    return GDInstructionOperands.parseChoice(this.choose(arg))
                }
                if (jcase4 <= 57) {
                    stepSeparator = GDInstructionOperands.operator(arg, ",")
                    limitSeparator = GDInstructionOperands.operator(JR.substring(arg, 0, stepSeparator), ",")
                    return _util.RandomWithStep(JR.d2i(this.number(JR.substring(arg, 0, limitSeparator))), JR.d2i(this.number(JR.substring(arg, JR.i32(limitSeparator + 1), stepSeparator))), JR.d2i(this.number(JR.substring(arg, JR.i32(stepSeparator + 1)))))
                }
                if (jcase4 <= 58) {
                    return _state.noise.seed()
                }
                if (jcase4 <= 59) {
                    if (true) {
                        var noiseSeparator = GDInstructionOperands.operator(arg, ",")
                        return _state.noise2d("", this.number(JR.substring(arg, 0, noiseSeparator)), this.number(JR.substring(arg, JR.i32(noiseSeparator + 1))))
                    }
                }
                if (jcase4 <= 60) {
                    if (true) {
                        var noiseSecondComma = GDInstructionOperands.operator(arg, ",")
                        var noiseFirstComma = GDInstructionOperands.operator(JR.substring(arg, 0, noiseSecondComma), ",")
                        var generator = this.text(JR.substring(arg, 0, noiseFirstComma))
                        return _state.noise2d(generator, this.number(JR.substring(arg, JR.i32(noiseFirstComma + 1), noiseSecondComma)), this.number(JR.substring(arg, JR.i32(noiseSecondComma + 1))))
                    }
                }
                if (jcase4 <= 61) {
                    if (true) {
                        var numbers = List.filled(5, 0.0)
                        var end = JR.length(arg)
                        if (true) {
                            var index = 4
                            var jfirst = true
                            while (true) {
                                if (!jfirst) {
                                    index = JR.i32(index - 1)
                                }
                                jfirst = false
                                if (!((index >= 0))) break
                            var start = GDInstructionOperands.operator(JR.substring(arg, 0, end), ",")
                            numbers[index] = this.number(JR.substring(arg, JR.i32(start + 1), end))
                            end = start
                            }
                        }
                        if ((numbers[2] == numbers[1])) {
                            return numbers[3]
                        }
                        return (numbers[3] + ((((numbers[0] - numbers[1])) * ((numbers[4] - numbers[3]))) / ((numbers[2] - numbers[1]))))
                    }
                }
                if (jcase4 <= 62) {
                    return _util.RandomFloat(this.number(arg))
                }
                if (jcase4 <= 63) {
                    floatComma = GDInstructionOperands.operator(arg, ",")
                    return _util.RandomFloatInRange(this.number(JR.substring(arg, 0, floatComma)), this.number(JR.substring(arg, JR.i32(floatComma + 1))))
                }
                if (jcase4 <= 64) {
                    comma = GDInstructionOperands.operator(arg, ",")
                    return _util.RandomInRange(JR.d2i(this.number(JR.substring(arg, 0, comma))), JR.d2i(this.number(JR.substring(arg, JR.i32(comma + 1)))))
                }
                if (jcase4 <= 65) {
                    return _util.Random(JR.d2i(this.number(arg)))
                }
                if (jcase4 <= 66) {
                    return _state.dialogue.optionCount()
                }
                if (jcase4 <= 67) {
                    angleSeparator = GDInstructionOperands.operator(arg, ",")
                    return JR.IEEEremainder((this.number(JR.substring(arg, 0, angleSeparator)) - this.number(JR.substring(arg, JR.i32(angleSeparator + 1)))), 360.0)
                }
                if (jcase4 <= 68) {
                    return (this.number(arg)).exp
                }
                if (jcase4 <= 69) {
                    return (this.number(arg)).abs
                }
                if (jcase4 <= 70) {
                    _state.relativePointer.hover(_util.MouseX(), _util.MouseY())
                    return (function.endsWith("MovementX") ? _state.relativePointer.dx : _state.relativePointer.dy)
                }
                if (jcase4 <= 71) {
                    return _state.relativePointer.touchSpeed
                }
                if (jcase4 <= 72) {
                    return _state.touchCoordinate(JR.d2i(this.number(arg)), function.endsWith("TouchX"))
                }
                if (jcase4 <= 73) {
                    axis = this.text(arg)
                    if (JR.objectEquals("X", axis)) {
                        return -JR.IEEEremainder(_state.cameraPitch, 360)
                    }
                    if (JR.objectEquals("Y", axis)) {
                        return JR.IEEEremainder(_state.cameraYaw, 360)
                    }
                    Fiber.abort(JR.exception("UnsupportedOperationException", "Camera axis " + JR.str(axis)))
                }
                if (jcase4 <= 74) {
                    return _state.timerSeconds(this.text(arg))
                }
                if (jcase4 <= 75) {
                    return _state.intersectionX
                }
                if (jcase4 <= 76) {
                    return _state.intersectionY
                }
                if (jcase4 <= 77) {
                    return (GDRecolorizer_Hsl.new(GDInstruction.tintColor(this.text(arg))).hue * 360)
                }
                if (jcase4 <= 78) {
                    return (GDRecolorizer_Hsl.new(GDInstruction.tintColor(this.text(arg))).saturation * 100)
                }
                if (jcase4 <= 79) {
                    return (GDRecolorizer_Hsl.new(GDInstruction.tintColor(this.text(arg))).lightness * 100)
                }
                if (jcase4 <= 80) {
                    this.collect(arg.trim(), _other)
                    if (_other.isEmpty()) {
                        return 0
                    }
                    return this.numericVariable(this.sourceLayer(_other).gdObject, GDLinkedGrid.DISTANCE)
                }
                if (jcase4 <= 81) {
                    return _state.frameRate()
                }
                if (jcase4 <= 82) {
                    return _util.TimeDelta()
                }
                if (jcase4 <= 83) {
                    if (true) {
                        var volumeChannel = ((JR.objectEquals("SoundChannelVolume", function) ? _game.soundChannels : _game.musicChannels)).get(JR.d2i(this.number(arg)))
                        return ((volumeChannel == null) ? 0 : (volumeChannel.volume + volumeChannel.volumeFraction))
                    }
                }
                if (jcase4 <= 84) {
                    music = _game.musicChannels.get(JR.d2i(this.number(arg)))
                    return ((music == null) ? 0 : (music.player.getMediaTime() / 1000000.0))
                }
                if (jcase4 <= 85) {
                    return (_state.sceneTime() * 0.001)
                }
                if (jcase4 <= 86) {
                    return _state.timeScale
                }
                if (jcase4 <= 87) {
                    return _state.layerTimeScale.getOrDefault(this.text(arg), 1.0)
                }
                if (jcase4 <= 88) {
                    return _util.Time(this.text(arg))
                }
                if (jcase4 <= 89) {
                    return _state.cameraZoom(this.cameraLayer(arg))
                }
                if (jcase4 <= 90) {
                    return (_state.cameraLeft(this.cameraLayer(arg)) + (_util.SceneWindowWidth() / 2.0))
                }
                if (jcase4 <= 91) {
                    return (_state.cameraTop(this.cameraLayer(arg)) + (_util.SceneWindowHeight() / 2.0))
                }
                if (jcase4 <= 92) {
                    return _state.cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0)
                }
                if (jcase4 <= 93) {
                    return _state.cameraLeft(this.cameraLayer(arg))
                }
                if (jcase4 <= 94) {
                    return _state.cameraTop(this.cameraLayer(arg))
                }
                if (jcase4 <= 95) {
                    return JR.i32(_state.cameraLeft(this.cameraLayer(arg)) + _util.SceneWindowWidth())
                }
                if (jcase4 <= 96) {
                    return JR.i32(_state.cameraTop(this.cameraLayer(arg)) + _util.SceneWindowHeight())
                }
                if (jcase4 <= 97) {
                    splitAt = GDInstructionOperands.operator(arg, ",")
                    if ((splitAt < 0)) {
                        return -1
                    }
                    sourceName = GDInstructionOperands.path(JR.substring(arg, 0, splitAt).trim())
                    items = _variables.get(this.scope(sourceName), sourceName)
                    if (!JR.className(items).isArray()) {
                        return -1
                    }
                    sought = this.number(JR.substring(arg, JR.i32(splitAt + 1)))
                    if (true) {
                        var at = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                at = JR.i32(at + 1)
                            }
                            jfirst = false
                            if (!((at < Array.getLength(items)))) break
                        var item = Array.get(items, at)
                        if (((item is Num) && (JR.doubleValue((item)) == sought))) {
                            return at
                        }
                        }
                    }
                    return -1
                }
                if (jcase4 <= 98) {
                    separator = GDInstructionOperands.operator(arg, ",")
                    if ((separator < 0)) {
                        return 0
                    }
                    inventoryName = this.text(JR.substring(arg, 0, separator))
                    itemName = this.text(JR.substring(arg, JR.i32(separator + 1)))
                    if (itemName.isEmpty) {
                        return 0
                    }
                    return this.numericVariable(_scene, JR.str(JR.str(JR.str("Inventories." + JR.str(inventoryName)) + ".") + JR.str(itemName)) + JR.str(((function.endsWith("ItemCapacity") ? ".Capacity" : ".Count"))))
                }
                if (jcase4 <= 99) {
                    return this.countInstances(GDInstructionOperands.path(arg), false)
                }
                if (jcase4 <= 100) {
                    return this.countInstances(GDInstructionOperands.path(arg), true)
                }
                if (jcase4 <= 101) {
                    return _variables.count(this.scope(arg), (arg.contains("][") ? this.structurePath(arg) : GDInstructionOperands.path(arg)))
                }
                if (jcase4 <= 102) {
                    return _variables.count(_game, GDInstructionOperands.path(arg))
                }
                if (jcase4 <= 103) {
                    dot = JR.indexOf(function, ".".bytes[0])
                    if ((dot > 0)) {
                        var name = JR.substring(function, 0, dot)
                        var method = JR.substring(function, JR.i32(dot + 1))
                        var layer = null
                        if (((_selected < _selection.size()) && JR.objectEquals(name, _selection.get(_selected).gdObject.name))) {
                            layer = _selection.get(_selected)
                        } else {
                            this.collect(name, _other)
                            if (_other.isEmpty()) {
                                return 0
                            }
                            layer = this.sourceLayer(_other)
                        }
                        var behaviorSeparator = JR.indexOf(method, "::")
                        if ((layer.dialogueBox != GDDialogueBox.EMPTY)) {
                            if (JR.objectEquals(method, "LineCount")) {
                                return layer.dialogueBox.lineCount()
                            }
                            if (JR.objectEquals(method, "CurrentLineIndex")) {
                                return layer.dialogueBox.lineIndex()
                            }
                        }
                        if (((layer.weaponHud != GDWeaponHud.EMPTY) && JR.objectEquals(method, "ActiveSlot"))) {
                            return layer.weaponHud.selected()
                        }
                        if (method.startsWith("FireBullet::")) {
                            var stat = GDInstructionOperands.term(JR.substring(method, JR.length("FireBullet::")))
                            if (JR.objectEquals(stat, "ReloadTimeLeft")) {
                                return JR.dmax(0, (this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") - _state.readObjectTimer(layer, "__FireBullet.ReloadingTimer")))
                            }
                            if ((((JR.objectEquals(stat, "ShotsPerReload") || JR.objectEquals(stat, "ShotsBeforeNextReload")) || JR.objectEquals(stat, "AmmoQuantity")) || JR.objectEquals(stat, "ReloadDuration"))) {
                                return this.numericVariable(layer.gdObject, "__behavior.FireBullet." + JR.str(stat))
                            }
                        }
                        if ((layer.upgradePicker != GDUpgradePicker.EMPTY)) {
                            if ((JR.objectEquals(method, "RerollCount") || JR.objectEquals(method, "this.gdUtil.RerollCount"))) {
                                return layer.upgradePicker.rerolls
                            }
                            if ((JR.objectEquals(method, "CardCount") || JR.objectEquals(method, "this.gdUtil.CardCount"))) {
                                return layer.upgradePicker.count()
                            }
                        }
                        if (method.startsWith("PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if ((((behaviorSeparator > 0) && method.endsWith("Id")) && arg.isEmpty)) {
                            var behavior = JR.substring(method, 0, JR.i32(behaviorSeparator + 2))
                            var property = GDInstructionOperands.term(JR.substring(method, JR.i32(behaviorSeparator + 2)))
                            return this.numericVariable(layer.gdObject, JR.str(behavior) + JR.str(property))
                        }
                        if ((JR.objectEquals(method, "TweenBehavior::Progress") || JR.objectEquals(method, "TweenBehavior::this.gdUtil.Progress"))) {
                            return _state.tweens.progress(layer, this.text(arg), _state.sceneTime())
                        }
                        if (((JR.objectEquals("JoystickAngle", method) || JR.objectEquals("JoystickForce", method)) || JR.objectEquals("StickAngle", method))) {
                            return _state.joystick(layer, !JR.objectEquals("JoystickForce", method))
                        }
                        if ((JR.objectEquals("StickForce", method) && (layer.gdObject is SoftJoystickInterface))) {
                            return _state.joystick(layer, false)
                        }
                        if ((JR.objectEquals(method, "PlatformerObject::MaxSpeed") || JR.objectEquals(method, "PlatformerObject::this.gdUtil.MaxSpeed"))) {
                            return _state.platforms.maximumSpeed(layer)
                        }
                        if (method.startsWith("PlatformerObject::")) {
                            var setting = JR.replace(JR.substring(method, JR.i32(behaviorSeparator + 2)), "this.gdUtil.", "")
                            var jswitch5 = setting
                            if (jswitch5 == "Gravity") {
                                    return _state.platforms.gravity(layer)
                            } else if (jswitch5 == "MaxFallingSpeed") {
                                    return _state.platforms.maxFall(layer)
                            } else if (jswitch5 == "JumpSustainTime") {
                                    return _state.platforms.sustain(layer)
                            } else if (jswitch5 == "JumpSpeed") {
                                    return _state.platforms.jumpSpeed(layer)
                            }
                        }
                        if (method.startsWith("PlatformerEvaluator::")) {
                            var measurement = JR.replace(JR.substring(method, JR.i32(behaviorSeparator + 2)), "this.gdUtil.", "")
                            var jumpSeparator = GDInstructionOperands.operator(arg, ",")
                            if ((JR.objectEquals(measurement, "JumpPeakY") || JR.objectEquals(measurement, "JumpPeakTime"))) {
                                return _state.platforms.evaluateJump(layer, measurement, 0, this.number(arg))
                            }
                            if (((jumpSeparator >= 0) && (((JR.objectEquals(measurement, "JumpY") || JR.objectEquals(measurement, "JumpUpTime")) || JR.objectEquals(measurement, "JumpDownTime"))))) {
                                return _state.platforms.evaluateJump(layer, measurement, this.number(JR.substring(arg, 0, jumpSeparator)), this.number(JR.substring(arg, JR.i32(jumpSeparator + 1))))
                            }
                        }
                        if ((method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed"))) {
                            return _state.platforms.horizontalSpeed(layer)
                        }
                        if ((method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::"))) {
                            var property = JR.replace(JR.substring(method, JR.i32(JR.indexOf(method, "::") + 2)), "this.gdUtil.", "")
                            if (JR.objectEquals(property, "TimeScale")) {
                                return _state.physics().timeScale()
                            }
                            if ((property.contains("Joint") && !JR.objectEquals(property, "JointReactionForce"))) {
                                return _state.physics().jointValue(property, JR.d2i(this.number(arg)))
                            }
                            if (JR.objectEquals(property, "Mass")) {
                                return _state.physics().mass(layer)
                            }
                            if (JR.objectEquals(property, "MassCenterX")) {
                                return _state.physics().massCenter(layer, true)
                            }
                            if (JR.objectEquals(property, "MassCenterY")) {
                                return _state.physics().massCenter(layer, false)
                            }
                            if (JR.objectEquals(property, "LinearVelocityAngle")) {
                                if (!_state.physics().ready()) {
                                    return 0
                                }
                                return (((_state.physics().velocity(layer, false)).atan(_state.physics().velocity(layer, true))) * 180 / Num.pi)
                            }
                            if ((JR.objectEquals(property, "LinearVelocity") || JR.objectEquals(property, "LinearVelocityLength"))) {
                                if (!_state.physics().ready()) {
                                    return 0
                                }
                                return JR.hypot(_state.physics().velocity(layer, true), _state.physics().velocity(layer, false))
                            }
                            if ((JR.objectEquals(property, "LinearVelocityX") || JR.objectEquals(property, "LinearVelocityY"))) {
                                if (_state.physics().ready()) {
                                    return _state.physics().velocity(layer, property.endsWith("X"))
                                }
                            }
                        }
                        if ((method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce"))) {
                            return _state.physics().reactionForce(JR.d2i(this.number(arg)))
                        }
                        if (method.startsWith("RectangleMovement::")) {
                            return layer.rectanglePath.value(JR.replace(JR.substring(method, JR.i32(JR.lastIndexOf(method, ":".bytes[0]) + 1)), "this.gdUtil.", ""))
                        }
                        if ((method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle"))) {
                            return _state.curves.angle(layer)
                        }
                        if ((method.startsWith("SpeedPathMovement::") && method.endsWith("Speed"))) {
                            return _state.curves.speed(layer)
                        }
                        if ((JR.objectEquals("TopDownMovement::Angle", method) || JR.objectEquals("TopDownMovement::this.gdUtil.Angle", method))) {
                            return _state.topDown.angle(layer)
                        }
                        if ((JR.objectEquals(method, "Territory::Completion") || JR.objectEquals(method, "Territory::this.gdUtil.Completion"))) {
                            return layer.field.completion()
                        }
                        if (method.startsWith("MarchingSquaresBehavior::")) {
                            var fieldMethod = GDInstructionOperands.term(JR.substring(method, JR.i32(JR.indexOf(method, "::") + 2)))
                            if (JR.objectEquals("CellWidth", fieldMethod)) {
                                return layer.field.cellWidth()
                            }
                            if (JR.objectEquals("CellHeight", fieldMethod)) {
                                return layer.field.cellHeight()
                            }
                            if (JR.objectEquals("ContourThreshold", fieldMethod)) {
                                return layer.field.threshold()
                            }
                            if (JR.objectEquals("DimensionX", fieldMethod)) {
                                return layer.field.columns()
                            }
                            if (JR.objectEquals("DimensionY", fieldMethod)) {
                                return layer.field.rows()
                            }
                            if ((JR.objectEquals("AreaLeft", fieldMethod) || JR.objectEquals("AreaTop", fieldMethod))) {
                                return 0
                            }
                            if (JR.objectEquals("AreaRight", fieldMethod)) {
                                return layer.field.width()
                            }
                            if (JR.objectEquals("AreaBottom", fieldMethod)) {
                                return layer.field.height()
                            }
                            if (((JR.objectEquals("NormalX", fieldMethod) || JR.objectEquals("NormalY", fieldMethod)) || JR.objectEquals("NormalZ", fieldMethod))) {
                                var normalSeparator = GDInstructionOperands.operator(arg, ",")
                                return layer.field.normal(this.number(JR.substring(arg, 0, normalSeparator)), this.number(JR.substring(arg, JR.i32(normalSeparator + 1))), JR.i32(JR.charAt(fieldMethod, 6) - "X".bytes[0]))
                            }
                            if (JR.objectEquals("FieldValue", fieldMethod)) {
                                var pointComma = GDInstructionOperands.operator(arg, ",")
                                return layer.field.valueAt(this.number(JR.substring(arg, 0, pointComma)), this.number(JR.substring(arg, JR.i32(pointComma + 1))))
                            }
                        }
                        if (((method.contains("::") && !method.startsWith("DraggableSliderControl::")) && !method.startsWith("Physics2::this.gdUtil.LinearVelocity"))) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if ((JR.objectEquals(method, "Charges") || JR.objectEquals(method, "this.gdUtil.Charges"))) {
                            return layer.abilities.charges(this.text(arg))
                        }
                        if (JR.objectEquals(method, "ForceLength")) {
                            return _state.eventForces.speed(layer)
                        }
                        if ((JR.objectEquals(method, "ForceX") || JR.objectEquals(method, "ForceY"))) {
                            return _state.eventForces.component(layer, JR.objectEquals(method, "ForceX"), _state.frameIndex())
                        }
                        if (JR.objectEquals(method, "ForceAngle")) {
                            return _state.eventForces.angle(layer)
                        }
                        if (JR.objectEquals(method, "ObjectTimerElapsedTime")) {
                            return _state.readObjectTimer(layer, this.text(arg))
                        }
                        if (JR.objectEquals(method, "AngleToObject")) {
                            this.collect(arg.trim(), _other)
                            if (_other.isEmpty()) {
                                return 0
                            }
                            var center = this.sourceLayer(_other).gdObject
                            return (((JR.i32(center.CenterY() - layer.gdObject.CenterY())).atan(JR.i32(center.CenterX() - layer.gdObject.CenterX()))) * 180 / Num.pi)
                        }
                        if (JR.objectEquals(method, "AngleToPosition")) {
                            var angleSeparatorForPoint = GDInstructionOperands.operator(arg, ",")
                            return ((((this.number(JR.substring(arg, JR.i32(angleSeparatorForPoint + 1))) - layer.gdObject.CenterY())).atan((this.number(JR.substring(arg, 0, angleSeparatorForPoint)) - layer.gdObject.CenterX()))) * 180 / Num.pi)
                        }
                        if (JR.objectEquals(method, "VariableChildCount")) {
                            return _variables.count(layer.gdObject, GDInstructionOperands.path(arg))
                        }
                        if (JR.objectEquals(method, "Sprite")) {
                            return layer.getIndexedAnimationInterface().getFrame()
                        }
                        if (JR.objectEquals(method, "XOffset")) {
                            return layer.textureOffsetX
                        }
                        if (JR.objectEquals(method, "YOffset")) {
                            return layer.textureOffsetY
                        }
                        if (JR.objectEquals(method, "ClaimedReward")) {
                            return this.numericVariable(layer.gdObject, "ClaimedAmount")
                        }
                        if (JR.objectEquals(method, "ActiveSlot")) {
                            return this.numericVariable(layer.gdObject, "ActiveSlotNum")
                        }
                        if (JR.objectEquals(method, "Variable")) {
                            return this.numericVariable(layer.gdObject, arg)
                        }
                        if (JR.objectEquals("Physics2::this.gdUtil.LinearVelocityX", method)) {
                            return layer.isMovingX()
                        }
                        if (JR.objectEquals("Physics2::this.gdUtil.LinearVelocityY", method)) {
                            return layer.isMovingY()
                        }
                        if (JR.objectEquals("DistanceToPosition", method)) {
                            var distanceComma = GDInstructionOperands.operator(arg, ",")
                            return JR.hypot((this.number(JR.substring(arg, 0, distanceComma)) - layer.gdObject.CenterX()), (this.number(JR.substring(arg, JR.i32(distanceComma + 1))) - layer.gdObject.CenterY()))
                        }
                        if (JR.objectEquals("Distance", method)) {
                            this.collect(arg, _other)
                            if (_other.isEmpty()) {
                                return 0
                            }
                            var target = _other.get(0).gdObject
                            return JR.hypot(JR.i32(target.CenterX() - layer.gdObject.CenterX()), JR.i32(target.CenterY() - layer.gdObject.CenterY()))
                        }
                        if (JR.objectEquals("ChosenLevel", method)) {
                            return layer.selector.chosen
                        }
                        if (JR.objectEquals("ItemLevel", method)) {
                            return layer.shop.level(this.text(arg))
                        }
                        if (JR.objectEquals("Money", method)) {
                            return layer.shop.money(this.text(arg))
                        }
                        if ((JR.objectEquals("Scale::Value", method) || JR.objectEquals("Scale::this.gdUtil.Value", method))) {
                            return layer.gdObject.scaleX
                        }
                        if ((JR.objectEquals("Value", method) || JR.objectEquals("this.gdUtil.Value", method))) {
                            return _state.panelControls.get(layer)
                        }
                        if ((JR.objectEquals("DraggableSliderControl::this.gdUtil.Value", method) || JR.objectEquals("DraggableSliderControl::Value", method))) {
                            return _state.sliderValues.getOrDefault(layer, 0.0)
                        }
                        if (((((JR.objectEquals("PointX", method) || JR.objectEquals("PointY", method))) && _state.hasPhysics()) && _state.physics().hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg))))) {
                            return _state.physics().anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), JR.objectEquals("PointX", method))
                        }
                        if ((JR.objectEquals("PointX", method) || JR.objectEquals("PointY", method))) {
                            var horizontal = JR.objectEquals("PointX", method)
                            var point = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if ((_state.hasOffsetOrigin(layer.gdObject, point) && !_state.platforms.usesLayerBounds(layer))) {
                                return _state.spriteWorldPoint(layer.gdObject, point, horizontal)
                            }
                            var coordinate = _state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? _pointOffsetX : _pointOffsetY))
                            var scale = (horizontal ? layer.gdObject.scaleX : layer.gdObject.scaleY)
                            var offset = JR.roundf(((scale).abs * coordinate))
                            var dimension = (horizontal ? layer.gdObject.width : layer.gdObject.height)
                            return JR.i32(((horizontal ? layer.getXP() : layer.getYP())) + (((scale < 0) ? JR.i32(dimension - offset) : offset)))
                        }
                        return this.expressionProperty(layer.gdObject, method)
                    }
                }
                break
            }
            }
            Fiber.abort(JR.exception("IllegalArgumentException", "Unsupported numeric expression " + JR.str(expression)))
        }
        if (_arguments.containsKey(expression)) {
            return JR.parseDouble(JR.objectString(_arguments.get(expression)))
        }
        if (_state.eventNumbers.containsKey(expression)) {
            return _state.eventNumbers.get(expression)
        }
        var arrayStart = JR.indexOf(expression, "[".bytes[0])
        var arrayEnd = JR.indexOf(expression, "].", JR.i32(arrayStart + 1))
        if ((((arrayStart > 0) && (arrayEnd > arrayStart)) && !_state.structureStrings.isEmpty())) {
            var arrayName = GDInstructionOperands.path(JR.substring(expression, 0, arrayStart))
            var item = JR.d2i(this.number(JR.substring(expression, JR.i32(arrayStart + 1), arrayEnd)))
            var key = JR.str(JR.str(JR.str(arrayName) + JR.chr("[".bytes[0])) + JR.str(item)) + JR.str(JR.substring(expression, arrayEnd))
            if (_state.structureStrings.containsKey(key)) {
                var valueText = _state.structureStrings.get(key)
                return (valueText.isEmpty ? 0 : JR.parseDouble(valueText))
            }
        }
        var dot = JR.indexOf(expression, ".".bytes[0])
        if (((dot > 0) && !expression.startsWith("this."))) {
            this.collect(JR.substring(expression, 0, dot), _other)
            if (!_other.isEmpty()) {
                var owner = this.sourceLayer(_other).gdObject
                var path = JR.substring(expression, JR.i32(dot + 1))
                var bracket = JR.indexOf(path, "[".bytes[0])
                if (((bracket > 0) && path.endsWith("]"))) {
                    var fieldName = JR.substring(path, 0, bracket)
                    if (!_variables.has(owner, fieldName)) {
                        return 0
                    }
                    var array = _variables.get(owner, fieldName)
                    var index = JR.d2i(this.number(JR.substring(path, JR.i32(bracket + 1), JR.i32(JR.length(path) - 1))))
                    if (((!JR.className(array).isArray() || (index < 0)) || (index >= Array.getLength(array)))) {
                        return 0
                    }
                    return JR.parseDouble(JR.objectString(Array.get(array, index)))
                }
                return this.numericVariable(owner, path)
            }
        }
        var bracketStart = JR.indexOf(expression, "[".bytes[0])
        if (((bracketStart > 0) && expression.endsWith("]"))) {
            var container = JR.substring(expression, 0, bracketStart)
            var parent = this.scope(container)
            var field = GDInstructionOperands.path(container)
            if (!_variables.has(parent, field)) {
                return 0
            }
            var values = _variables.get(parent, field)
            if ((!JR.className(values).isArray() && JR.substring(expression, bracketStart).contains("."))) {
                return this.numericVariable(parent, this.structurePath(expression))
            }
            var nested = JR.indexOf(expression, "][", JR.i32(bracketStart + 1))
            if (((nested > 0) && (values is List))) {
                var row = JR.d2i(this.number(JR.substring(expression, JR.i32(bracketStart + 1), nested)))
                var col = JR.d2i(this.number(JR.substring(expression, JR.i32(nested + 2), JR.i32(JR.length(expression) - 1))))
                var rows = values
                if (((((row < 0) || (row >= rows.count)) || (col < 0)) || (col >= rows[row].count))) {
                    return 0
                }
                return JR.parseDouble(rows[row][col])
            }
            var index = JR.d2i(this.number(JR.substring(expression, JR.i32(bracketStart + 1), JR.i32(JR.length(expression) - 1))))
            if (((!JR.className(values).isArray() || (index < 0)) || (index >= Array.getLength(values)))) {
                return 0
            }
            var entry = Array.get(values, index)
            if ((entry == null)) {
                return 0
            }
            if ((entry is Num)) {
                return JR.doubleValue((entry))
            }
            return JR.parseDouble(JR.objectString(entry))
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression))
    }
}

import "../../../../org/allbinary/logic/io/file/FileSystem" for FileSystem
import "../../../../java/lang/reflect/Array" for Array
import "../../../../java/text/NumberFormat" for NumberFormat
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText
import "../../../../org/allbinary/game/layer/SoftJoystickInterface" for SoftJoystickInterface
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Character" for Character
import "../../../../java/lang/Double" for Double
import "../../../../java/lang/Boolean" for Boolean
import "../../../../java/lang/StringBuilder" for StringBuilder
import "./GDDialogueBox" for GDDialogueBox
import "./GDCharacterSelector" for GDCharacterSelector
import "./GDDirectories" for GDDirectories
import "./GDRecolorizer" for GDRecolorizer_Hsl
import "./GDInstruction" for GDInstruction
import "./GDLinkedGrid" for GDLinkedGrid
import "./GDWeaponHud" for GDWeaponHud
import "./GDUpgradePicker" for GDUpgradePicker

class GDInstructionOperands_PositionFilter is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionOperands_PositionFilter" }

  target { _target }
  target=(value) { _target = value }
  horizontal { _horizontal }
  horizontal=(value) { _horizontal = value }
  op { _op }
  op=(value) { _op = value }
  threshold { _threshold }
  threshold=(value) { _threshold = value }
  inverted { _inverted }
  inverted=(value) { _inverted = value }

  initZeroes_GDInstructionOperands_PositionFilter() {
    _target = null
    _horizontal = false
    _op = null
    _threshold = null
    _inverted = false
  }
  initFields_GDInstructionOperands_PositionFilter() {
            
            
            
            
            
  }
        
        construct new(target, horizontal, op, threshold, inverted) {
    initZeroes_GDInstructionOperands_PositionFilter()
        super()
        initFields_GDInstructionOperands_PositionFilter()
            _target = target
            _horizontal = horizontal
            _op = op
            _threshold = threshold
            _inverted = inverted
        }
}

