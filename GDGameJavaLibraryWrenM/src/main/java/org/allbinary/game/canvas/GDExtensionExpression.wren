// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, IllegalStateException, UnsupportedOperationException
import "../../../../org/allbinary/game/layout/GDNode" for GDNode

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
class GDExtensionExpression is GDNode {
  javaClassName { "org.allbinary.game.canvas.GDExtensionExpression" }
  static Frame { GDExtensionExpression_Frame }

  game { _game }
  game=(value) { _game = value }
  registry { _registry }
  registry=(value) { _registry = value }
  names { _names }
  names=(value) { _names = value }
  result { _result }
  result=(value) { _result = value }

  initZeroes_GDExtensionExpression() {
    _game = null
    _registry = null
    _names = null
    _result = null
  }
  initFields_GDExtensionExpression() {
        
        
        
        _result = 0
  }
    
    construct new(id, game, registry, names) {
    initZeroes_GDExtensionExpression()
        super(id)
        initFields_GDExtensionExpression()
        _game = game
        _names = names
        _registry = registry
    }
    

    processExtensionParams(objects, ints, longs, floats) {
        var frame = GDExtensionExpression_Frame.new(GDSceneGlobals.current(), _game, _registry)
        if ((((objects != null) && (objects.count > 0)) && (objects[0] is HashMap))) {
            for (entry in JR.iterable((objects[0]).entrySet())) {
                if ((entry.getValue() is GDGameLayer)) {
                    frame.bind(JR.str(entry.getKey()), entry.getValue())
                }
            }
        }
        if (true) {
            var i = 1
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _names.count))) break
            if ((((objects != null) && (i < objects.count)) && (objects[i] != null))) {
                frame.bind(_names[i], objects[i])
            } else if (((ints != null) && (i < ints.count))) {
                frame.bind(_names[i], ints[i])
            }
            }
        }
        var jerror0 = Fiber.new {
            if ((((objects != null) && (objects.count > 0)) && (objects[0] is List))) {
                for (entry in JR.iterable(objects[0])) {
                    frame.defaultValue(entry[0], entry[1], entry[2])
                }
            }
            this.evaluate(frame)
            _result = (frame.hasReturn ? frame.returned : frame.result)
            return JR.methodReturn(true)
        }.try()
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "Exception")) {
                var problem = jcaught0
            Fiber.abort(JR.exception("IllegalStateException", problem))
            } else {
                Fiber.abort(jcaught0)
            }
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
    

    applyTo(caller, layer, defaults) {
        var args = List.filled(_names.count, null)
        args[0] = defaults
        args[1] = layer
        args[2] = caller.p(1)
        if (true) {
            var i = 3
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < args.count))) break
            var argument = caller.p(JR.i32(i - 1))
            if (this.numericParameter(i)) {
                args[i] = caller.n(JR.i32(i - 1))
            } else {
                args[i] = argument
            }
            }
        }
        this.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
    }
    

    processBehavior(scene, params, types, index, picks, factories) {
        var frame = GDExtensionExpression_Frame.new(scene, _game, _registry)
        var layers = ArrayList.new()
        frame.context = picks
        frame.collect(params[0], layers)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (((index >= 0) && (i != index))) {
                continue
            }
            if ((((picks.count > 0) && !GDExtensionExpression.contains(picks, layer)) && GDExtensionExpression.hasSelection(picks, layers))) {
                continue
            }
            var args = List.filled(_names.count, null)
            args[1] = layer
            if (true) {
                var p = 1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        p = JR.i32(p + 1)
                    }
                    jfirst = false
                    if (!(((p < types.count) && (p < params.count)))) break
                if ((((JR.objectEquals("objectListOrEmptyIfJustDeclared", types[p]) || JR.objectEquals("objectList", types[p]))) && (factories.count > 0))) {
                    args[JR.i32(p + 1)] = factories[0]
                } else if (JR.objectEquals("expression", types[p])) {
                    args[JR.i32(p + 1)] = frame.number(params[p])
                } else {
                    args[JR.i32(p + 1)] = frame.text(params[p])
                }
                }
            }
            if ((((args.count == JR.i32(types.count + 2)) && JR.objectEquals("Value", _names[JR.i32(_names.count - 1)])) && (params.count > types.count))) {
                var valueIndex = (JR.objectEquals("=", params[JR.i32(types.count - 1)]) ? types.count : JR.i32(types.count + 1))
                if ((valueIndex < params.count)) {
                    args[JR.i32(args.count - 1)] = frame.number(params[valueIndex])
                }
            }
            this.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
            }
        }
        return true
    }
    

    static contains(picks, layer) {
        for (picked in JR.iterable(picks)) {
            if ((picked == layer)) {
                return true
            }
        }
        return false
    }
    

    static hasSelection(picks, layers) {
        for (picked in JR.iterable(picks)) {
            if (layers.contains(picked)) {
                return true
            }
        }
        return false
    }
    

    initializeBehavior(layers, behavior, defaults) {
        var variables = GDSceneGlobals.current().instructions.variables
        var initialized = JR.str("__behavior." + JR.str(behavior)) + ".__initialized"
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (variables.has(layer.gdObject, initialized)) {
                continue
            }
            var parameters = [defaults, layer, behavior]
            this.processExtensionParams(parameters, List.filled(3, 0), List.filled(3, 0), List.filled(3, 0.0))
            variables.set(layer.gdObject, initialized, true)
            }
        }
    }
    

    stepBehavior(layers, behavior, defaults) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                continue
            }
            var parameters = [defaults, layer, behavior]
            this.processExtensionParams(parameters, List.filled(3, 0), List.filled(3, 0), List.filled(3, 0.0))
            }
        }
    }
    

    operatorGetter() {
        return ""
    }
    

    numericParameter(position) {
        return false
    }
    

    evaluate(frame) {
        Fiber.abort(JR.exception("UnsupportedOperationException", "Missing expression body"))
    }
    

    getReturnValue() {
        return _result
    }
}

import "../../../../java/lang/reflect/Array" for Array
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Arrays" for Arrays
import "../../../../java/util/HashMap" for HashMap
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../java/lang/Boolean" for Boolean
import "../../../../java/lang/StringBuilder" for StringBuilder
import "./GDSceneGlobals" for GDSceneGlobals
import "./GDInstruction" for GDInstruction
import "./GDExtensionObjectList" for GDExtensionObjectList
import "./GDInstructionOperands" for GDInstructionOperands
import "./GDShadowClones" for GDShadowClones

class GDExtensionExpression_Frame is GDInstructionOperands {
  javaClassName { "org.allbinary.game.canvas.GDExtensionExpression_Frame" }

  static RANKS_PER_SUIT { GDInstructionOperands.RANKS_PER_SUIT }
  static RANKS_PER_SUIT=(v) { GDInstructionOperands.RANKS_PER_SUIT = v }
  static SUITS { GDInstructionOperands.SUITS }
  static SUITS=(v) { GDInstructionOperands.SUITS = v }
  static GRID_NEIGHBORS { GDInstructionOperands.GRID_NEIGHBORS }
  static GRID_NEIGHBORS=(v) { GDInstructionOperands.GRID_NEIGHBORS = v }
  static NO_FILTERS { GDInstructionOperands.NO_FILTERS }
  static NO_FILTERS=(v) { GDInstructionOperands.NO_FILTERS = v }
  groups { _groups }
  groups=(value) { _groups = value }
  factories { _factories }
  factories=(value) { _factories = value }
  iterationCount { _iterationCount }
  iterationCount=(value) { _iterationCount = value }
  result { _result }
  result=(value) { _result = value }
  returned { _returned }
  returned=(value) { _returned = value }
  hasReturn { _hasReturn }
  hasReturn=(value) { _hasReturn = value }
  receiverDeleted { _receiverDeleted }
  receiverDeleted=(value) { _receiverDeleted = value }
  registry { _registry }
  registry=(value) { _registry = value }
  extension { _extension }
  extension=(value) { _extension = value }
  behaviorType { _behaviorType }
  behaviorType=(value) { _behaviorType = value }
  opacity { _opacity }
  opacity=(value) { _opacity = value }
  outlineOpacity { _outlineOpacity }
  outlineOpacity=(value) { _outlineOpacity = value }
  outlineWidth { _outlineWidth }
  outlineWidth=(value) { _outlineWidth = value }
  fillColor { _fillColor }
  fillColor=(value) { _fillColor = value }
  outlineColor { _outlineColor }
  outlineColor=(value) { _outlineColor = value }

  initZeroes_GDExtensionExpression_Frame() {
    _groups = null
    _factories = null
    _iterationCount = 0
    _result = 0.0
    _returned = null
    _hasReturn = false
    _receiverDeleted = false
    _registry = null
    _extension = null
    _behaviorType = null
    _opacity = 0
    _outlineOpacity = 0
    _outlineWidth = 0
    _fillColor = null
    _outlineColor = null
  }
  initFields_GDExtensionExpression_Frame() {
            _groups = HashMap.new()
            _factories = HashMap.new()
            
            
            _returned = 0
            
            
            
            _extension = ""
            _behaviorType = ""
            _opacity = 255
            _outlineOpacity = 255
            
            _fillColor = "255;255;255"
            _outlineColor = "0;0;0"
  }
        

        canContinue() {
            if ((Fn.new {
_iterationCount = JR.i32(_iterationCount + 1)
return _iterationCount
}.call() > 1000000)) {
                Fiber.abort(JR.exception("IllegalStateException", "Extension loop did not finish"))
            }
            return true
        }
        

        repetitions(expression) {
            return (0).max(JR.d2i(this.number(expression)))
        }
        

        indexedPath(path) {
            var start = JR.indexOf(path, "[".bytes[0])
            if ((start < 0)) {
                return path
            }
            var result = StringBuilder.new(JR.substring(path, 0, start))
            while ((start >= 0)) {
                var end = JR.indexOf(path, "]".bytes[0], JR.i32(start + 1))
                if ((end < 0)) {
                    Fiber.abort(JR.exception("IllegalArgumentException", path))
                }
                var key = JR.substring(path, JR.i32(start + 1), end)
                if (key.contains("GetArgumentAsString(")) {
                    result.append(JR.chr(".".bytes[0])).append(this.text(key))
                } else if ((this.arguments.get(key) is String)) {
                    result.append(JR.chr(".".bytes[0])).append(this.arguments.get(key))
                } else {
                    result.append(JR.chr(".".bytes[0])).append(JR.d2i(this.number(key)))
                }
                start = JR.indexOf(path, "[".bytes[0], JR.i32(end + 1))
                result.append(path, JR.i32(end + 1), ((start < 0) ? JR.length(path) : start))
            }
            return JR.objectString(result)
        }
        
        construct new(scene, game, registry) {
    initZeroes_GDExtensionExpression_Frame()
            super(scene, game)
            initFields_GDExtensionExpression_Frame()
            _registry = registry
        }
        

        bind(name, value) {
            var layers = ArrayList.new()
            if ((value is GDExtensionObjectList)) {
                var factory = value
                _factories.put(name, factory)
                this.bind(name, factory.instances)
                return
            }
            if ((value is BasicArrayList)) {
                var group = value
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < group.size()))) break
                    layers.add(group.get(i))
                    }
                }
            } else if ((value is List)) {
                for (layer in JR.iterable(value)) {
                    if ((layer != null)) {
                        layers.add(layer)
                    }
                }
            } else if ((value is GDGameLayer)) {
                layers.add(value)
            } else {
                this.arguments.put(name, value)
                return
            }
            _groups.put(name, layers)
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0))
            }
        }
        

        layers(name) {
            if (!_groups.containsKey(name)) {
                Fiber.abort(JR.exception("IllegalArgumentException", "No object argument " + JR.str(name)))
            }
            return _groups.get(name)
        }
        

        snapshot(name) {
            return ArrayList.new(this.layers(name))
        }
        

        select(name, layer) {
            this.arguments.put(name, layer)
        }
        

        collect(name, list) {
            if (_groups.containsKey(name)) {
                list.clear()
                if ((this.arguments.get(name) is GDGameLayer)) {
                    list.add(this.arguments.get(name))
                }
            } else {
                super.collect(name, list)
            }
        }
        

        countInstances(name, picked) {
            if (_groups.containsKey(name)) {
                return _groups.get(name).size()
            }
            return super.countInstances(name, picked)
        }
        

        childKeys(source) {
            var keys = ArrayList.new()
            var container = this.variables.get(this.scene, source)
            if ((container is JObject && JR.isA(container, "Hashtable"))) {
                for (key in JR.iterable((container).keySet())) {
                    keys.add(JR.str(key))
                }
            } else if (JR.className(container).isArray()) {
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < Array.getLength(container)))) break
                    keys.add(JR.str(i))
                    }
                }
            }
            return keys
        }
        

        bindChild(source, key, keyName, valueName) {
            var container = this.variables.get(this.scene, source)
            var child = ((container is JObject && JR.isA(container, "Hashtable")) ? (container).get(key) : Array.get(container, JR.parseInt(key, 10)))
            if (!keyName.isEmpty) {
                this.arguments.put(keyName, key)
            }
            if (!valueName.isEmpty) {
                this.arguments.put(valueName, child)
            }
        }
        

        animateClones() {
            var source = this.target("Object")
            if (source.isDestroyed()) {
                return
            }
            var shadows = this.state.shadows.get(source)
            if ((shadows == null)) {
                shadows = GDShadowClones.new(source)
                this.state.shadows.put(source, shadows)
            }
            shadows.animate(this.state, _factories.get("Clone"), JR.d2i(this.number("ClonesCount")), JR.d2i(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), JR.objectEquals(true, this.behaviorField("MatchScaleX")), JR.objectEquals(true, this.behaviorField("MatchScaleY")), JR.objectEquals(true, this.behaviorField("MatchAngle")), JR.objectEquals(true, this.behaviorField("MatchAnimation")), JR.objectEquals(true, this.behaviorField("MatchAnimationFrame")), JR.objectEquals(true, this.behaviorField("MatchHorizontalFlip")), JR.objectEquals(true, this.behaviorField("MatchVerticalFlip")))
        }
        

        snapPointyGrid() {
            var width = this.number("CellWidth")
            var height = this.number("CellHeight")
            if (((width <= 0) || (height <= 0))) {
                return
            }
            var offsetX = this.number("OffsetX")
            var offsetY = this.number("OffsetY")
            for (layer in JR.iterable(this.layers("Object"))) {
                var z = ((((layer.gdObject.Y() - offsetY)) * 4) / ((3 * height)))
                var x = ((((layer.gdObject.X() - offsetX)) / width) - (0.5 * z))
                var y = (-x - z)
                var column = ((x + 0.5)).floor
                var row = ((z + 0.5)).floor
                var diagonal = ((y + 0.5)).floor
                var dx = ((column - x)).abs
                var dy = ((diagonal - y)).abs
                var dz = ((row - z)).abs
                if (((dx > dy) && (dx > dz))) {
                    column = (-diagonal - row)
                } else if ((dy <= dz)) {
                    row = (-column - diagonal)
                }
                var px = JR.i32(JR.round(((((column + (row * 0.5))) * width) + offsetX)))
                var py = JR.i32(JR.round((((row * 0.75) * height) + offsetY)))
                layer.setPosition(px, py, layer.getZP())
                layer.updateGDObject(0)
            }
        }
        

        setNoiseFrequency() {
            var name = JR.str(JR.str(_extension) + "/") + JR.str(this.arguments.get("Name"))
            this.state.noiseFrequencies.put(name, JR.parseDouble(JR.str(this.arguments.get("Frequency"))))
        }
        

        readNoiseFrequency() {
            var name = JR.str(JR.str(_extension) + "/") + JR.str(this.arguments.get("Name"))
            _result = this.state.noiseFrequencies.getOrDefault(name, 0.0)
        }
        

        assign(path, op, source) {
            this.assign(this.scene, this.indexedPath(path), op, source)
        }
        

        assign(owner, path, op, source) {
            var right = this.number(source)
            if (JR.objectEquals("=", op)) {
                this.variables.set(owner, path, right)
                return
            }
            var left = (this.variables.has(owner, path) ? JR.doubleValue((this.variables.get(owner, path))) : 0)
            var jswitch0 = op
            if (jswitch0 == "+") {
                    this.variables.set(owner, path, (left + right))
                    
            } else if (jswitch0 == "-") {
                    this.variables.set(owner, path, (left - right))
                    
            } else if (jswitch0 == "*") {
                    this.variables.set(owner, path, (left * right))
                    
            } else if (jswitch0 == "/") {
                    this.variables.set(owner, path, (left / right))
                    
            } else {
                    Fiber.abort(JR.exception("IllegalArgumentException", "Assignment " + JR.str(op)))
            }
        }
        

        firstStep(event) {
            var layer = this.target("Object")
            var key = this.propertyPath(JR.str(this.arguments.get("Behavior")), "firstStep" + JR.str(event))
            if (this.variables.has(layer.gdObject, key)) {
                return false
            }
            this.variables.set(layer.gdObject, key, true)
            return true
        }
        

        timerSeconds(params) {
            return this.state.objectSeconds(this.target(params[0]), this.text(params[1]))
        }
        

        dispatch(type, parameters) {
            var function = this.game.extensionNode(JR.str(JR.replace(type, "::", "__")) + "GDNode", _registry)
            var callerSlot = ((((function is GDExtensionExpression) && (JR.indexOf(type, "::") == JR.lastIndexOf(type, "::"))) && (parameters.count > (function).names.count)) && (this.arguments.get(parameters[0]) is GDGameLayer))
            var start = (((parameters.count > 0) && ((parameters[0].isEmpty || callerSlot))) ? 1 : 0)
            var args = List.filled(JR.i32(parameters.count + 1), null)
            if (true) {
                var i = start
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < parameters.count))) break
                var token = parameters[i]
                var dot = JR.indexOf(token, ".".bytes[0])
                if (_factories.containsKey(token)) {
                    args[JR.i32(JR.i32(i - start) + 1)] = _factories.get(token)
                } else if (((dot > 0) && (this.arguments.get(JR.substring(token, 0, dot)) is JObject && JR.isA(this.arguments.get(JR.substring(token, 0, dot)), "Hashtable")))) {
                    args[JR.i32(JR.i32(i - start) + 1)] = this.variables.get(this.arguments.get(JR.substring(token, 0, dot)), JR.substring(token, JR.i32(dot + 1)))
                } else if (this.arguments.containsKey(token)) {
                    args[JR.i32(JR.i32(i - start) + 1)] = this.arguments.get(token)
                } else if ((((function is GDExtensionExpression) && (function).numericParameter(JR.i32(JR.i32(i - start) + 1))) && !token.isEmpty)) {
                    args[JR.i32(JR.i32(i - start) + 1)] = this.number(token)
                } else if (token.contains("::")) {
                    args[JR.i32(JR.i32(i - start) + 1)] = this.property(JR.replace(token, "::this.gdUtil.", "::"))
                } else {
                    args[JR.i32(JR.i32(i - start) + 1)] = this.text(token)
                }
                }
            }
            if ((function is GDExtensionExpression)) {
                var action = function
                var getterName = action.operatorGetter()
                if (((!getterName.isEmpty && (args.count > 2)) && (parameters.count >= JR.i32(start + 2)))) {
                    var operator = parameters[start]
                    var operand = this.number(parameters[JR.i32(start + 1)])
                    var target = JR.i32(action.names.count - 1)
                    JR.arraycopy(args, 3, args, 1, JR.i32(target - 1))
                    var value = operand
                    if (!JR.objectEquals("=", operator)) {
                        var getter = this.game.extensionNode(getterName, _registry)
                        getter.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
                        var previous = JR.doubleValue((getter.getReturnValue()))
                        var jswitch1 = operator
                        if (jswitch1 == "+") {
                                value = (previous + operand)
                                
                        } else if (jswitch1 == "-") {
                                value = (previous - operand)
                                
                        } else if (jswitch1 == "*") {
                                value = (previous * operand)
                                
                        } else if (jswitch1 == "/") {
                                value = (previous / operand)
                                
                        } else {
                                Fiber.abort(JR.exception("IllegalArgumentException", "Unsupported operator " + JR.str(operator)))
                        }
                    }
                    args[target] = value
                }
            }
            function.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
            return function.getReturnValue()
        }
        

        condition(type, inverted, parameters) {
            if (_receiverDeleted) {
                return false
            }
            if (type.startsWith("PlayingCard::PlayingCard::Check")) {
                return (inverted != this.checkCard(this.target(parameters[0]), type, JR.str(this.arguments.getOrDefault(parameters[1], parameters[1])), parameters[2]))
            }
            if (JR.objectEquals("GlobalVolume", type)) {
                return (inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters[1], this.number(parameters[2])))
            }
            if ((JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", type) || JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", type))) {
                return (inverted != this.state.justSwitched(this.target(parameters[0]), type.endsWith("BeenChecked")))
            }
            if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", type)) {
                var button = this.target(parameters[0])
                return (inverted != ((button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()))))
            }
            if (JR.objectEquals("ObjectTimer", type)) {
                return (inverted != ((this.timerSeconds(parameters) > this.number(parameters[2]))))
            }
            if (JR.objectEquals("CompareObjectTimer", type)) {
                return (inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2], this.number(parameters[3])))
            }
            if (true) {
            var layer = null
                    var path = null
                    var current = null
                    var numericText = null
                    var number = null
                    var argument = null
                    var dx = null
                    var dy = null
                    var flag = null
                    var position = null
                    var jswitch2 = type
            if (jswitch2 == "VarGlobal") {
                    return (inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters[0])), parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "NumberVariable" || jswitch2 == "BuiltinCommonInstructions::CompareNumbers") {
                    return (inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "BehaviorActivated") {
                    return (inverted != this.state.enabled(this.target(parameters[0]), JR.str(this.arguments.getOrDefault(parameters[1], parameters[1]))))
            } else if (jswitch2 == "Speed" || jswitch2 == "Vitesse") {
                    return (inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters[0])), parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "MouseButtonPressed") {
                    return (inverted != this.state.pointerDown())
            } else if (jswitch2 == "IsCursorOnObject") {
                    return (inverted != this.state.hovered(this.target(parameters[0]), this.util.MouseX(), this.util.MouseY()))
            } else if (jswitch2 == "CompareObjectText" || jswitch2 == "TextObject::String") {
                    return (inverted != GDInstructionOperands.compare(JR.compareTo(this.target(parameters[0]).Text(), this.text(parameters[2])), parameters[1], 0))
            } else if (jswitch2 == "VarObjet") {
                    layer = this.target(parameters[0])
                    path = this.indexedPath(parameters[1])
                    current = (this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : 0)
                    numericText = JR.str(current).trim()
                    number = (numericText.isEmpty ? 0 : JR.parseDouble(numericText))
                    return (inverted != GDInstructionOperands.compare(number, parameters[2], this.number(parameters[3])))
            } else if (jswitch2 == "VariableChildExists2") {
                    if (this.arguments.containsKey(parameters[0])) {
                        return (inverted != this.variables.has(this.arguments.get(parameters[0]), this.text(parameters[1])))
                    }
                    
            } else if (jswitch2 == "BooleanVariable") {
                    if (parameters[0].contains("[")) {
                        return (inverted != ((JR.objectEquals(true, this.variables.get(this.scene, this.indexedPath(parameters[0]))) == this.truth(parameters[1]))))
                    }
                    if (this.arguments.containsKey(parameters[0])) {
                        return (inverted != ((this.truth(JR.str(this.arguments.get(parameters[0]))) == this.truth(parameters[1]))))
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        return (inverted != ((JR.objectEquals(true, this.behaviorField(parameters[0])) == this.truth(parameters[1]))))
                    }
                    
            } else if (jswitch2 == "StringVariable") {
                    if ((this.arguments.containsKey(parameters[0]) || this.hasBehaviorField(parameters[0]))) {
                        var source = (this.arguments.containsKey(parameters[0]) ? this.arguments.get(parameters[0]) : this.behaviorField(parameters[0]))
                        return (inverted != GDInstructionOperands.compare(JR.compareTo(JR.str(source), this.text(parameters[2])), parameters[1], 0))
                    }
                    
            } else if (jswitch2 == "CompareArgumentAsString") {
                    argument = JR.str(this.arguments.getOrDefault(this.text(parameters[0]), ""))
                    return (inverted != GDInstructionOperands.compare(JR.compareTo(argument, this.text(parameters[2])), parameters[1], 0))
            } else if (jswitch2 == "TiledSpriteObject::Opacity") {
                    return (inverted != GDInstructionOperands.compare(this.target(parameters[0]).gdObject.opacity, parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "SceneVariableAsBoolean") {
                    return (inverted != ((JR.objectEquals(true, this.variables.get(this.scene, parameters[0])) == this.truth(parameters[1]))))
            } else if (jswitch2 == "DepartScene") {
                    return (inverted != this.state.sceneStarted)
            } else if (jswitch2 == "KeyFromTextPressed") {
                    return (inverted != this.state.held(this.text(parameters[1])))
            } else if (jswitch2 == "KeyFromTextReleased") {
                    return (inverted != this.state.justReleased(this.text(parameters[1])))
            } else if (jswitch2 == "CollisionNP") {
                    return (inverted != this.collides(parameters[0], parameters[1]))
            } else if (jswitch2 == "FlippableCapability::FlippableBehavior::FlippedY" || jswitch2 == "FlippedY") {
                    return (inverted != ((this.target(parameters[0]).gdObject.scaleY < 0)))
            } else if (jswitch2 == "FlippableCapability::FlippableBehavior::FlippedX" || jswitch2 == "FlippedX") {
                    return (inverted != ((this.target(parameters[0]).gdObject.scaleX < 0)))
            } else if (jswitch2 == "Distance") {
                    dx = (this.number(JR.str(parameters[0]) + ".CenterX()") - this.number(JR.str(parameters[1]) + ".CenterX()"))
                    dy = (this.number(JR.str(parameters[0]) + ".CenterY()") - this.number(JR.str(parameters[1]) + ".CenterY()"))
                    return (inverted != ((JR.hypot(dx, dy) <= this.number(parameters[2]))))
            } else if (jswitch2 == "ObjectVariableAsBoolean") {
                    flag = this.variables.get(this.target(parameters[0]).gdObject, parameters[1])
                    return (inverted != ((JR.objectEquals(true, flag) == this.truth(parameters[2]))))
            } else if (jswitch2 == "PosX" || jswitch2 == "PosY") {
                    position = this.number(JR.str(JR.str(JR.str(parameters[0]) + ".") + JR.str(JR.substring(type, 3))) + "()")
                    return (inverted != GDInstructionOperands.compare(position, parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "BoundingBoxCenterX" || jswitch2 == "BoundingBoxLeft" || jswitch2 == "BoundingBoxRight" || jswitch2 == "BoundingBoxCenterY" || jswitch2 == "BoundingBoxTop" || jswitch2 == "BoundingBoxBottom") {
                    return (inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]).gdObject, type), parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "PickedInstancesCount") {
                    return (inverted != GDInstructionOperands.compare(this.layers(parameters[0]).size(), parameters[1], this.number(parameters[2])))
            } else if (jswitch2 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") {
                    return (inverted != this.scene.instructions.platforms.moving(this.target(parameters[0])))
            } else if (jswitch2 == "PlatformBehavior::CanJump") {
                    return (inverted != this.state.platforms.canJump(this.target(parameters[0])))
            } else if (jswitch2 == "PlatformBehavior::IsJumping") {
                    return (inverted != this.state.platforms.jumping(this.target(parameters[0])))
            } else if (jswitch2 == "GetArgumentAsBoolean") {
                    return (inverted != this.truth(JR.str(this.arguments.get(GDInstructionOperands.unquote(parameters[0])))))
            } else {
                    
            }
            }
            if (JR.objectEquals(type, "LayerVisible")) {
                var layer = this.target("Object")
                return (inverted != ((layer.isVisible() && JR.objectEquals(layer.gdObject.gdLayerName, this.text(parameters[1])))))
            }
            if (JR.objectEquals(type, "Visible")) {
                return (inverted != this.target(parameters[0]).isVisible())
            }
            if ((JR.objectEquals(type, "SourisX") || JR.objectEquals(type, "SourisY"))) {
                var layer = this.text(parameters[3])
                var coordinate = (JR.objectEquals(type, "SourisX") ? JR.i32(this.util.MouseX() + this.state.cameraLeft(layer)) : JR.i32(this.util.MouseY() + this.state.cameraTop(layer)))
                return (inverted != GDInstructionOperands.compare(coordinate, parameters[1], this.number(parameters[2])))
            }
            if (JR.objectEquals(type, "SourisBouton")) {
                return (inverted != this.state.touchStarted)
            }
            if (JR.objectEquals(type, "Egal")) {
                return (inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2])))
            }
            var property = JR.lastIndexOf(type, "::Property")
            if ((property > 0)) {
                var name = this.propertyPath(JR.str(this.arguments.get(parameters[1])), JR.substring(type, JR.i32(property + 10)))
                var value = this.variables.get(this.target(parameters[0]).gdObject, name)
                if ((parameters.count == 2)) {
                    return (inverted != JR.objectEquals(true, value))
                }
                if ((value is String)) {
                    return (inverted != GDInstructionOperands.compare(JR.compareTo((value), this.text(parameters[3])), parameters[2], 0))
                }
                return (inverted != GDInstructionOperands.compare(JR.doubleValue((value)), parameters[2], this.number(parameters[3])))
            }
            if (type.startsWith(JR.str(_extension) + "::")) {
                return (inverted != JR.objectEquals(true, this.dispatch(type, parameters)))
            }
            if (JR.objectEquals("VarScene", type)) {
                if (parameters[0].endsWith("]")) {
                    return (inverted != GDInstructionOperands.compare(this.number(parameters[0]), parameters[1], this.number(parameters[2])))
                }
                var path = this.indexedPath(parameters[0])
                var left = (this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : 0)
                return (inverted != GDInstructionOperands.compare(JR.doubleValue((left)), parameters[1], this.number(parameters[2])))
            }
            if (JR.objectEquals("Angle", type)) {
                var layer = this.arguments.get(parameters[0])
                return (inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters[1], this.number(parameters[2])))
            }
            var instruction = GDInstruction.new(this.scene, this.game, List.filled(0, null), type, inverted, parameters)
            instruction.arguments.putAll(this.arguments)
            return instruction.execute()
        }
        

        truth(value) {
            return ((JR.equalsIgnoreCase("true", value) || JR.equalsIgnoreCase("yes", value)) || JR.objectEquals("1", value))
        }
        

        overlap(a, b) {
            return (((((a != b) && (a.gdObject.X() < b.gdObject.X2())) && (a.gdObject.X2() > b.gdObject.X())) && (a.gdObject.Y() < b.gdObject.Y2())) && (a.gdObject.Y2() > b.gdObject.Y()))
        }
        

        collides(first, second) {
            if (!this.arguments.containsKey(first)) {
                return false
            }
            var a = this.target(first)
            for (b in JR.iterable(this.layers(second))) {
                if (this.overlap(a, b)) {
                    return true
                }
            }
            return false
        }
        

        separate(a, b) {
            if (!this.overlap(a, b)) {
                return
            }
            var left = JR.i32(b.gdObject.X() - a.gdObject.X2())
            var right = JR.i32(b.gdObject.X2() - a.gdObject.X())
            var top = JR.i32(b.gdObject.Y() - a.gdObject.Y2())
            var bottom = JR.i32(b.gdObject.Y2() - a.gdObject.Y())
            var dx = ((JR.i32((left).abs) < JR.i32((right).abs)) ? left : right)
            var dy = ((JR.i32((top).abs) < JR.i32((bottom).abs)) ? top : bottom)
            var horizontal = (JR.i32((dx).abs) < JR.i32((dy).abs))
            a.setPosition(JR.i32(a.gdObject.X() + ((horizontal ? dx : 0))), JR.i32(a.gdObject.Y() + ((horizontal ? 0 : dy))), a.getZP())
            a.updateGDObject(0)
        }
        

        target(name) {
            var value = this.arguments.get(name)
            if (!((value is GDGameLayer))) {
                Fiber.abort(JR.exception("IllegalArgumentException", "Missing object " + JR.str(name)))
            }
            return value
        }
        

        propertyPath(behavior, property) {
            return JR.str(JR.str("__behavior." + JR.str(behavior)) + ".") + JR.str(property)
        }
        

        defaultValue(key, type, value) {
            var path = this.propertyPath(JR.str(this.arguments.get("Behavior")), key)
            var owner = this.target("Object")
            if (!this.variables.has(owner.gdObject, path)) {
                var initial = null
                if (JR.objectEquals(type, "Number")) {
                    initial = (value.isEmpty ? 0.0 : JR.parseDouble(JR.replace(value, ",".bytes[0], ".".bytes[0])))
                } else if (JR.objectEquals(type, "Boolean")) {
                    initial = (value == "true")
                } else {
                    initial = value
                }
                this.variables.set(owner.gdObject, path, initial)
            }
        }
        

        fieldPath(key) {
            return this.propertyPath(JR.str(this.arguments.get("Behavior")), key)
        }
        

        hasBehaviorField(key) {
            return ((this.arguments.containsKey("Behavior") && (this.arguments.get("Object") is GDGameLayer)) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key)))
        }
        

        behaviorField(key) {
            return this.variables.get(this.target("Object").gdObject, this.fieldPath(key))
        }
        

        text(value) {
            var expression = value.trim()
            if ((!this.arguments.containsKey(expression) && this.hasBehaviorField(expression))) {
                var field = this.behaviorField(expression)
                if ((field is String)) {
                    return field
                }
            }
            var dot = JR.indexOf(expression, ".".bytes[0])
            var separator = JR.indexOf(expression, "::")
            if ((((((((dot > 0) && (separator > dot)) && expression.endsWith("()")) && (JR.indexOf(expression, "(".bytes[0]) == JR.i32(JR.length(expression) - 2))) && (this.arguments.get(JR.substring(expression, 0, dot)) is GDGameLayer)) && (JR.indexOf(expression, " ".bytes[0]) < 0)) && (JR.indexOf(expression, "+".bytes[0]) < 0))) {
                return JR.str(this.property(JR.replace(expression, "::this.gdUtil.", "::")))
            }
            return super.text(value)
        }
        

        property(expression) {
            var dot = JR.indexOf(expression, ".".bytes[0])
            var marker = JR.indexOf(expression, "::")
            var name = JR.substring(expression, JR.i32(dot + 1), marker)
            var behavior = JR.str(this.arguments.getOrDefault(name, name))
            var owner = this.target(JR.substring(expression, 0, dot))
            var member = JR.substring(expression, JR.i32(marker + 2), JR.i32(JR.length(expression) - 2))
            if ((JR.objectEquals("PlayingCard", behavior) || ((JR.objectEquals("Behavior", name) && JR.objectEquals("PlayingCard", _behaviorType))))) {
                if (((JR.objectEquals("Value", member) || JR.objectEquals("SuiteId", member)) || JR.objectEquals("Id", member))) {
                    return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member)
                }
            }
            if (JR.objectEquals(member, "MaxSpeed")) {
                return this.state.platforms.maximumSpeed(owner)
            }
            if (member.startsWith("Property")) {
                return this.variables.get(owner.gdObject, this.propertyPath(behavior, JR.substring(member, 8)))
            }
            var type = ((JR.objectEquals("Behavior", name) && !_behaviorType.isEmpty) ? _behaviorType : behavior)
            var node = this.game.extensionNode(JR.str(JR.str(JR.str(JR.str(JR.str(_extension) + "__") + JR.str(type)) + "__") + JR.str(member)) + "GDNode", _registry)
            node.processExtensionParams([this, owner, behavior], List.filled(3, 0), List.filled(3, 0), List.filled(3, 0.0))
            return node.getReturnValue()
        }
        

        number(source) {
            var expression = JR.replace(JR.replace(source.trim(), "::this.gdUtil.", "::"), "this.gdUtil.", "")
            if (expression.startsWith("PlayingCard::")) {
                return super.number(expression)
            }
            if ((this.hasBehaviorField(expression) && (this.behaviorField(expression) is Num))) {
                return JR.doubleValue((this.behaviorField(expression)))
            }
            if (expression.startsWith("Inventories[")) {
                return super.number(this.structurePath(expression))
            }
            if ((expression.startsWith("round(") && expression.endsWith(")"))) {
                return JR.round(this.number(JR.substring(expression, 6, JR.i32(JR.length(expression) - 1))))
            }
            if ((expression.startsWith("RandomFloatInRange(") && expression.endsWith(")"))) {
                var args = JR.substring(expression, 19, JR.i32(JR.length(expression) - 1))
                var split = GDInstructionOperands.operator(args, ",")
                return this.util.RandomFloatInRange(this.number(JR.substring(args, 0, split)), this.number(JR.substring(args, JR.i32(split + 1))))
            }
            if ((expression.startsWith("max(") && expression.endsWith(")"))) {
                var args = JR.substring(expression, 4, JR.i32(JR.length(expression) - 1))
                var split = GDInstructionOperands.operator(args, ",")
                return JR.dmax(this.number(JR.substring(args, 0, split)), this.number(JR.substring(args, JR.i32(split + 1))))
            }
            var dot = JR.indexOf(expression, ".".bytes[0])
            if ((((((((((dot > 0) && (JR.indexOf(expression, "::") > dot)) && (this.arguments.get(JR.substring(expression, 0, dot)) is GDGameLayer)) && expression.endsWith("()")) && (JR.indexOf(expression, "(".bytes[0]) == JR.i32(JR.length(expression) - 2))) && (JR.indexOf(expression, "*".bytes[0]) < 0)) && (JR.indexOf(expression, "/".bytes[0]) < 0)) && (JR.indexOf(expression, "+".bytes[0]) < 0)) && (JR.indexOf(expression, "-".bytes[0]) < 0))) {
                return JR.doubleValue((this.property(expression)))
            }
            return super.number(expression)
        }
        

        paintColor(drawing, color, alpha) {
            var first = JR.indexOf(color, ";".bytes[0])
            var last = JR.lastIndexOf(color, ";".bytes[0])
            var rgb = JR.i32(JR.i32(JR.imul(JR.parseInt(JR.substring(color, 0, first), 10), 65536) + JR.imul(JR.parseInt(JR.substring(color, JR.i32(first + 1), last), 10), 256)) + JR.parseInt(JR.substring(color, JR.i32(last + 1)), 10))
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(JR.shl(alpha, 24), rgb))
        }
        

        draw(kind, args) {
            var drawing = this.target(args[0]).primitiveDrawing
            if (true) {
            var x = null
                    var y = null
                    var right = null
                    var bottom = null
                    var border = null
                    var cx = null
                    var cy = null
                    var radius = null
                    var jswitch3 = kind
            if (jswitch3 == "FillOpacity") {
                    _opacity = JR.d2i(this.number(args[2]))
                    return
            } else if (jswitch3 == "OutlineOpacity") {
                    _outlineOpacity = JR.d2i(this.number(args[2]))
                    return
            } else if (jswitch3 == "OutlineSize") {
                    _outlineWidth = JR.d2i(this.number(args[2]))
                    return
            } else if (jswitch3 == "FillColor") {
                    _fillColor = this.color(args[1])
                    return
            } else if (jswitch3 == "OutlineColor") {
                    _outlineColor = this.color(args[1])
                    return
            } else if (jswitch3 == "Rectangle") {
                    x = JR.d2i(this.number(args[1]))
                    y = JR.d2i(this.number(args[2]))
                    right = JR.d2i(this.number(args[3]))
                    bottom = JR.d2i(this.number(args[4]))
                    border = _outlineWidth
                    if ((border > 0)) {
                        this.paintColor(drawing, _outlineColor, _outlineOpacity)
                        drawing.addFillRectangle(x, y, right, bottom)
                    }
                    this.paintColor(drawing, _fillColor, _opacity)
                    drawing.addFillRectangle(JR.i32(x + border), JR.i32(y + border), JR.i32(right - border), JR.i32(bottom - border))
                    return
            } else if (jswitch3 == "Circle") {
                    cx = JR.d2i(this.number(args[1]))
                    cy = JR.d2i(this.number(args[2]))
                    radius = JR.d2i(this.number(args[3]))
                    this.paintColor(drawing, _fillColor, _opacity)
                    if (true) {
                        var row = JR.i32(-radius)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                row = JR.i32(row + 1)
                            }
                            jfirst = false
                            if (!((row <= radius))) break
                        var chord = JR.d2i((((radius * radius) - (row * row))).sqrt)
                        drawing.addFillRectangle(JR.i32(cx - chord), JR.i32(cy + row), JR.i32(JR.i32(cx + chord) + 1), JR.i32(JR.i32(cy + row) + 1))
                        }
                    }
                    return
            } else {
                    Fiber.abort(JR.exception("UnsupportedOperationException", "Primitive drawing " + JR.str(kind)))
            }
            }
        }
        

        color(arg) {
            return (arg.contains("::") ? JR.str(this.property(JR.replace(arg, "::this.gdUtil.", "::"))) : this.text(arg))
        }
        

        action(type, inverted, parameters) {
            if (_receiverDeleted) {
                return
            }
            if (true) {
            var outline = null
                    var shadow = null
                    var label = null
                    var content = null
                    var eventAction = null
                    var actionArgs = null
                    var action = null
                    var turning = null
                    var difference = null
                    var speedLimit = null
                    var maxTurn = null
                    var rotated = null
                    var aimed = null
                    var dx = null
                    var dy = null
                    var direction = null
                    var operation = null
                    var copyOut = null
                    var operands = null
                    var instruction = null
                    var effect = null
                    var name = null
                    var created = null
                    var target = null
                    var size = null
                    var ownerLayer = null
                    var fieldName = null
                    var prefix = null
                    var jswitch4 = type
            var jcase4 = (jswitch4 == "PlayingCard::PlayingCard::SetCardId") ? 0 : (jswitch4 == "Tween::TweenBehavior::AddObjectWidthTween2" || jswitch4 == "Tween::TweenBehavior::AddObjectHeightTween2") ? 1 : (jswitch4 == "TextObject::ChangeColor") ? 2 : (jswitch4 == "TextObject::ShowShadow") ? 3 : (jswitch4 == "TextObject::SetOutline") ? 4 : (jswitch4 == "TextObject::SetShadow") ? 5 : (jswitch4 == "TextObject::Text::SetFontSize") ? 6 : (jswitch4 == "TextObject::String") ? 7 : (jswitch4 == "TiledSpriteObject::Opacity" || jswitch4 == "SetX" || jswitch4 == "SetY") ? 8 : (jswitch4 == "RotateTowardAngle") ? 9 : (jswitch4 == "SetAngle") ? 10 : (jswitch4 == "AddForceTowardPosition" || jswitch4 == "RotateTowardPosition") ? 11 : (jswitch4 == "AddForceAL") ? 12 : (jswitch4 == "ClearForces" || jswitch4 == "Arreter") ? 13 : (jswitch4 == "SetNumberVariable") ? 14 : (jswitch4 == "SetBooleanVariable") ? 15 : (jswitch4 == "SetStringVariable") ? 16 : (jswitch4 == "PlaySound") ? 17 : (jswitch4 == "SceneVariablePushNumber" || jswitch4 == "SceneVariableRemoveAt" || jswitch4 == "GlobalVariableRemoveAt" || jswitch4 == "GlobalVariablePushString" || jswitch4 == "PushStringToObjectVariable" || jswitch4 == "CopyVariableToArgument" || jswitch4 == "CopyVariableToArgument2" || jswitch4 == "CopyArgumentToVariable" || jswitch4 == "CopyArgumentToVariable2" || jswitch4 == "SetZOrder" || jswitch4 == "VariableRemoveChild") ? 18 : (jswitch4 == "ResetTimer") ? 19 : (jswitch4 == "RemoveTimer") ? 20 : (jswitch4 == "ModVarGlobal") ? 21 : (jswitch4 == "ModVarGlobalTxt") ? 22 : (jswitch4 == "SetGlobalVariableAsBoolean") ? 23 : (jswitch4 == "ResetObjectTimer") ? 24 : (jswitch4 == "RemoveObjectTimer") ? 25 : (jswitch4 == "SetReturnBoolean") ? 26 : (jswitch4 == "SetReturnString") ? 27 : (jswitch4 == "EnableEffect" || jswitch4 == "SetEffectStringParameter") ? 28 : (jswitch4 == "SetSceneVariableAsBoolean") ? 29 : (jswitch4 == "Create") ? 30 : (jswitch4 == "ChangeWidth" || jswitch4 == "ChangeHeight") ? 31 : (jswitch4 == "Delete") ? 32 : (jswitch4 == "TopDownMovementBehavior::SimulateLeftKey" || jswitch4 == "TopDownMovementBehavior::SimulateRightKey" || jswitch4 == "TopDownMovementBehavior::SimulateUpKey" || jswitch4 == "TopDownMovementBehavior::SimulateDownKey") ? 33 : (jswitch4 == "PlatformBehavior::SimulateRightKey" || jswitch4 == "PlatformBehavior::SimulateLeftKey") ? 34 : (jswitch4 == "PlatformBehavior::MaxSpeed") ? 35 : (jswitch4 == "PlatformBehavior::IgnoreDefaultControls") ? 36 : (jswitch4 == "PlatformBehavior::ChangePlatformType") ? 37 : (jswitch4 == "SetBooleanObjectVariable" || jswitch4 == "SetObjectVariableAsBoolean") ? 38 : (jswitch4 == "SeparateFromObjects") ? 39 : (jswitch4 == "SetStringObjectVariable") ? 40 : (jswitch4 == "SetNumberObjectVariable" || jswitch4 == "ModVarObjet") ? 41 : 42
            while (true) {
                if (jcase4 <= 0) {
                    this.setCardId(this.target(parameters[0]), JR.str(this.arguments.getOrDefault(parameters[1], parameters[1])), this.number(parameters[2]))
                    return
                }
                if (jcase4 <= 1) {
                    this.state.tweens.startSize(this.target(parameters[0]), this.text(parameters[2]), type.endsWith("WidthTween2"), this.number(parameters[3]), this.text(parameters[4]), this.state.sceneTime(), JR.d2l(((1000 * this.number(parameters[5])))), this.truth(parameters[6]))
                    return
                }
                if (jcase4 <= 2) {
                    this.target(parameters[0]).textStyle().color = GDRichText.rgb(this.text(parameters[1]))
                    return
                }
                if (jcase4 <= 3) {
                    this.target(parameters[0]).textStyle().shadow = (JR.objectEquals("yes", parameters[1]) || (parameters[1] == "true"))
                    return
                }
                if (jcase4 <= 4) {
                    outline = this.target(parameters[0]).textStyle()
                    outline.outline = GDRichText.rgb(this.text(parameters[1]))
                    outline.outlineWidth = JR.d2i(this.number(parameters[2]))
                    return
                }
                if (jcase4 <= 5) {
                    shadow = this.target(parameters[0]).textStyle()
                    shadow.shadowColor = GDRichText.rgb(this.text(parameters[1]))
                    shadow.distance = JR.d2i(this.number(parameters[3]))
                    shadow.direction = this.number(parameters[4])
                    return
                }
                if (jcase4 <= 6) {
                    this.target(parameters[0]).textStyle().size = (1).max(JR.d2i(this.number(parameters[2])))
                    return
                }
                if (jcase4 <= 7) {
                    label = this.target(parameters[0])
                    content = this.text(parameters[2])
                    label.setText((JR.objectEquals("+", parameters[1]) ? JR.str(label.Text()) + JR.str(content) : content))
                    return
                }
                if (jcase4 <= 8) {
                    eventAction = (JR.objectEquals(type, "SetX") ? "MettreX" : (JR.objectEquals(type, "SetY") ? "MettreY" : (JR.objectEquals(type, "TiledSpriteObject::Opacity") ? "Opacity" : type)))
                    actionArgs = Arrays.copyOf(parameters, parameters.count)
                    if ((JR.objectEquals(type, "SetX") || JR.objectEquals(type, "SetY"))) {
                        actionArgs[2] = JR.float(this.number(parameters[2]))
                    }
                    action = GDInstruction.new(this.scene, this.game, List.filled(0, null), eventAction, false, actionArgs)
                    action.arguments.putAll(this.arguments)
                    action.execute()
                    return
                }
                if (jcase4 <= 9) {
                    turning = this.target(parameters[0])
                    difference = JR.IEEEremainder((this.number(parameters[1]) - turning.gdObject.Angle()), 360.0)
                    speedLimit = (this.number(parameters[2])).abs
                    maxTurn = ((speedLimit == 0) ? 180 : (speedLimit * this.util.TimeDelta()))
                    this.state.eventForces.rotate(turning, JR.dmax(-maxTurn, JR.dmin(maxTurn, difference)))
                    return
                }
                if (jcase4 <= 10) {
                    rotated = this.target(parameters[0])
                    rotated.gdObject.setAngle(JR.i16(JR.round(this.number(parameters[2]))), rotated)
                    return
                }
                if (jcase4 <= 11) {
                    aimed = this.target(parameters[0])
                    dx = (this.number(parameters[1]) - aimed.gdObject.CenterX())
                    dy = (this.number(parameters[2]) - aimed.gdObject.CenterY())
                    if (((dx == 0) && (dy == 0))) {
                        return
                    }
                    direction = (((dy).atan(dx)) * 180 / Num.pi)
                    if (JR.objectEquals("AddForceTowardPosition", type)) {
                        this.state.eventForces.add(aimed, direction, this.number(parameters[3]))
                    } else {
                        var current = aimed.gdObject.Angle()
                        var speed = (this.number(parameters[3])).abs
                        var limit = ((speed == 0) ? 180 : (speed * this.util.TimeDelta()))
                        var turn = JR.IEEEremainder((direction - current), 360)
                        aimed.gdObject.setAngle(JR.i16(JR.round((current + JR.dmax(-limit, JR.dmin(limit, turn))))), aimed)
                    }
                    return
                }
                if (jcase4 <= 12) {
                    this.state.eventForces.add(this.target(parameters[0]), this.number(parameters[1]), this.number(parameters[2]))
                    return
                }
                if (jcase4 <= 13) {
                    this.state.eventForces.stop(this.target(parameters[0]))
                    return
                }
                if (jcase4 <= 14) {
                    if (this.hasBehaviorField(parameters[0])) {
                        this.assign(this.target("Object").gdObject, this.fieldPath(parameters[0]), parameters[1], parameters[2])
                        return
                    }
                    this.assign(parameters[0], parameters[1], parameters[2])
                    return
                }
                if (jcase4 <= 15) {
                    if (this.hasBehaviorField(parameters[0])) {
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), this.truth(parameters[1]))
                        return
                    }
                    break
                }
                if (jcase4 <= 16) {
                    if ((!this.hasBehaviorField(parameters[0]) && JR.objectEquals("=", parameters[1]))) {
                        this.variables.set(this.scene, this.indexedPath(parameters[0]), this.text(parameters[2]))
                        return
                    }
                    if (this.hasBehaviorField(parameters[0])) {
                        var prefix = (JR.objectEquals("+", parameters[1]) ? JR.str(this.behaviorField(parameters[0])) : "")
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters[0]), JR.str(prefix) + JR.str(this.text(parameters[2])))
                        return
                    }
                    break
                }
                if (jcase4 <= 17) {
                    this.game.playExtensionSound(parameters[1])
                    return
                }
                if (jcase4 <= 18) {
                    operation = (JR.objectEquals("CopyArgumentToVariable", type) ? "CopyArgumentToVariable2" : type)
                    copyOut = (JR.objectEquals(type, "CopyVariableToArgument") || JR.objectEquals(type, "CopyVariableToArgument2"))
                    operands = (copyOut ? [parameters[0], this.indexedPath(parameters[1])] : parameters)
                    instruction = GDInstruction.new(this.scene, this.game, List.filled(0, null), operation, false, operands)
                    instruction.arguments.putAll(this.arguments)
                    instruction.execute()
                    return
                }
                if (jcase4 <= 19) {
                    this.state.resetTimer(this.text(parameters[1]))
                    return
                }
                if (jcase4 <= 20) {
                    this.state.removeTimer(this.text(parameters[1]))
                    return
                }
                if (jcase4 <= 21) {
                    this.assign(this.game, this.indexedPath(parameters[0]), parameters[1], parameters[2])
                    return
                }
                if (jcase4 <= 22) {
                    if (true) {
                        var path = this.indexedPath(parameters[0])
                        var before = ((JR.objectEquals("+", parameters[1]) && this.variables.has(this.game, path)) ? JR.objectString(this.variables.get(this.game, path)) : "")
                        this.variables.set(this.game, path, JR.str(before) + JR.str(this.text(parameters[2])))
                        return
                    }
                }
                if (jcase4 <= 23) {
                    this.variables.set(this.game, this.indexedPath(parameters[0]), this.truth(parameters[1]))
                    return
                }
                if (jcase4 <= 24) {
                    this.state.resetObjectTimer(this.target(parameters[0]), this.text(parameters[1]))
                    return
                }
                if (jcase4 <= 25) {
                    this.state.removeObjectTimer(this.target(parameters[0]), this.text(parameters[1]))
                    return
                }
                if (jcase4 <= 26) {
                    _returned = this.truth(parameters[0])
                    _hasReturn = true
                    return
                }
                if (jcase4 <= 27) {
                    _returned = this.text(parameters[0])
                    _hasReturn = true
                    return
                }
                if (jcase4 <= 28) {
                    effect = GDInstruction.new(this.scene, this.game, List.filled(0, null), type, false, parameters)
                    effect.arguments.putAll(this.arguments)
                    effect.execute()
                    return
                }
                if (jcase4 <= 29) {
                    this.variables.set(this.scene, this.indexedPath(parameters[0]), this.truth(parameters[1]))
                    return
                }
                if (jcase4 <= 30) {
                    name = parameters[1]
                    if (!_factories.containsKey(name)) {
                        Fiber.abort(JR.exception("IllegalArgumentException", "No creation binding for " + JR.str(name)))
                    }
                    created = _factories.get(name).create(this.state, JR.d2i(this.number(parameters[2])), JR.d2i(this.number(parameters[3])), this.text(parameters[4]))
                    this.layers(name).add(created)
                    this.select(name, created)
                    return
                }
                if (jcase4 <= 31) {
                    target = this.target(parameters[0])
                    size = JR.d2i(this.number(parameters[2]))
                    if (!JR.objectEquals("=", parameters[1])) {
                        Fiber.abort(JR.exception("UnsupportedOperationException", JR.str(JR.str(type) + " ") + JR.str(parameters[1])))
                    }
                    target.gdObject.updateSize((JR.objectEquals(type, "ChangeWidth") ? size : target.gdObject.width), (JR.objectEquals(type, "ChangeHeight") ? size : target.gdObject.height))
                    target.updateSize()
                    return
                }
                if (jcase4 <= 32) {
                    for (anyType in JR.iterable(this.layers(parameters[0]))) {
                        if (!anyType.isDestroyed()) {
                            anyType.setDestroyed(true)
                        }
                    }
                    this.layers(parameters[0]).clear()
                    if ((JR.objectEquals("Object", parameters[0]) && this.arguments.containsKey("Behavior"))) {
                        _receiverDeleted = true
                    }
                    this.arguments.remove(parameters[0])
                    return
                }
                if (jcase4 <= 33) {
                    this.state.topDown.control(this.target(parameters[0]), JR.substring(type, JR.i32(JR.indexOf(type, "::Simulate") + 10), JR.i32(JR.length(type) - 3)))
                    return
                }
                if (jcase4 <= 34) {
                    this.state.platforms.control(this.target(parameters[0]), (type.endsWith("RightKey") ? "Right" : "Left"))
                    return
                }
                if (jcase4 <= 35) {
                    this.state.platforms.setMaximumSpeed(this.target(parameters[0]), this.number(parameters[3]))
                    return
                }
                if (jcase4 <= 36) {
                    this.state.platforms.ignoreControls(this.target(parameters[0]), this.truth(parameters[2]))
                    return
                }
                if (jcase4 <= 37) {
                    this.state.platforms.jumpThrough(this.target(parameters[0]), JR.objectEquals("Jumpthru", this.text(parameters[2])))
                    return
                }
                if (jcase4 <= 38) {
                    this.variables.set(this.target(parameters[0]).gdObject, parameters[1], this.truth(parameters[2]))
                    return
                }
                if (jcase4 <= 39) {
                    for (other in JR.iterable(this.layers(parameters[1]))) {
                        this.separate(this.target(parameters[0]), other)
                    }
                    return
                }
                if (jcase4 <= 40) {
                    ownerLayer = this.target(parameters[0])
                    fieldName = this.indexedPath(parameters[1])
                    prefix = ((JR.objectEquals("+", parameters[2]) && this.variables.has(ownerLayer.gdObject, fieldName)) ? JR.str(this.variables.get(ownerLayer.gdObject, fieldName)) : "")
                    this.variables.set(ownerLayer.gdObject, fieldName, JR.str(prefix) + JR.str(this.text(parameters[3])))
                    return
                }
                if (jcase4 <= 41) {
                    this.assign(this.target(parameters[0]).gdObject, parameters[1], parameters[2], parameters[3])
                    return
                }
                if (jcase4 <= 42) {
                    break
                }
                break
            }
            }
            if (type.startsWith("PrimitiveDrawing::")) {
                this.draw(JR.substring(type, JR.length("PrimitiveDrawing::")), parameters)
                return
            }
            if ((((JR.objectEquals(type, "Montre") || JR.objectEquals(type, "Cache")) || JR.objectEquals(type, "Show")) || JR.objectEquals(type, "Hide"))) {
                this.target(parameters[0]).setVisible((JR.objectEquals(type, "Montre") || JR.objectEquals(type, "Show")))
                return
            }
            var separator = JR.lastIndexOf(type, "::")
            if ((separator > 0)) {
                var member = JR.substring(type, JR.i32(separator + 2))
                if ((member.startsWith("SetProperty") && (parameters.count == 3))) {
                    var behavior = JR.str(this.arguments.getOrDefault(parameters[1], parameters[1]))
                    var path = this.propertyPath(behavior, JR.substring(member, JR.length("SetProperty")))
                    this.variables.set(this.target(parameters[0]).gdObject, path, this.truth(parameters[2]))
                    return
                }
                if ((member.startsWith("SetProperty") && (parameters.count == 4))) {
                    var behavior = JR.str(this.arguments.getOrDefault(parameters[1], parameters[1]))
                    var path = this.propertyPath(behavior, JR.substring(member, JR.length("SetProperty")))
                    var owner = this.target(parameters[0]).gdObject
                    if ((this.variables.get(owner, path) is String)) {
                        this.variables.set(owner, path, this.text(parameters[3]))
                    } else {
                        this.assign(owner, path, parameters[2], parameters[3])
                    }
                    return
                }
                if (((parameters.count >= 4) && JR.objectEquals(parameters[2], "="))) {
                    var node = this.game.extensionNode(JR.str(JR.replace(type, "::", "__")) + "GDNode", _registry)
                    var objects = [this, this.target(parameters[0]), parameters[1], this.number(parameters[3])]
                    node.processExtensionParams(objects, List.filled(4, 0), List.filled(4, 0), List.filled(4, 0.0))
                    return
                }
            }
            if (type.startsWith(JR.str(_extension) + "::")) {
                this.dispatch(type, parameters)
                return
            }
            Fiber.abort(JR.exception("UnsupportedOperationException", "Extension action " + JR.str(type)))
        }
        

        setResult(expression) {
            _result = this.number(expression)
        }
}

