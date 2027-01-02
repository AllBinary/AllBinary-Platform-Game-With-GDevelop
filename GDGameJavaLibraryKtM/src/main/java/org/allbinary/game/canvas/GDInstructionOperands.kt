
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.logic.io.file.FileSystem
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layer.GDRichText
import org.allbinary.game.layout.GDUtil
import java.util.HashMap
import java.text.NumberFormat
import org.allbinary.game.layer.SoftJoystickInterface

open class GDInstructionOperands : java.lang.Object {
    companion object {
        private val RANKS_PER_SUIT: Int = 13

        private val SUITS: Int = 4

        fun cardColor(id: Double): String? {
            return if (id <= (2 * GDInstructionOperands.RANKS_PER_SUIT - 1).toDouble()) "Red" else "Black"
        }

        fun cardNumber(id: Double, member: String?): Double {
            if ("Value".equals(member)) {
                return id % GDInstructionOperands.RANKS_PER_SUIT.toDouble()
            }
            if ("SuiteId".equals(member)) {
                return Math.floor(id / GDInstructionOperands.RANKS_PER_SUIT.toDouble())
            }
            if ("Id".equals(member)) {
                return id
            }
            throw IllegalArgumentException("Unknown card property " + member)
        }

        @JvmField val GRID_NEIGHBORS: String = "__Minesweeper.Neighbors"

        private val NO_FILTERS: IntArray = IntArray(0)

        fun unquote(value: String?): String? {
            if (value!!.length >= 2 && value!!.startsWith("\"") && value!!.endsWith("\"")) {
                val literal: String = value!!.substring(1, value!!.length - 1)
                if ((literal as java.lang.String).indexOf(92) < 0) {
                    return literal
                }
                val text: StringBuilder = StringBuilder()
                var i: Int = 0
                while (i < literal.length) {
                    val ch: Char = literal[i]
                    if (ch.code == 92 && i + 1 < literal.length) {
                        val escaped: Char = literal[++i]
                        if (escaped.code != 92 && escaped.code != 34) {
                            text.append('\\')
                        }
                        text.append(escaped)
                    } else {
                        text.append(ch)
                    }
                    i++
                }
                return text.toString()
            }
            return value
        }

        fun compare(left: Double, op: String?, right: Double): Boolean {
            when (op!!) {
                "=", "==" -> {
                    return left == right
                }
                "!=", "<>" -> {
                    return left != right
                }
                "<" -> {
                    return left < right
                }
                "<=" -> {
                    return left <= right
                }
                ">" -> {
                    return left > right
                }
                ">=" -> {
                    return left >= right
                }
                else -> {
                    throw IllegalArgumentException("Comparison " + op)
                }
            }
            throw IllegalStateException()
        }

        private fun halfExtent(anyType: GDObject?, horizontal: Boolean): Double {
            val width: Double = (if (horizontal) anyType!!.width else anyType!!.height).toDouble()
            val height: Double = (if (horizontal) anyType!!.height else anyType!!.width).toDouble()
            val angle: Int = anyType!!.Angle().toInt() % 180
            if (angle == 0) {
                return width * 0.5
            }
            if (Math.abs(angle) == 90) {
                return height * 0.5
            }
            val radians: Double = Math.toRadians(angle.toDouble())
            return (Math.abs(Math.cos(radians)) * width + Math.abs(Math.sin(radians)) * height) * 0.5
        }

        fun edgeCoordinate(layer: GDGameLayer?, side: String?): Double {
            val horizontal: Boolean = "BoundingBoxLeft".equals(side) || "BoundingBoxRight".equals(side)
            return GDInstructionOperands.property(layer!!.gdObject, side) - (if (horizontal) layer!!.spriteOriginX() else layer!!.spriteOriginY()).toDouble()
        }

        fun movingCenter(layer: GDGameLayer?, horizontal: Boolean): Double {
            val origin: Int = if (horizontal) layer!!.spriteOriginX() else layer!!.spriteOriginY()
            if (origin == 0) {
                return GDInstructionOperands.property(layer!!.gdObject, if (horizontal) "BoundingBoxCenterX" else "BoundingBoxCenterY")
            }
            return (if (horizontal) layer!!.gdObject.X().toDouble() + layer!!.gdObject.width.toDouble() * 0.5 else layer!!.gdObject.Y().toDouble() + layer!!.gdObject.height.toDouble() * 0.5) - origin.toDouble()
        }

        fun distanceToClosestEdge(center: GDGameLayer?, moving: GDGameLayer?): Double {
            val x: Double = GDInstructionOperands.movingCenter(moving, true)
            val y: Double = GDInstructionOperands.movingCenter(moving, false)
            val left: Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")
            val right: Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")
            val top: Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")
            val bottom: Double = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")
            if (x >= left && x <= right && y >= top && y <= bottom) {
                return Math.min(Math.min(x - left, right - x), Math.min(y - top, bottom - y))
            }
            return Math.hypot(x - Math.max(left, Math.min(right, x)), y - Math.max(top, Math.min(bottom, y)))
        }

        fun property(anyType: GDObject?, name: String?): Double {
            when (name!!) {
                "Opacity" -> {
                    return anyType!!.opacity.toDouble()
                }
                "CurrentTime" -> {
                    return anyType!!.video.time()
                }
                "Duration" -> {
                    return anyType!!.video.duration()
                }
                "Volume" -> {
                    return anyType!!.video.volume()
                }
                "PlaybackSpeed" -> {
                    return 1.0
                }
                "Width" -> {
                    return anyType!!.width.toDouble()
                }
                "Height" -> {
                    return anyType!!.height.toDouble()
                }
                "X" -> {
                    return anyType!!.X().toDouble()
                }
                "Y" -> {
                    return anyType!!.Y().toDouble()
                }
                "BoundingBoxLeft" -> {
                    return anyType!!.X().toDouble() + anyType!!.width.toDouble() * 0.5 - GDInstructionOperands.halfExtent(anyType, true)
                }
                "BoundingBoxTop" -> {
                    return anyType!!.Y().toDouble() + anyType!!.height.toDouble() * 0.5 - GDInstructionOperands.halfExtent(anyType, false)
                }
                "CenterX", "BoundingBoxCenterX" -> {
                    return anyType!!.X().toDouble() + anyType!!.width.toDouble() * (0.5 - anyType!!.maskAnchorX)
                }
                "CenterY", "BoundingBoxCenterY" -> {
                    return anyType!!.Y().toDouble() + anyType!!.height.toDouble() * (0.5 - anyType!!.maskAnchorY)
                }
                "BoundingBoxRight" -> {
                    return anyType!!.X().toDouble() + anyType!!.width.toDouble() * 0.5 + GDInstructionOperands.halfExtent(anyType, true)
                }
                "BoundingBoxBottom" -> {
                    return anyType!!.Y().toDouble() + anyType!!.height.toDouble() * 0.5 + GDInstructionOperands.halfExtent(anyType, false)
                }
                "Animation" -> {
                    return anyType!!.animation.toDouble()
                }
                "AnimationSpeedScale" -> {
                    return anyType!!.timeScale.toDouble()
                }
                "SpineObject::Animation", "SpineObject::SpineObject::Animation" -> {
                    return anyType!!.animationMixingDuration.toDouble()
                }
                "ZOrder" -> {
                    return (anyType!!.zOrder - anyType!!.placementDepthBase).toDouble()
                }
                "Direction" -> {
                    return anyType!!.directionOrAngle().toDouble()
                }
                "ScaleX" -> {
                    return anyType!!.scaleX.toDouble()
                }
                "ScaleY" -> {
                    return anyType!!.scaleY.toDouble()
                }
                "Angle" -> {
                    return anyType!!.Angle().toDouble()
                }
                else -> {
                    throw IllegalArgumentException("Object property " + name)
                }
            }
            throw IllegalStateException()
        }

        fun operator(expression: String?, operators: String?): Int {
            var depth: Int = 0
            var last: Int = -1
            var quoted: Boolean = false
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < expression!!.length)) {
                    break
                }
                val ch: Char = expression!![i]
                if (quoted && ch.code == 92) {
                    i++
                    continue
                }
                if (ch.code == 34) {
                    quoted = !quoted
                }
                if (quoted) {
                    continue
                }
                if (ch.code == 40 || ch.code == 91) {
                    depth++
                }
                if (ch.code == 41 || ch.code == 93) {
                    depth--
                }
                if (depth < 0) {
                    throw IllegalArgumentException("Unbalanced expression " + expression)
                }
                if (depth == 0 && (operators!! as java.lang.String).indexOf(ch.code) >= 0) {
                    var previous: Int = i - 1
                    while (previous >= 0 && java.lang.Character.isWhitespace(expression!![previous])) {
                        previous--
                    }
                    if (previous < 0 || ("+-*/(" as java.lang.String).indexOf(expression!![previous].code) >= 0) {
                        continue
                    }
                    if (previous > 0 && ("eE" as java.lang.String).indexOf(expression!![previous].code) >= 0 && java.lang.Character.isDigit(expression!![previous - 1]) && (ch.code == 43 || ch.code == 45)) {
                        continue
                    }
                    last = i
                }
            }
            if (depth != 0 || quoted) {
                throw IllegalArgumentException("Unbalanced expression " + expression)
            }
            return last
        }

        private fun term(value: String?): String? {
            val term: String = (value!! as java.lang.String).trim()
            if (term.startsWith("this.gdUtil.")) {
                return term.substring("this.gdUtil.".length)
            }
            if (term.startsWith("gdUtil.")) {
                return term.substring("gdUtil.".length)
            }
            return term
        }

        private fun path(value: String?): String? {
            val name: String = (value!! as java.lang.String).trim()
            if (name.startsWith("this.globals.")) {
                return name.substring("this.globals.".length)
            }
            if (name.startsWith("this.gameGlobals.")) {
                return name.substring("this.gameGlobals.".length)
            }
            if (name.startsWith("globals.")) {
                return name.substring("globals.".length)
            }
            if (name.startsWith("gameGlobals.")) {
                return name.substring("gameGlobals.".length)
            }
            if (name.startsWith("this.")) {
                return name.substring("this.".length)
            }
            return name
        }

        fun stringValue(value: Any?): String? {
            if (value is Number) {
                val number: Number? = value as Number?
                if (number!!.toDouble() == number!!.toLong().toDouble()) {
                    return java.lang.Long.toString(number!!.toLong())
                }
            }
            return java.lang.String.valueOf(value)
        }

        fun channel(hue: Double, saturation: Double, lightness: Double, offset: Int): Int {
            val k: Double = (offset.toDouble() + hue / 30.0) % 12.0
            val amplitude: Double = saturation * Math.min(lightness, 1.0 - lightness)
            val factor: Double = Math.max(-1.0, Math.min(1.0, Math.min(k - 3.0, 9.0 - k)))
            return Math.round(255.0 * (lightness - amplitude * factor)).toInt()
        }

        private fun parseChoice(raw: String?): Double {
            val value: String = (raw!! as java.lang.String).trim()
            var index: Int = if (value.startsWith("+") || value.startsWith("-")) 1 else 0
            val start: Int = index
            while (index < value.length && value[index].code >= 48 && value[index].code <= 57) {
                index++
            }
            var digits: Int = index - start
            if (index < value.length && value[index].code == 46) {
                index++
                while (index < value.length && value[index].code >= 48 && value[index].code <= 57) {
                    index++
                    digits++
                }
            }
            if (digits == 0) {
                return java.lang.Double.NaN
            }
            if (index < value.length && (value[index].code == 69 || value[index].code == 101)) {
                val exp: Int = index++
                if (index < value.length && (value[index].code == 45 || value[index].code == 43)) {
                    index++
                }
                val after: Int = index
                while (index < value.length && value[index].code >= 48 && value[index].code <= 57) {
                    index++
                }
                if (index == after) {
                    index = exp
                }
            }
            return java.lang.Double.parseDouble(value.substring(0, index))
        }

    }

    open fun cardId(layer: GDGameLayer?, behavior: String?): Double {
        val path: String = "__behavior." + behavior + ".CardId"
        if (!this.variables!!.has(layer!!.gdObject, path)) {
            return 0.0
        }
        return this.numericVariable(layer!!.gdObject, path)
    }

    open fun setCardId(layer: GDGameLayer?, behavior: String?, id: Double) {
        this.variables!!.set(layer!!.gdObject, "__behavior." + behavior + ".CardId", id)
    }

    open fun checkCard(layer: GDGameLayer?, type: String?, behavior: String?, expression: String?): Boolean {
        val id: Double = this.cardId(layer, behavior)
        if (type!!.endsWith("::CheckColor")) {
            return GDInstructionOperands.cardColor(id)!!.equals(this.text(expression))
        }
        return GDInstructionOperands.cardNumber(id, type!!.substring((type!! as java.lang.String).lastIndexOf("::Check") + 7)) == this.number(expression)
    }

    @JvmField var scene: GDSceneGlobals? = null

    @JvmField var game: GDGlobals? = null

    @JvmField var state: GDInstructionState? = null

    @JvmField var variables: GDInstructionVariables? = null

    @JvmField val util: GDUtil? = GDUtil.getInstance()

    @JvmField val arguments: HashMap<String?, Any?> = HashMap<String?, Any?>()

    @JvmField val selection: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private val other: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    @JvmField var context: Array<GDGameLayer?>? = arrayOfNulls<GDGameLayer>(0)

    @JvmField var selected: Int = 0

    @JvmField var nearestNode: Int = -1

    @JvmField var instanceFilters: IntArray? = GDInstructionOperands.NO_FILTERS

    @JvmField var pointerSource: Boolean = false

    @JvmField var pointerSelection: String? = ""

    open fun sourceLayer(candidates: ArrayList<GDGameLayer?>?): GDGameLayer? {
        if (this.pointerSource) {
            for (candidate in candidates!!) {
                if (this.state!!.overPointer(candidate, this.util!!.MouseX(), this.util!!.MouseY())) {
                    return candidate
                }
            }
        }
        if (this.nearestNode >= 0 && this.state!!.nearestByNode.containsKey(this.nearestNode)) {
            val nearest: GDGameLayer? = this.state!!.nearestByNode.get(this.nearestNode)
            if (candidates!!.contains(nearest)) {
                return nearest
            }
        }
        if (this.selected < this.selection.size && candidates!!.contains(this.selection.get(this.selected))) {
            return this.selection.get(this.selected)
        }
        for (candidate_1 in this.context!!) {
            if (candidate_1 != null && candidates!!.contains(candidate_1)) {
                return candidate_1
            }
        }
        return candidates!!.get(0)
    }

    private val countLayers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private val positionFilters: ArrayList<GDInstructionOperands.PositionFilter?> = ArrayList<GDInstructionOperands.PositionFilter?>()

    open class PositionFilter : java.lang.Object {
        @JvmField var target: String? = null

        @JvmField var horizontal: Boolean = false

        @JvmField var op: String? = null

        @JvmField var threshold: String? = null

        @JvmField var inverted: Boolean = false

        constructor(target: String?, horizontal: Boolean, op: String?, threshold: String?, inverted: Boolean) : super() {
            this.target = target
            this.horizontal = horizontal
            this.op = op
            this.threshold = threshold
            this.inverted = inverted
        }

    }

    open fun addPositionFilter(target: String?, horizontal: Boolean, op: String?, threshold: String?, inverted: Boolean) {
        this.positionFilters.add(GDInstructionOperands.PositionFilter(target, horizontal, op, threshold, inverted))
    }

    open fun pickedCount(target: String?, candidates: ArrayList<GDGameLayer?>?): Int {
        if (this.positionFilters.isEmpty()) {
            return candidates!!.size
        }
        var count: Int = 0
        for (candidate in candidates!!) {
            var picked: Boolean = true
            for (filter in this.positionFilters) {
                if (filter!!.target!!.equals(target)) {
                    val position: Double = (if (filter!!.horizontal) candidate!!.gdObject.X() else candidate!!.gdObject.Y()).toDouble()
                    if (filter!!.inverted == GDInstructionOperands.compare(position, filter!!.op, this.number(filter!!.threshold))) {
                        picked = false
                        break
                    }
                }
            }
            if (picked) {
                count++
            }
        }
        return count
    }

    open fun countInstances(target: String?, picked: Boolean): Int {
        if (picked) {
            this.collect(target, this.countLayers)
        } else {
            this.collectScene(target, this.countLayers)
        }
        return if (picked) this.pickedCount(target, this.countLayers) else this.countLayers.size
    }

    constructor(scene: GDSceneGlobals?, game: GDGlobals?) : super() {
        this.scene = scene
        this.game = game
        this.state = scene!!.instructions
        this.variables = this.state!!.variables
    }

    open fun collect(name: String?, list: ArrayList<GDGameLayer?>?) {
        this.collectScene(name, list)
        if (!this.pointerSelection!!.isEmpty() && this.pointerSelection!!.equals(name)) {
            var n: Int = list!!.size - 1
            while (n >= 0) {
                if (!this.state!!.overPointer(list!!.get(n), this.util!!.MouseX(), this.util!!.MouseY())) {
                    list!!.removeAt(n)
                }
                n--
            }
        }
        for (node in this.instanceFilters!!) {
            this.state!!.picks(node)!!.restrict(list)
        }
    }

    open fun copyGridFields(source: GDGameLayer?, target: GDGameLayer?, fields: Array<Array<String?>?>?): Boolean {
        if (source == null || target == null || source!!.isDestroyed() || target!!.isDestroyed()) {
            return false
        }
        for (field in fields!!) {
            if (!source!!.gdObject.name.equals(field!![0])) {
                continue
            }
            val path: String? = field!![1]
            val value: Any? = if (this.variables!!.has(source!!.gdObject, path)) this.variables!!.get(source!!.gdObject, path) else field!![2]
            this.variables!!.set(target!!.gdObject, path, value)
        }
        return true
    }

    open fun collectScene(name: String?, list: ArrayList<GDGameLayer?>?) {
        list!!.clear()
        if (this.state!!.releasedGroups.containsKey(name)) {
            val picked: GDGameLayer? = this.state!!.releasedGroups.get(name)
            if (!picked!!.isDestroyed()) {
                list!!.add(picked)
            }
            return
        }
        this.variables!!.collect(this.scene, name, list)
        if (list!!.isEmpty()) {
            this.variables!!.collect(this.game, name, list)
        }
    }

    open fun owner(path: String?): Any? {
        val dot: Int = (path!! as java.lang.String).indexOf(46)
        val bracket: Int = (path!! as java.lang.String).indexOf(91)
        val end: Int = if (bracket < 0) dot else if (dot < 0) bracket else Math.min(dot, bracket)
        val root: String? = if (end < 0) path else path!!.substring(0, end)
        if (!this.variables!!.has(this.scene, root) && this.variables!!.has(this.game, root)) {
            return this.game
        }
        return this.scene
    }

    @JvmField var pointOffsetX: Int = 0

    @JvmField var pointOffsetY: Int = 0

    open fun expressionProperty(anyType: GDObject?, name: String?): Double {
        return GDInstructionOperands.property(anyType, name)
    }

    private fun rectangleObjects(name: String?) {
        if (this.arguments.get(name) is GDGameLayer) {
            this.other.clear()
            this.other.add(this.arguments.get(name) as GDGameLayer?)
        } else {
            this.collect(name, this.other)
        }
    }

    private fun scope(expression: String?): Any? {
        if (expression!!.startsWith("this.gameGlobals.") || expression!!.startsWith("gameGlobals.")) {
            return this.game
        }
        if (expression!!.startsWith("this.") || expression!!.startsWith("globals.")) {
            return this.scene
        }
        return this.owner(expression)
    }

    private fun variableText(owner: Any?, path: String?): String? {
        val open: Int = (path!! as java.lang.String).indexOf(91)
        if (open > 0 && path!!.endsWith("]") && !path!!.contains("][")) {
            val base: String = path!!.substring(0, open)
            if (this.variables!!.has(owner, base)) {
                val array: Any? = this.variables!!.get(owner, base)
                if ((array!! as java.lang.Object).getClass().isArray()) {
                    val index: Int = this.number(path!!.substring(open + 1, path!!.length - 1)).toInt()
                    if (index < 0 || index >= java.lang.reflect.Array.getLength(array)) {
                        return ""
                    }
                    return GDInstructionOperands.stringValue(java.lang.reflect.Array.get(array, index))
                }
            }
        }
        if (!this.variables!!.has(owner, path)) {
            return ""
        }
        return GDInstructionOperands.stringValue(this.variables!!.get(owner, path))
    }

    private fun rgbMean(arguments: String?): String? {
        val last: Int = GDInstructionOperands.operator(arguments, ",")
        val first: Int = GDInstructionOperands.operator(arguments!!.substring(0, last), ",")
        val low: Int = GDRichText.rgb(this.text(arguments!!.substring(0, first)))
        val high: Int = GDRichText.rgb(this.text(arguments!!.substring(first + 1, last)))
        val ratio: Double = this.number(arguments!!.substring(last + 1))
        val color: StringBuilder = StringBuilder()
        var shift: Int = 16
        while (shift >= 0) {
            if (shift < 16) {
                color.append(';')
            }
            val a: Int = (low ushr shift) and 255
            val b: Int = (high ushr shift) and 255
            color.append(Math.max(0, Math.min(255, Math.round(a.toDouble() + ratio * (b - a).toDouble()).toInt())))
            shift -= 8
        }
        return color.toString()
    }

    private fun hslToRgb(arguments: String?): String? {
        val last: Int = GDInstructionOperands.operator(arguments, ",")
        if (last <= 0) {
            throw IllegalArgumentException("Expected HSL components")
        }
        val first: Int = GDInstructionOperands.operator(arguments!!.substring(0, last), ",")
        if (first <= 0 || GDInstructionOperands.operator(arguments!!.substring(0, first), ",") >= 0) {
            throw IllegalArgumentException("Expected three HSL components")
        }
        val hue: Double = (this.number(arguments!!.substring(0, first)) % 360.0 + 360.0) % 360.0
        val saturation: Double = Math.max(0.0, Math.min(100.0, this.number(arguments!!.substring(first + 1, last)))) / 100.0
        val lightness: Double = Math.max(0.0, Math.min(100.0, this.number(arguments!!.substring(last + 1)))) / 100.0
        return "" + GDInstructionOperands.channel(hue, saturation, lightness, 0) + ";" + GDInstructionOperands.channel(hue, saturation, lightness, 8) + ";" + GDInstructionOperands.channel(hue, saturation, lightness, 4)
    }

    private fun cameraLayer(arguments: String?): String? {
        val comma: Int = GDInstructionOperands.operator(arguments, ",")
        return this.text((if (comma < 0) arguments else arguments!!.substring(0, comma)))
    }

    open fun structurePath(raw: String?): String? {
        val path: String? = GDInstructionOperands.path(raw)
        val result: StringBuilder = StringBuilder()
        var start: Int = 0
        var open: Int = (path!! as java.lang.String).indexOf(91)
        while (open >= 0) {
            val end: Int = (path!! as java.lang.String).indexOf(93, open)
            if (end == -1) {
                return path
            }
            val identifier: String = path!!.substring(open + 1, end)
            val base: String = path!!.substring(0, open)
            val arrayOwner: Any? = this.owner(base)
            if (start == 0 && this.variables!!.has(arrayOwner, base) && (this.variables!!.get(arrayOwner, base)!! as java.lang.Object).getClass().isArray()) {
                result.append(base)!!.append('.')!!.append(this.number(identifier).toInt())
            } else if ((identifier as java.lang.String).indexOf(46) > 0 && !identifier.startsWith("\"")) {
                result.append(path, start, open)!!.append('.')!!.append(this.text(identifier))
            } else if (this.arguments.containsKey(identifier)) {
                result.append(path, start, open)!!.append('.')!!.append(this.arguments.get(identifier))
            } else if (identifier.startsWith("\"") || identifier.endsWith(")")) {
                result.append(path, start, open)!!.append('.')!!.append(this.text(identifier))
            } else {
                result.append(path, start, open)!!.append('.')!!.append(identifier)
            }
            start = end + 1
            open = (path!! as java.lang.String).indexOf(91, start)
        }
        return result.append(path!!.substring(start))!!.toString()
    }

    private fun objectText(name: String?, field: String?): String? {
        this.collect(name, this.other)
        if (this.other.isEmpty()) {
            return ""
        }
        val owner: GDObject = this.sourceLayer(this.other)!!.gdObject
        return if (this.variables!!.has(owner, field)) this.variableText(owner, field) else ""
    }

    private fun choose(argument: String?): String? {
        val choices: Array<String?> = (this.text(argument)!! as java.lang.String).split(",", -1)
        return choices[this.util!!.Random(choices.size - 1)]
    }

    private fun digits(value: Long, size: Int): String? {
        val text: String? = java.lang.Long.toString(value)
        return if (text!!.length < size) "000".substring(0, size - text!!.length) + text else text
    }

    open fun text(value: String?): String? {
        val expression: String? = GDInstructionOperands.term(value)
        if (expression!!.isEmpty() || expression!!.equals("EMPTY_STRING")) {
            return ""
        }
        val plus: Int = GDInstructionOperands.operator(expression, "+")
        if (plus > 0) {
            return this.text(expression!!.substring(0, plus)) + this.text(expression!!.substring(plus + 1))
        }
        if (expression!!.startsWith("\"")) {
            return GDInstructionOperands.unquote(expression)
        }
        if (expression!!.endsWith(".ClickedButtonId()")) {
            val objectName: String? = GDInstructionOperands.path(expression!!.substring(0, expression!!.indexOf(".ClickedButtonId()")))
            return this.state!!.titleClicks.getOrDefault(objectName, "")
        }
        val open: Int = (expression!! as java.lang.String).indexOf(40)
        if (open >= 0 && expression!!.endsWith(")")) {
            val function: String = expression!!.substring(0, open)
            val arg: String = (expression!!.substring(open + 1, expression!!.length - 1) as java.lang.String).trim()
            if (function.startsWith("DialogueTree::")) {
                val operation: String? = GDInstructionOperands.term(function.substring("DialogueTree::".length))
                if ("Option".equals(operation)) {
                    return this.state!!.dialogue.option(this.number(arg).toInt())
                }
                if ("OptionsCount".equals(operation)) {
                    return java.lang.Integer.toString(this.state!!.dialogue.optionCount())
                }
                return this.state!!.dialogue.expression(operation, GDInstructionOperands.unquote(arg))
            }
            if (function.endsWith(".PickedChoice") || function.endsWith(".FocusedChoice") || function.endsWith(".Speaker") || function.endsWith(".Portrait")) {
                this.collect(function.substring(0, (function as java.lang.String).indexOf(46)), this.other)
                if (!this.other.isEmpty()) {
                    val box: GDDialogueBox = this.sourceLayer(this.other)!!.dialogueBox
                    if (box !== GDDialogueBox.EMPTY) {
                        if (function.endsWith(".PickedChoice")) {
                            return box.picked(this.state!!.frameIndex())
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
            if (function.endsWith(".SelectedItem") || function.endsWith(".LockedItemChoice") || function.endsWith(".FocusedItem")) {
                this.collect(function.substring(0, (function as java.lang.String).indexOf(46)), this.other)
                if (this.other.isEmpty()) {
                    return ""
                }
                val owner: GDGameLayer? = this.sourceLayer(this.other)
                if (owner!!.characterSelector !== GDCharacterSelector.EMPTY) {
                    if (function.endsWith(".LockedItemChoice")) {
                        return owner!!.characterSelector.lockedChoice()
                    }
                    if (function.endsWith(".FocusedItem")) {
                        return owner!!.characterSelector.focused()
                    }
                    return owner!!.characterSelector.selected()
                }
                return this.variableText(owner!!.gdObject, "SelectedItemId")
            }
            if (function.endsWith(".ItemIcon") || function.endsWith(".EquippedItem") || function.endsWith(".FailureReason")) {
                this.collect(function.substring(0, (function as java.lang.String).indexOf(46)), this.other)
                if (this.other.isEmpty()) {
                    return ""
                }
                val shop: GDShopDialog = this.other.get(0)!!.shop
                if (function.endsWith(".FailureReason")) {
                    return shop.failure()
                }
                return if (function.endsWith(".ItemIcon")) shop.image(this.text(arg)) else shop.equipped(this.text(arg))
            }
            if (function.equals("SettingsDialog::ChoiceValue") || function.equals("SettingsDialog::this.gdUtil.ChoiceValue")) {
                return this.state!!.dialogs.label(this.text(arg))
            }
            if (function.contains(".Swipe::") && function.endsWith("Average4Direction")) {
                return this.state!!.objectSwipe.average(false)
            }
            if (function.contains(".Swipe::") && function.endsWith("Average8Direction")) {
                return this.state!!.objectSwipe.average(true)
            }
            when (function) {
                "" -> {
                    return this.text(arg)
                }
                "FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath" -> {
                    return GDDirectories.getInstance()!!.desktopPath()
                }
                "FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath" -> {
                    return GDDirectories.getInstance()!!.documentsPath()
                }
                "FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter" -> {
                    return java.lang.String.valueOf(FileSystem.PathDelimiter())
                }
                "FileSystem.UserHomePath", "FileSystem::UserHomePath", "FileSystem::this.gdUtil.UserHomePath" -> {
                    return FileSystem.UserHomePath()
                }
                "FileSystem.DirectoryName", "FileSystem::DirectoryName", "FileSystem::this.gdUtil.DirectoryName" -> {
                    return FileSystem.DirectoryName(this.text(arg))
                }
                "FileSystem.ExtensionName", "FileSystem::ExtensionName", "FileSystem::this.gdUtil.ExtensionName" -> {
                    return FileSystem.ExtensionName(this.text(arg))
                }
                "LastPressedKey" -> {
                    return this.state!!.lastPressedKey()
                }
                "Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool" -> {
                    return this.state!!.selectedTool
                }
                "NewLine" -> {
                    return "\n"
                }
                "GetArgumentAsString" -> {
                    return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""))
                }
                "VariableString" -> {
                    return this.variableText(this.scope(arg), if (arg.contains("[")) this.structurePath(arg) else GDInstructionOperands.path(arg))
                }
                "GlobalVariableString" -> {
                    val globalTextPath: String? = if (arg.contains("][") || arg.contains(".")) this.structurePath(arg) else GDInstructionOperands.path(arg)
                    if (this.game!!.implicitStructureStrings.containsKey(globalTextPath)) {
                        return this.game!!.implicitStructureStrings.get(globalTextPath)
                    }
                    return this.variableText(this.game, globalTextPath)
                }
                "Choose::RandomString", "Choose::this.gdUtil.RandomString" -> {
                    return this.choose(arg)
                }
                "ArrayTools::Join", "ArrayTools::this.gdUtil.Join" -> {
                    val comma: Int = GDInstructionOperands.operator(arg, ",")
                    val source: String = (arg.substring(0, comma) as java.lang.String).trim()
                    val values: Any? = this.variables!!.get(this.scope(source), GDInstructionOperands.path(source))
                    if (!(values is Array<*>)) {
                        return ""
                    }
                    return java.lang.String.join(this.text(arg.substring(comma + 1)), *(values as Array<String?>?)!!)
                }
                "StrReplaceAll", "StrReplaceOne" -> {
                    val last: Int = GDInstructionOperands.operator(arg, ",")
                    val first: Int = GDInstructionOperands.operator(arg.substring(0, last), ",")
                    val whole: String? = this.text(arg.substring(0, first))
                    val find: String? = this.text(arg.substring(first + 1, last))
                    val replacement: String? = this.text(arg.substring(last + 1))
                    if (function.equals("StrReplaceAll")) {
                        return (whole!! as java.lang.String).replace(find, replacement)
                    }
                    val found: Int = whole!!.indexOf(find!!)
                    return if (found < 0) whole else whole!!.substring(0, found) + replacement + whole!!.substring(found + find!!.length)
                }
                "SubStr" -> {
                    val end: Int = GDInstructionOperands.operator(arg, ",")
                    val split: Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                    val original: String? = this.text(arg.substring(0, split))
                    val begin: Int = Math.min(original!!.length, Math.max(0, this.number(arg.substring(split + 1, end)).toInt()))
                    val length: Int = Math.max(0, this.number(arg.substring(end + 1)).toInt())
                    return original!!.substring(begin, begin + Math.min(length, original!!.length - begin))
                }
                "VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus" -> {
                    return this.state!!.voiceRecognition!!.status()
                }
                "VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError" -> {
                    return this.state!!.voiceRecognition!!.error()
                }
                "VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText" -> {
                    return this.state!!.voiceRecognition!!.result()
                }
                "Gamepads::this.gdUtil.GamepadType" -> {
                    return this.state!!.gamepadType(this.number(arg).toInt())
                }
                "Gamepads::this.gdUtil.LastButtonString" -> {
                    val layoutComma: Int = GDInstructionOperands.operator(arg, ",")
                    return this.state!!.lastGamepadButton(this.number(arg.substring(0, layoutComma)).toInt(), this.text(arg.substring(layoutComma + 1)))
                }
                "CommonUtils::this.gdUtil.ToLocaleString" -> {
                    return NumberFormat.getNumberInstance()!!.format(this.number(arg))
                }
                "TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime" -> {
                    val seconds: Long = Math.max(0L, Math.round(this.number(arg)))
                    val partial: String = this.digits(seconds / 60L % 60L, 2) + ":" + this.digits(seconds % 60L, 2)
                    return if (seconds < 3600L) partial else this.digits(seconds / 3600L, 2) + ":" + partial
                }
                "TimeFormatter::this.gdUtil.SecondsToHHMMSS000" -> {
                    val millis: Long = Math.floorMod((this.number(arg) * 1000.0).toLong(), 86400000L)
                    val clock: String = this.digits(millis / 3600000L, 2) + ":" + this.digits(millis / 60000L % 60L, 2) + ":" + this.digits(millis / 1000L % 60L, 2) + "." + this.digits(millis % 1000L, 3)
                    return if (millis < 3600000L) clock.substring(3) else clock
                }
                "PlayerAuthentication::this.gdUtil.Username" -> {
                    return ""
                }
                "SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer" -> {
                    return this.state!!.swipe.layer
                }
                "LargeNumberToString", "ToString" -> {
                    return GDInstructionOperands.stringValue(this.number(arg))
                }
                "PlayingCard::Color", "PlayingCard::this.gdUtil.Color" -> {
                    return GDInstructionOperands.cardColor(this.number(arg))
                }
                "ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb" -> {
                    return this.hslToRgb(arg)
                }
                "ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean" -> {
                    return this.rgbMean(arg)
                }
                else -> {
                    if (function.endsWith(".VariableString") && this.selected < this.selection.size) {
                        val anyType: GDObject = this.selection.get(this.selected)!!.gdObject
                        if (function.equals(anyType.name + ".VariableString")) {
                            return this.variableText(anyType, GDInstructionOperands.path(arg))
                        }
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length - ".AnimationName".length), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val anyType_1: GDObject = this.sourceLayer(this.other)!!.gdObject
                        return anyType_1.getAnimationFromIndex(anyType_1.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        this.collect(function.substring(0, function.length - ".ObjectName".length), this.other)
                        return if (this.other.isEmpty()) "" else this.other.get(0)!!.gdObject.name
                    }
                    if (function.endsWith(".String")) {
                        this.collect(function.substring(0, function.length - ".String".length), this.other)
                        return if (this.other.isEmpty()) "" else this.other.get(0)!!.Text()
                    }
                    if (function.endsWith("GDGameLayer.Text")) {
                        this.collect(function.substring(0, function.length - "GDGameLayer.Text".length), this.other)
                        return if (this.other.isEmpty()) "" else this.sourceLayer(this.other)!!.Text()
                    }
                    if (function.endsWith(".VariableString")) {
                        return this.objectText(function.substring(0, (function as java.lang.String).indexOf(46)), arg)
                    }
                    if (function.endsWith(".Animation::Name") || function.endsWith(".Animation::this.gdUtil.Name")) {
                        this.collect(function.substring(0, (function as java.lang.String).indexOf(46)), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val animated: GDObject = this.sourceLayer(this.other)!!.gdObject
                        return animated.getAnimationFromIndex(animated.animation)
                    }
                    if (function.endsWith(".AnimationName")) {
                        this.collect(function.substring(0, function.length - ".AnimationName".length), this.other)
                        if (this.other.isEmpty()) {
                            return ""
                        }
                        val anyType_2: GDObject = this.sourceLayer(this.other)!!.gdObject
                        return anyType_2.getAnimationFromIndex(anyType_2.animation)
                    }
                    if (function.endsWith(".ObjectName")) {
                        if (!this.state!!.clickedObject!!.isEmpty()) {
                            return this.state!!.clickedObject
                        }
                        this.collect(function.substring(0, function.length - 11), this.other)
                        return if (this.other.isEmpty()) "" else this.other.get(0)!!.gdObject.name
                    }
                    if (function.endsWith(".Layer")) {
                        val name: String = function.substring(0, function.length - 6)
                        if (this.arguments.get(name) is GDGameLayer) {
                            return (this.arguments.get(name) as GDGameLayer?)!!.gdObject.gdLayerName
                        }
                        if (this.selected < this.selection.size && name.equals(this.selection.get(this.selected)!!.gdObject.name)) {
                            return this.selection.get(this.selected)!!.gdObject.gdLayerName
                        }
                        this.collect(name, this.other)
                        return if (this.other.isEmpty()) "" else this.other.get(0)!!.gdObject.gdLayerName
                    }
                    return GDInstructionOperands.stringValue(this.number(expression))
                }
            }
        }
        if (this.state!!.eventNumbers.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.state!!.eventNumbers.get(expression))
        }
        if (this.arguments.containsKey(expression)) {
            return GDInstructionOperands.stringValue(this.arguments.get(expression))
        }
        val name_1: String? = GDInstructionOperands.path(expression)
        val separator: Int = (expression!! as java.lang.String).indexOf(46)
        if (separator > 0 && !expression!!.startsWith("this.") && !expression!!.startsWith("globals.") && !expression!!.startsWith("gameGlobals.")) {
            this.collect(expression!!.substring(0, separator), this.other)
            if (!this.other.isEmpty()) {
                val data: GDObject = this.sourceLayer(this.other)!!.gdObject
                val property: String = expression!!.substring(separator + 1)
                val arrayStart: Int = (property as java.lang.String).indexOf(91)
                if (arrayStart > 0 && property.endsWith("]") && this.variables!!.has(data, property.substring(0, arrayStart))) {
                    return this.variableText(data, property)
                }
                if (this.variables!!.has(data, property)) {
                    return this.variableText(data, property)
                }
            }
        }
        val bracket: Int = (name_1!! as java.lang.String).indexOf(91)
        if (bracket > 0 && name_1!!.endsWith("]") && this.variables!!.has(this.owner(name_1), name_1!!.substring(0, bracket))) {
            return this.variableText(this.owner(name_1), name_1)
        }
        val close: Int = name_1!!.indexOf("].", bracket + 1)
        if (bracket > 0 && close > bracket) {
            val index: Int = this.number(name_1!!.substring(bracket + 1, close)).toInt()
            val field: String = name_1!!.substring(0, bracket + 1) + index + name_1!!.substring(close)
            if (this.state!!.structureStrings.containsKey(field)) {
                return this.state!!.structureStrings.get(field)
            }
            val childPath: String? = this.structurePath(field)
            val childOwner: Any? = this.scope(expression)
            if (this.variables!!.has(childOwner, childPath)) {
                return this.variableText(childOwner, childPath)
            }
        }
        val scope: Any? = this.scope(expression)
        if (this.variables!!.has(scope, name_1)) {
            return this.variableText(scope, name_1)
        }
        val field_1: Int = (expression!! as java.lang.String).indexOf(46)
        if (field_1 > 0 && java.lang.Character.isJavaIdentifierStart(expression!![0])) {
            return this.objectText(expression!!.substring(0, field_1), expression!!.substring(field_1 + 1))
        }
        return expression
    }

    open fun numericVariable(scope: Any?, path: String?): Double {
        if (scope === this.scene && this.state!!.sliderNumbers.containsKey(path)) {
            return this.state!!.sliderNumbers.get(path)!!
        }
        if (!this.variables!!.has(scope, path)) {
            return 0.0
        }
        val value: Any? = this.variables!!.get(scope, path)
        if (value is Number) {
            return (value as Number?)!!.toDouble()
        }
        if (value is Boolean) {
            return (if (java.lang.Boolean.TRUE!!.equals(value)) 1 else 0).toDouble()
        }
        val literal: String = (value!!.toString() as java.lang.String).trim()
        if (literal.isEmpty()) {
            return 0.0
        }
        return java.lang.Double.parseDouble(literal)
    }

    open fun behaviorValue(layer: GDGameLayer?, function: String?, argument: String?): Double {
        val method: String = (function!! as java.lang.String).replace("::this.gdUtil.", "::")
        if (method.contains(".PlayingCard::")) {
            return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.substring((method as java.lang.String).lastIndexOf("::") + 2))
        }
        if (method.endsWith("::AimingAngle")) {
            return layer!!.gdObject.turret(method.substring((method as java.lang.String).indexOf(46) + 1, method.indexOf("::"))).angle()
        }
        if (method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY")) {
            if (this.state!!.fieldPaths.containsKey(layer)) {
                val path: GDFieldPath? = this.state!!.fieldPaths.get(layer)
                return if (method.endsWith("IntersectionX")) path!!.hitX else path!!.hitY
            }
            val field: String = "__behavior.PathPainter.MarchingSquare" + method.substring(method.indexOf("::") + 2)
            if (this.variables!!.has(layer!!.gdObject, field)) {
                return this.numericVariable(layer!!.gdObject, field)
            }
        }
        throw IllegalArgumentException("Unknown behavior expression " + function)
    }

    private fun groupCenter(group: String?, horizontal: Boolean): Double {
        val layers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.collect((group!! as java.lang.String).trim(), layers)
        var min: Double = java.lang.Double.POSITIVE_INFINITY
        var max: Double = java.lang.Double.NEGATIVE_INFINITY
        for (layer in layers) {
            if (layer!!.isDestroyed()) {
                continue
            }
            min = Math.min(min, GDInstructionOperands.property(layer!!.gdObject, if (horizontal) "BoundingBoxLeft" else "BoundingBoxTop"))
            max = Math.max(max, GDInstructionOperands.property(layer!!.gdObject, if (horizontal) "BoundingBoxRight" else "BoundingBoxBottom"))
        }
        return if (min <= max) (min + max) * 0.5 else 0.0
    }

    private fun betweenPositions(coordinates: String?, distance: Boolean): Double {
        val third: Int = GDInstructionOperands.operator(coordinates, ",")
        val second: Int = GDInstructionOperands.operator(coordinates!!.substring(0, third), ",")
        val first: Int = GDInstructionOperands.operator(coordinates!!.substring(0, second), ",")
        val x1: Double = this.number(coordinates!!.substring(0, first))
        val y1: Double = this.number(coordinates!!.substring(first + 1, second))
        val x2: Double = this.number(coordinates!!.substring(second + 1, third))
        val y2: Double = this.number(coordinates!!.substring(third + 1))
        if (distance) {
            return Math.hypot(x2 - x1, y2 - y1)
        }
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1))
    }

    open fun number(value: String?): Double {
        val expression: String? = GDInstructionOperands.term(value)
        if (expression!!.isEmpty()) {
            return 0.0
        }
        if (expression!!.equals("gameTickTimeDelayHelper.startTime") || expression!!.equals("this.gameTickTimeDelayHelper.startTime")) {
            return this.util!!.globalsGameTickTimeDelayHelper.startTime.toDouble()
        }
        try {
            return java.lang.Double.parseDouble(expression)
        } catch (notLiteral: NumberFormatException) {
        }
        var split: Int = GDInstructionOperands.operator(expression, "+-")
        if (split < 0) {
            split = GDInstructionOperands.operator(expression, "*/")
        }
        if (split > 0) {
            val left: Double = this.number(expression!!.substring(0, split))
            val right: Double = this.number(expression!!.substring(split + 1))
            when (expression!![split]) {
                '+' -> {
                    return left + right
                }
                '-' -> {
                    return left - right
                }
                '*' -> {
                    return left * right
                }
                else -> {
                    return left / right
                }
            }
        }
        if (expression!!.startsWith("-")) {
            return -this.number(expression!!.substring(1))
        }
        val open: Int = (expression!! as java.lang.String).indexOf(40)
        if (open >= 0 && expression!!.endsWith(")")) {
            val function: String = expression!!.substring(0, open)
            val arg: String = expression!!.substring(open + 1, expression!!.length - 1)
            if (function.contains(".Swipe::")) {
                return this.state!!.objectSwipe.measure(function)
            }
            if (function.startsWith("SwipeGesture::")) {
                return this.state!!.swipe.value(function, this.state!!.sceneTime())
            }
            val entry: Int = when (function) { "Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount" -> 0; "SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce" -> 1; "Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce" -> 2; "Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID" -> 3; "Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue" -> 4; "SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue" -> 5; "StrFind" -> 6; "StrLength" -> 7; "DistanceBetweenPositions" -> 8; "DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha" -> 9; "DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta" -> 10; "DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma" -> 11; "SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave" -> 12; "SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad" -> 13; "ToRad" -> 14; "ToDeg" -> 15; "cos" -> 16; "sign" -> 17; "sin" -> 18; "atan2" -> 19; "AngleBetweenPositions" -> 20; "FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY" -> 21; "DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount" -> 22; "MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount" -> 23; "Count" -> 24; "", "Variable", "VariableNumber" -> 25; "GlobalVariable" -> 26; "GetArgumentAsNumber" -> 27; "SceneWindowWidth", "CameraWidth" -> 28; "ScreenHeight", "SceneWindowHeight", "CameraHeight" -> 29; "MouseX", "CursorX" -> 30; "MouseY", "CursorY" -> 31; "min", "max" -> 32; "lerp" -> 33; "clamp" -> 34; "PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX" -> 35; "PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY" -> 36; "StartedTouchOrMouseCount", "StartedTouchCount" -> 37; "StartedTouchOrMouseId", "StartedTouchId" -> 38; "TouchX", "TouchY" -> 39; "ToNumber" -> 40; "sqrt" -> 41; "mod" -> 42; "pow" -> 43; "floor" -> 44; "ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha" -> 45; "roundTo" -> 46; "round" -> 47; "ceil" -> 48; "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY" -> 49; "PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId" -> 50; "PlayingCard::Count", "PlayingCard::this.gdUtil.Count" -> 51; "RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge" -> 52; "PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue" -> 53; "CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY" -> 54; "XFromAngleAndDistance", "YFromAngleAndDistance" -> 55; "Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber" -> 56; "RandomWithStep" -> 57; "Noise::Seed", "Noise::this.gdUtil.Seed" -> 58; "Noise::Simplex2", "Noise::this.gdUtil.Simplex2" -> 59; "Noise::Noise2d", "Noise::this.gdUtil.Noise2d" -> 60; "ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map" -> 61; "RandomFloat" -> 62; "RandomFloatInRange" -> 63; "RandomInRange" -> 64; "Random" -> 65; "DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount" -> 66; "AngleDifference" -> 67; "exp" -> 68; "abs" -> 69; "MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY" -> 70; "MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor" -> 71; "MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY" -> 72; "WithThreeJS::this.gdUtil.CameraAngle" -> 73; "TimerElapsedTime" -> 74; "Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX" -> 75; "Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY" -> 76; "ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue" -> 77; "ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation" -> 78; "ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness" -> 79; "LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum" -> 80; "FPS::FPS", "FPS::PreciseFPS" -> 81; "TimeDelta" -> 82; "SoundChannelVolume", "MusicChannelVolume" -> 83; "MusicChannelPlayingOffset" -> 84; "TimeFromStart" -> 85; "TimeScale" -> 86; "LayerTimeScale" -> 87; "Time" -> 88; "CameraZoom" -> 89; "CameraX", "CameraCenterX" -> 90; "CameraY", "CameraCenterY" -> 91; "CameraRotation", "VueRotation", "CameraAngle" -> 92; "CameraBorderLeft" -> 93; "CameraBorderTop" -> 94; "CameraBorderRight" -> 95; "CameraBorderBottom" -> 96; "ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf" -> 97; "Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity" -> 98; "SceneInstancesCount" -> 99; "PickedInstancesCount" -> 100; "VariableChildCount" -> 101; "GlobalVariableChildCount" -> 102; else -> 103 }
            do {
                if (entry <= 0) {
                    return this.state!!.gamepadCount().toDouble()
                }
                if (entry <= 1) {
                    val separator: Int = GDInstructionOperands.operator(arg, ",")
                    if (separator < 0) {
                        return 0.0
                    }
                    return this.state!!.touchStick(this.number(arg.substring(0, separator)).toInt(), this.text(arg.substring(separator + 1)), function.endsWith("StickAngle"))
                }
                if (entry <= 2) {
                    val stickComma: Int = GDInstructionOperands.operator(arg, ",")
                    return this.state!!.stick(this.number(arg.substring(0, stickComma)).toInt(), this.text(arg.substring(stickComma + 1)), function.endsWith("StickAngle"))
                }
                if (entry <= 3) {
                    return this.state!!.lastButtonId(this.number(arg).toInt()).toDouble()
                }
                if (entry <= 4) {
                    val lastComma: Int = GDInstructionOperands.operator(arg, ",")
                    val firstComma: Int = GDInstructionOperands.operator(arg.substring(0, lastComma), ",")
                    return this.state!!.axisValue(this.number(arg.substring(0, firstComma)).toInt(), this.text(arg.substring(firstComma + 1, lastComma)), this.text(arg.substring(lastComma + 1))).toDouble()
                }
                if (entry <= 5) {
                    return this.state!!.dialogs.number(this.text(arg))
                }
                if (entry <= 6) {
                    val separator_1: Int = GDInstructionOperands.operator(arg, ",")
                    if (separator_1 < 0) {
                        return -1.0
                    }
                    val searched: String? = this.text(arg.substring(0, separator_1))
                    return searched!!.indexOf(this.text(arg.substring(separator_1 + 1))!!).toDouble()
                }
                if (entry <= 7) {
                    return this.text(arg)!!.length.toDouble()
                }
                if (entry <= 8) {
                    return this.betweenPositions(arg, true)
                }
                if (entry <= 9) {
                    return this.state!!.orientationAlpha()
                }
                if (entry <= 10) {
                    return this.state!!.orientationBeta()
                }
                if (entry <= 11) {
                    return this.state!!.orientationGamma()
                }
                if (entry <= 12) {
                    return this.state!!.saves.elapsed(true, this.state!!.sceneTime())
                }
                if (entry <= 13) {
                    return this.state!!.saves.elapsed(false, this.state!!.sceneTime())
                }
                if (entry <= 14) {
                    return Math.toRadians(this.number(arg))
                }
                if (entry <= 15) {
                    return Math.toDegrees(this.number(arg))
                }
                if (entry <= 16) {
                    return Math.cos(this.number(arg))
                }
                if (entry <= 17) {
                    return Math.signum(this.number(arg))
                }
                if (entry <= 18) {
                    return Math.sin(this.number(arg))
                }
                if (entry <= 19) {
                    val axes: Int = GDInstructionOperands.operator(arg, ",")
                    return Math.atan2(this.number(arg.substring(0, axes)), this.number(arg.substring(axes + 1)))
                }
                if (entry <= 20) {
                    return this.betweenPositions(arg, false)
                }
                if (entry <= 21) {
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    val horizontal: Boolean = function.endsWith("X")
                    var min: Int = java.lang.Integer.MAX_VALUE
                    var max: Int = java.lang.Integer.MIN_VALUE
                    for (item in this.other) {
                        if (!item!!.isDestroyed()) {
                            min = Math.min(min, if (horizontal) item!!.getXP() else item!!.getYP())
                            max = Math.max(max, if (horizontal) item!!.getX2() else item!!.getY2())
                        }
                    }
                    if (max < min) {
                        return (if (horizontal) this.state!!.cameraLeft("") + this.util!!.SceneWindowWidth() / 2 else this.state!!.cameraTop("") + this.util!!.SceneWindowHeight() / 2).toDouble()
                    }
                    return (max.toDouble() + min.toDouble()) / 2.0
                }
                if (entry <= 22) {
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    return if (this.other.isEmpty()) 0.0 else this.numericVariable(this.sourceLayer(this.other)!!.gdObject, if (function.endsWith("RoomID")) "__DungeonGenerator.RoomID" else "__DungeonGenerator.Neighbors")
                }
                if (entry <= 23) {
                    this.collect(GDInstructionOperands.path(arg), this.other)
                    return if (this.other.isEmpty()) 0.0 else this.numericVariable(this.sourceLayer(this.other)!!.gdObject, GDInstructionOperands.GRID_NEIGHBORS)
                }
                if (entry <= 24) {
                    return this.countInstances(GDInstructionOperands.path(arg), true).toDouble()
                }
                if (entry <= 25) {
                    if (arg.contains("][") || arg.contains("].") || arg.contains(".VariableString(") || arg.contains("[\"")) {
                        return this.numericVariable(this.scope(arg), this.structurePath(arg))
                    }
                    return this.number(arg)
                }
                if (entry <= 26) {
                    return this.numericVariable(this.game, GDInstructionOperands.path(arg))
                }
                if (entry <= 27) {
                    val argument: String = (this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)!!.toString() as java.lang.String).trim()
                    return if (argument.isEmpty()) 0.0 else java.lang.Double.parseDouble(argument)
                }
                if (entry <= 28) {
                    return this.util!!.SceneWindowWidth().toDouble()
                }
                if (entry <= 29) {
                    return this.util!!.SceneWindowHeight().toDouble()
                }
                if (entry <= 30) {
                    val centerX: Double = this.util!!.SceneWindowWidth().toDouble() / 2.0
                    val mouseLayerX: String? = this.cameraLayer(arg)
                    return this.state!!.projectedOrigin(mouseLayerX, true).toDouble() + centerX + (this.util!!.MouseX().toDouble() - centerX) / this.state!!.cameraZoom(mouseLayerX)
                }
                if (entry <= 31) {
                    val centerY: Double = this.util!!.SceneWindowHeight().toDouble() / 2.0
                    val mouseLayerY: String? = this.cameraLayer(arg)
                    return this.state!!.projectedOrigin(mouseLayerY, false).toDouble() + centerY + (this.util!!.MouseY().toDouble() - centerY) / this.state!!.cameraZoom(mouseLayerY)
                }
                if (entry <= 32) {
                    val divider: Int = GDInstructionOperands.operator(arg, ",")
                    val lhs: Double = this.number(arg.substring(0, divider))
                    val rhs: Double = this.number(arg.substring(divider + 1))
                    return if ("min".equals(function)) Math.min(lhs, rhs) else Math.max(lhs, rhs)
                }
                if (entry <= 33) {
                    val weight: Int = GDInstructionOperands.operator(arg, ",")
                    val boundary: Int = GDInstructionOperands.operator(arg.substring(0, weight), ",")
                    val from: Double = this.number(arg.substring(0, boundary))
                    return from + (this.number(arg.substring(boundary + 1, weight)) - from) * this.number(arg.substring(weight + 1))
                }
                if (entry <= 34) {
                    val last: Int = GDInstructionOperands.operator(arg, ",")
                    val first: Int = GDInstructionOperands.operator(arg.substring(0, last), ",")
                    return Math.max(this.number(arg.substring(first + 1, last)), Math.min(this.number(arg.substring(last + 1)), this.number(arg.substring(0, first))))
                }
                if (entry <= 35) {
                    return this.state!!.pinchCenter(true, this.text(arg))
                }
                if (entry <= 36) {
                    return this.state!!.pinchCenter(false, this.text(arg))
                }
                if (entry <= 37) {
                    return this.state!!.startedTouches().toDouble()
                }
                if (entry <= 38) {
                    return this.state!!.startedId(this.number(arg).toInt()).toDouble()
                }
                if (entry <= 39) {
                    var idExpression: String? = arg
                    var touchSeparator: Int = GDInstructionOperands.operator(idExpression, ",")
                    while (touchSeparator >= 0) {
                        idExpression = idExpression!!.substring(0, touchSeparator)
                        touchSeparator = GDInstructionOperands.operator(idExpression, ",")
                    }
                    val touchId: Int = this.number(idExpression).toInt()
                    return this.state!!.touchCoordinate(touchId, "TouchX".equals(function)).toDouble()
                }
                if (entry <= 40) {
                    try {
                        return java.lang.Double.parseDouble(this.text(arg))
                    } catch (invalid: NumberFormatException) {
                        return 0.0
                    }
                }
                if (entry <= 41) {
                    return Math.sqrt(this.number(arg))
                }
                if (entry <= 42) {
                    val moduloComma: Int = GDInstructionOperands.operator(arg, ",")
                    val divisor: Double = this.number(arg.substring(moduloComma + 1))
                    return if (divisor == 0.0) 0.0 else this.number(arg.substring(0, moduloComma)) % divisor
                }
                if (entry <= 43) {
                    val powerComma: Int = GDInstructionOperands.operator(arg, ",")
                    return Math.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring(powerComma + 1)))
                }
                if (entry <= 44) {
                    return Math.floor(this.number(arg))
                }
                if (entry <= 45) {
                    val pixelComma: Int = GDInstructionOperands.operator(arg, ",")
                    val px: Int = this.number(arg.substring(0, pixelComma)).toInt()
                    val py: Int = this.number(arg.substring(pixelComma + 1)).toInt()
                    return this.state!!.channel(function, px, py).toDouble()
                }
                if (entry <= 46) {
                    val roundSeparator: Int = GDInstructionOperands.operator(arg, ",")
                    val precision: Double = Math.pow(10.0, this.number(arg.substring(roundSeparator + 1)))
                    return Math.floor(this.number(arg.substring(0, roundSeparator)) * precision + 0.5) / precision
                }
                if (entry <= 47) {
                    return Math.floor(this.number(arg) + 0.5)
                }
                if (entry <= 48) {
                    return Math.ceil(this.number(arg))
                }
                if (entry <= 49) {
                    return this.groupCenter(arg, function.endsWith("X"))
                }
                if (entry <= 50) {
                    return GDInstructionOperands.cardNumber(this.number(arg), (function.substring((function as java.lang.String).lastIndexOf("::") + 2) as java.lang.String).replace("this.gdUtil.", ""))
                }
                if (entry <= 51) {
                    return (GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS).toDouble()
                }
                if (entry <= 52) {
                    val edgeSeparator: Int = GDInstructionOperands.operator(arg, ",")
                    if (edgeSeparator < 0) {
                        return 0.0
                    }
                    this.rectangleObjects((arg.substring(0, edgeSeparator) as java.lang.String).trim())
                    if (this.other.isEmpty()) {
                        return 0.0
                    }
                    val center: GDGameLayer? = this.sourceLayer(this.other)
                    this.rectangleObjects((arg.substring(edgeSeparator + 1) as java.lang.String).trim())
                    if (this.other.isEmpty()) {
                        return 0.0
                    }
                    return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other))
                }
                if (entry <= 53) {
                    return (GDInstructionOperands.RANKS_PER_SUIT - 1).toDouble()
                }
                if (entry <= 54) {
                    return this.state!!.curves.endpoint(this.text(arg), function.endsWith("X"))
                }
                if (entry <= 55) {
                    val splitAt: Int = GDInstructionOperands.operator(arg, ",")
                    if (splitAt < 0) {
                        throw IllegalArgumentException("Expected angle and distance")
                    }
                    val radians: Double = Math.toRadians(this.number(arg.substring(0, splitAt)))
                    val distance: Double = this.number(arg.substring(splitAt + 1))
                    return distance * (if (function.startsWith("X")) Math.cos(radians) else Math.sin(radians))
                }
                if (entry <= 56) {
                    return GDInstructionOperands.parseChoice(this.choose(arg))
                }
                if (entry <= 57) {
                    val stepSeparator: Int = GDInstructionOperands.operator(arg, ",")
                    val limitSeparator: Int = GDInstructionOperands.operator(arg.substring(0, stepSeparator), ",")
                    return this.util!!.RandomWithStep(this.number(arg.substring(0, limitSeparator)).toInt(), this.number(arg.substring(limitSeparator + 1, stepSeparator)).toInt(), this.number(arg.substring(stepSeparator + 1)).toInt()).toDouble()
                }
                if (entry <= 58) {
                    return this.state!!.noise.seed().toDouble()
                }
                if (entry <= 59) {
                    val noiseSeparator: Int = GDInstructionOperands.operator(arg, ",")
                    return this.state!!.noise2d("", this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring(noiseSeparator + 1)))
                }
                if (entry <= 60) {
                    val noiseSecondComma: Int = GDInstructionOperands.operator(arg, ",")
                    val noiseFirstComma: Int = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ",")
                    val generator: String? = this.text(arg.substring(0, noiseFirstComma))
                    return this.state!!.noise2d(generator, this.number(arg.substring(noiseFirstComma + 1, noiseSecondComma)), this.number(arg.substring(noiseSecondComma + 1)))
                }
                if (entry <= 61) {
                    val numbers: DoubleArray = DoubleArray(5)
                    var end: Int = arg.length
                    var index: Int = 4
                    while (index >= 0) {
                        val start: Int = GDInstructionOperands.operator(arg.substring(0, end), ",")
                        numbers[index] = this.number(arg.substring(start + 1, end))
                        end = start
                        index--
                    }
                    if (numbers[2] == numbers[1]) {
                        return numbers[3]
                    }
                    return numbers[3] + (numbers[0] - numbers[1]) * (numbers[4] - numbers[3]) / (numbers[2] - numbers[1])
                }
                if (entry <= 62) {
                    return this.util!!.RandomFloat(this.number(arg)).toDouble()
                }
                if (entry <= 63) {
                    val floatComma: Int = GDInstructionOperands.operator(arg, ",")
                    return this.util!!.RandomFloatInRange(this.number(arg.substring(0, floatComma)), this.number(arg.substring(floatComma + 1))).toDouble()
                }
                if (entry <= 64) {
                    val comma: Int = GDInstructionOperands.operator(arg, ",")
                    return this.util!!.RandomInRange(this.number(arg.substring(0, comma)).toInt(), this.number(arg.substring(comma + 1)).toInt()).toDouble()
                }
                if (entry <= 65) {
                    return this.util!!.Random(this.number(arg).toInt()).toDouble()
                }
                if (entry <= 66) {
                    return this.state!!.dialogue.optionCount().toDouble()
                }
                if (entry <= 67) {
                    val angleSeparator: Int = GDInstructionOperands.operator(arg, ",")
                    return Math.IEEEremainder(this.number(arg.substring(0, angleSeparator)) - this.number(arg.substring(angleSeparator + 1)), 360.0)
                }
                if (entry <= 68) {
                    return Math.exp(this.number(arg))
                }
                if (entry <= 69) {
                    return Math.abs(this.number(arg))
                }
                if (entry <= 70) {
                    this.state!!.relativePointer.hover(this.util!!.MouseX(), this.util!!.MouseY())
                    return if (function.endsWith("MovementX")) this.state!!.relativePointer.dx else this.state!!.relativePointer.dy
                }
                if (entry <= 71) {
                    return this.state!!.relativePointer.touchSpeed
                }
                if (entry <= 72) {
                    return this.state!!.touchCoordinate(this.number(arg).toInt(), function.endsWith("TouchX")).toDouble()
                }
                if (entry <= 73) {
                    val axis: String? = this.text(arg)
                    if ("X".equals(axis)) {
                        return -Math.IEEEremainder(this.state!!.cameraPitch, 360.0)
                    }
                    if ("Y".equals(axis)) {
                        return Math.IEEEremainder(this.state!!.cameraYaw, 360.0)
                    }
                    throw UnsupportedOperationException("Camera axis " + axis)
                }
                if (entry <= 74) {
                    return this.state!!.timerSeconds(this.text(arg))
                }
                if (entry <= 75) {
                    return this.state!!.intersectionX
                }
                if (entry <= 76) {
                    return this.state!!.intersectionY
                }
                if (entry <= 77) {
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).hue * 360.0
                }
                if (entry <= 78) {
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).saturation * 100.0
                }
                if (entry <= 79) {
                    return GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).lightness * 100.0
                }
                if (entry <= 80) {
                    this.collect((arg as java.lang.String).trim(), this.other)
                    if (this.other.isEmpty()) {
                        return 0.0
                    }
                    return this.numericVariable(this.sourceLayer(this.other)!!.gdObject, GDLinkedGrid.DISTANCE)
                }
                if (entry <= 81) {
                    return this.state!!.frameRate()
                }
                if (entry <= 82) {
                    return this.util!!.TimeDelta()
                }
                if (entry <= 83) {
                    val volumeChannel: GDGlobals.Channel? = (if ("SoundChannelVolume".equals(function)) this.game!!.soundChannels else this.game!!.musicChannels).get(this.number(arg).toInt())
                    return if (volumeChannel == null) 0.0 else volumeChannel!!.volume.toDouble() + volumeChannel!!.volumeFraction
                }
                if (entry <= 84) {
                    val music: GDGlobals.Channel? = this.game!!.musicChannels.get(this.number(arg).toInt())
                    return if (music == null) 0.0 else music!!.player.getMediaTime().toDouble() / 1000000.0
                }
                if (entry <= 85) {
                    return this.state!!.sceneTime().toDouble() * 0.001
                }
                if (entry <= 86) {
                    return this.state!!.timeScale
                }
                if (entry <= 87) {
                    return this.state!!.layerTimeScale.getOrDefault(this.text(arg), 1.0)!!
                }
                if (entry <= 88) {
                    return this.util!!.Time(this.text(arg)).toDouble()
                }
                if (entry <= 89) {
                    return this.state!!.cameraZoom(this.cameraLayer(arg))
                }
                if (entry <= 90) {
                    return this.state!!.cameraLeft(this.cameraLayer(arg)).toDouble() + this.util!!.SceneWindowWidth().toDouble() / 2.0
                }
                if (entry <= 91) {
                    return this.state!!.cameraTop(this.cameraLayer(arg)).toDouble() + this.util!!.SceneWindowHeight().toDouble() / 2.0
                }
                if (entry <= 92) {
                    return this.state!!.cameraAngles.getOrDefault(this.cameraLayer(arg), 0.0)!!
                }
                if (entry <= 93) {
                    return this.state!!.cameraLeft(this.cameraLayer(arg)).toDouble()
                }
                if (entry <= 94) {
                    return this.state!!.cameraTop(this.cameraLayer(arg)).toDouble()
                }
                if (entry <= 95) {
                    return (this.state!!.cameraLeft(this.cameraLayer(arg)) + this.util!!.SceneWindowWidth()).toDouble()
                }
                if (entry <= 96) {
                    return (this.state!!.cameraTop(this.cameraLayer(arg)) + this.util!!.SceneWindowHeight()).toDouble()
                }
                if (entry <= 97) {
                    val splitAt_1: Int = GDInstructionOperands.operator(arg, ",")
                    if (splitAt_1 < 0) {
                        return -1.0
                    }
                    val sourceName: String? = GDInstructionOperands.path((arg.substring(0, splitAt_1) as java.lang.String).trim())
                    val items: Any? = this.variables!!.get(this.scope(sourceName), sourceName)
                    if (!(items!! as java.lang.Object).getClass().isArray()) {
                        return -1.0
                    }
                    val sought: Double = this.number(arg.substring(splitAt_1 + 1))
                    var at: Int = 0
                    while (at < java.lang.reflect.Array.getLength(items)) {
                        val item_1: Any? = java.lang.reflect.Array.get(items, at)
                        if (item_1 is Number && (item_1 as Number?)!!.toDouble() == sought) {
                            return at.toDouble()
                        }
                        at++
                    }
                    return -1.0
                }
                if (entry <= 98) {
                    val separator_2: Int = GDInstructionOperands.operator(arg, ",")
                    if (separator_2 < 0) {
                        return 0.0
                    }
                    val inventoryName: String? = this.text(arg.substring(0, separator_2))
                    val itemName: String? = this.text(arg.substring(separator_2 + 1))
                    if (itemName!!.isEmpty()) {
                        return 0.0
                    }
                    return this.numericVariable(this.scene, "Inventories." + inventoryName + "." + itemName + (if (function.endsWith("ItemCapacity")) ".Capacity" else ".Count"))
                }
                if (entry <= 99) {
                    return this.countInstances(GDInstructionOperands.path(arg), false).toDouble()
                }
                if (entry <= 100) {
                    return this.countInstances(GDInstructionOperands.path(arg), true).toDouble()
                }
                if (entry <= 101) {
                    return this.variables!!.count(this.scope(arg), if (arg.contains("][")) this.structurePath(arg) else GDInstructionOperands.path(arg)).toDouble()
                }
                if (entry <= 102) {
                    return this.variables!!.count(this.game, GDInstructionOperands.path(arg)).toDouble()
                }
                if (entry <= 103) {
                    val dot: Int = (function as java.lang.String).indexOf(46)
                    if (dot > 0) {
                        val name: String = function.substring(0, dot)
                        val method: String = function.substring(dot + 1)
                        var layer: GDGameLayer? = null
                        if (this.selected < this.selection.size && name.equals(this.selection.get(this.selected)!!.gdObject.name)) {
                            layer = this.selection.get(this.selected)
                        } else {
                            this.collect(name, this.other)
                            if (this.other.isEmpty()) {
                                return 0.0
                            }
                            layer = this.sourceLayer(this.other)
                        }
                        val behaviorSeparator: Int = method.indexOf("::")
                        if (layer!!.dialogueBox !== GDDialogueBox.EMPTY) {
                            if (method.equals("LineCount")) {
                                return layer!!.dialogueBox.lineCount().toDouble()
                            }
                            if (method.equals("CurrentLineIndex")) {
                                return layer!!.dialogueBox.lineIndex().toDouble()
                            }
                        }
                        if (layer!!.weaponHud !== GDWeaponHud.EMPTY && method.equals("ActiveSlot")) {
                            return layer!!.weaponHud.selected().toDouble()
                        }
                        if (method.startsWith("FireBullet::")) {
                            val stat: String? = GDInstructionOperands.term(method.substring("FireBullet::".length))
                            if (stat!!.equals("ReloadTimeLeft")) {
                                return Math.max(0.0, this.numericVariable(layer!!.gdObject, "__behavior.FireBullet.ReloadDuration") - this.state!!.readObjectTimer(layer, "__FireBullet.ReloadingTimer"))
                            }
                            if (stat!!.equals("ShotsPerReload") || stat!!.equals("ShotsBeforeNextReload") || stat!!.equals("AmmoQuantity") || stat!!.equals("ReloadDuration")) {
                                return this.numericVariable(layer!!.gdObject, "__behavior.FireBullet." + stat)
                            }
                        }
                        if (layer!!.upgradePicker !== GDUpgradePicker.EMPTY) {
                            if (method.equals("RerollCount") || method.equals("this.gdUtil.RerollCount")) {
                                return layer!!.upgradePicker.rerolls.toDouble()
                            }
                            if (method.equals("CardCount") || method.equals("this.gdUtil.CardCount")) {
                                return layer!!.upgradePicker.count().toDouble()
                            }
                        }
                        if (method.startsWith("PlayingCard::")) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if (behaviorSeparator > 0 && method.endsWith("Id") && arg.isEmpty()) {
                            val behavior: String = method.substring(0, behaviorSeparator + 2)
                            val property: String? = GDInstructionOperands.term(method.substring(behaviorSeparator + 2))
                            return this.numericVariable(layer!!.gdObject, behavior + property)
                        }
                        if (method.equals("TweenBehavior::Progress") || method.equals("TweenBehavior::this.gdUtil.Progress")) {
                            return this.state!!.tweens.progress(layer, this.text(arg), this.state!!.sceneTime())
                        }
                        if ("JoystickAngle".equals(method) || "JoystickForce".equals(method) || "StickAngle".equals(method)) {
                            return this.state!!.joystick(layer, !"JoystickForce".equals(method))
                        }
                        if ("StickForce".equals(method) && layer!!.gdObject is SoftJoystickInterface) {
                            return this.state!!.joystick(layer, false)
                        }
                        if (method.equals("PlatformerObject::MaxSpeed") || method.equals("PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return this.state!!.platforms.maximumSpeed(layer)
                        }
                        if (method.startsWith("PlatformerObject::")) {
                            val setting: String = (method.substring(behaviorSeparator + 2) as java.lang.String).replace("this.gdUtil.", "")
                            when (setting) {
                                "Gravity" -> {
                                    return this.state!!.platforms.gravity(layer)
                                }
                                "MaxFallingSpeed" -> {
                                    return this.state!!.platforms.maxFall(layer)
                                }
                                "JumpSustainTime" -> {
                                    return this.state!!.platforms.sustain(layer)
                                }
                                "JumpSpeed" -> {
                                    return this.state!!.platforms.jumpSpeed(layer)
                                }
                                else -> {
                                }
                            }
                        }
                        if (method.startsWith("PlatformerEvaluator::")) {
                            val measurement: String = (method.substring(behaviorSeparator + 2) as java.lang.String).replace("this.gdUtil.", "")
                            val jumpSeparator: Int = GDInstructionOperands.operator(arg, ",")
                            if (measurement.equals("JumpPeakY") || measurement.equals("JumpPeakTime")) {
                                return this.state!!.platforms.evaluateJump(layer, measurement, 0.0, this.number(arg))
                            }
                            if (jumpSeparator >= 0 && (measurement.equals("JumpY") || measurement.equals("JumpUpTime") || measurement.equals("JumpDownTime"))) {
                                return this.state!!.platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring(jumpSeparator + 1)))
                            }
                        }
                        if (method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed")) {
                            return this.state!!.platforms.horizontalSpeed(layer)
                        }
                        if (method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::")) {
                            val property_1: String = (method.substring(method.indexOf("::") + 2) as java.lang.String).replace("this.gdUtil.", "")
                            if (property_1.equals("TimeScale")) {
                                return this.state!!.physics()!!.timeScale()
                            }
                            if (property_1.contains("Joint") && !property_1.equals("JointReactionForce")) {
                                return this.state!!.physics()!!.jointValue(property_1, this.number(arg).toInt())
                            }
                            if (property_1.equals("Mass")) {
                                return this.state!!.physics()!!.mass(layer)
                            }
                            if (property_1.equals("MassCenterX")) {
                                return this.state!!.physics()!!.massCenter(layer, true)
                            }
                            if (property_1.equals("MassCenterY")) {
                                return this.state!!.physics()!!.massCenter(layer, false)
                            }
                            if (property_1.equals("LinearVelocityAngle")) {
                                if (!this.state!!.physics()!!.ready()) {
                                    return 0.0
                                }
                                return Math.toDegrees(Math.atan2(this.state!!.physics()!!.velocity(layer, false), this.state!!.physics()!!.velocity(layer, true)))
                            }
                            if (property_1.equals("LinearVelocity") || property_1.equals("LinearVelocityLength")) {
                                if (!this.state!!.physics()!!.ready()) {
                                    return 0.0
                                }
                                return Math.hypot(this.state!!.physics()!!.velocity(layer, true), this.state!!.physics()!!.velocity(layer, false))
                            }
                            if (property_1.equals("LinearVelocityX") || property_1.equals("LinearVelocityY")) {
                                if (this.state!!.physics()!!.ready()) {
                                    return this.state!!.physics()!!.velocity(layer, property_1.endsWith("X"))
                                }
                            }
                        }
                        if (method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce")) {
                            return this.state!!.physics()!!.reactionForce(this.number(arg).toInt())
                        }
                        if (method.startsWith("RectangleMovement::")) {
                            return layer!!.rectanglePath.value((method.substring((method as java.lang.String).lastIndexOf(58) + 1) as java.lang.String).replace("this.gdUtil.", ""))
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle")) {
                            return this.state!!.curves.angle(layer)
                        }
                        if (method.startsWith("SpeedPathMovement::") && method.endsWith("Speed")) {
                            return this.state!!.curves.speed(layer)
                        }
                        if ("TopDownMovement::Angle".equals(method) || "TopDownMovement::this.gdUtil.Angle".equals(method)) {
                            return this.state!!.topDown.angle(layer)
                        }
                        if (method.equals("Territory::Completion") || method.equals("Territory::this.gdUtil.Completion")) {
                            return layer!!.field.completion().toDouble()
                        }
                        if (method.startsWith("MarchingSquaresBehavior::")) {
                            val fieldMethod: String? = GDInstructionOperands.term(method.substring(method.indexOf("::") + 2))
                            if ("CellWidth".equals(fieldMethod)) {
                                return layer!!.field.cellWidth()
                            }
                            if ("CellHeight".equals(fieldMethod)) {
                                return layer!!.field.cellHeight()
                            }
                            if ("ContourThreshold".equals(fieldMethod)) {
                                return layer!!.field.threshold()
                            }
                            if ("DimensionX".equals(fieldMethod)) {
                                return layer!!.field.columns().toDouble()
                            }
                            if ("DimensionY".equals(fieldMethod)) {
                                return layer!!.field.rows().toDouble()
                            }
                            if ("AreaLeft".equals(fieldMethod) || "AreaTop".equals(fieldMethod)) {
                                return 0.0
                            }
                            if ("AreaRight".equals(fieldMethod)) {
                                return layer!!.field.width().toDouble()
                            }
                            if ("AreaBottom".equals(fieldMethod)) {
                                return layer!!.field.height().toDouble()
                            }
                            if ("NormalX".equals(fieldMethod) || "NormalY".equals(fieldMethod) || "NormalZ".equals(fieldMethod)) {
                                val normalSeparator: Int = GDInstructionOperands.operator(arg, ",")
                                return layer!!.field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring(normalSeparator + 1)), fieldMethod!![6].code - 88)
                            }
                            if ("FieldValue".equals(fieldMethod)) {
                                val pointComma: Int = GDInstructionOperands.operator(arg, ",")
                                return layer!!.field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring(pointComma + 1)))
                            }
                        }
                        if (method.contains("::") && !method.startsWith("DraggableSliderControl::") && !method.startsWith("Physics2::this.gdUtil.LinearVelocity")) {
                            return this.behaviorValue(layer, function, arg)
                        }
                        if (method.equals("Charges") || method.equals("this.gdUtil.Charges")) {
                            return layer!!.abilities.charges(this.text(arg)).toDouble()
                        }
                        if (method.equals("ForceLength")) {
                            return this.state!!.eventForces.speed(layer)
                        }
                        if (method.equals("ForceX") || method.equals("ForceY")) {
                            return this.state!!.eventForces.component(layer, method.equals("ForceX"), this.state!!.frameIndex())
                        }
                        if (method.equals("ForceAngle")) {
                            return this.state!!.eventForces.angle(layer)
                        }
                        if (method.equals("ObjectTimerElapsedTime")) {
                            return this.state!!.readObjectTimer(layer, this.text(arg))
                        }
                        if (method.equals("AngleToObject")) {
                            this.collect((arg as java.lang.String).trim(), this.other)
                            if (this.other.isEmpty()) {
                                return 0.0
                            }
                            val center_1: GDObject = this.sourceLayer(this.other)!!.gdObject
                            return Math.toDegrees(Math.atan2((center_1.CenterY() - layer!!.gdObject.CenterY()).toDouble(), (center_1.CenterX() - layer!!.gdObject.CenterX()).toDouble()))
                        }
                        if (method.equals("AngleToPosition")) {
                            val angleSeparatorForPoint: Int = GDInstructionOperands.operator(arg, ",")
                            return Math.toDegrees(Math.atan2(this.number(arg.substring(angleSeparatorForPoint + 1)) - layer!!.gdObject.CenterY().toDouble(), this.number(arg.substring(0, angleSeparatorForPoint)) - layer!!.gdObject.CenterX().toDouble()))
                        }
                        if (method.equals("VariableChildCount")) {
                            return this.variables!!.count(layer!!.gdObject, GDInstructionOperands.path(arg)).toDouble()
                        }
                        if (method.equals("Sprite")) {
                            return layer!!.getIndexedAnimationInterface().getFrame().toDouble()
                        }
                        if (method.equals("XOffset")) {
                            return layer!!.textureOffsetX
                        }
                        if (method.equals("YOffset")) {
                            return layer!!.textureOffsetY
                        }
                        if (method.equals("ClaimedReward")) {
                            return this.numericVariable(layer!!.gdObject, "ClaimedAmount")
                        }
                        if (method.equals("ActiveSlot")) {
                            return this.numericVariable(layer!!.gdObject, "ActiveSlotNum")
                        }
                        if (method.equals("Variable")) {
                            return this.numericVariable(layer!!.gdObject, arg)
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityX".equals(method)) {
                            return layer!!.isMovingX().toDouble()
                        }
                        if ("Physics2::this.gdUtil.LinearVelocityY".equals(method)) {
                            return layer!!.isMovingY().toDouble()
                        }
                        if ("DistanceToPosition".equals(method)) {
                            val distanceComma: Int = GDInstructionOperands.operator(arg, ",")
                            return Math.hypot(this.number(arg.substring(0, distanceComma)) - layer!!.gdObject.CenterX().toDouble(), this.number(arg.substring(distanceComma + 1)) - layer!!.gdObject.CenterY().toDouble())
                        }
                        if ("Distance".equals(method)) {
                            this.collect(arg, this.other)
                            if (this.other.isEmpty()) {
                                return 0.0
                            }
                            val target: GDObject = this.other.get(0)!!.gdObject
                            return Math.hypot((target.CenterX() - layer!!.gdObject.CenterX()).toDouble(), (target.CenterY() - layer!!.gdObject.CenterY()).toDouble())
                        }
                        if ("ChosenLevel".equals(method)) {
                            return layer!!.selector.chosen.toDouble()
                        }
                        if ("ItemLevel".equals(method)) {
                            return layer!!.shop.level(this.text(arg)).toDouble()
                        }
                        if ("Money".equals(method)) {
                            return layer!!.shop.money(this.text(arg)).toDouble()
                        }
                        if ("Scale::Value".equals(method) || "Scale::this.gdUtil.Value".equals(method)) {
                            return layer!!.gdObject.scaleX.toDouble()
                        }
                        if ("Value".equals(method) || "this.gdUtil.Value".equals(method)) {
                            return this.state!!.panelControls.get(layer)
                        }
                        if ("DraggableSliderControl::this.gdUtil.Value".equals(method) || "DraggableSliderControl::Value".equals(method)) {
                            return this.state!!.sliderValues.getOrDefault(layer, 0.0)!!
                        }
                        if (("PointX".equals(method) || "PointY".equals(method)) && this.state!!.hasPhysics() && this.state!!.physics()!!.hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)))) {
                            return this.state!!.physics()!!.anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), "PointX".equals(method))
                        }
                        if ("PointX".equals(method) || "PointY".equals(method)) {
                            val horizontal_1: Boolean = "PointX".equals(method)
                            val point: String? = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))
                            if (this.state!!.hasOffsetOrigin(layer!!.gdObject, point) && !this.state!!.platforms.usesLayerBounds(layer)) {
                                return this.state!!.spriteWorldPoint(layer!!.gdObject, point, horizontal_1).toDouble()
                            }
                            val coordinate: Int = this.state!!.pointOffset(layer, point, if (horizontal_1) 0 else 1, if (horizontal_1) this.pointOffsetX else this.pointOffsetY)
                            val scale: Float = if (horizontal_1) layer!!.gdObject.scaleX else layer!!.gdObject.scaleY
                            val offset: Int = Math.round(Math.abs(scale) * coordinate.toFloat())
                            val dimension: Int = if (horizontal_1) layer!!.gdObject.width else layer!!.gdObject.height
                            return ((if (horizontal_1) layer!!.getXP() else layer!!.getYP()) + (if (scale < 0.0f) dimension - offset else offset)).toDouble()
                        }
                        return this.expressionProperty(layer!!.gdObject, method)
                    }
                }
            } while (false)
            throw IllegalArgumentException("Unsupported numeric expression " + expression)
        }
        if (this.arguments.containsKey(expression)) {
            return java.lang.Double.parseDouble(this.arguments.get(expression)!!.toString())
        }
        if (this.state!!.eventNumbers.containsKey(expression)) {
            return this.state!!.eventNumbers.get(expression)!!
        }
        val arrayStart: Int = (expression!! as java.lang.String).indexOf(91)
        val arrayEnd: Int = expression!!.indexOf("].", arrayStart + 1)
        if (arrayStart > 0 && arrayEnd > arrayStart && !this.state!!.structureStrings.isEmpty()) {
            val arrayName: String? = GDInstructionOperands.path(expression!!.substring(0, arrayStart))
            val item_2: Int = this.number(expression!!.substring(arrayStart + 1, arrayEnd)).toInt()
            val key: String = arrayName + '[' + item_2 + expression!!.substring(arrayEnd)
            if (this.state!!.structureStrings.containsKey(key)) {
                val valueText: String? = this.state!!.structureStrings.get(key)
                return if (valueText!!.isEmpty()) 0.0 else java.lang.Double.parseDouble(valueText)
            }
        }
        val dot_1: Int = (expression!! as java.lang.String).indexOf(46)
        if (dot_1 > 0 && !expression!!.startsWith("this.")) {
            this.collect(expression!!.substring(0, dot_1), this.other)
            if (!this.other.isEmpty()) {
                val owner: GDObject = this.sourceLayer(this.other)!!.gdObject
                val path: String = expression!!.substring(dot_1 + 1)
                val bracket: Int = (path as java.lang.String).indexOf(91)
                if (bracket > 0 && path.endsWith("]")) {
                    val fieldName: String = path.substring(0, bracket)
                    if (!this.variables!!.has(owner, fieldName)) {
                        return 0.0
                    }
                    val array: Any? = this.variables!!.get(owner, fieldName)
                    val index_1: Int = this.number(path.substring(bracket + 1, path.length - 1)).toInt()
                    if (!(array!! as java.lang.Object).getClass().isArray() || index_1 < 0 || index_1 >= java.lang.reflect.Array.getLength(array)) {
                        return 0.0
                    }
                    return java.lang.Double.parseDouble(java.lang.reflect.Array.get(array, index_1)!!.toString())
                }
                return this.numericVariable(owner, path)
            }
        }
        val bracketStart: Int = (expression!! as java.lang.String).indexOf(91)
        if (bracketStart > 0 && expression!!.endsWith("]")) {
            val container: String = expression!!.substring(0, bracketStart)
            val parent: Any? = this.scope(container)
            val field: String? = GDInstructionOperands.path(container)
            if (!this.variables!!.has(parent, field)) {
                return 0.0
            }
            val values: Any? = this.variables!!.get(parent, field)
            if (!(values!! as java.lang.Object).getClass().isArray() && expression!!.substring(bracketStart).contains(".")) {
                return this.numericVariable(parent, this.structurePath(expression))
            }
            val nested: Int = expression!!.indexOf("][", bracketStart + 1)
            if (nested > 0 && values is Array<*>) {
                val row: Int = this.number(expression!!.substring(bracketStart + 1, nested)).toInt()
                val col: Int = this.number(expression!!.substring(nested + 2, expression!!.length - 1)).toInt()
                val rows: Array<Array<String?>?>? = values as Array<Array<String?>?>?
                if (row < 0 || row >= rows!!.size || col < 0 || col >= rows!![row]!!.size) {
                    return 0.0
                }
                return java.lang.Double.parseDouble(rows!![row]!![col])
            }
            val index_2: Int = this.number(expression!!.substring(bracketStart + 1, expression!!.length - 1)).toInt()
            if (!(values!! as java.lang.Object).getClass().isArray() || index_2 < 0 || index_2 >= java.lang.reflect.Array.getLength(values)) {
                return 0.0
            }
            val entry_1: Any? = java.lang.reflect.Array.get(values, index_2)
            if (entry_1 == null) {
                return 0.0
            }
            if (entry_1 is Number) {
                return (entry_1 as Number?)!!.toDouble()
            }
            return java.lang.Double.parseDouble(entry_1!!.toString())
        }
        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression))
    }

}


