/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.Arrays
import _root_.java.util.HashMap
import _root_.java.util.Map
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDRichText
import _root_.org.allbinary.game.layer.GDPrimitiveDrawing
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.util.BasicArrayList

/** Event-based extension wrapper with a fresh parameter and object scope on every invocation. */
class GDExtensionExpression(param_id : Int, param_game : GDGlobals, param_registry : Object, param_names : Array[String]) extends GDNode(param_id) {
    import _root_.org.allbinary.game.canvas.GDExtensionExpression.{*}

    private var game : GDGlobals = scala.compiletime.uninitialized

    private var registry : Object = scala.compiletime.uninitialized

    private var names : Array[String] = scala.compiletime.uninitialized

    private var result : Object = Integer.valueOf(0)

    //Constructor
    {
        val id : Int = param_id
        val game : GDGlobals = param_game
        val registry : Object = param_registry
        val names : Array[String] = param_names
        this.game = game
        this.names = names
        this.registry = registry
    }

    override final def processExtensionParams(objects : Array[Object], ints : Array[Int], longs : Array[Long], floats : Array[Float]) : Boolean = {
        val frame : Frame = new Frame(GDSceneGlobals.current(), this.game, this.registry)
        if (((objects != null) && (objects.length > 0)) && objects(0).isInstanceOf[HashMap[Object, Object]]) {

            {
                val iterator_N94379 = (objects(0).asInstanceOf[HashMap[? <: Object, ? <: Object]]).entrySet().iterator()
                while (iterator_N94379.hasNext()) {
                    val entry : Map.Entry[? <: Object, ? <: Object] = iterator_N94379.next().asInstanceOf[Map.Entry[? <: Object, ? <: Object]]
                    if (entry.getValue().isInstanceOf[GDGameLayer]) {
                        frame.bind(String.valueOf(entry.getKey()), entry.getValue())
                    }
                }
            }
        }

        {
            var i : Int = 1
            while (i < this.names.length) {
                if (((objects != null) && (i < objects.length)) && (objects(i) != null)) {
                    frame.bind(this.names(i), objects(i))
                } else if ((ints != null) && (i < ints.length)) {
                    frame.bind(this.names(i), Integer.valueOf(ints(i)))
                }
                i += 1
            }
        }
        try {
            if (((objects != null) && (objects.length > 0)) && objects(0).isInstanceOf[Array[Array[String]]]) {

                {
                    val array_N95079 = objects(0).asInstanceOf[Array[Array[String]]]
                    var index_N95079 : Int = 0
                    while (index_N95079 < array_N95079.length) {
                        val entry : Array[String] = array_N95079(index_N95079)
                        index_N95079 += 1
                        frame.defaultValue(entry(0), entry(1), entry(2))
                    }
                }
            }
            this.evaluate(frame)
            this.result = (if (frame.hasReturn) frame.returned else _root_.java.lang.Double.valueOf(frame.result))
            return true
        } catch {
            case problem : Exception => {
                throw new IllegalStateException(problem)
            }
        }
        throw new IllegalStateException()
    }

    /** Bind one selected instance, keeping the original scene expression context. */
    def applyTo(caller : GDInstruction, layer : GDGameLayer, defaults : Array[Array[String]]) : Unit = {
        val args : Array[Object] = new Array[Object](this.names.length)
        args(0) = defaults
        args(1) = layer
        args(2) = caller.p(1)

        {
            var i : Int = 3
            while (i < args.length) {
                val argument : String = caller.p(i - 1)
                if (this.numericParameter(i)) {
                    args(i) = _root_.java.lang.Double.valueOf(caller.n(i - 1))
                } else {
                    args(i) = argument
                }
                i += 1
            }
        }
        this.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
    }

    /** Dispatch scene action parameters to all selected instances of a behavior. */
    def processBehavior(scene : GDSceneGlobals, params : Array[String], types : Array[String], index : Int, picks : Array[GDGameLayer], factories : Array[GDExtensionObjectList]) : Boolean = {
        val frame : Frame = new Frame(scene, this.game, this.registry)
        val layers : ArrayList[GDGameLayer] = new ArrayList()
        frame.context = picks
        frame.collect(params(0), layers)

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N96537 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i)
                    if ((index >= 0) && (i != index)) {
                        scala.util.boundary.break()(using continue_N96537)
                    }
                    if (((picks.length > 0) && !GDExtensionExpression.contains(picks, layer)) && GDExtensionExpression.hasSelection(picks, layers)) {
                        scala.util.boundary.break()(using continue_N96537)
                    }
                    val args : Array[Object] = new Array[Object](this.names.length)
                    args(1) = layer

                    {
                        var p : Int = 1
                        while ((p < types.length) && (p < params.length)) {
                            if (("objectListOrEmptyIfJustDeclared".equals(types(p)) || "objectList".equals(types(p))) && (factories.length > 0)) {
                                args(p + 1) = factories(0)
                            } else if ("expression".equals(types(p))) {
                                args(p + 1) = _root_.java.lang.Double.valueOf(frame.number(params(p)))
                            } else {
                                args(p + 1) = frame.text(params(p))
                            }
                            p += 1
                        }
                    }
                    if (((args.length == (types.length + 2)) && "Value".equals(this.names(this.names.length - 1))) && (params.length > types.length)) {
                        // Some ActionWithOperator declarations include the value parameter in their signature.
                        val valueIndex : Int = (if ("=".equals(params(types.length - 1))) types.length else types.length + 1)
                        if (valueIndex < params.length) {
                            args(args.length - 1) = _root_.java.lang.Double.valueOf(frame.number(params(valueIndex)))
                        }
                    }
                    this.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
                }
                i += 1
            }
        }
        return true
    }

    def initializeBehavior(layers : BasicArrayList, behavior : String, defaults : Array[Array[String]]) : Unit = {
        val variables : GDInstructionVariables = GDSceneGlobals.current().instructions.variables
        val initialized : String = ("__behavior." + behavior) + ".__initialized"

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N98740 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (variables.has(layer.gdObject, initialized)) {
                        scala.util.boundary.break()(using continue_N98740)
                    }
                    val parameters : Array[Object] = Array[Object](defaults, layer, behavior)
                    this.processExtensionParams(parameters, new Array[Int](3), new Array[Long](3), new Array[Float](3))
                    variables.set(layer.gdObject, initialized, _root_.java.lang.Boolean.valueOf(true))
                }
                i += 1
            }
        }
    }

    def stepBehavior(layers : BasicArrayList, behavior : String, defaults : Array[Array[String]]) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N99277 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (!GDSceneGlobals.current().instructions.enabled(layer, behavior)) {
                        scala.util.boundary.break()(using continue_N99277)
                    }
                    val parameters : Array[Object] = Array[Object](defaults, layer, behavior)
                    this.processExtensionParams(parameters, new Array[Int](3), new Array[Long](3), new Array[Float](3))
                }
                i += 1
            }
        }
    }

    def operatorGetter() : String = {
        return ""
    }

    def numericParameter(position : Int) : Boolean = {
        return false
    }

    def evaluate(frame : Frame) : Unit = {
        throw new UnsupportedOperationException("Missing expression body")
    }

    override final def getReturnValue() : Object = {
        return this.result
    }

}

object GDExtensionExpression {
    private def contains(picks : Array[GDGameLayer], layer : GDGameLayer) : Boolean = {

        {
            val array_N98231 = picks
            var index_N98231 : Int = 0
            while (index_N98231 < array_N98231.length) {
                val picked : GDGameLayer = array_N98231(index_N98231)
                index_N98231 += 1
                if (picked eq layer) {
                    return true
                }
            }
        }
        return false
    }

    private def hasSelection(picks : Array[GDGameLayer], layers : ArrayList[GDGameLayer]) : Boolean = {

        {
            val array_N98414 = picks
            var index_N98414 : Int = 0
            while (index_N98414 < array_N98414.length) {
                val picked : GDGameLayer = array_N98414(index_N98414)
                index_N98414 += 1
                if (layers.contains(picked)) {
                    return true
                }
            }
        }
        return false
    }

    final class Frame(param_scene : GDSceneGlobals, param_game : GDGlobals, param_registry : Object) extends GDInstructionOperands(param_scene, param_game) {

        private[GDExtensionExpression] val groups : HashMap[String, ArrayList[GDGameLayer]] = new HashMap()

        private[GDExtensionExpression] val factories : HashMap[String, GDExtensionObjectList] = new HashMap()

        private[GDExtensionExpression] var iterationCount : Int = scala.compiletime.uninitialized

        private[GDExtensionExpression] var result : Double = scala.compiletime.uninitialized

        private[GDExtensionExpression] var returned : Object = Integer.valueOf(0)

        private[GDExtensionExpression] var hasReturn : Boolean = scala.compiletime.uninitialized

        private[GDExtensionExpression] var receiverDeleted : Boolean = scala.compiletime.uninitialized

        private[GDExtensionExpression] var registry : Object = scala.compiletime.uninitialized

        var extension : String = ""

        var behaviorType : String = ""

        private[GDExtensionExpression] var opacity : Int = 255

        private[GDExtensionExpression] var outlineOpacity : Int = 255

        private[GDExtensionExpression] var outlineWidth : Int = scala.compiletime.uninitialized

        private[GDExtensionExpression] var fillColor : String = "255;255;255"

        private[GDExtensionExpression] var outlineColor : String = "0;0;0"

        //Constructor
        {
            val scene : GDSceneGlobals = param_scene
            val game : GDGlobals = param_game
            val registry : Object = param_registry
            this.registry = registry
        }

        def canContinue() : Boolean = {
            if ({ this.iterationCount += 1; this.iterationCount } > 1000000) {
                throw new IllegalStateException("Extension loop did not finish")
            }
            return true
        }

        def repetitions(expression : String) : Int = {
            return Math.max(0, this.number(expression).toInt)
        }

        private[GDExtensionExpression] def indexedPath(path : String) : String = {
            var start : Int = path.indexOf('[')
            if (start < 0) {
                return path
            }
            val result : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder(path.substring(0, start))

            {
                while (start >= 0) {
                    val end : Int = path.indexOf(']', start + 1)
                    if (end < 0) {
                        throw new IllegalArgumentException(path)
                    }
                    val key : String = path.substring(start + 1, end)
                    if (key.contains("GetArgumentAsString(")) {
                        result.append('.').append(this.text(key))
                    } else if (this.arguments.get(key).isInstanceOf[String]) {
                        result.append('.').append(this.arguments.get(key))
                    } else {
                        result.append('.').append(this.number(key).toInt)
                    }
                    start = path.indexOf('[', end + 1)
                    result.append(path, end + 1, (if (start < 0) path.length() else start))
                }
            }
            return result.toString()
        }

        def bind(name : String, value : Object) : Unit = {
            val layers : ArrayList[GDGameLayer] = new ArrayList()
            if (value.isInstanceOf[GDExtensionObjectList]) {
                val factory : GDExtensionObjectList = value.asInstanceOf[GDExtensionObjectList]
                this.factories.put(name, factory)
                this.bind(name, factory.instances)
                return
            }
            if (value.isInstanceOf[BasicArrayList]) {
                val group : BasicArrayList = value.asInstanceOf[BasicArrayList]

                {
                    var i : Int = 0
                    while (i < group.size()) {
                        layers.add(group.get(i).asInstanceOf[GDGameLayer])
                        i += 1
                    }
                }
            } else if (value.isInstanceOf[Array[GDGameLayer]]) {

                {
                    val array_N102038 = value.asInstanceOf[Array[GDGameLayer]]
                    var index_N102038 : Int = 0
                    while (index_N102038 < array_N102038.length) {
                        val layer : GDGameLayer = array_N102038(index_N102038)
                        index_N102038 += 1
                        if (layer != null) {
                            layers.add(layer)
                        }
                    }
                }
            } else if (value.isInstanceOf[GDGameLayer]) {
                layers.add(value.asInstanceOf[GDGameLayer])
            } else {
                this.arguments.put(name, value)
                return
            }
            this.groups.put(name, layers)
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0))
            }
        }

        def layers(name : String) : ArrayList[GDGameLayer] = {
            if (!this.groups.containsKey(name)) {
                throw new IllegalArgumentException("No object argument " + name)
            }
            return this.groups.get(name)
        }

        def snapshot(name : String) : ArrayList[GDGameLayer] = {
            // Creation and deletion inside a ForEach must not mutate its iterator.
            return new ArrayList(this.layers(name))
        }

        def select(name : String, layer : GDGameLayer) : Unit = {
            this.arguments.put(name, layer)
        }

        override def collect(name : String, list : ArrayList[GDGameLayer]) : Unit = {
            if (this.groups.containsKey(name)) {
                list.clear()
                if (this.arguments.get(name).isInstanceOf[GDGameLayer]) {
                    list.add(this.arguments.get(name).asInstanceOf[GDGameLayer])
                }
            } else {
                super.collect(name, list)
            }
        }

        override def countInstances(name : String, picked : Boolean) : Int = {
            if (this.groups.containsKey(name)) {
                return this.groups.get(name).size()
            }
            return super.countInstances(name, picked)
        }

        def childKeys(source : String) : ArrayList[String] = {
            val keys : ArrayList[String] = new ArrayList()
            val container : Object = this.variables.get(this.scene, source)
            if (container.isInstanceOf[Map[Object, Object]]) {

                {
                    val iterator_N103847 = (container.asInstanceOf[Map[? <: Object, ? <: Object]]).keySet().iterator()
                    while (iterator_N103847.hasNext()) {
                        val key : Object = iterator_N103847.next().asInstanceOf[Object]
                        keys.add(String.valueOf(key))
                    }
                }
            } else if (container.getClass().isArray()) {

                {
                    var i : Int = 0
                    while (i < _root_.java.lang.reflect.Array.getLength(container)) {
                        keys.add(Integer.toString(i))
                        i += 1
                    }
                }
            }
            return keys
        }

        def bindChild(source : String, key : String, keyName : String, valueName : String) : Unit = {
            val container : Object = this.variables.get(this.scene, source)
            val child : Object = (if (container.isInstanceOf[Map[Object, Object]]) (container.asInstanceOf[Map[? <: Object, ? <: Object]]).get(key) else _root_.java.lang.reflect.Array.get(container, Integer.parseInt(key)))
            if (!keyName.isEmpty()) {
                this.arguments.put(keyName, key)
            }
            if (!valueName.isEmpty()) {
                this.arguments.put(valueName, child)
            }
        }

        def animateClones() : Unit = {
            val source : GDGameLayer = this.target("Object")
            if (source.isDestroyed()) {
                return
            }
            var shadows : GDShadowClones = this.state.shadows.get(source)
            if (shadows == null) {
                shadows = new GDShadowClones(source)
                this.state.shadows.put(source, shadows)
            }
            shadows.animate(this.state, this.factories.get("Clone"), this.number("ClonesCount").toInt, this.number("FramesGap").toInt, this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchScaleX")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchScaleY")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchAngle")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchAnimation")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchAnimationFrame")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchHorizontalFlip")), _root_.java.lang.Boolean.TRUE.equals(this.behaviorField("MatchVerticalFlip")))
        }

        def snapPointyGrid() : Unit = {
            val width : Double = this.number("CellWidth")
            val height : Double = this.number("CellHeight")
            if ((width <= 0) || (height <= 0)) {
                return
            }
            val offsetX : Double = this.number("OffsetX")
            val offsetY : Double = this.number("OffsetY")

            {
                val iterator_N105621 = this.layers("Object").iterator()
                while (iterator_N105621.hasNext()) {
                    val layer : GDGameLayer = iterator_N105621.next().asInstanceOf[GDGameLayer]
                    // Round in cube coordinates and correct the largest error to retain x + y + z = 0.
                    val z : Double = ((layer.gdObject.Y() - offsetY) * 4) / (3 * height)
                    val x : Double = ((layer.gdObject.X() - offsetX) / width) - (0.5 * z)
                    val y : Double = -x - z
                    var column : Double = Math.floor(x + 0.5)
                    var row : Double = Math.floor(z + 0.5)
                    val diagonal : Double = Math.floor(y + 0.5)
                    val dx : Double = Math.abs(column - x)
                    val dy : Double = Math.abs(diagonal - y)
                    val dz : Double = Math.abs(row - z)
                    if ((dx > dy) && (dx > dz)) {
                        column = -diagonal - row
                    } else if (dy <= dz) {
                        row = -column - diagonal
                    }
                    val px : Int = Math.round(((column + (row * 0.5)) * width) + offsetX).toInt
                    val py : Int = Math.round(((row * 0.75) * height) + offsetY).toInt
                    layer.setPosition(px, py, layer.getZP())
                    layer.updateGDObject(0)
                }
            }
        }

        def setNoiseFrequency() : Unit = {
            val name : String = (this.extension + "/") + this.arguments.get("Name")
            this.state.noiseFrequencies.put(name, _root_.java.lang.Double.valueOf(_root_.java.lang.Double.parseDouble(String.valueOf(this.arguments.get("Frequency")))))
        }

        def readNoiseFrequency() : Unit = {
            val name : String = (this.extension + "/") + this.arguments.get("Name")
            this.result = this.state.noiseFrequencies.getOrDefault(name, _root_.java.lang.Double.valueOf(0.0))
        }

        def assign(path : String, op : String, source : String) : Unit = {
            this.assign(this.scene, this.indexedPath(path), op, source)
        }

        private[GDExtensionExpression] def assign(owner : Object, path : String, op : String, source : String) : Unit = {
            val right : Double = this.number(source)
            if ("=".equals(op)) {
                this.variables.set(owner, path, _root_.java.lang.Double.valueOf(right))
                return
            }
            val left : Double = (if (this.variables.has(owner, path)) (this.variables.get(owner, path).asInstanceOf[Number]).doubleValue() else 0)
            op match {
                case "+" => {
                    this.variables.set(owner, path, _root_.java.lang.Double.valueOf(left + right))

                }
                case "-" => {
                    this.variables.set(owner, path, _root_.java.lang.Double.valueOf(left - right))

                }
                case "*" => {
                    this.variables.set(owner, path, _root_.java.lang.Double.valueOf(left * right))

                }
                case "/" => {
                    this.variables.set(owner, path, _root_.java.lang.Double.valueOf(left / right))

                }
                case _ => {
                    throw new IllegalArgumentException("Assignment " + op)
                }
            }
        }

        def firstStep(event : String) : Boolean = {
            val layer : GDGameLayer = this.target("Object")
            val key : String = this.propertyPath(String.valueOf(this.arguments.get("Behavior")), "firstStep" + event)
            if (this.variables.has(layer.gdObject, key)) {
                return false
            }
            this.variables.set(layer.gdObject, key, _root_.java.lang.Boolean.TRUE)
            return true
        }

        private[GDExtensionExpression] def timerSeconds(params : Array[String]) : Double = {
            return this.state.objectSeconds(this.target(params(0)), this.text(params(1)))
        }

        private[GDExtensionExpression] def dispatch(`type` : String, parameters : Array[String]) : Object = {
            val function : GDNode = this.game.extensionNode(`type`.replace("::", "__") + "GDNode", this.registry)
            // Free functions may receive the caller's object as a hidden scene argument.
            val callerSlot : Boolean = ((function.isInstanceOf[GDExtensionExpression] && (`type`.indexOf("::") == `type`.lastIndexOf("::"))) && (parameters.length > (function.asInstanceOf[GDExtensionExpression]).names.length)) && this.arguments.get(parameters(0)).isInstanceOf[GDGameLayer]
            val start : Int = (if ((parameters.length > 0) && (parameters(0).isEmpty() || callerSlot)) 1 else 0)
            val args : Array[Object] = new Array[Object](parameters.length + 1)

            {
                var i : Int = start
                while (i < parameters.length) {
                    val token : String = parameters(i)
                    val dot : Int = token.indexOf('.')
                    if (this.factories.containsKey(token)) {
                        args((i - start) + 1) = this.factories.get(token)
                    } else if ((dot > 0) && this.arguments.get(token.substring(0, dot)).isInstanceOf[Map[Object, Object]]) {
                        args((i - start) + 1) = this.variables.get(this.arguments.get(token.substring(0, dot)), token.substring(dot + 1))
                    } else if (this.arguments.containsKey(token)) {
                        args((i - start) + 1) = this.arguments.get(token)
                    } else if ((function.isInstanceOf[GDExtensionExpression] && (function.asInstanceOf[GDExtensionExpression]).numericParameter((i - start) + 1)) && !token.isEmpty()) {
                        args((i - start) + 1) = _root_.java.lang.Double.valueOf(this.number(token))
                    } else if (token.contains("::")) {
                        args((i - start) + 1) = this.property(token.replace("::this.gdUtil.", "::"))
                    } else {
                        args((i - start) + 1) = this.text(token)
                    }
                    i += 1
                }
            }
            if (function.isInstanceOf[GDExtensionExpression]) {
                val action : GDExtensionExpression = function.asInstanceOf[GDExtensionExpression]
                val getterName : String = action.operatorGetter()
                if ((!getterName.isEmpty() && (args.length > 2)) && (parameters.length >= (start + 2))) {
                    val operator : String = parameters(start)
                    val operand : Double = this.number(parameters(start + 1))
                    val target : Int = action.names.length - 1
                    System.arraycopy(args, 3, args, 1, target - 1)
                    var value : Double = operand
                    if (!"=".equals(operator)) {
                        val getter : GDNode = this.game.extensionNode(getterName, this.registry)
                        getter.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
                        val previous : Double = (getter.getReturnValue().asInstanceOf[Number]).doubleValue()
                        operator match {
                            case "+" => {
                                value = previous + operand

                            }
                            case "-" => {
                                value = previous - operand

                            }
                            case "*" => {
                                value = previous * operand

                            }
                            case "/" => {
                                value = previous / operand

                            }
                            case _ => {
                                throw new IllegalArgumentException("Unsupported operator " + operator)
                            }
                        }
                    }
                    args(target) = _root_.java.lang.Double.valueOf(value)
                }
            }
            function.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
            return function.getReturnValue()
        }

        def condition(`type` : String, inverted : Boolean, parameters : Array[String]) : Boolean = {
            if (this.receiverDeleted) {
                return false
            }
            if (`type`.startsWith("PlayingCard::PlayingCard::Check")) {
                return inverted != this.checkCard(this.target(parameters(0)), `type`, String.valueOf(this.arguments.getOrDefault(parameters(1), parameters(1))), parameters(2))
            }
            if ("GlobalVolume".equals(`type`)) {
                return inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters(1), this.number(parameters(2)))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".equals(`type`) || "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".equals(`type`)) {
                return inverted != this.state.justSwitched(this.target(parameters(0)), `type`.endsWith("BeenChecked"))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".equals(`type`)) {
                val button : GDGameLayer = this.target(parameters(0))
                return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX(), this.util.MouseY()))
            }
            if ("ObjectTimer".equals(`type`)) {
                return inverted != (this.timerSeconds(parameters) > this.number(parameters(2)))
            }
            if ("CompareObjectTimer".equals(`type`)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters(2), this.number(parameters(3)))
            }
            `type` match {
                case "VarGlobal" => {
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters(0))), parameters(1), this.number(parameters(2)))
                }
                case "NumberVariable" | "BuiltinCommonInstructions::CompareNumbers" => {
                    return inverted != GDInstructionOperands.compare(this.number(parameters(0)), parameters(1), this.number(parameters(2)))
                }
                case "BehaviorActivated" => {
                    return inverted != this.state.enabled(this.target(parameters(0)), String.valueOf(this.arguments.getOrDefault(parameters(1), parameters(1))))
                }
                case "Speed" | "Vitesse" => {
                    return inverted != GDInstructionOperands.compare(this.state.eventForces.speed(this.target(parameters(0))), parameters(1), this.number(parameters(2)))
                }
                case "MouseButtonPressed" => {
                    return inverted != this.state.pointerDown()
                }
                case "IsCursorOnObject" => {
                    return inverted != this.state.hovered(this.target(parameters(0)), this.util.MouseX(), this.util.MouseY())
                }
                case "CompareObjectText" | "TextObject::String" => {
                    return inverted != GDInstructionOperands.compare(this.target(parameters(0)).Text().compareTo(this.text(parameters(2))), parameters(1), 0)
                }
                case "VarObjet" => {
                    val layer : GDGameLayer = this.target(parameters(0))
                    val path : String = this.indexedPath(parameters(1))
                    val current : Object = (if (this.variables.has(layer.gdObject, path)) this.variables.get(layer.gdObject, path) else Integer.valueOf(0))
                    val numericText : String = String.valueOf(current).trim()
                    val number : Double = (if (numericText.isEmpty()) 0 else _root_.java.lang.Double.parseDouble(numericText))
                    return inverted != GDInstructionOperands.compare(number, parameters(2), this.number(parameters(3)))
                }
                case "VariableChildExists2" => {
                    if (this.arguments.containsKey(parameters(0))) {
                        return inverted != this.variables.has(this.arguments.get(parameters(0)), this.text(parameters(1)))
                    }

                }
                case "BooleanVariable" => {
                    if (parameters(0).contains("[")) {
                        return inverted != (_root_.java.lang.Boolean.TRUE.equals(this.variables.get(this.scene, this.indexedPath(parameters(0)))) == this.truth(parameters(1)))
                    }
                    if (this.arguments.containsKey(parameters(0))) {
                        return inverted != (this.truth(String.valueOf(this.arguments.get(parameters(0)))) == this.truth(parameters(1)))
                    }
                    if (this.hasBehaviorField(parameters(0))) {
                        return inverted != (_root_.java.lang.Boolean.TRUE.equals(this.behaviorField(parameters(0))) == this.truth(parameters(1)))
                    }

                }
                case "StringVariable" => {
                    if (this.arguments.containsKey(parameters(0)) || this.hasBehaviorField(parameters(0))) {
                        val source : Object = (if (this.arguments.containsKey(parameters(0))) this.arguments.get(parameters(0)) else this.behaviorField(parameters(0)))
                        return inverted != GDInstructionOperands.compare(String.valueOf(source).compareTo(this.text(parameters(2))), parameters(1), 0)
                    }

                }
                case "CompareArgumentAsString" => {
                    val argument : String = String.valueOf(this.arguments.getOrDefault(this.text(parameters(0)), ""))
                    return inverted != GDInstructionOperands.compare(argument.compareTo(this.text(parameters(2))), parameters(1), 0)
                }
                case "TiledSpriteObject::Opacity" => {
                    return inverted != GDInstructionOperands.compare(this.target(parameters(0)).gdObject.opacity, parameters(1), this.number(parameters(2)))
                }
                case "SceneVariableAsBoolean" => {
                    return inverted != (_root_.java.lang.Boolean.TRUE.equals(this.variables.get(this.scene, parameters(0))) == this.truth(parameters(1)))
                }
                case "DepartScene" => {
                    return inverted != this.state.sceneStarted
                }
                case "KeyFromTextPressed" => {
                    return inverted != this.state.held(this.text(parameters(1)))
                }
                case "KeyFromTextReleased" => {
                    return inverted != this.state.justReleased(this.text(parameters(1)))
                }
                case "CollisionNP" => {
                    return inverted != this.collides(parameters(0), parameters(1))
                }
                case "FlippableCapability::FlippableBehavior::FlippedY" | "FlippedY" => {
                    return inverted != (this.target(parameters(0)).gdObject.scaleY < 0)
                }
                case "FlippableCapability::FlippableBehavior::FlippedX" | "FlippedX" => {
                    return inverted != (this.target(parameters(0)).gdObject.scaleX < 0)
                }
                case "Distance" => {
                    val dx : Double = this.number(parameters(0) + ".CenterX()") - this.number(parameters(1) + ".CenterX()")
                    val dy : Double = this.number(parameters(0) + ".CenterY()") - this.number(parameters(1) + ".CenterY()")
                    return inverted != (Math.hypot(dx, dy) <= this.number(parameters(2)))
                }
                case "ObjectVariableAsBoolean" => {
                    val flag : Object = this.variables.get(this.target(parameters(0)).gdObject, parameters(1))
                    return inverted != (_root_.java.lang.Boolean.TRUE.equals(flag) == this.truth(parameters(2)))
                }
                case "PosX" | "PosY" => {
                    val position : Double = this.number(((parameters(0) + ".") + `type`.substring(3)) + "()")
                    return inverted != GDInstructionOperands.compare(position, parameters(1), this.number(parameters(2)))
                }
                case "BoundingBoxCenterX" | "BoundingBoxLeft" | "BoundingBoxRight" | "BoundingBoxCenterY" | "BoundingBoxTop" | "BoundingBoxBottom" => {
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters(0)).gdObject, `type`), parameters(1), this.number(parameters(2)))
                }
                case "PickedInstancesCount" => {
                    return inverted != GDInstructionOperands.compare(this.layers(parameters(0)).size(), parameters(1), this.number(parameters(2)))
                }
                case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" => {
                    return inverted != this.scene.instructions.platforms.moving(this.target(parameters(0)))
                }
                case "PlatformBehavior::CanJump" => {
                    return inverted != this.state.platforms.canJump(this.target(parameters(0)))
                }
                case "PlatformBehavior::IsJumping" => {
                    return inverted != this.state.platforms.jumping(this.target(parameters(0)))
                }
                case "GetArgumentAsBoolean" => {
                    return inverted != this.truth(String.valueOf(this.arguments.get(GDInstructionOperands.unquote(parameters(0)))))
                }
                case _ => {

                }
            }
            if (`type`.equals("LayerVisible")) {
                val layer : GDGameLayer = this.target("Object")
                return inverted != (layer.isVisible() && layer.gdObject.gdLayerName.equals(this.text(parameters(1))))
            }
            if (`type`.equals("Visible")) {
                return inverted != this.target(parameters(0)).isVisible()
            }
            if (`type`.equals("SourisX") || `type`.equals("SourisY")) {
                val layer : String = this.text(parameters(3))
                val coordinate : Double = (if (`type`.equals("SourisX")) this.util.MouseX() + this.state.cameraLeft(layer) else this.util.MouseY() + this.state.cameraTop(layer))
                return inverted != GDInstructionOperands.compare(coordinate, parameters(1), this.number(parameters(2)))
            }
            if (`type`.equals("SourisBouton")) {
                return inverted != this.state.touchStarted
            }
            if (`type`.equals("Egal")) {
                return inverted != GDInstructionOperands.compare(this.number(parameters(0)), parameters(1), this.number(parameters(2)))
            }
            val property : Int = `type`.lastIndexOf("::Property")
            if (property > 0) {
                val name : String = this.propertyPath(String.valueOf(this.arguments.get(parameters(1))), `type`.substring(property + 10))
                val value : Object = this.variables.get(this.target(parameters(0)).gdObject, name)
                if (parameters.length == 2) {
                    return inverted != _root_.java.lang.Boolean.TRUE.equals(value)
                }
                if (value.isInstanceOf[String]) {
                    return inverted != GDInstructionOperands.compare((value.asInstanceOf[String]).compareTo(this.text(parameters(3))), parameters(2), 0)
                }
                return inverted != GDInstructionOperands.compare((value.asInstanceOf[Number]).doubleValue(), parameters(2), this.number(parameters(3)))
            }
            if (`type`.startsWith(this.extension + "::")) {
                return inverted != _root_.java.lang.Boolean.TRUE.equals(this.dispatch(`type`, parameters))
            }
            if ("VarScene".equals(`type`)) {
                if (parameters(0).endsWith("]")) {
                    return inverted != GDInstructionOperands.compare(this.number(parameters(0)), parameters(1), this.number(parameters(2)))
                }
                val path : String = this.indexedPath(parameters(0))
                val left : Object = (if (this.variables.has(this.scene, path)) this.variables.get(this.scene, path) else Integer.valueOf(0))
                return inverted != GDInstructionOperands.compare((left.asInstanceOf[Number]).doubleValue(), parameters(1), this.number(parameters(2)))
            }
            if ("Angle".equals(`type`)) {
                val layer : GDGameLayer = this.arguments.get(parameters(0)).asInstanceOf[GDGameLayer]
                return inverted != GDInstructionOperands.compare(layer.gdObject.Angle(), parameters(1), this.number(parameters(2)))
            }
            val instruction : GDInstruction = new GDInstruction(this.scene, this.game, new Array[BasicArrayList](0), `type`, inverted, parameters)
            instruction.arguments.putAll(this.arguments)
            return instruction.execute()
        }

        private[GDExtensionExpression] def truth(value : String) : Boolean = {
            return ("true".equalsIgnoreCase(value) || "yes".equalsIgnoreCase(value)) || "1".equals(value)
        }

        private[GDExtensionExpression] def overlap(a : GDGameLayer, b : GDGameLayer) : Boolean = {
            return ((((a ne b) && (a.gdObject.X() < b.gdObject.X2())) && (a.gdObject.X2() > b.gdObject.X())) && (a.gdObject.Y() < b.gdObject.Y2())) && (a.gdObject.Y2() > b.gdObject.Y())
        }

        private[GDExtensionExpression] def collides(first : String, second : String) : Boolean = {
            if (!this.arguments.containsKey(first)) {
                return false
            }
            val a : GDGameLayer = this.target(first)

            {
                val iterator_N121184 = this.layers(second).iterator()
                while (iterator_N121184.hasNext()) {
                    val b : GDGameLayer = iterator_N121184.next().asInstanceOf[GDGameLayer]
                    if (this.overlap(a, b)) {
                        return true
                    }
                }
            }
            return false
        }

        private[GDExtensionExpression] def separate(a : GDGameLayer, b : GDGameLayer) : Unit = {
            if (!this.overlap(a, b)) {
                return
            }
            val left : Int = b.gdObject.X() - a.gdObject.X2()
            val right : Int = b.gdObject.X2() - a.gdObject.X()
            val top : Int = b.gdObject.Y() - a.gdObject.Y2()
            val bottom : Int = b.gdObject.Y2() - a.gdObject.Y()
            val dx : Int = (if (Math.abs(left) < Math.abs(right)) left else right)
            val dy : Int = (if (Math.abs(top) < Math.abs(bottom)) top else bottom)
            val horizontal : Boolean = Math.abs(dx) < Math.abs(dy)
            a.setPosition(a.gdObject.X() + ((if (horizontal) dx else 0)), a.gdObject.Y() + ((if (horizontal) 0 else dy)), a.getZP())
            a.updateGDObject(0)
        }

        private[GDExtensionExpression] def target(name : String) : GDGameLayer = {
            val value : Object = this.arguments.get(name)
            if (!(value.isInstanceOf[GDGameLayer])) {
                throw new IllegalArgumentException("Missing object " + name)
            }
            return value.asInstanceOf[GDGameLayer]
        }

        private[GDExtensionExpression] def propertyPath(behavior : String, property : String) : String = {
            return (("__behavior." + behavior) + ".") + property
        }

        def defaultValue(key : String, `type` : String, value : String) : Unit = {
            val path : String = this.propertyPath(String.valueOf(this.arguments.get("Behavior")), key)
            val owner : GDGameLayer = this.target("Object")
            if (!this.variables.has(owner.gdObject, path)) {
                var initial : Object = null
                if (`type`.equals("Number")) {
                    // Some numeric property defaults are serialized with a decimal comma.
                    initial = _root_.java.lang.Double.valueOf((if (value.isEmpty()) 0.0 else _root_.java.lang.Double.parseDouble(value.replace(',', '.'))))
                } else if (`type`.equals("Boolean")) {
                    initial = _root_.java.lang.Boolean.valueOf(value).asInstanceOf[Object]
                } else {
                    initial = value
                }
                this.variables.set(owner.gdObject, path, initial)
            }
        }

        private[GDExtensionExpression] def fieldPath(key : String) : String = {
            return this.propertyPath(String.valueOf(this.arguments.get("Behavior")), key)
        }

        private[GDExtensionExpression] def hasBehaviorField(key : String) : Boolean = {
            return (this.arguments.containsKey("Behavior") && this.arguments.get("Object").isInstanceOf[GDGameLayer]) && this.variables.has(this.target("Object").gdObject, this.fieldPath(key))
        }

        private[GDExtensionExpression] def behaviorField(key : String) : Object = {
            return this.variables.get(this.target("Object").gdObject, this.fieldPath(key))
        }

        override def text(value : String) : String = {
            val expression : String = value.trim()
            if (!this.arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
                val field : Object = this.behaviorField(expression)
                if (field.isInstanceOf[String]) {
                    return field.asInstanceOf[String]
                }
            }
            val dot : Int = expression.indexOf('.')
            val separator : Int = expression.indexOf("::")
            if (((((((dot > 0) && (separator > dot)) && expression.endsWith("()")) && (expression.indexOf('(') == (expression.length() - 2))) && this.arguments.get(expression.substring(0, dot)).isInstanceOf[GDGameLayer]) && (expression.indexOf(' ') < 0)) && (expression.indexOf('+') < 0)) {
                return String.valueOf(this.property(expression.replace("::this.gdUtil.", "::")))
            }
            return super.text(value)
        }

        private[GDExtensionExpression] def property(expression : String) : Object = {
            val dot : Int = expression.indexOf('.')
            val marker : Int = expression.indexOf("::")
            val name : String = expression.substring(dot + 1, marker)
            val behavior : String = String.valueOf(this.arguments.getOrDefault(name, name))
            val owner : GDGameLayer = this.target(expression.substring(0, dot))
            val member : String = expression.substring(marker + 2, expression.length() - 2)
            if ("PlayingCard".equals(behavior) || ("Behavior".equals(name) && "PlayingCard".equals(this.behaviorType))) {
                if (("Value".equals(member) || "SuiteId".equals(member)) || "Id".equals(member)) {
                    return _root_.java.lang.Double.valueOf(GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member))
                }
            }
            if (member.equals("MaxSpeed")) {
                return this.state.platforms.maximumSpeed(owner).asInstanceOf[Object]
            }
            if (member.startsWith("Property")) {
                return this.variables.get(owner.gdObject, this.propertyPath(behavior, member.substring(8)))
            }
            val `type` : String = (if ("Behavior".equals(name) && !this.behaviorType.isEmpty()) this.behaviorType else behavior)
            val node : GDNode = this.game.extensionNode(((((this.extension + "__") + `type`) + "__") + member) + "GDNode", this.registry)
            node.processExtensionParams(Array[Object](this, owner, behavior), new Array[Int](3), new Array[Long](3), new Array[Float](3))
            return node.getReturnValue()
        }

        override def number(source : String) : Double = {
            val expression : String = source.trim().replace("::this.gdUtil.", "::").replace("this.gdUtil.", "")
            if (expression.startsWith("PlayingCard::")) {
                return super.number(expression)
            }
            if (this.hasBehaviorField(expression) && this.behaviorField(expression).isInstanceOf[Number]) {
                return (this.behaviorField(expression).asInstanceOf[Number]).doubleValue()
            }
            if (expression.startsWith("Inventories[")) {
                return super.number(this.structurePath(expression))
            }
            if (expression.startsWith("round(") && expression.endsWith(")")) {
                return Math.round(this.number(expression.substring(6, expression.length() - 1)))
            }
            if (expression.startsWith("RandomFloatInRange(") && expression.endsWith(")")) {
                val args : String = expression.substring(19, expression.length() - 1)
                val split : Int = GDInstructionOperands.operator(args, ",")
                return this.util.RandomFloatInRange(this.number(args.substring(0, split)), this.number(args.substring(split + 1)))
            }
            if (expression.startsWith("max(") && expression.endsWith(")")) {
                val args : String = expression.substring(4, expression.length() - 1)
                val split : Int = GDInstructionOperands.operator(args, ",")
                return Math.max(this.number(args.substring(0, split)), this.number(args.substring(split + 1)))
            }
            // extension object uses the extension registry for its properties.
            val dot : Int = expression.indexOf('.')
            if (((((((((dot > 0) && (expression.indexOf("::") > dot)) && this.arguments.get(expression.substring(0, dot)).isInstanceOf[GDGameLayer]) && expression.endsWith("()")) && (expression.indexOf('(') == (expression.length() - 2))) && (expression.indexOf('*') < 0)) && (expression.indexOf('/') < 0)) && (expression.indexOf('+') < 0)) && (expression.indexOf('-') < 0)) {
                return (this.property(expression).asInstanceOf[Number]).doubleValue()
            }
            return super.number(expression)
        }

        private[GDExtensionExpression] def paintColor(drawing : GDPrimitiveDrawing, color : String, alpha : Int) : Unit = {
            val first : Int = color.indexOf(';')
            val last : Int = color.lastIndexOf(';')
            val rgb : Int = ((Integer.parseInt(color.substring(0, first)) * 65536) + (Integer.parseInt(color.substring(first + 1, last)) * 256)) + Integer.parseInt(color.substring(last + 1))
            drawing.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha << 24, rgb))
        }

        private[GDExtensionExpression] def draw(kind : String, args : Array[String]) : Unit = {
            val drawing : GDPrimitiveDrawing = this.target(args(0)).primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
            kind match {
                case "FillOpacity" => {
                    this.opacity = this.number(args(2)).toInt
                    return
                }
                case "OutlineOpacity" => {
                    this.outlineOpacity = this.number(args(2)).toInt
                    return
                }
                case "OutlineSize" => {
                    this.outlineWidth = this.number(args(2)).toInt
                    return
                }
                case "FillColor" => {
                    this.fillColor = this.color(args(1))
                    return
                }
                case "OutlineColor" => {
                    this.outlineColor = this.color(args(1))
                    return
                }
                case "Rectangle" => {
                    val x : Int = this.number(args(1)).toInt
                    val y : Int = this.number(args(2)).toInt
                    val right : Int = this.number(args(3)).toInt
                    val bottom : Int = this.number(args(4)).toInt
                    val border : Int = this.outlineWidth
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity)
                        drawing.addFillRectangle(x, y, right, bottom)
                    }
                    this.paintColor(drawing, this.fillColor, this.opacity)
                    drawing.addFillRectangle(x + border, y + border, right - border, bottom - border)
                    return
                }
                case "Circle" => {
                    val cx : Int = this.number(args(1)).toInt
                    val cy : Int = this.number(args(2)).toInt
                    val radius : Int = this.number(args(3)).toInt
                    this.paintColor(drawing, this.fillColor, this.opacity)

                    {
                        var row : Int = -radius
                        while (row <= radius) {
                            val chord : Int = Math.sqrt((radius.toDouble * radius) - (row.toDouble * row)).toInt
                            drawing.addFillRectangle(cx - chord, cy + row, (cx + chord) + 1, (cy + row) + 1)
                            row += 1
                        }
                    }
                    return
                }
                case _ => {
                    throw new UnsupportedOperationException("Primitive drawing " + kind)
                }
            }
        }

        private[GDExtensionExpression] def color(arg : String) : String = {
            return (if (arg.contains("::")) String.valueOf(this.property(arg.replace("::this.gdUtil.", "::"))) else this.text(arg))
        }

        def action(`type` : String, inverted : Boolean, parameters : Array[String]) : Unit = {
            if (this.receiverDeleted) {
                return
            }
            `type` match {
                case "PlayingCard::PlayingCard::SetCardId" => {
                    this.setCardId(this.target(parameters(0)), String.valueOf(this.arguments.getOrDefault(parameters(1), parameters(1))), this.number(parameters(2)))
                    return
                }
                case "Tween::TweenBehavior::AddObjectWidthTween2" | "Tween::TweenBehavior::AddObjectHeightTween2" => {
                    this.state.tweens.startSize(this.target(parameters(0)), this.text(parameters(2)), `type`.endsWith("WidthTween2"), this.number(parameters(3)), this.text(parameters(4)), this.state.sceneTime(), (1000 * this.number(parameters(5))).toLong, this.truth(parameters(6)))
                    return
                }
                case "TextObject::ChangeColor" => {
                    this.target(parameters(0)).textStyle().color = GDRichText.rgb(this.text(parameters(1)))
                    return
                }
                case "TextObject::ShowShadow" => {
                    this.target(parameters(0)).textStyle().shadow = "yes".equals(parameters(1)) || _root_.java.lang.Boolean.parseBoolean(parameters(1))
                    return
                }
                case "TextObject::SetOutline" => {
                    val outline : GDRichText = this.target(parameters(0)).textStyle()
                    outline.outline = GDRichText.rgb(this.text(parameters(1)))
                    outline.outlineWidth = this.number(parameters(2)).toInt
                    return
                }
                case "TextObject::SetShadow" => {
                    val shadow : GDRichText = this.target(parameters(0)).textStyle()
                    shadow.shadowColor = GDRichText.rgb(this.text(parameters(1)))
                    shadow.distance = this.number(parameters(3)).toInt
                    shadow.direction = this.number(parameters(4))
                    return
                }
                case "TextObject::Text::SetFontSize" => {
                    this.target(parameters(0)).textStyle().size = Math.max(1, this.number(parameters(2)).toInt)
                    return
                }
                case "TextObject::String" => {
                    val label : GDGameLayer = this.target(parameters(0))
                    val content : String = this.text(parameters(2))
                    label.setText((if ("+".equals(parameters(1))) label.Text() + content else content))
                    return
                }
                case "TiledSpriteObject::Opacity" | "SetX" | "SetY" => {
                    val eventAction : String = (if (`type`.equals("SetX")) "MettreX" else (if (`type`.equals("SetY")) "MettreY" else (if (`type`.equals("TiledSpriteObject::Opacity")) "Opacity" else `type`)))
                    val actionArgs : Array[String] = Arrays.copyOf(parameters, parameters.length)
                    if (`type`.equals("SetX") || `type`.equals("SetY")) {
                        actionArgs(2) = _root_.java.lang.Double.toString(this.number(parameters(2)))
                    }
                    val action : GDInstruction = new GDInstruction(this.scene, this.game, new Array[BasicArrayList](0), eventAction, false, actionArgs)
                    action.arguments.putAll(this.arguments)
                    action.execute()
                    return
                }
                case "RotateTowardAngle" => {
                    val turning : GDGameLayer = this.target(parameters(0))
                    val difference : Double = Math.IEEEremainder(this.number(parameters(1)) - turning.gdObject.Angle(), 360.0)
                    val speedLimit : Double = Math.abs(this.number(parameters(2)))
                    val maxTurn : Double = (if (speedLimit == 0) 180 else speedLimit * this.util.TimeDelta())
                    this.state.eventForces.rotate(turning, Math.max(-maxTurn, Math.min(maxTurn, difference)))
                    return
                }
                case "SetAngle" => {
                    val rotated : GDGameLayer = this.target(parameters(0))
                    rotated.gdObject.setAngle(Math.round(this.number(parameters(2))).toShort, rotated)
                    return
                }
                case "AddForceTowardPosition" | "RotateTowardPosition" => {
                    val aimed : GDGameLayer = this.target(parameters(0))
                    val dx : Double = this.number(parameters(1)) - aimed.gdObject.CenterX()
                    val dy : Double = this.number(parameters(2)) - aimed.gdObject.CenterY()
                    if ((dx == 0) && (dy == 0)) {
                        return
                    }
                    val direction : Double = Math.toDegrees(Math.atan2(dy, dx))
                    if ("AddForceTowardPosition".equals(`type`)) {
                        this.state.eventForces.add(aimed, direction, this.number(parameters(3)))
                    } else {
                        val current : Double = aimed.gdObject.Angle()
                        val speed : Double = Math.abs(this.number(parameters(3)))
                        val limit : Double = (if (speed == 0) 180 else speed * this.util.TimeDelta())
                        val turn : Double = Math.IEEEremainder(direction - current, 360)
                        aimed.gdObject.setAngle(Math.round(current + Math.max(-limit, Math.min(limit, turn))).toShort, aimed)
                    }
                    return
                }
                case "AddForceAL" => {
                    this.state.eventForces.add(this.target(parameters(0)), this.number(parameters(1)), this.number(parameters(2)))
                    return
                }
                case "ClearForces" | "Arreter" => {
                    this.state.eventForces.stop(this.target(parameters(0)))
                    return
                }
                case "SetNumberVariable" => {
                    if (this.hasBehaviorField(parameters(0))) {
                        this.assign(this.target("Object").gdObject, this.fieldPath(parameters(0)), parameters(1), parameters(2))
                        return
                    }
                    this.assign(parameters(0), parameters(1), parameters(2))
                    return
                }
                case "SetBooleanVariable" => {
                    if (this.hasBehaviorField(parameters(0))) {
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters(0)), _root_.java.lang.Boolean.valueOf(this.truth(parameters(1))))
                        return
                    }

                }
                case "SetStringVariable" => {
                    if (!this.hasBehaviorField(parameters(0)) && "=".equals(parameters(1))) {
                        this.variables.set(this.scene, this.indexedPath(parameters(0)), this.text(parameters(2)))
                        return
                    }
                    if (this.hasBehaviorField(parameters(0))) {
                        val prefix : String = (if ("+".equals(parameters(1))) String.valueOf(this.behaviorField(parameters(0))) else "")
                        this.variables.set(this.target("Object").gdObject, this.fieldPath(parameters(0)), prefix + this.text(parameters(2)))
                        return
                    }

                }
                case "PlaySound" => {
                    this.game.playExtensionSound(parameters(1))
                    return
                }
                case "SceneVariablePushNumber" | "SceneVariableRemoveAt" | "GlobalVariableRemoveAt" | "GlobalVariablePushString" | "PushStringToObjectVariable" | "CopyVariableToArgument" | "CopyVariableToArgument2" | "CopyArgumentToVariable" | "CopyArgumentToVariable2" | "SetZOrder" | "VariableRemoveChild" => {
                    val operation : String = (if ("CopyArgumentToVariable".equals(`type`)) "CopyArgumentToVariable2" else `type`)
                    val copyOut : Boolean = `type`.equals("CopyVariableToArgument") || `type`.equals("CopyVariableToArgument2")
                    val operands : Array[String] = (if (copyOut) Array[String](parameters(0), this.indexedPath(parameters(1))) else parameters)
                    val instruction : GDInstruction = new GDInstruction(this.scene, this.game, new Array[BasicArrayList](0), operation, false, operands)
                    instruction.arguments.putAll(this.arguments)
                    instruction.execute()
                    return
                }
                case "ResetTimer" => {
                    this.state.resetTimer(this.text(parameters(1)))
                    return
                }
                case "RemoveTimer" => {
                    this.state.removeTimer(this.text(parameters(1)))
                    return
                }
                case "ModVarGlobal" => {
                    this.assign(this.game, this.indexedPath(parameters(0)), parameters(1), parameters(2))
                    return
                }
                case "ModVarGlobalTxt" => {

                    {
                        val path : String = this.indexedPath(parameters(0))
                        val before : String = (if ("+".equals(parameters(1)) && this.variables.has(this.game, path)) this.variables.get(this.game, path).toString() else "")
                        this.variables.set(this.game, path, before + this.text(parameters(2)))
                        return
                    }
                    this.variables.set(this.game, this.indexedPath(parameters(0)), _root_.java.lang.Boolean.valueOf(this.truth(parameters(1))))
                    return
                }
                case "SetGlobalVariableAsBoolean" => {
                    this.variables.set(this.game, this.indexedPath(parameters(0)), _root_.java.lang.Boolean.valueOf(this.truth(parameters(1))))
                    return
                }
                case "ResetObjectTimer" => {
                    this.state.resetObjectTimer(this.target(parameters(0)), this.text(parameters(1)))
                    return
                }
                case "RemoveObjectTimer" => {
                    this.state.removeObjectTimer(this.target(parameters(0)), this.text(parameters(1)))
                    return
                }
                case "SetReturnBoolean" => {
                    this.returned = _root_.java.lang.Boolean.valueOf(this.truth(parameters(0)))
                    this.hasReturn = true
                    return
                }
                case "SetReturnString" => {
                    this.returned = this.text(parameters(0))
                    this.hasReturn = true
                    return
                }
                case "EnableEffect" | "SetEffectStringParameter" => {
                    val effect : GDInstruction = new GDInstruction(this.scene, this.game, new Array[BasicArrayList](0), `type`, false, parameters)
                    effect.arguments.putAll(this.arguments)
                    effect.execute()
                    return
                }
                case "SetSceneVariableAsBoolean" => {
                    this.variables.set(this.scene, this.indexedPath(parameters(0)), _root_.java.lang.Boolean.valueOf(this.truth(parameters(1))))
                    return
                }
                case "Create" => {
                    val name : String = parameters(1)
                    if (!this.factories.containsKey(name)) {
                        throw new IllegalArgumentException("No creation binding for " + name)
                    }
                    val created : GDGameLayer = this.factories.get(name).create(this.state, this.number(parameters(2)).toInt, this.number(parameters(3)).toInt, this.text(parameters(4)))
                    this.layers(name).add(created)
                    this.select(name, created)
                    return
                }
                case "ChangeWidth" | "ChangeHeight" => {
                    val target : GDGameLayer = this.target(parameters(0))
                    val size : Int = this.number(parameters(2)).toInt
                    if (!"=".equals(parameters(1))) {
                        throw new UnsupportedOperationException((`type` + " ") + parameters(1))
                    }
                    target.gdObject.updateSize((if (`type`.equals("ChangeWidth")) size else target.gdObject.width), (if (`type`.equals("ChangeHeight")) size else target.gdObject.height))
                    target.updateSize()
                    return
                }
                case "Delete" => {

                    {
                        val iterator_N138373 = this.layers(parameters(0)).iterator()
                        while (iterator_N138373.hasNext()) {
                            val anyType : GDGameLayer = iterator_N138373.next().asInstanceOf[GDGameLayer]
                            if (!anyType.isDestroyed()) {
                                anyType.setDestroyed(true)
                            }
                        }
                    }
                    this.layers(parameters(0)).clear()
                    if ("Object".equals(parameters(0)) && this.arguments.containsKey("Behavior")) {
                        this.receiverDeleted = true
                    }
                    this.arguments.remove(parameters(0))
                    return
                }
                case "TopDownMovementBehavior::SimulateLeftKey" | "TopDownMovementBehavior::SimulateRightKey" | "TopDownMovementBehavior::SimulateUpKey" | "TopDownMovementBehavior::SimulateDownKey" => {
                    this.state.topDown.control(this.target(parameters(0)), `type`.substring(`type`.indexOf("::Simulate") + 10, `type`.length() - 3))
                    return
                }
                case "PlatformBehavior::SimulateRightKey" | "PlatformBehavior::SimulateLeftKey" => {
                    this.state.platforms.control(this.target(parameters(0)), (if (`type`.endsWith("RightKey")) "Right" else "Left"))
                    return
                }
                case "PlatformBehavior::MaxSpeed" => {
                    this.state.platforms.setMaximumSpeed(this.target(parameters(0)), this.number(parameters(3)))
                    return
                }
                case "PlatformBehavior::IgnoreDefaultControls" => {
                    this.state.platforms.ignoreControls(this.target(parameters(0)), this.truth(parameters(2)))
                    return
                }
                case "PlatformBehavior::ChangePlatformType" => {
                    this.state.platforms.jumpThrough(this.target(parameters(0)), "Jumpthru".equals(this.text(parameters(2))))
                    return
                }
                case "SetBooleanObjectVariable" | "SetObjectVariableAsBoolean" => {
                    this.variables.set(this.target(parameters(0)).gdObject, parameters(1), _root_.java.lang.Boolean.valueOf(this.truth(parameters(2))))
                    return
                }
                case "SeparateFromObjects" => {

                    {
                        val iterator_N139528 = this.layers(parameters(1)).iterator()
                        while (iterator_N139528.hasNext()) {
                            val other : GDGameLayer = iterator_N139528.next().asInstanceOf[GDGameLayer]
                            this.separate(this.target(parameters(0)), other)
                        }
                    }
                    return
                }
                case "SetStringObjectVariable" => {
                    val ownerLayer : GDGameLayer = this.target(parameters(0))
                    val fieldName : String = this.indexedPath(parameters(1))
                    val prefix : String = (if ("+".equals(parameters(2)) && this.variables.has(ownerLayer.gdObject, fieldName)) String.valueOf(this.variables.get(ownerLayer.gdObject, fieldName)) else "")
                    this.variables.set(ownerLayer.gdObject, fieldName, prefix + this.text(parameters(3)))
                    return
                }
                case "SetNumberObjectVariable" | "ModVarObjet" => {
                    this.assign(this.target(parameters(0)).gdObject, parameters(1), parameters(2), parameters(3))
                    return
                }
                case _ => {

                }
            }
            if (`type`.startsWith("PrimitiveDrawing::")) {
                this.draw(`type`.substring("PrimitiveDrawing::".length()), parameters)
                return
            }
            if (((`type`.equals("Montre") || `type`.equals("Cache")) || `type`.equals("Show")) || `type`.equals("Hide")) {
                this.target(parameters(0)).setVisible(`type`.equals("Montre") || `type`.equals("Show"))
                return
            }
            val separator : Int = `type`.lastIndexOf("::")
            if (separator > 0) {
                val member : String = `type`.substring(separator + 2)
                if (member.startsWith("SetProperty") && (parameters.length == 3)) {
                    val behavior : String = String.valueOf(this.arguments.getOrDefault(parameters(1), parameters(1)))
                    val path : String = this.propertyPath(behavior, member.substring("SetProperty".length()))
                    this.variables.set(this.target(parameters(0)).gdObject, path, _root_.java.lang.Boolean.valueOf(this.truth(parameters(2))))
                    return
                }
                if (member.startsWith("SetProperty") && (parameters.length == 4)) {
                    val behavior : String = String.valueOf(this.arguments.getOrDefault(parameters(1), parameters(1)))
                    val path : String = this.propertyPath(behavior, member.substring("SetProperty".length()))
                    val owner : Object = this.target(parameters(0)).gdObject
                    if (this.variables.get(owner, path).isInstanceOf[String]) {
                        this.variables.set(owner, path, this.text(parameters(3)))
                    } else {
                        this.assign(owner, path, parameters(2), parameters(3))
                    }
                    return
                }
                if ((parameters.length >= 4) && parameters(2).equals("=")) {
                    val node : GDNode = this.game.extensionNode(`type`.replace("::", "__") + "GDNode", this.registry)
                    val objects : Array[Object] = Array[Object](this, this.target(parameters(0)), parameters(1), _root_.java.lang.Double.valueOf(this.number(parameters(3))))
                    node.processExtensionParams(objects, new Array[Int](4), new Array[Long](4), new Array[Float](4))
                    return
                }
            }
            if (`type`.startsWith(this.extension + "::")) {
                this.dispatch(`type`, parameters)
                return
            }
            throw new UnsupportedOperationException("Extension action " + `type`)
        }

        def setResult(expression : String) : Unit = {
            this.result = this.number(expression)
        }

    }

}


