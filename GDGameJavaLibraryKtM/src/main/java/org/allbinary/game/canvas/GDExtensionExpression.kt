
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import java.util.Arrays
import org.allbinary.util.BasicArrayList
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.color.BasicColorFactory
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDNode
import org.allbinary.game.layer.GDPrimitiveDrawing
import org.allbinary.game.layer.GDRichText
import java.util.HashMap

open class GDExtensionExpression : GDNode {
    companion object {
        private fun contains(picks: Array<GDGameLayer?>?, layer: GDGameLayer?): Boolean {
            for (picked in picks!!) {
                if (picked === layer) {
                    return true
                }
            }
            return false
        }

        private fun hasSelection(picks: Array<GDGameLayer?>?, layers: ArrayList<GDGameLayer?>?): Boolean {
            for (picked in picks!!) {
                if (layers!!.contains(picked)) {
                    return true
                }
            }
            return false
        }

    }

    private var game: GDGlobals? = null

    private var registry: Any? = null

    private var names: Array<String?>? = null

    private var result: Any? = 0

    constructor(id: Int, game: GDGlobals?, registry: Any?, names: Array<String?>?) : super(id) {
        this.game = game
        this.names = names
        this.registry = registry
    }

    public override fun processExtensionParams(objects: Array<Any?>, ints: IntArray, longs: LongArray, floats: FloatArray): Boolean {
        val frame: GDExtensionExpression.Frame = GDExtensionExpression.Frame(GDSceneGlobals.current(), this.game, this.registry)
        if (objects != null && objects.size > 0 && objects[0] is HashMap<*, *>) {
            for (item in (objects[0] as HashMap<*, *>?)!!.entries) {
                var entry: MutableMap.MutableEntry<*, *>? = item
                if (entry!!.value is GDGameLayer) {
                    frame.bind(java.lang.String.valueOf(entry!!.key), entry!!.value)
                }
            }
        }
        var i: Int = 1
        while (i < this.names!!.size) {
            if (objects != null && i < objects.size && objects[i] != null) {
                frame.bind(this.names!![i], objects[i])
            } else if (ints != null && i < ints.size) {
                frame.bind(this.names!![i], ints[i])
            }
            i++
        }
        try {
            if (objects != null && objects.size > 0 && objects[0] is Array<*>) {
                for (entry_1 in (objects[0] as Array<Array<String?>?>?)!!) {
                    frame.defaultValue(entry_1!![0], entry_1!![1], entry_1!![2])
                }
            }
            this.evaluate(frame)
            this.result = if (frame.hasReturn) frame.returned else java.lang.Double.valueOf(frame.result)
            return true
        } catch (problem: Exception) {
            throw IllegalStateException(problem)
        }
        throw IllegalStateException()
    }

    open fun applyTo(caller: GDInstruction?, layer: GDGameLayer?, defaults: Array<Array<String?>?>?) {
        val args: Array<Any?> = arrayOfNulls<Any>(this.names!!.size)
        args[0] = defaults
        args[1] = layer
        args[2] = caller!!.p(1)
        var i: Int = 3
        while (i < args.size) {
            val argument: String? = caller!!.p(i - 1)
            if (this.numericParameter(i)) {
                args[i] = java.lang.Double.valueOf(caller!!.n(i - 1))
            } else {
                args[i] = argument
            }
            i++
        }
        this.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
    }

    open fun processBehavior(scene: GDSceneGlobals?, params: Array<String?>?, types: Array<String?>?, index: Int, picks: Array<GDGameLayer?>?, vararg factories: GDExtensionObjectList?): Boolean {
        val factories: Array<GDExtensionObjectList?> = factories as Array<GDExtensionObjectList?>
        val frame: GDExtensionExpression.Frame = GDExtensionExpression.Frame(scene, this.game, this.registry)
        val layers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        frame.context = picks
        frame.collect(params!![0], layers)
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < layers.size)) {
                break
            }
            val layer: GDGameLayer? = layers.get(i)
            if (index >= 0 && i != index) {
                continue
            }
            if (picks!!.size > 0 && !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers)) {
                continue
            }
            val args: Array<Any?> = arrayOfNulls<Any>(this.names!!.size)
            args[1] = layer
            var p: Int = 1
            while (p < types!!.size && p < params!!.size) {
                if (("objectListOrEmptyIfJustDeclared".equals(types!![p]) || "objectList".equals(types!![p])) && factories.size > 0) {
                    args[p + 1] = factories[0]
                } else if ("expression".equals(types!![p])) {
                    args[p + 1] = java.lang.Double.valueOf(frame.number(params!![p]))
                } else {
                    args[p + 1] = frame.text(params!![p])
                }
                p++
            }
            if (args.size == types!!.size + 2 && "Value".equals(this.names!![this.names!!.size - 1]) && params!!.size > types!!.size) {
                val valueIndex: Int = if ("=".equals(params!![types!!.size - 1])) types!!.size else types!!.size + 1
                if (valueIndex < params!!.size) {
                    args[args.size - 1] = frame.number(params!![valueIndex])
                }
            }
            this.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
        }
        return true
    }

    open fun initializeBehavior(layers: BasicArrayList?, behavior: String?, defaults: Array<Array<String?>?>?) {
        val variables: GDInstructionVariables = GDSceneGlobals.current()!!.instructions.variables
        val initialized: String = "__behavior." + behavior + ".__initialized"
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (variables.has(layer.gdObject, initialized)) {
                continue
            }
            val parameters: Array<Any?> = arrayOf<Any?>(defaults, layer, behavior)
            this.processExtensionParams(parameters, IntArray(3), LongArray(3), FloatArray(3))
            variables.set(layer.gdObject, initialized, true)
        }
    }

    open fun stepBehavior(layers: BasicArrayList?, behavior: String?, defaults: Array<Array<String?>?>?) {
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (!GDSceneGlobals.current()!!.instructions.enabled(layer, behavior)) {
                continue
            }
            val parameters: Array<Any?> = arrayOf<Any?>(defaults, layer, behavior)
            this.processExtensionParams(parameters, IntArray(3), LongArray(3), FloatArray(3))
        }
    }

    open fun operatorGetter(): String? {
        return ""
    }

    open fun numericParameter(position: Int): Boolean {
        return false
    }

    open fun evaluate(frame: GDExtensionExpression.Frame?) {
        throw UnsupportedOperationException("Missing expression body")
    }

    public override fun getReturnValue(): Any? {
        return this.result
    }

    open class Frame : GDInstructionOperands {
        private val groups: HashMap<String?, ArrayList<GDGameLayer?>?> = HashMap<String?, ArrayList<GDGameLayer?>?>()

        private val factories: HashMap<String?, GDExtensionObjectList?> = HashMap<String?, GDExtensionObjectList?>()

        private var iterationCount: Int = 0

        open fun canContinue(): Boolean {
            if (++this.iterationCount > 1000000) {
                throw IllegalStateException("Extension loop did not finish")
            }
            return true
        }

        open fun repetitions(expression: String?): Int {
            return Math.max(0, this.number(expression).toInt())
        }

        private fun indexedPath(path: String?): String? {
            var start: Int = (path!! as java.lang.String).indexOf(91)
            if (start < 0) {
                return path
            }
            val result: StringBuilder = StringBuilder(path!!.substring(0, start))
            while (start >= 0) {
                val end: Int = (path!! as java.lang.String).indexOf(93, start + 1)
                if (end < 0) {
                    throw IllegalArgumentException(path)
                }
                val key: String = path!!.substring(start + 1, end)
                if (key.contains("GetArgumentAsString(")) {
                    result.append('.')!!.append(this.text(key))
                } else if (this.arguments.get(key) is String) {
                    result.append('.')!!.append(this.arguments.get(key))
                } else {
                    result.append('.')!!.append(this.number(key).toInt())
                }
                start = (path!! as java.lang.String).indexOf(91, end + 1)
                result.append(path, end + 1, (if (start < 0) path!!.length else start))
            }
            return result.toString()
        }

        internal var result: Double = 0.0

        internal var returned: Any? = 0

        internal var hasReturn: Boolean = false

        private var receiverDeleted: Boolean = false

        private var registry: Any? = null

        constructor(scene: GDSceneGlobals?, game: GDGlobals?, registry: Any?) : super(scene, game) {
            this.registry = registry
        }

        open fun bind(name: String?, value: Any?) {
            val layers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            if (value is GDExtensionObjectList) {
                val factory: GDExtensionObjectList? = value as GDExtensionObjectList?
                this.factories.put(name, factory)
                this.bind(name, factory!!.instances)
                return
            }
            if (value is BasicArrayList) {
                val group: BasicArrayList? = value as BasicArrayList?
                var i: Int = 0
                while (i < group!!.size()) {
                    layers.add(group!!.get(i) as GDGameLayer)
                    i++
                }
            } else if (value is Array<*>) {
                for (layer in (value as Array<GDGameLayer?>?)!!) {
                    if (layer != null) {
                        layers.add(layer)
                    }
                }
            } else if (value is GDGameLayer) {
                layers.add(value as GDGameLayer?)
            } else {
                this.arguments.put(name, value)
                return
            }
            this.groups.put(name, layers)
            if (!layers.isEmpty()) {
                this.select(name, layers.get(0))
            }
        }

        open fun layers(name: String?): ArrayList<GDGameLayer?>? {
            if (!this.groups.containsKey(name)) {
                throw IllegalArgumentException("No object argument " + name)
            }
            return this.groups.get(name)
        }

        open fun snapshot(name: String?): ArrayList<GDGameLayer?>? {
            return ArrayList<GDGameLayer?>(this.layers(name))
        }

        open fun select(name: String?, layer: GDGameLayer?) {
            this.arguments.put(name, layer)
        }

        public override fun collect(name: String?, list: ArrayList<GDGameLayer?>?) {
            if (this.groups.containsKey(name)) {
                list!!.clear()
                if (this.arguments.get(name) is GDGameLayer) {
                    list!!.add(this.arguments.get(name) as GDGameLayer?)
                }
            } else {
                super.collect(name, list)
            }
        }

        public override fun countInstances(name: String?, picked: Boolean): Int {
            if (this.groups.containsKey(name)) {
                return this.groups.get(name)!!.size
            }
            return super.countInstances(name, picked)
        }

        open fun childKeys(source: String?): ArrayList<String?>? {
            val keys: ArrayList<String?> = ArrayList<String?>()
            val container: Any? = this.variables!!.get(this.scene, source)
            if (container is MutableMap<*, *>) {
                for (key in (container as MutableMap<*, *>?)!!.keys) {
                    keys.add(java.lang.String.valueOf(key))
                }
            } else if ((container!! as java.lang.Object).getClass().isArray()) {
                var i: Int = 0
                while (i < java.lang.reflect.Array.getLength(container)) {
                    keys.add(java.lang.Integer.toString(i))
                    i++
                }
            }
            return keys
        }

        open fun bindChild(source: String?, key: String?, keyName: String?, valueName: String?) {
            val container: Any? = this.variables!!.get(this.scene, source)
            val child: Any? = if (container is MutableMap<*, *>) (container as MutableMap<*, *>?)!!.get(key) else java.lang.reflect.Array.get(container, java.lang.Integer.parseInt(key))
            if (!keyName!!.isEmpty()) {
                this.arguments.put(keyName, key)
            }
            if (!valueName!!.isEmpty()) {
                this.arguments.put(valueName, child)
            }
        }

        open fun animateClones() {
            val source: GDGameLayer? = this.target("Object")
            if (source!!.isDestroyed()) {
                return
            }
            var shadows: GDShadowClones? = this.state!!.shadows.get(source)
            if (shadows == null) {
                shadows = GDShadowClones(source)
                this.state!!.shadows.put(source, shadows)
            }
            shadows!!.animate(this.state, this.factories.get("Clone"), this.number("ClonesCount").toInt(), this.number("FramesGap").toInt(), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchScaleX")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchScaleY")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchAngle")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchAnimation")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchAnimationFrame")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchHorizontalFlip")), java.lang.Boolean.TRUE!!.equals(this.behaviorField("MatchVerticalFlip")))
        }

        open fun snapPointyGrid() {
            val width: Double = this.number("CellWidth")
            val height: Double = this.number("CellHeight")
            if (width <= 0.0 || height <= 0.0) {
                return
            }
            val offsetX: Double = this.number("OffsetX")
            val offsetY: Double = this.number("OffsetY")
            for (layer in this.layers("Object")!!) {
                val z: Double = (layer!!.gdObject.Y().toDouble() - offsetY) * 4.0 / (3.0 * height)
                val x: Double = (layer!!.gdObject.X().toDouble() - offsetX) / width - 0.5 * z
                val y: Double = -x - z
                var column: Double = Math.floor(x + 0.5)
                var row: Double = Math.floor(z + 0.5)
                val diagonal: Double = Math.floor(y + 0.5)
                val dx: Double = Math.abs(column - x)
                val dy: Double = Math.abs(diagonal - y)
                val dz: Double = Math.abs(row - z)
                if (dx > dy && dx > dz) {
                    column = -diagonal - row
                } else if (dy <= dz) {
                    row = -column - diagonal
                }
                val px: Int = Math.round((column + row * 0.5) * width + offsetX).toInt()
                val py: Int = Math.round(row * 0.75 * height + offsetY).toInt()
                layer!!.setPosition(px, py, layer!!.getZP())
                layer!!.updateGDObject(0L)
            }
        }

        open fun setNoiseFrequency() {
            val name: String = this.extension + "/" + this.arguments.get("Name")
            this.state!!.noiseFrequencies.put(name, java.lang.Double.parseDouble(java.lang.String.valueOf(this.arguments.get("Frequency"))))
        }

        open fun readNoiseFrequency() {
            val name: String = this.extension + "/" + this.arguments.get("Name")
            this.result = this.state!!.noiseFrequencies.getOrDefault(name, 0.0)!!
        }

        open fun assign(path: String?, op: String?, source: String?) {
            this.assign(this.scene, this.indexedPath(path), op, source)
        }

        private fun assign(owner: Any?, path: String?, op: String?, source: String?) {
            val right: Double = this.number(source)
            if ("=".equals(op)) {
                this.variables!!.set(owner, path, right)
                return
            }
            val left: Double = if (this.variables!!.has(owner, path)) (this.variables!!.get(owner, path) as Number?)!!.toDouble() else 0.0
            when (op!!) {
                "+" -> {
                    this.variables!!.set(owner, path, left + right)
                }
                "-" -> {
                    this.variables!!.set(owner, path, left - right)
                }
                "*" -> {
                    this.variables!!.set(owner, path, left * right)
                }
                "/" -> {
                    this.variables!!.set(owner, path, left / right)
                }
                else -> {
                    throw IllegalArgumentException("Assignment " + op)
                }
            }
        }

        open fun firstStep(event: String?): Boolean {
            val layer: GDGameLayer? = this.target("Object")
            val key: String? = this.propertyPath(java.lang.String.valueOf(this.arguments.get("Behavior")), "firstStep" + event)
            if (this.variables!!.has(layer!!.gdObject, key)) {
                return false
            }
            this.variables!!.set(layer!!.gdObject, key, java.lang.Boolean.TRUE)
            return true
        }

        private fun timerSeconds(params: Array<String?>?): Double {
            return this.state!!.objectSeconds(this.target(params!![0]), this.text(params!![1]))
        }

        private fun dispatch(type: String?, parameters: Array<String?>?): Any? {
            val function: GDNode? = this.game!!.extensionNode((type!! as java.lang.String).replace("::", "__") + "GDNode", this.registry!!)
            val callerSlot: Boolean = function is GDExtensionExpression && type!!.indexOf("::") == (type!! as java.lang.String).lastIndexOf("::") && parameters!!.size > (function as GDExtensionExpression?)!!.names!!.size && this.arguments.get(parameters!![0]) is GDGameLayer
            val start: Int = if (parameters!!.size > 0 && (parameters!![0]!!.isEmpty() || callerSlot)) 1 else 0
            val args: Array<Any?> = arrayOfNulls<Any>(parameters!!.size + 1)
            var i: Int = start
            while (i < parameters!!.size) {
                val token: String? = parameters!![i]
                val dot: Int = (token!! as java.lang.String).indexOf(46)
                if (this.factories.containsKey(token)) {
                    args[i - start + 1] = this.factories.get(token)
                } else if (dot > 0 && this.arguments.get(token!!.substring(0, dot)) is MutableMap<*, *>) {
                    args[i - start + 1] = this.variables!!.get(this.arguments.get(token!!.substring(0, dot)), token!!.substring(dot + 1))
                } else if (this.arguments.containsKey(token)) {
                    args[i - start + 1] = this.arguments.get(token)
                } else if (function is GDExtensionExpression && (function as GDExtensionExpression?)!!.numericParameter(i - start + 1) && !token!!.isEmpty()) {
                    args[i - start + 1] = this.number(token)
                } else if (token!!.contains("::")) {
                    args[i - start + 1] = this.property((token!! as java.lang.String).replace("::this.gdUtil.", "::"))
                } else {
                    args[i - start + 1] = this.text(token)
                }
                i++
            }
            if (function is GDExtensionExpression) {
                val action: GDExtensionExpression? = function as GDExtensionExpression?
                val getterName: String? = action!!.operatorGetter()
                if (!getterName!!.isEmpty() && args.size > 2 && parameters!!.size >= start + 2) {
                    val operator: String? = parameters!![start]
                    val operand: Double = this.number(parameters!![start + 1])
                    val target: Int = action!!.names!!.size - 1
                    System.arraycopy(args, 3, args, 1, target - 1)
                    var value: Double = operand
                    if (!"=".equals(operator)) {
                        val getter: GDNode? = this.game!!.extensionNode(getterName!!, this.registry!!)
                        getter!!.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
                        val previous: Double = (getter!!.getReturnValue() as Number?)!!.toDouble()
                        when (operator!!) {
                            "+" -> {
                                value = previous + operand
                            }
                            "-" -> {
                                value = previous - operand
                            }
                            "*" -> {
                                value = previous * operand
                            }
                            "/" -> {
                                value = previous / operand
                            }
                            else -> {
                                throw IllegalArgumentException("Unsupported operator " + operator)
                            }
                        }
                    }
                    args[target] = value
                }
            }
            function!!.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
            return function!!.getReturnValue()
        }

        open fun condition(type: String?, inverted: Boolean, parameters: Array<String?>?): Boolean {
            if (this.receiverDeleted) {
                return false
            }
            if (type!!.startsWith("PlayingCard::PlayingCard::Check")) {
                return inverted != this.checkCard(this.target(parameters!![0]), type, java.lang.String.valueOf(this.arguments.getOrDefault(parameters!![1], parameters!![1])), parameters!![2])
            }
            if ("GlobalVolume".equals(type)) {
                return inverted != GDInstructionOperands.compare(this.game!!.masterVolume(), parameters!![1], this.number(parameters!![2]))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".equals(type) || "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".equals(type)) {
                return inverted != this.state!!.justSwitched(this.target(parameters!![0]), type!!.endsWith("BeenChecked"))
            }
            if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".equals(type)) {
                val button: GDGameLayer? = this.target(parameters!![0])
                return inverted != (button!!.isVisible() && this.state!!.hovered(button, this.util!!.MouseX(), this.util!!.MouseY()))
            }
            if ("ObjectTimer".equals(type)) {
                return inverted != this.timerSeconds(parameters) > this.number(parameters!![2])
            }
            if ("CompareObjectTimer".equals(type)) {
                return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters!![2], this.number(parameters!![3]))
            }
            when (type!!) {
                "VarGlobal" -> {
                    return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters!![0])), parameters!![1], this.number(parameters!![2]))
                }
                "NumberVariable", "BuiltinCommonInstructions::CompareNumbers" -> {
                    return inverted != GDInstructionOperands.compare(this.number(parameters!![0]), parameters!![1], this.number(parameters!![2]))
                }
                "BehaviorActivated" -> {
                    return inverted != this.state!!.enabled(this.target(parameters!![0]), java.lang.String.valueOf(this.arguments.getOrDefault(parameters!![1], parameters!![1])))
                }
                "Speed", "Vitesse" -> {
                    return inverted != GDInstructionOperands.compare(this.state!!.eventForces.speed(this.target(parameters!![0])), parameters!![1], this.number(parameters!![2]))
                }
                "MouseButtonPressed" -> {
                    return inverted != this.state!!.pointerDown()
                }
                "IsCursorOnObject" -> {
                    return inverted != this.state!!.hovered(this.target(parameters!![0]), this.util!!.MouseX(), this.util!!.MouseY())
                }
                "CompareObjectText", "TextObject::String" -> {
                    return inverted != GDInstructionOperands.compare(this.target(parameters!![0])!!.Text().compareTo(this.text(parameters!![2])!!).toDouble(), parameters!![1], 0.0)
                }
                "VarObjet" -> {
                    val layer: GDGameLayer? = this.target(parameters!![0])
                    val path: String? = this.indexedPath(parameters!![1])
                    val current: Any? = if (this.variables!!.has(layer!!.gdObject, path)) this.variables!!.get(layer!!.gdObject, path) else 0
                    val numericText: String = (java.lang.String.valueOf(current)!! as java.lang.String).trim()
                    val number: Double = if (numericText.isEmpty()) 0.0 else java.lang.Double.parseDouble(numericText)
                    return inverted != GDInstructionOperands.compare(number, parameters!![2], this.number(parameters!![3]))
                }
                "VariableChildExists2" -> {
                    if (this.arguments.containsKey(parameters!![0])) {
                        return inverted != this.variables!!.has(this.arguments.get(parameters!![0]), this.text(parameters!![1]))
                    }
                }
                "BooleanVariable" -> {
                    if (parameters!![0]!!.contains("[")) {
                        return inverted != (java.lang.Boolean.TRUE!!.equals(this.variables!!.get(this.scene, this.indexedPath(parameters!![0]))) == this.truth(parameters!![1]))
                    }
                    if (this.arguments.containsKey(parameters!![0])) {
                        return inverted != (this.truth(java.lang.String.valueOf(this.arguments.get(parameters!![0]))) == this.truth(parameters!![1]))
                    }
                    if (this.hasBehaviorField(parameters!![0])) {
                        return inverted != (java.lang.Boolean.TRUE!!.equals(this.behaviorField(parameters!![0])) == this.truth(parameters!![1]))
                    }
                }
                "StringVariable" -> {
                    if (this.arguments.containsKey(parameters!![0]) || this.hasBehaviorField(parameters!![0])) {
                        val source: Any? = if (this.arguments.containsKey(parameters!![0])) this.arguments.get(parameters!![0]) else this.behaviorField(parameters!![0])
                        return inverted != GDInstructionOperands.compare(java.lang.String.valueOf(source)!!.compareTo(this.text(parameters!![2])!!).toDouble(), parameters!![1], 0.0)
                    }
                }
                "CompareArgumentAsString" -> {
                    val argument: String? = java.lang.String.valueOf(this.arguments.getOrDefault(this.text(parameters!![0]), ""))
                    return inverted != GDInstructionOperands.compare(argument!!.compareTo(this.text(parameters!![2])!!).toDouble(), parameters!![1], 0.0)
                }
                "TiledSpriteObject::Opacity" -> {
                    return inverted != GDInstructionOperands.compare(this.target(parameters!![0])!!.gdObject.opacity.toDouble(), parameters!![1], this.number(parameters!![2]))
                }
                "SceneVariableAsBoolean" -> {
                    return inverted != (java.lang.Boolean.TRUE!!.equals(this.variables!!.get(this.scene, parameters!![0])) == this.truth(parameters!![1]))
                }
                "DepartScene" -> {
                    return inverted != this.state!!.sceneStarted
                }
                "KeyFromTextPressed" -> {
                    return inverted != this.state!!.held(this.text(parameters!![1]))
                }
                "KeyFromTextReleased" -> {
                    return inverted != this.state!!.justReleased(this.text(parameters!![1]))
                }
                "CollisionNP" -> {
                    return inverted != this.collides(parameters!![0], parameters!![1])
                }
                "FlippableCapability::FlippableBehavior::FlippedY", "FlippedY" -> {
                    return inverted != this.target(parameters!![0])!!.gdObject.scaleY < 0.0f
                }
                "FlippableCapability::FlippableBehavior::FlippedX", "FlippedX" -> {
                    return inverted != this.target(parameters!![0])!!.gdObject.scaleX < 0.0f
                }
                "Distance" -> {
                    val dx: Double = this.number(parameters!![0] + ".CenterX()") - this.number(parameters!![1] + ".CenterX()")
                    val dy: Double = this.number(parameters!![0] + ".CenterY()") - this.number(parameters!![1] + ".CenterY()")
                    return inverted != Math.hypot(dx, dy) <= this.number(parameters!![2])
                }
                "ObjectVariableAsBoolean" -> {
                    val flag: Any? = this.variables!!.get(this.target(parameters!![0])!!.gdObject, parameters!![1])
                    return inverted != (java.lang.Boolean.TRUE!!.equals(flag) == this.truth(parameters!![2]))
                }
                "PosX", "PosY" -> {
                    val position: Double = this.number(parameters!![0] + "." + type!!.substring(3) + "()")
                    return inverted != GDInstructionOperands.compare(position, parameters!![1], this.number(parameters!![2]))
                }
                "BoundingBoxCenterX", "BoundingBoxLeft", "BoundingBoxRight", "BoundingBoxCenterY", "BoundingBoxTop", "BoundingBoxBottom" -> {
                    return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters!![0])!!.gdObject, type), parameters!![1], this.number(parameters!![2]))
                }
                "PickedInstancesCount" -> {
                    return inverted != GDInstructionOperands.compare(this.layers(parameters!![0])!!.size.toDouble(), parameters!![1], this.number(parameters!![2]))
                }
                "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> {
                    return inverted != this.scene!!.instructions.platforms.moving(this.target(parameters!![0]))
                }
                "PlatformBehavior::CanJump" -> {
                    return inverted != this.state!!.platforms.canJump(this.target(parameters!![0]))
                }
                "PlatformBehavior::IsJumping" -> {
                    return inverted != this.state!!.platforms.jumping(this.target(parameters!![0]))
                }
                "GetArgumentAsBoolean" -> {
                    return inverted != this.truth(java.lang.String.valueOf(this.arguments.get(GDInstructionOperands.unquote(parameters!![0]))))
                }
                else -> {
                }
            }
            if (type!!.equals("LayerVisible")) {
                val layer_1: GDGameLayer? = this.target("Object")
                return inverted != (layer_1!!.isVisible() && layer_1!!.gdObject.gdLayerName!!.equals(this.text(parameters!![1])))
            }
            if (type!!.equals("Visible")) {
                return inverted != this.target(parameters!![0])!!.isVisible()
            }
            if (type!!.equals("SourisX") || type!!.equals("SourisY")) {
                val layer_2: String? = this.text(parameters!![3])
                val coordinate: Double = (if (type!!.equals("SourisX")) this.util!!.MouseX() + this.state!!.cameraLeft(layer_2) else this.util!!.MouseY() + this.state!!.cameraTop(layer_2)).toDouble()
                return inverted != GDInstructionOperands.compare(coordinate, parameters!![1], this.number(parameters!![2]))
            }
            if (type!!.equals("SourisBouton")) {
                return inverted != this.state!!.touchStarted
            }
            if (type!!.equals("Egal")) {
                return inverted != GDInstructionOperands.compare(this.number(parameters!![0]), parameters!![1], this.number(parameters!![2]))
            }
            val property: Int = (type!! as java.lang.String).lastIndexOf("::Property")
            if (property > 0) {
                val name: String? = this.propertyPath(java.lang.String.valueOf(this.arguments.get(parameters!![1])), type!!.substring(property + 10))
                val value: Any? = this.variables!!.get(this.target(parameters!![0])!!.gdObject, name)
                if (parameters!!.size == 2) {
                    return inverted != java.lang.Boolean.TRUE!!.equals(value)
                }
                if (value is String) {
                    return inverted != GDInstructionOperands.compare((value as String?)!!.compareTo(this.text(parameters!![3])!!).toDouble(), parameters!![2], 0.0)
                }
                return inverted != GDInstructionOperands.compare((value as Number?)!!.toDouble(), parameters!![2], this.number(parameters!![3]))
            }
            if (type!!.startsWith(this.extension + "::")) {
                return inverted != java.lang.Boolean.TRUE!!.equals(this.dispatch(type, parameters))
            }
            if ("VarScene".equals(type)) {
                if (parameters!![0]!!.endsWith("]")) {
                    return inverted != GDInstructionOperands.compare(this.number(parameters!![0]), parameters!![1], this.number(parameters!![2]))
                }
                val path_1: String? = this.indexedPath(parameters!![0])
                val left: Any? = if (this.variables!!.has(this.scene, path_1)) this.variables!!.get(this.scene, path_1) else 0
                return inverted != GDInstructionOperands.compare((left as Number?)!!.toDouble(), parameters!![1], this.number(parameters!![2]))
            }
            if ("Angle".equals(type)) {
                val layer_3: GDGameLayer? = this.arguments.get(parameters!![0]) as GDGameLayer?
                return inverted != GDInstructionOperands.compare(layer_3!!.gdObject.Angle().toDouble(), parameters!![1], this.number(parameters!![2]))
            }
            val instruction: GDInstruction = GDInstruction(this.scene, this.game, arrayOfNulls<BasicArrayList>(0), type, inverted, parameters)
            instruction.arguments.putAll(this.arguments)
            return instruction.execute()
        }

        private fun truth(value: String?): Boolean {
            return "true".equals(value, ignoreCase = true) || "yes".equals(value, ignoreCase = true) || "1".equals(value)
        }

        private fun overlap(a: GDGameLayer?, b: GDGameLayer?): Boolean {
            return a !== b && a!!.gdObject.X() < b!!.gdObject.X2() && a!!.gdObject.X2() > b!!.gdObject.X() && a!!.gdObject.Y() < b!!.gdObject.Y2() && a!!.gdObject.Y2() > b!!.gdObject.Y()
        }

        private fun collides(first: String?, second: String?): Boolean {
            if (!this.arguments.containsKey(first)) {
                return false
            }
            val a: GDGameLayer? = this.target(first)
            for (b in this.layers(second)!!) {
                if (this.overlap(a, b)) {
                    return true
                }
            }
            return false
        }

        private fun separate(a: GDGameLayer?, b: GDGameLayer?) {
            if (!this.overlap(a, b)) {
                return
            }
            val left: Int = b!!.gdObject.X() - a!!.gdObject.X2()
            val right: Int = b!!.gdObject.X2() - a!!.gdObject.X()
            val top: Int = b!!.gdObject.Y() - a!!.gdObject.Y2()
            val bottom: Int = b!!.gdObject.Y2() - a!!.gdObject.Y()
            val dx: Int = if (Math.abs(left) < Math.abs(right)) left else right
            val dy: Int = if (Math.abs(top) < Math.abs(bottom)) top else bottom
            val horizontal: Boolean = Math.abs(dx) < Math.abs(dy)
            a!!.setPosition(a!!.gdObject.X() + (if (horizontal) dx else 0), a!!.gdObject.Y() + (if (horizontal) 0 else dy), a!!.getZP())
            a!!.updateGDObject(0L)
        }

        private fun target(name: String?): GDGameLayer? {
            val value: Any? = this.arguments.get(name)
            if (!(value is GDGameLayer)) {
                throw IllegalArgumentException("Missing object " + name)
            }
            return value as GDGameLayer?
        }

        private fun propertyPath(behavior: String?, property: String?): String? {
            return "__behavior." + behavior + "." + property
        }

        @JvmField var extension: String? = ""

        @JvmField var behaviorType: String? = ""

        private var opacity: Int = 255

        private var outlineOpacity: Int = 255

        private var outlineWidth: Int = 0

        private var fillColor: String? = "255;255;255"

        private var outlineColor: String? = "0;0;0"

        open fun defaultValue(key: String?, type: String?, value: String?) {
            val path: String? = this.propertyPath(java.lang.String.valueOf(this.arguments.get("Behavior")), key)
            val owner: GDGameLayer? = this.target("Object")
            if (!this.variables!!.has(owner!!.gdObject, path)) {
                var initial: Any? = null
                if (type!!.equals("Number")) {
                    initial = if (value!!.isEmpty()) 0.0 else java.lang.Double.parseDouble((value!! as java.lang.String).replace(',', '.'))
                } else if (type!!.equals("Boolean")) {
                    initial = java.lang.Boolean.valueOf(value)
                } else {
                    initial = value
                }
                this.variables!!.set(owner!!.gdObject, path, initial)
            }
        }

        private fun fieldPath(key: String?): String? {
            return this.propertyPath(java.lang.String.valueOf(this.arguments.get("Behavior")), key)
        }

        private fun hasBehaviorField(key: String?): Boolean {
            return this.arguments.containsKey("Behavior") && this.arguments.get("Object") is GDGameLayer && this.variables!!.has(this.target("Object")!!.gdObject, this.fieldPath(key))
        }

        private fun behaviorField(key: String?): Any? {
            return this.variables!!.get(this.target("Object")!!.gdObject, this.fieldPath(key))
        }

        public override fun text(value: String?): String? {
            val expression: String = (value!! as java.lang.String).trim()
            if (!this.arguments.containsKey(expression) && this.hasBehaviorField(expression)) {
                val field: Any? = this.behaviorField(expression)
                if (field is String) {
                    return field as String?
                }
            }
            val dot: Int = (expression as java.lang.String).indexOf(46)
            val separator: Int = expression.indexOf("::")
            if (dot > 0 && separator > dot && expression.endsWith("()") && (expression as java.lang.String).indexOf(40) == expression.length - 2 && this.arguments.get(expression.substring(0, dot)) is GDGameLayer && (expression as java.lang.String).indexOf(32) < 0 && (expression as java.lang.String).indexOf(43) < 0) {
                return java.lang.String.valueOf(this.property((expression as java.lang.String).replace("::this.gdUtil.", "::")))
            }
            return super.text(value)
        }

        private fun property(expression: String?): Any? {
            val dot: Int = (expression!! as java.lang.String).indexOf(46)
            val marker: Int = expression!!.indexOf("::")
            val name: String = expression!!.substring(dot + 1, marker)
            val behavior: String? = java.lang.String.valueOf(this.arguments.getOrDefault(name, name))
            val owner: GDGameLayer? = this.target(expression!!.substring(0, dot))
            val member: String = expression!!.substring(marker + 2, expression!!.length - 2)
            if ("PlayingCard".equals(behavior) || "Behavior".equals(name) && "PlayingCard".equals(this.behaviorType)) {
                if ("Value".equals(member) || "SuiteId".equals(member) || "Id".equals(member)) {
                    return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member)
                }
            }
            if (member.equals("MaxSpeed")) {
                return this.state!!.platforms.maximumSpeed(owner)
            }
            if (member.startsWith("Property")) {
                return this.variables!!.get(owner!!.gdObject, this.propertyPath(behavior, member.substring(8)))
            }
            val type: String? = if ("Behavior".equals(name) && !this.behaviorType!!.isEmpty()) this.behaviorType else behavior
            val node: GDNode? = this.game!!.extensionNode(this.extension + "__" + type + "__" + member + "GDNode", this.registry!!)
            node!!.processExtensionParams(arrayOf<Any?>(this, owner, behavior), IntArray(3), LongArray(3), FloatArray(3))
            return node!!.getReturnValue()
        }

        public override fun number(source: String?): Double {
            val expression: String = (((source!! as java.lang.String).trim() as java.lang.String).replace("::this.gdUtil.", "::") as java.lang.String).replace("this.gdUtil.", "")
            if (expression.startsWith("PlayingCard::")) {
                return super.number(expression)
            }
            if (this.hasBehaviorField(expression) && this.behaviorField(expression) is Number) {
                return (this.behaviorField(expression) as Number?)!!.toDouble()
            }
            if (expression.startsWith("Inventories[")) {
                return super.number(this.structurePath(expression))
            }
            if (expression.startsWith("round(") && expression.endsWith(")")) {
                return Math.round(this.number(expression.substring(6, expression.length - 1))).toDouble()
            }
            if (expression.startsWith("RandomFloatInRange(") && expression.endsWith(")")) {
                val args: String = expression.substring(19, expression.length - 1)
                val split: Int = GDInstructionOperands.operator(args, ",")
                return this.util!!.RandomFloatInRange(this.number(args.substring(0, split)), this.number(args.substring(split + 1))).toDouble()
            }
            if (expression.startsWith("max(") && expression.endsWith(")")) {
                val args_1: String = expression.substring(4, expression.length - 1)
                val split_1: Int = GDInstructionOperands.operator(args_1, ",")
                return Math.max(this.number(args_1.substring(0, split_1)), this.number(args_1.substring(split_1 + 1)))
            }
            val dot: Int = (expression as java.lang.String).indexOf(46)
            if (dot > 0 && expression.indexOf("::") > dot && this.arguments.get(expression.substring(0, dot)) is GDGameLayer && expression.endsWith("()") && (expression as java.lang.String).indexOf(40) == expression.length - 2 && (expression as java.lang.String).indexOf(42) < 0 && (expression as java.lang.String).indexOf(47) < 0 && (expression as java.lang.String).indexOf(43) < 0 && (expression as java.lang.String).indexOf(45) < 0) {
                return (this.property(expression) as Number?)!!.toDouble()
            }
            return super.number(expression)
        }

        private fun paintColor(drawing: GDPrimitiveDrawing?, color: String?, alpha: Int) {
            val first: Int = (color!! as java.lang.String).indexOf(59)
            val last: Int = (color!! as java.lang.String).lastIndexOf(59)
            val rgb: Int = java.lang.Integer.parseInt(color!!.substring(0, first)) * 65536 + java.lang.Integer.parseInt(color!!.substring(first + 1, last)) * 256 + java.lang.Integer.parseInt(color!!.substring(last + 1))
            drawing!!.addFillColor(BasicColorFactory.getInstance().createInstanceA(alpha shl 24, rgb))
        }

        private fun draw(kind: String?, args: Array<String?>?) {
            val drawing: GDPrimitiveDrawing = this.target(args!![0])!!.primitiveDrawing as GDPrimitiveDrawing
            when (kind!!) {
                "FillOpacity" -> {
                    this.opacity = this.number(args!![2]).toInt()
                    return
                }
                "OutlineOpacity" -> {
                    this.outlineOpacity = this.number(args!![2]).toInt()
                    return
                }
                "OutlineSize" -> {
                    this.outlineWidth = this.number(args!![2]).toInt()
                    return
                }
                "FillColor" -> {
                    this.fillColor = this.color(args!![1])
                    return
                }
                "OutlineColor" -> {
                    this.outlineColor = this.color(args!![1])
                    return
                }
                "Rectangle" -> {
                    val x: Int = this.number(args!![1]).toInt()
                    val y: Int = this.number(args!![2]).toInt()
                    val right: Int = this.number(args!![3]).toInt()
                    val bottom: Int = this.number(args!![4]).toInt()
                    val border: Int = this.outlineWidth
                    if (border > 0) {
                        this.paintColor(drawing, this.outlineColor, this.outlineOpacity)
                        drawing.addFillRectangle(x, y, right, bottom)
                    }
                    this.paintColor(drawing, this.fillColor, this.opacity)
                    drawing.addFillRectangle(x + border, y + border, right - border, bottom - border)
                    return
                }
                "Circle" -> {
                    val cx: Int = this.number(args!![1]).toInt()
                    val cy: Int = this.number(args!![2]).toInt()
                    val radius: Int = this.number(args!![3]).toInt()
                    this.paintColor(drawing, this.fillColor, this.opacity)
                    var row: Int = -radius
                    while (row <= radius) {
                        val chord: Int = Math.sqrt(radius.toDouble() * radius.toDouble() - row.toDouble() * row.toDouble()).toInt()
                        drawing.addFillRectangle(cx - chord, cy + row, cx + chord + 1, cy + row + 1)
                        row++
                    }
                    return
                }
                else -> {
                    throw UnsupportedOperationException("Primitive drawing " + kind)
                }
            }
        }

        private fun color(arg: String?): String? {
            return if (arg!!.contains("::")) java.lang.String.valueOf(this.property((arg!! as java.lang.String).replace("::this.gdUtil.", "::"))) else this.text(arg)
        }

        open fun action(type: String?, inverted: Boolean, parameters: Array<String?>?) {
            if (this.receiverDeleted) {
                return
            }
            when (type!!) {
                "PlayingCard::PlayingCard::SetCardId" -> {
                    this.setCardId(this.target(parameters!![0]), java.lang.String.valueOf(this.arguments.getOrDefault(parameters!![1], parameters!![1])), this.number(parameters!![2]))
                    return
                }
                "Tween::TweenBehavior::AddObjectWidthTween2", "Tween::TweenBehavior::AddObjectHeightTween2" -> {
                    this.state!!.tweens.startSize(this.target(parameters!![0]), this.text(parameters!![2]), type!!.endsWith("WidthTween2"), this.number(parameters!![3]), this.text(parameters!![4]), this.state!!.sceneTime(), (1000.0 * this.number(parameters!![5])).toLong(), this.truth(parameters!![6]))
                    return
                }
                "TextObject::ChangeColor" -> {
                    this.target(parameters!![0])!!.textStyle().color = GDRichText.rgb(this.text(parameters!![1]))
                    return
                }
                "TextObject::ShowShadow" -> {
                    this.target(parameters!![0])!!.textStyle().shadow = "yes".equals(parameters!![1]) || java.lang.Boolean.parseBoolean(parameters!![1])
                    return
                }
                "TextObject::SetOutline" -> {
                    val outline: GDRichText = this.target(parameters!![0])!!.textStyle()
                    outline.outline = GDRichText.rgb(this.text(parameters!![1]))
                    outline.outlineWidth = this.number(parameters!![2]).toInt()
                    return
                }
                "TextObject::SetShadow" -> {
                    val shadow: GDRichText = this.target(parameters!![0])!!.textStyle()
                    shadow.shadowColor = GDRichText.rgb(this.text(parameters!![1]))
                    shadow.distance = this.number(parameters!![3]).toInt()
                    shadow.direction = this.number(parameters!![4])
                    return
                }
                "TextObject::Text::SetFontSize" -> {
                    this.target(parameters!![0])!!.textStyle().size = Math.max(1, this.number(parameters!![2]).toInt())
                    return
                }
                "TextObject::String" -> {
                    val label: GDGameLayer? = this.target(parameters!![0])
                    val content: String? = this.text(parameters!![2])
                    label!!.setText((if ("+".equals(parameters!![1])) label!!.Text() + content else content))
                    return
                }
                "TiledSpriteObject::Opacity", "SetX", "SetY" -> {
                    val eventAction: String? = if (type!!.equals("SetX")) "MettreX" else if (type!!.equals("SetY")) "MettreY" else if (type!!.equals("TiledSpriteObject::Opacity")) "Opacity" else type
                    val actionArgs: Array<String?>? = Arrays.copyOf(parameters, parameters!!.size)
                    if (type!!.equals("SetX") || type!!.equals("SetY")) {
                        actionArgs!![2] = java.lang.Double.toString(this.number(parameters!![2]))
                    }
                    val action: GDInstruction = GDInstruction(this.scene, this.game, arrayOfNulls<BasicArrayList>(0), eventAction, false, actionArgs)
                    action.arguments.putAll(this.arguments)
                    action.execute()
                    return
                }
                "RotateTowardAngle" -> {
                    val turning: GDGameLayer? = this.target(parameters!![0])
                    val difference: Double = Math.IEEEremainder(this.number(parameters!![1]) - turning!!.gdObject.Angle().toDouble(), 360.0)
                    val speedLimit: Double = Math.abs(this.number(parameters!![2]))
                    val maxTurn: Double = if (speedLimit == 0.0) 180.0 else speedLimit * this.util!!.TimeDelta()
                    this.state!!.eventForces.rotate(turning, Math.max(-maxTurn, Math.min(maxTurn, difference)))
                    return
                }
                "SetAngle" -> {
                    val rotated: GDGameLayer? = this.target(parameters!![0])
                    rotated!!.gdObject.setAngle(Math.round(this.number(parameters!![2])).toShort(), rotated)
                    return
                }
                "AddForceTowardPosition", "RotateTowardPosition" -> {
                    val aimed: GDGameLayer? = this.target(parameters!![0])
                    val dx: Double = this.number(parameters!![1]) - aimed!!.gdObject.CenterX().toDouble()
                    val dy: Double = this.number(parameters!![2]) - aimed!!.gdObject.CenterY().toDouble()
                    if (dx == 0.0 && dy == 0.0) {
                        return
                    }
                    val direction: Double = Math.toDegrees(Math.atan2(dy, dx))
                    if ("AddForceTowardPosition".equals(type)) {
                        this.state!!.eventForces.add(aimed, direction, this.number(parameters!![3]))
                    } else {
                        val current: Double = aimed!!.gdObject.Angle().toDouble()
                        val speed: Double = Math.abs(this.number(parameters!![3]))
                        val limit: Double = if (speed == 0.0) 180.0 else speed * this.util!!.TimeDelta()
                        val turn: Double = Math.IEEEremainder(direction - current, 360.0)
                        aimed!!.gdObject.setAngle(Math.round(current + Math.max(-limit, Math.min(limit, turn))).toShort(), aimed)
                    }
                    return
                }
                "AddForceAL" -> {
                    this.state!!.eventForces.add(this.target(parameters!![0]), this.number(parameters!![1]), this.number(parameters!![2]))
                    return
                }
                "ClearForces", "Arreter" -> {
                    this.state!!.eventForces.stop(this.target(parameters!![0]))
                    return
                }
                "SetNumberVariable" -> {
                    if (this.hasBehaviorField(parameters!![0])) {
                        this.assign(this.target("Object")!!.gdObject, this.fieldPath(parameters!![0]), parameters!![1], parameters!![2])
                        return
                    }
                    this.assign(parameters!![0], parameters!![1], parameters!![2])
                    return
                }
                "SetBooleanVariable" -> {
                    if (this.hasBehaviorField(parameters!![0])) {
                        this.variables!!.set(this.target("Object")!!.gdObject, this.fieldPath(parameters!![0]), this.truth(parameters!![1]))
                        return
                    }
                }
                "SetStringVariable" -> {
                    if (!this.hasBehaviorField(parameters!![0]) && "=".equals(parameters!![1])) {
                        this.variables!!.set(this.scene, this.indexedPath(parameters!![0]), this.text(parameters!![2]))
                        return
                    }
                    if (this.hasBehaviorField(parameters!![0])) {
                        val prefix: String? = if ("+".equals(parameters!![1])) java.lang.String.valueOf(this.behaviorField(parameters!![0])) else ""
                        this.variables!!.set(this.target("Object")!!.gdObject, this.fieldPath(parameters!![0]), prefix + this.text(parameters!![2]))
                        return
                    }
                }
                "PlaySound" -> {
                    this.game!!.playExtensionSound(parameters!![1]!!)
                    return
                }
                "SceneVariablePushNumber", "SceneVariableRemoveAt", "GlobalVariableRemoveAt", "GlobalVariablePushString", "PushStringToObjectVariable", "CopyVariableToArgument", "CopyVariableToArgument2", "CopyArgumentToVariable", "CopyArgumentToVariable2", "SetZOrder", "VariableRemoveChild" -> {
                    val operation: String? = if ("CopyArgumentToVariable".equals(type)) "CopyArgumentToVariable2" else type
                    val copyOut: Boolean = type!!.equals("CopyVariableToArgument") || type!!.equals("CopyVariableToArgument2")
                    val operands: Array<String?>? = if (copyOut) arrayOf<String?>(parameters!![0], this.indexedPath(parameters!![1])) else parameters
                    val instruction: GDInstruction = GDInstruction(this.scene, this.game, arrayOfNulls<BasicArrayList>(0), operation, false, operands)
                    instruction.arguments.putAll(this.arguments)
                    instruction.execute()
                    return
                }
                "ResetTimer" -> {
                    this.state!!.resetTimer(this.text(parameters!![1]))
                    return
                }
                "RemoveTimer" -> {
                    this.state!!.removeTimer(this.text(parameters!![1]))
                    return
                }
                "ModVarGlobal" -> {
                    this.assign(this.game, this.indexedPath(parameters!![0]), parameters!![1], parameters!![2])
                    return
                }
                "ModVarGlobalTxt" -> {
                    val path: String? = this.indexedPath(parameters!![0])
                    val before: String = if ("+".equals(parameters!![1]) && this.variables!!.has(this.game, path)) this.variables!!.get(this.game, path)!!.toString() else ""
                    this.variables!!.set(this.game, path, before + this.text(parameters!![2]))
                    return
                }
                "SetGlobalVariableAsBoolean" -> {
                    this.variables!!.set(this.game, this.indexedPath(parameters!![0]), this.truth(parameters!![1]))
                    return
                }
                "ResetObjectTimer" -> {
                    this.state!!.resetObjectTimer(this.target(parameters!![0]), this.text(parameters!![1]))
                    return
                }
                "RemoveObjectTimer" -> {
                    this.state!!.removeObjectTimer(this.target(parameters!![0]), this.text(parameters!![1]))
                    return
                }
                "SetReturnBoolean" -> {
                    this.returned = this.truth(parameters!![0])
                    this.hasReturn = true
                    return
                }
                "SetReturnString" -> {
                    this.returned = this.text(parameters!![0])
                    this.hasReturn = true
                    return
                }
                "EnableEffect", "SetEffectStringParameter" -> {
                    val effect: GDInstruction = GDInstruction(this.scene, this.game, arrayOfNulls<BasicArrayList>(0), type, false, parameters)
                    effect.arguments.putAll(this.arguments)
                    effect.execute()
                    return
                }
                "SetSceneVariableAsBoolean" -> {
                    this.variables!!.set(this.scene, this.indexedPath(parameters!![0]), this.truth(parameters!![1]))
                    return
                }
                "Create" -> {
                    val name: String? = parameters!![1]
                    if (!this.factories.containsKey(name)) {
                        throw IllegalArgumentException("No creation binding for " + name)
                    }
                    val created: GDGameLayer? = this.factories.get(name)!!.create(this.state, this.number(parameters!![2]).toInt(), this.number(parameters!![3]).toInt(), this.text(parameters!![4]))
                    this.layers(name)!!.add(created)
                    this.select(name, created)
                    return
                }
                "ChangeWidth", "ChangeHeight" -> {
                    val target: GDGameLayer? = this.target(parameters!![0])
                    val size: Int = this.number(parameters!![2]).toInt()
                    if (!"=".equals(parameters!![1])) {
                        throw UnsupportedOperationException(type + " " + parameters!![1])
                    }
                    target!!.gdObject.updateSize(if (type!!.equals("ChangeWidth")) size else target!!.gdObject.width, if (type!!.equals("ChangeHeight")) size else target!!.gdObject.height)
                    target!!.updateSize()
                    return
                }
                "Delete" -> {
                    for (anyType in this.layers(parameters!![0])!!) {
                        if (!anyType!!.isDestroyed()) {
                            anyType!!.setDestroyed(true)
                        }
                    }
                    this.layers(parameters!![0])!!.clear()
                    if ("Object".equals(parameters!![0]) && this.arguments.containsKey("Behavior")) {
                        this.receiverDeleted = true
                    }
                    this.arguments.remove(parameters!![0])
                    return
                }
                "TopDownMovementBehavior::SimulateLeftKey", "TopDownMovementBehavior::SimulateRightKey", "TopDownMovementBehavior::SimulateUpKey", "TopDownMovementBehavior::SimulateDownKey" -> {
                    this.state!!.topDown.control(this.target(parameters!![0]), type!!.substring(type!!.indexOf("::Simulate") + 10, type!!.length - 3))
                    return
                }
                "PlatformBehavior::SimulateRightKey", "PlatformBehavior::SimulateLeftKey" -> {
                    this.state!!.platforms.control(this.target(parameters!![0]), if (type!!.endsWith("RightKey")) "Right" else "Left")
                    return
                }
                "PlatformBehavior::MaxSpeed" -> {
                    this.state!!.platforms.setMaximumSpeed(this.target(parameters!![0]), this.number(parameters!![3]))
                    return
                }
                "PlatformBehavior::IgnoreDefaultControls" -> {
                    this.state!!.platforms.ignoreControls(this.target(parameters!![0]), this.truth(parameters!![2]))
                    return
                }
                "PlatformBehavior::ChangePlatformType" -> {
                    this.state!!.platforms.jumpThrough(this.target(parameters!![0]), "Jumpthru".equals(this.text(parameters!![2])))
                    return
                }
                "SetBooleanObjectVariable", "SetObjectVariableAsBoolean" -> {
                    this.variables!!.set(this.target(parameters!![0])!!.gdObject, parameters!![1], this.truth(parameters!![2]))
                    return
                }
                "SeparateFromObjects" -> {
                    for (other in this.layers(parameters!![1])!!) {
                        this.separate(this.target(parameters!![0]), other)
                    }
                    return
                }
                "SetStringObjectVariable" -> {
                    val ownerLayer: GDGameLayer? = this.target(parameters!![0])
                    val fieldName: String? = this.indexedPath(parameters!![1])
                    val prefix_1: String? = if ("+".equals(parameters!![2]) && this.variables!!.has(ownerLayer!!.gdObject, fieldName)) java.lang.String.valueOf(this.variables!!.get(ownerLayer!!.gdObject, fieldName)) else ""
                    this.variables!!.set(ownerLayer!!.gdObject, fieldName, prefix_1 + this.text(parameters!![3]))
                    return
                }
                "SetNumberObjectVariable", "ModVarObjet" -> {
                    this.assign(this.target(parameters!![0])!!.gdObject, parameters!![1], parameters!![2], parameters!![3])
                    return
                }
                else -> {
                }
            }
            if (type!!.startsWith("PrimitiveDrawing::")) {
                this.draw(type!!.substring("PrimitiveDrawing::".length), parameters)
                return
            }
            if (type!!.equals("Montre") || type!!.equals("Cache") || type!!.equals("Show") || type!!.equals("Hide")) {
                this.target(parameters!![0])!!.setVisible(type!!.equals("Montre") || type!!.equals("Show"))
                return
            }
            val separator: Int = (type!! as java.lang.String).lastIndexOf("::")
            if (separator > 0) {
                val member: String = type!!.substring(separator + 2)
                if (member.startsWith("SetProperty") && parameters!!.size == 3) {
                    val behavior: String? = java.lang.String.valueOf(this.arguments.getOrDefault(parameters!![1], parameters!![1]))
                    val path_1: String? = this.propertyPath(behavior, member.substring("SetProperty".length))
                    this.variables!!.set(this.target(parameters!![0])!!.gdObject, path_1, this.truth(parameters!![2]))
                    return
                }
                if (member.startsWith("SetProperty") && parameters!!.size == 4) {
                    val behavior_1: String? = java.lang.String.valueOf(this.arguments.getOrDefault(parameters!![1], parameters!![1]))
                    val path_2: String? = this.propertyPath(behavior_1, member.substring("SetProperty".length))
                    val owner: Any = this.target(parameters!![0])!!.gdObject
                    if (this.variables!!.get(owner, path_2) is String) {
                        this.variables!!.set(owner, path_2, this.text(parameters!![3]))
                    } else {
                        this.assign(owner, path_2, parameters!![2], parameters!![3])
                    }
                    return
                }
                if (parameters!!.size >= 4 && parameters!![2]!!.equals("=")) {
                    val node: GDNode? = this.game!!.extensionNode((type!! as java.lang.String).replace("::", "__") + "GDNode", this.registry!!)
                    val objects: Array<Any?> = arrayOf<Any?>(this, this.target(parameters!![0]), parameters!![1], java.lang.Double.valueOf(this.number(parameters!![3])))
                    node!!.processExtensionParams(objects, IntArray(4), LongArray(4), FloatArray(4))
                    return
                }
            }
            if (type!!.startsWith(this.extension + "::")) {
                this.dispatch(type, parameters)
                return
            }
            throw UnsupportedOperationException("Extension action " + type)
        }

        open fun setResult(expression: String?) {
            this.result = this.number(expression)
        }

    }

}


