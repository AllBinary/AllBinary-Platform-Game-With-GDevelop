
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.layer.AllBinaryLayer
import java.util.ArrayDeque
import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.allbinary.graphics.color.BasicColor
import java.io.ByteArrayOutputStream
import javax.microedition.lcdui.Canvas
import java.util.concurrent.ConcurrentLinkedQueue
import org.allbinary.game.layer.GDBitmapText
import org.allbinary.game.layer.GDButtonEffect
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDLightMap
import org.allbinary.game.layout.GDNode
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layout.GDPointer
import org.allbinary.game.layer.GDRichText
import org.allbinary.game.layer.GDStrokeSurface
import org.allbinary.game.layout.GDUtil
import org.allbinary.game.layer.GDViewControl
import org.allbinary.game.layer.GDWorldImage
import org.allbinary.graphics.GPoint
import java.util.HashMap
import java.util.HashSet
import java.net.HttpURLConnection
import java.io.InputStream
import org.json.me.JSONObject
import org.allbinary.game.configuration.persistance.JSONPersistance
import org.json.me.JSONTokener
import org.allbinary.layer.Layer
import java.io.OutputStream
import java.util.Random
import org.allbinary.math.RectangleCollisionUtil
import java.net.URL
import java.util.WeakHashMap

open class GDInstructionState : java.lang.Object {
    companion object {
        private fun insideChoice(layer: GDGameLayer?, point: GPoint?, bounds: IntArray?, start: Int): Boolean {
            val x: Int = (point!!.getX() - layer!!.getXP()) * bounds!![0]
            val y: Int = (point!!.getY() - layer!!.getYP()) * bounds!![1]
            val width: Int = layer!!.gdObject.width
            val height: Int = layer!!.gdObject.height
            return x >= bounds!![start] * width && x < (bounds!![start] + bounds!![start + 2]) * width && y >= bounds!![start + 1] * height && y < (bounds!![start + 1] + bounds!![start + 3]) * height
        }

        private val RETURN_TWEEN: String = "__CancellableDraggable"

        @JvmField var orientationSource: GDInstructionState.OrientationSource? = GDInstructionState.OrientationSource()

        @JvmField val NO_PHYSICS_POINTER: Int = java.lang.Integer.MIN_VALUE

        private fun followAxis(current: Double, desired: Double, rate: Double, elapsed: Long): Double {
            val speed: Double = Math.max(0.0, Math.min(1.0, rate))
            return desired + (current - desired) * Math.pow(1.0 - speed, elapsed.toDouble() * 0.001)
        }

    }

    constructor() : super()

    @JvmField val dialogue: GDDialogueTree = GDDialogueTree()

    @JvmField var layerManager: AllBinaryGameLayerManager? = AllBinaryGameLayerManager.getNullInstance()

    @JvmField val variables: GDInstructionVariables = GDInstructionVariables()

    @JvmField val quests: GDQuestUI = GDQuestUI()

    @JvmField val layerTimeScale: HashMap<String?, Double?> = HashMap<String?, Double?>()

    private val cameraZooms: HashMap<String?, Double?> = HashMap<String?, Double?>()

    @JvmField val dungeonLayers: HashSet<String?> = HashSet<String?>()

    open fun cameraZoom(layer: String?): Double {
        return this.cameraZooms.getOrDefault(layer, 1.0)!!
    }

    open fun setCameraZoom(layer: String?, zoom: Double) {
        if (zoom > 0.0 && java.lang.Double.isFinite(zoom)) {
            this.cameraZooms.put(layer, zoom)
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer))
            }
        }
    }

    @JvmField val cameraAngles: HashMap<String?, Double?> = HashMap<String?, Double?>()

    open fun copyCameraAngle(source: String?, destination: String?) {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, 0.0))
    }

    @JvmField val cameraX: HashMap<String?, Int?> = HashMap<String?, Int?>()

    @JvmField val cameraY: HashMap<String?, Int?> = HashMap<String?, Int?>()

    open fun cameraLeft(layer: String?): Int {
        return this.cameraX.getOrDefault(layer, 0)!!
    }

    open fun cameraTop(layer: String?): Int {
        return this.cameraY.getOrDefault(layer, 0)!!
    }

    @JvmField val originalColors: WeakHashMap<GDGameLayer?, BasicColor?> = WeakHashMap<GDGameLayer?, BasicColor?>()

    @JvmField val effects: WeakHashMap<GDGameLayer?, HashMap<String?, String?>?> = WeakHashMap<GDGameLayer?, HashMap<String?, String?>?>()

    private val storage: HashMap<String?, JSONObject?> = HashMap<String?, JSONObject?>()

    private val down: HashSet<Int?> = HashSet<Int?>()

    private val pressed: HashSet<Int?> = HashSet<Int?>()

    private val released: HashSet<Int?> = HashSet<Int?>()

    private val releasedControllers: HashSet<Int?> = HashSet<Int?>()

    @JvmField var voiceRecognition: GDVoiceRecognition? = GDVoiceRecognition()

    open fun installVoiceRecognition(service: GDVoiceRecognition?) {
        this.voiceRecognition = service
    }

    private val controllerPresses: HashMap<Int?, HashSet<String?>?> = HashMap<Int?, HashSet<String?>?>()

    private val controllerReleases: HashMap<Int?, HashSet<String?>?> = HashMap<Int?, HashSet<String?>?>()

    private val heldButtons: HashMap<Int?, HashSet<String?>?> = HashMap<Int?, HashSet<String?>?>()

    private val controllerDown: HashMap<Int?, HashSet<Int?>?> = HashMap<Int?, HashSet<Int?>?>()

    @JvmField var sceneStarted: Boolean = false

    private val fades: ArrayList<GDInstructionState.Fade?> = ArrayList<GDInstructionState.Fade?>()

    private val responses: ConcurrentLinkedQueue<GDInstructionState.Response?> = ConcurrentLinkedQueue<GDInstructionState.Response?>()

    private val heldEvents: HashSet<Int?> = HashSet<Int?>()

    open fun firstMatch(event: Int, active: Boolean): Boolean {
        if (active) {
            return this.heldEvents.add(event)
        }
        this.heldEvents.remove(event)
        return false
    }

    private var opened: Boolean = false

    @JvmField var resumed: Boolean = false

    open fun booleanArgument(values: Array<Any?>?, numbers: IntArray?, index: Int): Boolean {
        if (values != null && index < values!!.size && values!![index] != null) {
            val value: String = values!![index]!!.toString()
            return java.lang.Boolean.parseBoolean(value) || "1".equals(value) || "yes".equals(value, ignoreCase = true)
        }
        return numbers != null && index < numbers!!.size && numbers!![index] != 0
    }

    @JvmField var touchStarted: Boolean = false

    @JvmField val attracted: WeakHashMap<GDGameLayer?, Boolean?> = WeakHashMap<GDGameLayer?, Boolean?>()

    @JvmField val curves: GDCurvePath = GDCurvePath()

    @JvmField val swipe: GDInstructionState.Swipe = GDInstructionState.Swipe()

    @JvmField val objectSwipe: GDInstructionState.Swipe = GDInstructionState.Swipe()

    open fun swipePoint(expression: String?): Int {
        return this.objectSwipe.measure(expression).toInt()
    }

    open class Swipe : java.lang.Object {
        constructor() : super()

        @JvmField var enabled: Boolean = false

        @JvmField var active: Boolean = false

        @JvmField var pointer: Int = 0

        @JvmField var start: Long = 0L

        @JvmField var end: Long = 0L

        @JvmField var endFrame: Long = -1L

        @JvmField var x: Int = 0

        @JvmField var y: Int = 0

        @JvmField var lastX: Int = 0

        @JvmField var lastY: Int = 0

        @JvmField var layer: String? = ""

        open fun begin(pointer: Int, point: GPoint?, now: Long) {
            if (!this.enabled || this.active) {
                return
            }
            this.active = true
            this.pointer = pointer
            this.start = now
            this.x = point!!.getX()
            this.y = point!!.getY()
            this.lastX = this.x
            this.lastY = this.y
        }

        open fun move(pointer: Int, point: GPoint?, ended: Boolean, now: Long, frame: Long) {
            if (!this.active || pointer != this.pointer) {
                return
            }
            this.lastX = point!!.getX()
            this.lastY = point!!.getY()
            if (ended) {
                this.active = false
                this.end = now
                this.endFrame = frame
            }
        }

        open fun measure(expression: String?): Double {
            val dx: Int = this.lastX - this.x
            val dy: Int = this.lastY - this.y
            val length: Double = Math.ceil(Math.hypot(dx.toDouble(), dy.toDouble()))
            when (((expression!!.substring((expression!! as java.lang.String).lastIndexOf(58) + 1) as java.lang.String).replace("this.gdUtil.", "") as java.lang.String).replace("()", "")) {
                "StartPointX" -> {
                    return this.x.toDouble()
                }
                "StartPointY" -> {
                    return this.y.toDouble()
                }
                "EndPointX" -> {
                    return this.lastX.toDouble()
                }
                "EndPointY" -> {
                    return this.lastY.toDouble()
                }
                "DirectionX" -> {
                    return dx.toDouble()
                }
                "DirectionY" -> {
                    return dy.toDouble()
                }
                "DirectionNormX" -> {
                    return if (length == 0.0) 0.0 else dx.toDouble() / length
                }
                "DirectionNormY" -> {
                    return if (length == 0.0) 0.0 else dy.toDouble() / length
                }
                "Length" -> {
                    return length
                }
                "Angle" -> {
                    return Math.toDegrees(Math.atan2(dy.toDouble(), dx.toDouble()))
                }
                else -> {
                    throw IllegalArgumentException(expression)
                }
            }
            throw IllegalStateException()
        }

        open fun average(diagonal: Boolean): String? {
            val index: Int = Math.floorMod(Math.floor(this.measure("Angle") / (if (diagonal) 45 else 90).toDouble() + 0.5).toInt(), if (diagonal) 8 else 4)
            return if (diagonal) arrayOf<String?>("RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT")[index] else arrayOf<String?>("RIGHT", "DOWN", "LEFT", "UP")[index]
        }

        open fun value(function: String?, now: Long): Double {
            val dx: Int = this.lastX - this.x
            val dy: Int = this.lastY - this.y
            when ((function!!.substring((function!! as java.lang.String).lastIndexOf(58) + 1) as java.lang.String).replace("this.gdUtil.", "")) {
                "StartX" -> {
                    return this.x.toDouble()
                }
                "StartY" -> {
                    return this.y.toDouble()
                }
                "EndX" -> {
                    return (if (this.active) 0 else this.lastX).toDouble()
                }
                "EndY" -> {
                    return (if (this.active) 0 else this.lastY).toDouble()
                }
                "DistanceX" -> {
                    return Math.abs(dx).toDouble()
                }
                "DistanceY" -> {
                    return Math.abs(dy).toDouble()
                }
                "Distance" -> {
                    return Math.sqrt(dx.toDouble() * dx.toDouble() + dy.toDouble() * dy.toDouble())
                }
                "Angle" -> {
                    return Math.toDegrees(Math.atan2(dy.toDouble(), dx.toDouble()))
                }
                "Duration" -> {
                    return ((if (this.active) now else this.end) - this.start).toDouble() * 0.001
                }
                else -> {
                    throw IllegalArgumentException(function)
                }
            }
            throw IllegalStateException()
        }

        open fun direction(expected: String?): Boolean {
            val dx: Int = this.lastX - this.x
            val dy: Int = this.lastY - this.y
            return expected!!.equals((if (Math.abs(dx) > Math.abs(dy)) if (dx < 0) "Left" else "Right" else if (dy < 0) "Up" else "Down"))
        }

    }

    private val touchStarts: ArrayList<Int?> = ArrayList<Int?>()

    private val touchEnds: HashSet<Int?> = HashSet<Int?>()

    @JvmField val layerListMap: HashMap<String?, BasicArrayList?> = HashMap<String?, BasicArrayList?>()

    private val touchPoints: HashMap<Int?, GPoint?> = HashMap<Int?, GPoint?>()

    @JvmField val structureStrings: HashMap<String?, String?> = HashMap<String?, String?>()

    @JvmField var clickedObject: String? = ""

    private val pressedPoints: HashMap<Int?, GPoint?> = HashMap<Int?, GPoint?>()

    private val clickStarts: ArrayList<GPoint?> = ArrayList<GPoint?>()

    private val clickEnds: ArrayList<GPoint?> = ArrayList<GPoint?>()

    private val layersVisible: HashMap<String?, Boolean?> = HashMap<String?, Boolean?>()

    open fun layerVisible(name: String?): Boolean {
        return this.layersVisible.getOrDefault(name, true)!!
    }

    open fun setLayerVisible(name: String?, visible: Boolean) {
        this.layersVisible.put(name, visible)
    }

    open fun initiallyHidden(name: String?) {
        this.layersVisible.putIfAbsent(name, false)
    }

    private fun inside(layer: GDGameLayer?, point: GPoint?): Boolean {
        return this.inside(layer, this.groupCoordinate(layer, point!!.getX(), true), this.groupCoordinate(layer, point!!.getY(), false))
    }

    private fun inside(layer: GDGameLayer?, x: Int, y: Int): Boolean {
        if (!this.layerVisible(layer!!.gdObject.gdLayerName)) {
            return false
        }
        if (layer!!.hasPathOrigin()) {
            return layer!!.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer!!.getXP(), layer!!.hitTop(), layer!!.getX2(), layer!!.hitBottom(), layer!!.sliderCoordinate(x, y, true), layer!!.sliderCoordinate(x, y, false))
    }

    private val disabledBehaviors: WeakHashMap<GDGameLayer?, HashSet<String?>?> = WeakHashMap<GDGameLayer?, HashSet<String?>?>()

    open fun enableBehavior(layer: GDGameLayer?, behavior: String?, enabled: Boolean) {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.get(layer)!!.remove(behavior)
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, HashSet<String?>())
            }
            this.disabledBehaviors.get(layer)!!.add(behavior)
        }
    }

    @JvmField val bombCandidates: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    open fun initializeBombPlayer(layer: GDGameLayer?, behavior: String?, id: Double, capacity: Double, range: Double, bombKey: String?) {
        val prefix: String = "__behavior." + behavior + "."
        this.variables.set(layer!!.gdObject, prefix + "Id", id)
        this.variables.set(layer!!.gdObject, prefix + "InitialBombCapacity", capacity)
        this.variables.set(layer!!.gdObject, prefix + "InitialBombRange", range)
        this.variables.set(layer!!.gdObject, prefix + "BombCapacity", capacity)
        this.variables.set(layer!!.gdObject, prefix + "BombRange", range)
        this.variables.set(layer!!.gdObject, prefix + "IsDead", false)
        if (!bombKey!!.isEmpty()) {
            this.variables.set(layer!!.gdObject, "Keys.Bomb", bombKey)
        }
    }

    open fun enabled(layer: GDGameLayer?, behavior: String?): Boolean {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer)!!.contains(behavior)
    }

    private val stacks: WeakHashMap<GDGameLayer?, ArrayList<GDGameLayer?>?> = WeakHashMap<GDGameLayer?, ArrayList<GDGameLayer?>?>()

    private val flipNames: WeakHashMap<GDGameLayer?, Array<String?>?> = WeakHashMap<GDGameLayer?, Array<String?>?>()

    open fun stack(owner: GDGameLayer?): ArrayList<GDGameLayer?>? {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, ArrayList<GDGameLayer?>())
        }
        val stack: ArrayList<GDGameLayer?>? = this.stacks.get(owner)
        var i: Int = stack!!.size - 1
        while (i >= 0) {
            if (stack!!.get(i)!!.isDestroyed()) {
                stack!!.removeAt(i)
            }
            i--
        }
        return stack
    }

    open fun configureFlip(layer: GDGameLayer?, front: String?, back: String?) {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, arrayOf<String?>(front, back))
        }
    }

    open fun flipped(layer: GDGameLayer?): Boolean {
        return this.flipNames.containsKey(layer) && this.flipNames.get(layer)!![1]!!.equals(layer!!.gdObject.getAnimationFromIndex(layer!!.gdObject.animation))
    }

    open fun flip(layer: GDGameLayer?, back: Boolean) {
        if (this.flipNames.containsKey(layer)) {
            val name: String? = this.flipNames.get(layer)!![if (back) 1 else 0]
            if (layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation(name!!))) {
                layer!!.resetAnimation()
            }
        }
    }

    private val spritePoints: HashMap<String?, IntArray?> = HashMap<String?, IntArray?>()

    open fun needsSpritePoints(): Boolean {
        return this.spritePoints.isEmpty()
    }

    open fun registerPoint(name: String?, animation: Int, point: String?, x: Int, y: Int) {
        this.registerPoint(name, animation, point, x, y, 0, 0)
    }

    open fun registerPoint(name: String?, animation: Int, point: String?, x: Int, y: Int, originX: Int, originY: Int) {
        this.spritePoints.put(name + "/" + animation + "/" + point, intArrayOf(x, y, originX, originY))
    }

    open fun hasOffsetOrigin(anyType: GDObject?, point: String?): Boolean {
        val xy: IntArray? = this.spritePoints.get(anyType!!.name + "/" + anyType!!.animation + "/" + point)
        return xy != null && (xy!![2] != 0 || xy!![3] != 0)
    }

    open fun spriteWorldPoint(anyType: GDObject?, point: String?, horizontal: Boolean): Int {
        val xy: IntArray? = this.spritePoints.get(anyType!!.name + "/" + anyType!!.animation + "/" + point)
        val base: Int = if (horizontal) anyType!!.X() else anyType!!.Y()
        if (xy == null) {
            return base
        }
        val x: Double = ((xy!![0] - xy!![2]).toFloat() * anyType!!.scaleX).toDouble()
        val y: Double = ((xy!![1] - xy!![3]).toFloat() * anyType!!.scaleY).toDouble()
        val angle: Double = Math.toRadians(anyType!!.Angle().toDouble())
        val offset: Double = if (horizontal) x * Math.cos(angle) - y * Math.sin(angle) else x * Math.sin(angle) + y * Math.cos(angle)
        return base + Math.round(offset).toInt()
    }

    open fun pointOffset(layer: GDGameLayer?, point: String?, axis: Int, fallback: Int): Int {
        if (this.spritePoints.isEmpty()) {
            return fallback
        }
        val key: String = layer!!.gdObject.name + "/" + layer!!.gdObject.animation + "/" + point
        return if (this.spritePoints.containsKey(key)) this.spritePoints.get(key)!![axis] else fallback
    }

    @JvmField val reflections: WeakHashMap<GDGameLayer?, HashMap<String?, GDGameLayer?>?> = WeakHashMap<GDGameLayer?, HashMap<String?, GDGameLayer?>?>()

    private var pressedButton: Int = 1

    open fun pointerDown(name: String?): Boolean {
        val code: Int = if ("Right".equals(name, ignoreCase = true)) 3 else if ("Middle".equals(name, ignoreCase = true)) 2 else 1
        return this.pointerDown() && this.pressedButton == code
    }

    private var pressNumber: Long = 0L

    open fun pressNumber(): Long {
        return this.pressNumber
    }

    open fun touchBeganOnSide(left: Boolean, width: Int): Boolean {
        for (id in this.touchStarts) {
            if (this.pressedPoints.containsKey(id) && this.pressedPoints.get(id)!!.getX() < width / 2 == left) {
                return true
            }
        }
        return false
    }

    open fun pointerDown(): Boolean {
        return !this.pressedPoints.isEmpty()
    }

    private var randomIndex: Int = 0

    open fun randomIndex(): Int {
        return this.randomIndex
    }

    open fun chooseRandom(layers: BasicArrayList?, visibility: Int): Boolean {
        var count: Int = 0
        this.randomIndex = 0
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(index) as GDGameLayer
            if (layer.isDestroyed() || visibility != 0 && visibility > 0 != layer.isVisible()) {
                continue
            }
            count++
            if (Math.random() * count.toDouble() < 1.0) {
                this.randomIndex = index
            }
        }
        return count > 0
    }

    open fun pressedCenter(objects: BasicArrayList?, horizontal: Boolean, fallback: Int): Int {
        var index: Int = 0
        while (index < objects!!.size()) {
            val layer: GDGameLayer = objects!!.get(index) as GDGameLayer
            if (this.pressing(layer)) {
                return if (horizontal) layer.gdObject.CenterX() else layer.gdObject.CenterY()
            }
            index++
        }
        return fallback
    }

    private var selectorStart: Long = -1L

    open fun startingSelectors(): Boolean {
        return this.selectorStart >= 0L && this.selectorStart == this.frameIndex
    }

    open fun updateSelector(layer: GDGameLayer?) {
        if (this.selectorStart < 0L) {
            this.selectorStart = this.frameIndex
        }
        layer!!.selector.chosen = 0
        var index: Int = 0
        while (index < this.clickEnds.size) {
            val point: GPoint? = this.clickEnds.get(index)
            if (this.inside(layer, this.clickStarts.get(index)) && this.inside(layer, point)) {
                layer!!.selector.click(point!!.getX() - layer!!.getXP(), point!!.getY() - layer!!.getYP())
            }
            index++
        }
    }

    open fun pressingAny(objects: BasicArrayList?): Boolean {
        var i: Int = 0
        while (i < objects!!.size()) {
            if (this.pressing(objects!!.get(i) as GDGameLayer)) {
                return true
            }
            i++
        }
        return false
    }

    open fun hasPointerInput(): Boolean {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty()
    }

    private val switches: WeakHashMap<GDGameLayer?, Boolean?> = WeakHashMap<GDGameLayer?, Boolean?>()

    private val previousSwitches: WeakHashMap<GDGameLayer?, Boolean?> = WeakHashMap<GDGameLayer?, Boolean?>()

    @JvmField var selectedTool: String? = "None"

    @JvmField val shadows: HashMap<GDGameLayer?, GDShadowClones?> = HashMap<GDGameLayer?, GDShadowClones?>()

    open fun updateSwitch(layer: GDGameLayer?, initial: Boolean) {
        val value: Boolean = this.switches.getOrDefault(layer, initial)!!
        this.previousSwitches.put(layer, value)
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value)
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value)
        }
    }

    open fun setSwitch(layer: GDGameLayer?, checked: Boolean) {
        this.switches.put(layer, checked)
        if (layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimationFromIndex(if (checked) 1 else 0))) {
            layer!!.resetAnimation()
        }
    }

    open fun checked(layer: GDGameLayer?): Boolean {
        return this.switches.getOrDefault(layer, false)!!
    }

    open fun justSwitched(layer: GDGameLayer?, value: Boolean): Boolean {
        return this.checked(layer) == value && this.previousSwitches.getOrDefault(layer, false)!! != value
    }

    @JvmField val panelControls: GDPanelControls = GDPanelControls()

    @JvmField val eventForces: GDEventForces = GDEventForces()

    private val joystickPads: HashMap<GDGameLayer?, GDGameLayer?> = HashMap<GDGameLayer?, GDGameLayer?>()

    private val stickAngles: HashMap<GDGameLayer?, Double?> = HashMap<GDGameLayer?, Double?>()

    private val touchSticks: HashMap<String?, BasicArrayList?> = HashMap<String?, BasicArrayList?>()

    open fun registerTouchStick(player: Int, identifier: String?, layers: BasicArrayList?) {
        this.touchSticks.put("" + player + ":" + identifier, layers)
    }

    open fun touchStick(player: Int, identifier: String?, angle: Boolean): Double {
        val layers: BasicArrayList? = this.touchSticks.get("" + player + ":" + identifier)
        if (layers == null || layers!!.size() == 0) {
            return 0.0
        }
        var index: Int = 0
        while (index < layers!!.size()) {
            val layer: GDGameLayer = layers!!.get(index) as GDGameLayer
            if (this.stickPosition(layer) !== this.idlePoint) {
                return this.joystick(layer, angle)
            }
            index++
        }
        return if (angle) this.joystick(layers!!.get(0) as GDGameLayer, true) else 0.0
    }

    private fun stickPosition(layer: GDGameLayer?): GPoint? {
        for (id in this.pressedPoints.keys) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                return this.touchPoints.get(id)
            }
        }
        return this.idlePoint
    }

    private val idlePoint: GPoint = GPoint(0, 0, 0)

    open fun joystick(layer: GDGameLayer?, angle: Boolean): Double {
        val point: GPoint? = this.stickPosition(layer)
        if (point === this.idlePoint) {
            return if (angle) this.stickAngles.getOrDefault(layer, 0.0)!! else 0.0
        }
        val x: Double = (point!!.getX() - layer!!.gdObject.CenterX()).toDouble()
        val y: Double = (point!!.getY() - layer!!.gdObject.CenterY()).toDouble()
        val radius: Double = Math.max(1.0, Math.min(layer!!.gdObject.width, layer!!.gdObject.height).toDouble() * 0.5)
        if (x != 0.0 || y != 0.0) {
            this.stickAngles.put(layer, Math.toDegrees(Math.atan2(y, x)))
        }
        return if (angle) this.stickAngles.getOrDefault(layer, 0.0)!! else Math.min(1.0, Math.hypot(x, y) / radius)
    }

    open fun activateJoystick(layer: GDGameLayer?, pad: GDExtensionObjectList?) {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad!!.create(this, layer!!.getXP(), layer!!.getYP(), layer!!.gdObject.gdLayerName))
        }
        val handle: GDGameLayer? = this.joystickPads.get(layer)
        val radians: Double = Math.toRadians(this.joystick(layer, true))
        val distance: Double = this.joystick(layer, false) * Math.min(layer!!.gdObject.width, layer!!.gdObject.height).toDouble() * 0.5
        val x: Int = layer!!.gdObject.CenterX() - handle!!.gdObject.width / 2 + Math.round(distance * Math.cos(radians)).toInt()
        val y: Int = layer!!.gdObject.CenterY() - handle!!.gdObject.height / 2 + Math.round(distance * Math.sin(radians)).toInt()
        handle!!.setPosition(x, y, layer!!.getZP() + 1)
        handle!!.updateGDObject(0L)
    }

    open fun pressingX(layer: GDGameLayer?): Int {
        for (id in this.pressedPoints.keys) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                val point: GPoint? = this.touchPoints.get(id)
                return layer!!.sliderCoordinate(point!!.getX(), point!!.getY(), true)
            }
        }
        return layer!!.getXP()
    }

    open fun pressedOutside(layer: GDGameLayer?): Boolean {
        for (id in this.pressedPoints.keys) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id) && !this.inside(layer, this.touchPoints.get(id))) {
                return true
            }
        }
        return false
    }

    open fun pressing(layer: GDGameLayer?): Boolean {
        for (id in this.pressedPoints.keys) {
            if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                return true
            }
        }
        return false
    }

    open fun overPointer(layer: GDGameLayer?, x: Int, y: Int): Boolean {
        for (point in this.clickEnds) {
            if (this.inside(layer, point)) {
                return true
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false
        }
        return this.hovered(layer, x, y)
    }

    open fun hovered(layer: GDGameLayer?, x: Int, y: Int): Boolean {
        if (!this.layerVisible(layer!!.gdObject.gdLayerName)) {
            return false
        }
        for (point in this.touchPoints.values) {
            if (this.inside(layer, point)) {
                return true
            }
        }
        if (layer!!.hasPathOrigin()) {
            return layer!!.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer!!.getXP(), layer!!.hitTop(), layer!!.getX2(), layer!!.hitBottom(), x, y)
    }

    open fun clickedIndex(layers: BasicArrayList?): Int {
        var i: Int = 0
        while (i < layers!!.size()) {
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (!layer.isDestroyed() && this.clicked(layer)) {
                return i
            }
            i++
        }
        return -1
    }

    open fun updateInputFocus(layer: GDGameLayer?) {
        if (!this.clickEnds.isEmpty()) {
            val last: Int = this.clickEnds.size - 1
            val focused: Boolean = layer!!.isVisible() && layer!!.sceneLayerVisible && this.inside(layer, this.clickStarts.get(last)) && this.inside(layer, this.clickEnds.get(last))
            GDTextInputFocus.getInstance()!!.click(layer, focused)
            if (focused) {
                GDTextInputFocus.getInstance()!!.press(layer, this.clickEnds.get(last)!!.getX() - layer!!.getXP())
            }
        }
    }

    @JvmField val dialogs: GDSettingsDialog.Values = GDSettingsDialog.Values()

    open fun dialogCoordinate(layer: GDGameLayer?, horizontal: Boolean): Int {
        if (this.clickEnds.isEmpty()) {
            return -1
        }
        val index: Int = this.clickEnds.size - 1
        val start: GPoint? = this.clickStarts.get(index)
        if (start!!.getX() < layer!!.getXP() || start!!.getX() >= layer!!.getX2() || start!!.getY() < layer!!.getYP() || start!!.getY() >= layer!!.getY2()) {
            return -1
        }
        val end: GPoint? = this.clickEnds.get(index)
        return if (horizontal) end!!.getX() - layer!!.getXP() else end!!.getY() - layer!!.getYP()
    }

    @JvmField val titleClicks: HashMap<String?, String?> = HashMap<String?, String?>()

    open fun titleHit(layer: GDGameLayer?, bounds: IntArray?): Int {
        if (!this.layerVisible(layer!!.gdObject.gdLayerName)) {
            return -1
        }
        var i: Int = 0
        while (i < this.clickEnds.size) {
            var start: Int = 2
            while (start + 3 < bounds!!.size) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return (start - 2) / 4
                }
                start += 4
            }
            i++
        }
        return -1
    }

    open fun choiceClicked(layer: GDGameLayer?, bounds: IntArray?): Boolean {
        if (!this.layerVisible(layer!!.gdObject.gdLayerName)) {
            return false
        }
        var i: Int = 0
        while (i < this.clickEnds.size) {
            var start: Int = 2
            while (start + 3 < bounds!!.size) {
                if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                    return true
                }
                start += 4
            }
            i++
        }
        return false
    }

    open fun hasDialogueClick(): Boolean {
        return !this.clickEnds.isEmpty()
    }

    open fun clicked(layer: GDGameLayer?): Boolean {
        var i: Int = 0
        while (i < this.clickEnds.size) {
            if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                this.clickedObject = layer!!.gdObject.name
                return true
            }
            i++
        }
        return false
    }

    open class Orbit : java.lang.Object {
        constructor() : super()

        @JvmField var quantity: Double = 0.0

        @JvmField var speed: Double = 0.0

        @JvmField var radiusX: Double = 0.0

        @JvmField var radiusY: Double = 0.0

        @JvmField var spin: Double = 0.0

        @JvmField var angle: Double = 0.0

        @JvmField var depth: Int = 0

        @JvmField var fillGap: Boolean = false

        @JvmField val offsets: WeakHashMap<GDGameLayer?, Double?> = WeakHashMap<GDGameLayer?, Double?>()

        open fun animate(state: GDInstructionState?, center: GDGameLayer?, factory: GDExtensionObjectList?, seconds: Double) {
            val children: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            var index: Int = 0
            while (index < factory!!.instances!!.size()) {
                val child: GDGameLayer = factory!!.instances!!.get(index) as GDGameLayer
                if (!child.isDestroyed() && center!!.linkedGDGameLayerList.contains(child)) {
                    children.add(child)
                }
                index++
            }
            val count: Int = Math.max(0, this.quantity.toInt())
            val changed: Boolean = count != children.size
            while (children.size > count) {
                val removed: GDGameLayer? = children.removeAt(children.size - 1)
                center!!.linkedGDGameLayerList.remove(removed!!)
                removed!!.linkedGDGameLayerList.remove(center!!)
                this.offsets.remove(removed)
                removed!!.setDestroyed(true)
            }
            while (children.size < count) {
                val child_1: GDGameLayer? = factory!!.create(state, center!!.getXP(), center!!.getYP(), center!!.gdObject.gdLayerName)
                center!!.linkedGDGameLayerList.add(child_1!!)
                child_1!!.linkedGDGameLayerList.add(center!!)
                children.add(child_1)
            }
            this.angle = (this.angle + this.speed * seconds) % 360.0
            var index_1: Int = 0
            while (index_1 < count) {
                val child_2: GDGameLayer? = children.get(index_1)
                if (!this.offsets.containsKey(child_2) || changed && this.fillGap) {
                    this.offsets.put(child_2, 360.0 * (index_1 + 1).toDouble() / count.toDouble())
                }
                val radians: Double = Math.toRadians(this.angle + this.offsets.get(child_2)!!)
                val x: Int = center!!.getXP() + Math.round((center!!.gdObject.width - child_2!!.gdObject.width).toDouble() * 0.5 + this.radiusX * Math.cos(radians)).toInt()
                val y: Int = center!!.getYP() + Math.round((center!!.gdObject.height - child_2!!.gdObject.height).toDouble() * 0.5 + this.radiusY * Math.sin(radians)).toInt()
                val z: Int = center!!.getZP() + this.depth
                val reorder: Boolean = child_2!!.getZP() != z
                child_2!!.setPosition(x, y, z)
                child_2!!.gdObject.zOrder = z
                child_2!!.updateGDObject(0L)
                if (reorder) {
                    state!!.updateDepth(child_2)
                }
                if (this.spin != 0.0) {
                    state!!.eventForces.rotate(child_2, this.spin * seconds)
                }
                index_1++
            }
        }

    }

    @JvmField val orbits: WeakHashMap<GDGameLayer?, HashMap<String?, GDInstructionState.Orbit?>?> = WeakHashMap<GDGameLayer?, HashMap<String?, GDInstructionState.Orbit?>?>()

    @JvmField val sceneFractions: HashMap<String?, Double?> = HashMap<String?, Double?>()

    @JvmField val eventNumbers: HashMap<String?, Double?> = HashMap<String?, Double?>()

    private fun groupCoordinate(layer: GDGameLayer?, pixel: Int, horizontal: Boolean): Int {
        val name: String? = layer!!.gdObject.gdLayerName
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel
        }
        val util: GDUtil? = GDUtil.getInstance()
        val center: Int = (if (horizontal) util!!.SceneWindowWidth() else util!!.SceneWindowHeight()) / 2
        return this.projectedOrigin(name, horizontal) + center + Math.round((pixel - center).toDouble() / this.cameraZoom(name)).toInt()
    }

    open fun overNamedObjects(scene: GDSceneGlobals?, game: GDGlobals?, name: String?, point: GPoint?): Boolean {
        val members: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, name, members)
        if (members.isEmpty()) {
            this.variables.collect(game, name, members)
        }
        for (item in members) {
            if (item!!.isDestroyed() || !item!!.isVisible() || !this.layerVisible(item!!.gdObject.gdLayerName)) {
                continue
            }
            val x: Int = this.groupCoordinate(item, point!!.getX(), true)
            val y: Int = this.groupCoordinate(item, point!!.getY(), false)
            if (item!!.viewControl !== GDViewControl.EMPTY) {
                if (item!!.viewControl.contains(x - item!!.getXP(), y - item!!.getYP())) {
                    return true
                }
            } else if (x >= item!!.getXP() && x < item!!.getX2() && y >= item!!.getYP() && y < item!!.getY2()) {
                return true
            }
        }
        return false
    }

    private var groupCamera: Boolean = false

    open fun usesGroupCamera(layer: String?): Boolean {
        return this.groupCamera && this.followedViews.containsKey(layer)
    }

    open class Drag : java.lang.Object {
        @JvmField var layer: GDGameLayer? = null

        @JvmField var behavior: String? = null

        @JvmField var offsetX: Int = 0

        @JvmField var offsetY: Int = 0

        constructor(layer: GDGameLayer?, behavior: String?, x: Int, y: Int) : super() {
            this.layer = layer
            this.behavior = behavior
            this.offsetX = x - layer!!.getXP()
            this.offsetY = y - layer!!.getYP()
        }

    }

    private val drags: HashMap<Int?, GDInstructionState.Drag?> = HashMap<Int?, GDInstructionState.Drag?>()

    private val dropped: HashSet<GDGameLayer?> = HashSet<GDGameLayer?>()

    open class DragOrigin : java.lang.Object {
        @JvmField var anyType: GDObject? = null

        @JvmField var behavior: String? = null

        @JvmField var x: Int = 0

        @JvmField var y: Int = 0

        constructor(layer: GDGameLayer?, behavior: String?) : super() {
            this.anyType = layer!!.gdObject
            this.behavior = behavior
            this.x = layer!!.getXP()
            this.y = layer!!.getYP()
        }

    }

    private val dragOrigins: WeakHashMap<GDGameLayer?, GDInstructionState.DragOrigin?> = WeakHashMap<GDGameLayer?, GDInstructionState.DragOrigin?>()

    private val dragReturns: HashMap<GDGameLayer?, GDInstructionState.DragOrigin?> = HashMap<GDGameLayer?, GDInstructionState.DragOrigin?>()

    private val cancelledDrags: HashSet<GDGameLayer?> = HashSet<GDGameLayer?>()

    open fun dragCancelled(layer: GDGameLayer?): Boolean {
        return this.cancelledDrags.contains(layer)
    }

    open fun cancelDrag(layer: GDGameLayer?, duration: Long, easing: String?) {
        val origin: GDInstructionState.DragOrigin? = this.dragOrigins.get(layer)
        if (origin == null || origin!!.anyType !== layer!!.gdObject || layer!!.isDestroyed() || this.dragging(layer, origin!!.behavior) || this.dragReturns.containsKey(layer)) {
            return
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin!!.x.toDouble(), origin!!.y.toDouble(), easing, this.sceneTime(), Math.max(0L, duration), false)
        this.enableBehavior(layer, origin!!.behavior, false)
        this.dragReturns.put(layer, origin)
        this.dragOrigins.remove(layer)
    }

    private fun finishDragReturns() {
        if (this.dragReturns.isEmpty()) {
            return
        }
        val layers: MutableIterator<GDGameLayer?>? = this.dragReturns.keys.iterator()
        while (layers!!.hasNext()) {
            val layer: GDGameLayer? = layers!!.next()
            val origin: GDInstructionState.DragOrigin? = this.dragReturns.get(layer)
            if (layer!!.isDestroyed() || layer!!.gdObject !== origin!!.anyType) {
                layers!!.remove()
            } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin!!.behavior, true)
                this.cancelledDrags.add(layer)
                layers!!.remove()
            }
        }
    }

    open fun dragging(layer: GDGameLayer?, behavior: String?): Boolean {
        for (drag in this.drags.values) {
            if (drag!!.layer === layer && behavior!!.equals(drag!!.behavior)) {
                return true
            }
        }
        return false
    }

    open fun dropped(layer: GDGameLayer?): Boolean {
        return this.dropped.contains(layer)
    }

    open fun beginDrag(id: Int, candidates: BasicArrayList?, behavior: String?, originX: Double, originY: Double) {
        if (!this.pressedPoints.containsKey(id)) {
            return
        }
        val point: GPoint? = this.pressedPoints.get(id)
        val selected: Int = this.pickAt(candidates, point!!.getX() + Math.round(originX).toInt(), point!!.getY() + Math.round(originY).toInt())
        if (selected < 0) {
            return
        }
        val layer: GDGameLayer = candidates!!.get(selected) as GDGameLayer
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return
        }
        if (this.drags.containsKey(id) && this.drags.get(id)!!.layer!!.getZP() > layer.getZP()) {
            return
        }
        for (active in this.drags.values) {
            if (active!!.layer === layer) {
                return
            }
        }
        this.dragOrigins.put(layer, GDInstructionState.DragOrigin(layer, behavior))
        this.drags.put(id, GDInstructionState.Drag(layer, behavior, this.groupCoordinate(layer, point!!.getX(), true), this.groupCoordinate(layer, point!!.getY(), false)))
    }

    open fun startTouch(id: Int, point: GPoint?) {
        this.relativePointer.pressed(id, point)
        this.drags.remove(id)
        this.pressedButton = GDPointer.getInstance()!!.latestButton()
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false)
        }
        this.pressNumber++
        this.touchStarted = true
        if (this.pressedButton == 1) {
            this.swipe.begin(id, point, this.sceneMillis)
            this.objectSwipe.begin(id, point, this.sceneMillis)
        }
        this.touchStarts.add(id)
        this.pressedPoints.put(id, point)
        this.touchPoints.put(id, point)
    }

    open fun moveTouch(id: Int, point: GPoint?, ended: Boolean) {
        this.controlInput(id, point, false, ended)
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndex)
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndex)
        if (this.drags.containsKey(id)) {
            val drag: GDInstructionState.Drag? = this.drags.get(id)
            if (!drag!!.layer!!.isDestroyed() && this.enabled(drag!!.layer, drag!!.behavior)) {
                val previous: GPoint? = this.touchPoints.getOrDefault(id, point)
                if (!ended || previous!!.getX() != point!!.getX() || previous!!.getY() != point!!.getY()) {
                    drag!!.layer!!.setPosition(this.groupCoordinate(drag!!.layer, point!!.getX(), true) - drag!!.offsetX, this.groupCoordinate(drag!!.layer, point!!.getY(), false) - drag!!.offsetY, drag!!.layer!!.getZP())
                    drag!!.layer!!.updateGDObject(0L)
                }
                if (ended) {
                    this.dropped.add(drag!!.layer)
                }
            } else {
                this.drags.remove(id)
            }
            if (ended) {
                this.drags.remove(id)
            }
        }
        this.relativePointer.moved(id, point, ended)
        if (ended) {
            this.touchEnds.add(id)
            if (this.pressedPoints.containsKey(id)) {
                this.clickStarts.add(this.pressedPoints.remove(id))
                this.clickEnds.add(point)
            }
            this.touchPoints.remove(id)
        } else if (this.touchPoints.containsKey(id)) {
            this.touchPoints.put(id, point)
        }
    }

    open fun updateButton(layer: GDGameLayer?, type: String?, asset: String?, idle: String?, focused: String?, pressed: String?, easeIn: String?, easeOut: String?, fadeIn: Long, fadeOut: Long, thickness: Int, outline: String?, x: Int, y: Int) {
        if (!layer!!.sceneLayerVisible || layer!!.isDestroyed()) {
            return
        }
        if (layer!!.bitmapText !== GDBitmapText.EMPTY && layer!!.bitmapText.width() > 0 && layer!!.bitmapText.height() > 0 && (layer!!.gdObject.width != layer!!.bitmapText.width() || layer!!.gdObject.height != layer!!.bitmapText.height() || layer!!.getWidth() != layer!!.bitmapText.width() || layer!!.getHeight() != layer!!.bitmapText.height())) {
            layer!!.setTextGeometry(layer!!.bitmapText.width(), layer!!.bitmapText.height())
        }
        val down: Boolean = this.pressing(layer)
        val over: Boolean = !this.pressedOutside(layer) && this.hovered(layer, x, y)
        val active: Boolean = down || over
        if (layer!!.bitmapText !== GDBitmapText.EMPTY) {
            val effect: String? = if (down) pressed else if (over) focused else idle
            if (type!!.endsWith("ButtonObjectEffects")) {
                layer!!.bitmapText.buttonOutline(if (effect!!.isEmpty()) 0 else thickness, outline)
            } else if (type!!.endsWith("ButtonColorTintTween") && !effect!!.isEmpty()) {
                layer!!.bitmapText.setTint(GDRichText.rgb(effect))
            }
            return
        }
        if (layer!!.buttonEffect === GDButtonEffect.EMPTY) {
            layer!!.buttonEffect = GDButtonEffect(type, asset, thickness, outline)
        }
        layer!!.buttonEffect.update(layer, if (down) "Pressed" else if (over) "Focused" else "Idle", if (down) pressed else if (over) focused else idle, this.sceneTime(), if (active) easeIn else easeOut, if (active) fadeIn else fadeOut)
    }

    private val spawners: WeakHashMap<GDGameLayer?, GDObjectSpawner?> = WeakHashMap<GDGameLayer?, GDObjectSpawner?>()

    open fun spawner(layer: GDGameLayer?): GDObjectSpawner? {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, GDObjectSpawner())
        }
        return this.spawners.get(layer)
    }

    @JvmField val linkMotion: WeakHashMap<GDGameLayer?, GDLinkedGrid.Motion?> = WeakHashMap<GDGameLayer?, GDLinkedGrid.Motion?>()

    open fun stepLinkedPaths(layers: BasicArrayList?, behavior: String?, elapsed: Long, acceleration: Double, maximum: Double, rotate: Boolean, rotationSpeed: Double, offset: Double) {
        var i: Int = 0
        while (i < layers!!.size()) {
            val actor: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (actor.isDestroyed()) {
                this.linkMotion.remove(actor)
            } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                this.linkMotion.get(actor)!!.step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            }
            i++
        }
    }

    open fun stepTurrets(layers: BasicArrayList?, name: String?, elapsed: Long) {
        var i: Int = 0
        while (i < layers!!.size()) {
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (!layer.isDestroyed() && this.enabled(layer, name)) {
                layer.gdObject.turret(name!!).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed))
            }
            i++
        }
    }

    open fun updateAbilities(layer: GDGameLayer?) {
        layer!!.abilities.begin(this.sceneTime())
        if (layer!!.isDestroyed() || !layer!!.sceneLayerVisible || !layer!!.isVisible()) {
            return
        }
        if (layer!!.abilities.keys()) {
            var index: Int = 0
            while (index < layer!!.abilities.count()) {
                val key: String? = layer!!.abilities.key(index)
                if (!key!!.isEmpty()) {
                    layer!!.abilities.input(index, this.held(key), this.justPressed(key))
                }
                index++
            }
        }
        var index_1: Int = 0
        while (index_1 < this.clickStarts.size) {
            val down: GPoint? = this.clickStarts.get(index_1)
            val up: GPoint? = this.clickEnds.get(index_1)
            layer!!.abilities.click(down!!.getX() - layer!!.getXP(), down!!.getY() - layer!!.getYP(), up!!.getX() - layer!!.getXP(), up!!.getY() - layer!!.getYP())
            index_1++
        }
    }

    open fun updateScroll(layer: GDGameLayer?) {
        if (!layer!!.sceneLayerVisible || layer!!.isDestroyed()) {
            layer!!.scrollView.end()
            return
        }
        val x: Int = layer!!.getXP()
        val y: Int = layer!!.getYP()
        for (item in this.pressedPoints.keys) {
            var id: Int = item!!
            val start: GPoint? = this.pressedPoints.get(id)
            if (this.touchPoints.containsKey(id)) {
                layer!!.scrollView.drag(id, start!!.getX() - x, start!!.getY() - y, this.touchPoints.get(id)!!.getY() - y, false)
            }
        }
        var i: Int = 0
        while (i < this.clickStarts.size) {
            val start_1: GPoint? = this.clickStarts.get(i)
            layer!!.scrollView.drag(0, start_1!!.getX() - x, start_1!!.getY() - y, this.clickEnds.get(i)!!.getY() - y, true)
            i++
        }
        if (this.pressedPoints.isEmpty()) {
            layer!!.scrollView.end()
        }
    }

    open fun pinching(): Boolean {
        return this.touchPoints.size == 2
    }

    open fun pinchCenter(horizontal: Boolean, layer: String?): Double {
        if (!this.pinching()) {
            return 0.0
        }
        var sum: Double = 0.0
        for (point in this.touchPoints.values) {
            sum += (if (horizontal) point!!.getX() else point!!.getY()).toDouble()
        }
        return sum / 2.0 + (if (horizontal) this.cameraLeft(layer) else this.cameraTop(layer)).toDouble()
    }

    open fun startedTouches(): Int {
        return this.touchStarts.size
    }

    open fun hasPointer(id: Int): Boolean {
        return this.touchPoints.containsKey(id)
    }

    open fun startedId(index: Int): Int {
        if (index < 0 || index >= this.touchStarts.size) {
            return -1
        }
        return this.touchStarts.get(index)!!
    }

    open fun hasTouchEnded(): Boolean {
        return !this.touchEnds.isEmpty()
    }

    open fun ended(id: Int): Boolean {
        return this.touchEnds.contains(id)
    }

    open fun touchCoordinate(id: Int, horizontal: Boolean): Int {
        if (!this.touchPoints.containsKey(id)) {
            return 0
        }
        val point: GPoint? = this.touchPoints.get(id)
        return if (horizontal) point!!.getX() else point!!.getY()
    }

    @JvmField val sliderValues: WeakHashMap<GDGameLayer?, Double?> = WeakHashMap<GDGameLayer?, Double?>()

    @JvmField val sliderMaximum: WeakHashMap<GDGameLayer?, Double?> = WeakHashMap<GDGameLayer?, Double?>()

    private val viewControls: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private val controlPointers: HashMap<Int?, GDGameLayer?> = HashMap<Int?, GDGameLayer?>()

    open fun draggingControl(layer: GDGameLayer?): Boolean {
        return this.controlPointers.containsValue(layer)
    }

    open fun hasViewControl(layer: GDGameLayer?): Boolean {
        return this.viewControls.contains(layer)
    }

    open fun addViewControl(layer: GDGameLayer?) {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer)
        }
    }

    private fun controlInput(id: Int, point: GPoint?, press: Boolean, ended: Boolean) {
        if (press) {
            this.controlPointers.remove(id)
            for (control in this.viewControls) {
                if (control!!.isVisible() && !control!!.isDestroyed() && this.layerVisible(control!!.gdObject.gdLayerName) && control!!.viewControl.contains(point!!.getX() - control!!.getXP(), point!!.getY() - control!!.getYP())) {
                    this.controlPointers.put(id, control)
                    break
                }
            }
        }
        if (this.controlPointers.containsKey(id)) {
            val control_1: GDGameLayer? = this.controlPointers.get(id)
            control_1!!.viewControl.input(point!!.getX() - control_1!!.getXP(), press)
            this.sliderValues.put(control_1, control_1!!.viewControl.value())
            if (ended) {
                this.controlPointers.remove(id)
            }
        }
    }

    private var sampledX: Int = 0

    private var sampledY: Int = 0

    private var sampledColor: Int = 0

    private var sampled: Boolean = false

    private val strokeLayers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private var strokeBackground: Int = 0

    open fun addStrokeSurface(layer: GDGameLayer?, width: Int, height: Int, background: Int, color: Int) {
        if (width <= 0 || height <= 0) {
            return
        }
        layer!!.strokeSurface = GDStrokeSurface(width, height)
        layer!!.strokeSurface.setColor(color)
        this.strokeBackground = -16777216 or background
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer)
        }
    }

    open fun renderStroke(source: GDGameLayer?, target: GDGameLayer?): Boolean {
        if (source!!.strokeSurface.width() == 0 || source === target) {
            return false
        }
        val copy: GDStrokeSurface? = source!!.strokeSurface.snapshot()
        target!!.strokeSurface = copy!!
        target!!.gdObject.setX(source!!.getXP() + source!!.strokeSurface.left())
        target!!.gdObject.setY(source!!.getYP() + source!!.strokeSurface.top())
        target!!.gdObject.updateSize(copy!!.width(), copy!!.height())
        target!!.updateSize()
        target!!.updatePosition()
        this.strokeLayers.remove(target)
        this.strokeLayers.add(target)
        return true
    }

    open fun forgetStroke(layer: GDGameLayer?) {
        if (layer!!.strokeSurface !== GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer)
        }
    }

    private fun strokePixel(x: Int, y: Int): Int {
        var color: Int = this.strokeBackground
        var depth: Int = java.lang.Integer.MIN_VALUE
        var i: Int = this.strokeLayers.size - 1
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i--
            }
            if (!(i >= 0)) {
                break
            }
            val layer: GDGameLayer? = this.strokeLayers.get(i)
            if (layer!!.isDestroyed() || layer!!.strokeSurface === GDStrokeSurface.EMPTY) {
                this.strokeLayers.removeAt(i)
                continue
            }
            if (!layer!!.isVisible() || !this.layerVisible(layer!!.gdObject.gdLayerName) || layer!!.getZP() <= depth) {
                continue
            }
            val sample: Int = layer!!.strokeSurface.pixel(x - layer!!.getXP(), y - layer!!.getYP())
            if (sample ushr 24 != 0) {
                color = sample
                depth = layer!!.getZP()
            }
        }
        return color
    }

    private var displayImageUnavailable: Boolean = false

    open fun channel(function: String?, x: Int, y: Int): Int {
        if (!this.strokeLayers.isEmpty()) {
            val component: Int = if (function!!.endsWith("Alpha")) 24 else if (function!!.endsWith("Red")) 16 else if (function!!.endsWith("Green")) 8 else 0
            return (this.strokePixel(x, y) ushr component) and 255
        }
        if (this.displayImageUnavailable) {
            return 0
        }
        if (!this.sampled || this.sampledX != x || this.sampledY != y) {
            var frame: Any? = null
            try {
                val device: Any? = Class.forName("org.microemu.device.DeviceFactory")!!.getMethod("getDevice")!!.invoke(null)
                val display: Any? = (device!! as java.lang.Object).getClass().getMethod("getDeviceDisplay")!!.invoke(device)
                frame = (display!! as java.lang.Object).getClass().getMethod("getDisplayImage")!!.invoke(display)
            } catch (unavailable: ClassNotFoundException) {
                this.displayImageUnavailable = true
                return 0
            } catch (unavailable_1: NoSuchMethodException) {
                this.displayImageUnavailable = true
                return 0
            }
            val image: Any? = (frame!! as java.lang.Object).getClass().getField("image")!!.get(frame)
            val data: Any? = (image!! as java.lang.Object).getClass().getMethod("getImageData")!!.invoke(image)
            val type: Class<*> = (data!! as java.lang.Object).getClass()
            if (x < 0 || y < 0 || x >= type.getField("width")!!.getInt(data) || y >= type.getField("height")!!.getInt(data)) {
                return 0
            }
            val pixel: Int = (type.getMethod("getPixel", java.lang.Integer.TYPE, java.lang.Integer.TYPE)!!.invoke(data, x, y) as Int?)!!
            val palette: Any? = type.getField("palette")!!.get(data)
            val rgb: Any? = (palette!! as java.lang.Object).getClass().getMethod("getRGB", java.lang.Integer.TYPE)!!.invoke(palette, pixel)
            val alpha: Int = (type.getMethod("getAlpha", java.lang.Integer.TYPE, java.lang.Integer.TYPE)!!.invoke(data, x, y) as Int?)!!
            this.sampledColor = (((alpha shl 24) or ((rgb!! as java.lang.Object).getClass().getField("red")!!.getInt(rgb) shl 16)) or ((rgb!! as java.lang.Object).getClass().getField("green")!!.getInt(rgb) shl 8)) or (rgb!! as java.lang.Object).getClass().getField("blue")!!.getInt(rgb)
            this.sampledX = x
            this.sampledY = y
            this.sampled = true
        }
        val shift: Int = if (function!!.endsWith("Alpha")) 24 else if (function!!.endsWith("Red")) 16 else if (function!!.endsWith("Green")) 8 else 0
        return (this.sampledColor ushr shift) and 255
    }

    @JvmField val noise: GDNoise2D = GDNoise2D()

    @JvmField val fieldPaths: WeakHashMap<GDGameLayer?, GDFieldPath?> = WeakHashMap<GDGameLayer?, GDFieldPath?>()

    open fun addFieldPath(layer: GDGameLayer?, width: Double, height: Double, minimumLength: Double) {
        this.fieldPaths.put(layer, GDFieldPath(width, height, minimumLength))
    }

    @JvmField val noiseFrequencies: HashMap<String?, Double?> = HashMap<String?, Double?>()

    @JvmField val noiseOctaves: HashMap<String?, Int?> = HashMap<String?, Int?>()

    @JvmField val noisePersistence: HashMap<String?, Double?> = HashMap<String?, Double?>()

    @JvmField val noiseLacunarity: HashMap<String?, Double?> = HashMap<String?, Double?>()

    open fun noise2d(generator: String?, x: Double, y: Double): Double {
        var frequency: Double = this.noiseFrequencies.getOrDefault(generator, 1.0)!!
        val persistence: Double = this.noisePersistence.getOrDefault(generator, 0.5)!!
        val lacunarity: Double = this.noiseLacunarity.getOrDefault(generator, 2.0)!!
        val octaves: Int = this.noiseOctaves.getOrDefault(generator, 1)!!
        var amplitude: Double = 1.0
        var weights: Double = 0.0
        var total: Double = 0.0
        var i: Int = 0
        while (i < octaves) {
            total += amplitude * this.noise.value(x * frequency, y * frequency)
            weights += Math.abs(amplitude)
            amplitude *= persistence
            frequency *= lacunarity
            i++
        }
        return if (weights == 0.0) 0.0 else total / weights
    }

    @JvmField var rayX: Double = 0.0

    @JvmField var rayY: Double = 0.0

    @JvmField var rayZ: Double = 0.0

    @JvmField var rayDX: Double = 0.0

    @JvmField var rayDY: Double = 0.0

    @JvmField var rayDZ: Double = 0.0

    @JvmField var intersectionX: Double = 0.0

    @JvmField var intersectionY: Double = 0.0

    @JvmField var hasViewRay: Boolean = false

    open fun setViewRay(x: Double, y: Double, z: Double, dx: Double, dy: Double, dz: Double) {
        val length: Double = Math.sqrt(dx * dx + dy * dy + dz * dz)
        if (!(length > 0.0) || !java.lang.Double.isFinite(length)) {
            throw IllegalArgumentException("Invalid view direction")
        }
        this.rayX = x
        this.rayY = y
        this.rayZ = z
        this.rayDX = dx / length
        this.rayDY = dy / length
        this.rayDZ = dz / length
        this.hasViewRay = true
    }

    @JvmField var cameraPitch: Double = 0.0

    @JvmField var cameraYaw: Double = 0.0

    @JvmField val relativePointer: GDRelativePointer = GDRelativePointer()

    @JvmField var timeScale: Double = 1.0

    @JvmField var dialogueDelta: Double = 0.0

    open class OrientationSource : java.lang.Object {
        constructor() : super()

        open fun update(state: GDInstructionState?, listening: Boolean) {
        }

    }

    private var orientationListening: Boolean = false

    private var orientationAvailable: Boolean = false

    private var orientationFromDevice: Boolean = false

    private var alpha: Double = 0.0

    private var beta: Double = 0.0

    private var gamma: Double = 0.0

    open fun listenForOrientation(enabled: Boolean) {
        this.orientationListening = enabled
        if (!enabled) {
            this.orientationAvailable = false
            this.orientationFromDevice = false
            this.alpha = 0.0
            this.beta = 0.0
            this.gamma = 0.0
        }
    }

    open fun orientationActive(): Boolean {
        return this.orientationListening && this.orientationAvailable
    }

    open fun orientationSample(heading: Double, pitch: Double, roll: Double) {
        if (!this.orientationListening || !java.lang.Double.isFinite(heading) || !java.lang.Double.isFinite(pitch) || !java.lang.Double.isFinite(roll)) {
            return
        }
        this.orientationFromDevice = true
        this.alpha = (heading % 360.0 + 360.0) % 360.0
        this.beta = pitch
        this.gamma = roll
        this.orientationAvailable = true
    }

    private fun keyboardOrientation(elapsed: Long) {
        if (!this.orientationListening || this.orientationFromDevice) {
            return
        }
        val spin: Int = (if (this.held("E")) 1 else 0) - (if (this.held("Q")) 1 else 0)
        val roll: Int = (if (this.held("Right")) 1 else 0) - (if (this.held("Left")) 1 else 0)
        val pitch: Int = (if (this.held("Down")) 1 else 0) - (if (this.held("Up")) 1 else 0)
        if (spin != 0 || roll != 0 || pitch != 0) {
            this.orientationAvailable = true
        }
        this.alpha = (this.alpha + 360.0 + (spin.toLong() * Math.min(100L, elapsed)).toDouble() * 0.12) % 360.0
        this.beta = (20 * pitch).toDouble()
        this.gamma = (20 * roll).toDouble()
    }

    open fun orientationAlpha(): Double {
        return this.alpha
    }

    open fun orientationBeta(): Double {
        return this.beta
    }

    open fun orientationGamma(): Double {
        return this.gamma
    }

    @JvmField val saves: GDSceneSave = GDSceneSave()

    @JvmField val flock: GDFlock = GDFlock()

    @JvmField val vibration: GDDeviceVibration = GDDeviceVibration()

    private var sceneMillis: Long = 0L

    open class ObjectTimer : java.lang.Object {
        @JvmField var start: Long = 0L

        @JvmField var pausedAt: Long = -1L

        constructor(now: Long) : super() {
            this.start = now
        }

        open fun elapsed(now: Long): Long {
            return (if (this.pausedAt < 0L) now else this.pausedAt) - this.start
        }

    }

    private val objectTimers: WeakHashMap<GDObject?, HashMap<String?, GDInstructionState.ObjectTimer?>?> = WeakHashMap<GDObject?, HashMap<String?, GDInstructionState.ObjectTimer?>?>()

    private fun objectTimer(layer: GDGameLayer?, name: String?): GDInstructionState.ObjectTimer? {
        if (!this.objectTimers.containsKey(layer!!.gdObject)) {
            this.objectTimers.put(layer!!.gdObject, HashMap<String?, GDInstructionState.ObjectTimer?>())
        }
        val clocks: HashMap<String?, GDInstructionState.ObjectTimer?>? = this.objectTimers.get(layer!!.gdObject)
        if (!clocks!!.containsKey(name)) {
            clocks!!.put(name, GDInstructionState.ObjectTimer(this.sceneMillis))
        }
        return clocks!!.get(name)
    }

    open fun resetObjectTimer(layer: GDGameLayer?, name: String?) {
        val clock: GDInstructionState.ObjectTimer? = this.objectTimer(layer, name)
        clock!!.start = this.sceneMillis
        if (clock!!.pausedAt >= 0L) {
            clock!!.pausedAt = clock!!.start
        }
    }

    open fun pauseObjectTimer(layer: GDGameLayer?, name: String?, paused: Boolean) {
        val clock: GDInstructionState.ObjectTimer? = this.objectTimer(layer, name)
        if (paused && clock!!.pausedAt < 0L) {
            clock!!.pausedAt = this.sceneMillis
        } else if (!paused && clock!!.pausedAt >= 0L) {
            clock!!.start += this.sceneMillis - clock!!.pausedAt
            clock!!.pausedAt = -1L
        }
    }

    private fun hasObjectTimer(layer: GDGameLayer?, name: String?): Boolean {
        return this.objectTimers.containsKey(layer!!.gdObject) && this.objectTimers.get(layer!!.gdObject)!!.containsKey(name)
    }

    open fun objectTimerPaused(layer: GDGameLayer?, name: String?): Boolean {
        return this.hasObjectTimer(layer, name) && this.objectTimers.get(layer!!.gdObject)!!.get(name)!!.pausedAt >= 0L
    }

    open fun objectTimerReached(layer: GDGameLayer?, name: String?, seconds: Double): Boolean {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name)
            return false
        }
        return this.objectSeconds(layer, name) >= seconds
    }

    open fun readObjectTimer(layer: GDGameLayer?, name: String?): Double {
        return if (this.hasObjectTimer(layer, name)) this.objectSeconds(layer, name) else 0.0
    }

    open fun removeObjectTimer(layer: GDGameLayer?, name: String?) {
        if (this.objectTimers.containsKey(layer!!.gdObject)) {
            this.objectTimers.get(layer!!.gdObject)!!.remove(name)
        }
    }

    open fun objectSeconds(layer: GDGameLayer?, name: String?): Double {
        return this.objectTimer(layer, name)!!.elapsed(this.sceneMillis).toDouble() * 0.001
    }

    @JvmField val tweens: GDPositionTweens = GDPositionTweens()

    open fun sceneTime(): Long {
        return this.sceneMillis
    }

    private var cursorSampleFrame: Long = -1L

    private var lastCursorMotion: Long = 0L

    private var cursorX: Int = 0

    private var cursorY: Int = 0

    private var movedCursor: Boolean = false

    open fun cursorMoving(x: Int, y: Int): Boolean {
        if (this.cursorSampleFrame != this.frameIndex) {
            this.cursorSampleFrame = this.frameIndex
            this.movedCursor = this.cursorX != x || this.cursorY != y
            this.cursorX = x
            this.cursorY = y
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis
            }
        }
        return this.movedCursor
    }

    open fun cursorStill(x: Int, y: Int, seconds: Double): Boolean {
        return !this.cursorMoving(x, y) && (this.sceneMillis - this.lastCursorMotion).toDouble() >= seconds * 1000.0
    }

    private val deferred: ArrayList<GDInstructionState.DeferredCall?> = ArrayList<GDInstructionState.DeferredCall?>()

    open class DeferredCall : java.lang.Object {
        @JvmField var due: Long = 0L

        @JvmField var action: Runnable? = null

        constructor(due: Long, action: Runnable?) : super() {
            this.due = due
            this.action = action
        }

    }

    @Synchronized open fun afterSeconds(seconds: Double, action: Runnable?) {
        this.deferred.add(GDInstructionState.DeferredCall(this.sceneMillis + Math.max(0L, Math.round(seconds * 1000.0)), action))
    }

    open fun afterSeconds(seconds: Double, action: GDNode?) {
        this.afterSeconds(seconds, object : Runnable {
            public override fun run() {
                try {
                    action!!.process()
                } catch (failure: Exception) {
                    throw IllegalStateException(failure)
                }
            }

        })
    }

    private fun resumeDueCalls() {
        var ready: ArrayList<GDInstructionState.DeferredCall?>? = null
        kotlin.synchronized(this) {
            if (this.deferred.isEmpty()) {
                return
            }
            ready = ArrayList<GDInstructionState.DeferredCall?>()
            var i: Int = 0
            while (i < this.deferred.size) {
                if (this.deferred.get(i)!!.due <= this.sceneMillis) {
                    ready!!.add(this.deferred.removeAt(i))
                } else {
                    i++
                }
            }
        }
        for (call in ready!!) {
            call!!.action!!.run()
        }
    }

    private val timerStarts: HashMap<String?, Long?> = HashMap<String?, Long?>()

    private val pausedTimers: HashMap<String?, Long?> = HashMap<String?, Long?>()

    open fun removeTimer(timer: String?) {
        this.timerStarts.remove(timer)
        this.pausedTimers.remove(timer)
    }

    open fun timerPaused(timer: String?): Boolean {
        return this.pausedTimers.containsKey(timer)
    }

    open fun pauseTimer(timer: String?, paused: Boolean) {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, this.sceneMillis)
        } else if (this.pausedTimers.containsKey(timer)) {
            val duration: Long = this.sceneMillis - this.pausedTimers.remove(timer)!!
            this.timerStarts.put(timer, this.timerStarts.getOrDefault(timer, 0L)!! + duration)
        }
    }

    open fun resetTimer(timer: String?) {
        this.pausedTimers.remove(timer)
        this.timerStarts.put(timer, this.sceneMillis)
    }

    open fun repeatEvery(timer: String?, interval: Double): Boolean {
        this.timerStarts.putIfAbsent(timer, this.sceneMillis)
        if (this.timerSeconds(timer) < interval) {
            return false
        }
        this.resetTimer(timer)
        return true
    }

    open fun timerSeconds(timer: String?): Double {
        return (this.pausedTimers.getOrDefault(timer, this.sceneMillis)!! - this.timerStarts.getOrDefault(timer, 0L)!!).toDouble() * 0.001
    }

    private var sceneRemainder: Double = 0.0

    private val layerRemainders: HashMap<String?, Double?> = HashMap<String?, Double?>()

    private val layerDeltas: HashMap<String?, Long?> = HashMap<String?, Long?>()

    private val frameTimes: ArrayDeque<Long?> = ArrayDeque<Long?>()

    private var framesPerSecond: Double = 0.0

    open fun recordFrame(now: Long) {
        if (!this.frameTimes.isEmpty() && now < this.frameTimes.getLast()!!) {
            this.frameTimes.clear()
        }
        val duration: Long = if (this.frameTimes.isEmpty()) 0L else now - this.frameTimes.getFirst()!!
        if (duration > 0L) {
            this.framesPerSecond = this.frameTimes.size.toDouble() * 1000.0 / duration.toDouble()
        }
        while (!this.frameTimes.isEmpty() && this.frameTimes.getFirst()!! < now - 1000L) {
            this.frameTimes.removeFirst()
        }
        this.frameTimes.addLast(now)
    }

    open fun frameRate(): Double {
        return this.framesPerSecond
    }

    open fun showFrameRate(labels: BasicArrayList?, prefix: String?, decimals: Int) {
        val factor: Double = Math.pow(10.0, Math.max(0, decimals).toDouble())
        val rounded: Double = Math.round(this.framesPerSecond * factor).toDouble() / factor
        var value: String? = if (decimals <= 0) java.lang.Long.toString(rounded.toLong()) else java.lang.Double.toString(rounded)
        if (decimals > 0 && (value!! as java.lang.String).indexOf(46) >= 0) {
            while (value!!.length - (value!! as java.lang.String).indexOf(46) - 1 < decimals) {
                value = value + "0"
            }
        }
        val text: String = prefix + value
        var i: Int = 0
        while (i < labels!!.size()) {
            val label: GDGameLayer = labels!!.get(i) as GDGameLayer
            if (!text.equals(label.Text())) {
                label.setText(text)
            }
            i++
        }
    }

    private var frameIndex: Long = 0L

    open fun frameIndex(): Long {
        return this.frameIndex
    }

    open fun beginFrame(elapsed: Long): Long {
        return this.beginFrame(elapsed, 0)
    }

    open fun beginFrame(elapsed: Long, minimumFPS: Int): Long {
        this.frameIndex++
        this.dialogueDelta = Math.max(0L, Math.min(elapsed, 100L)).toDouble() / 1000.0
        for (control in this.viewControls) {
            control!!.viewControl.beginFrame()
        }
        this.sampled = false
        this.layerDeltas.clear()
        val bounded: Double = if (minimumFPS > 0) Math.min(elapsed.toDouble(), 1000.0 / minimumFPS.toDouble()) else elapsed.toDouble()
        val scaled: Double = bounded * this.timeScale + this.sceneRemainder
        val delta: Long = scaled.toLong()
        this.sceneRemainder = scaled - delta.toDouble()
        this.sceneMillis += delta
        this.vibration.advance(elapsed)
        GDInstructionState.orientationSource!!.update(this, this.orientationListening)
        this.keyboardOrientation(elapsed)
        return delta
    }

    open fun layerDelta(layer: String?, elapsed: Long): Long {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed
        }
        if (!this.layerDeltas.containsKey(layer)) {
            val scaled: Double = elapsed.toDouble() * this.layerTimeScale.get(layer)!! + this.layerRemainders.getOrDefault(layer, 0.0)!!
            val delta: Long = scaled.toLong()
            this.layerRemainders.put(layer, scaled - delta.toDouble())
            this.layerDeltas.put(layer, delta)
        }
        return this.layerDeltas.get(layer)!!
    }

    private var generation: Int = 0

    open fun open() {
        GDPointer.getInstance()!!.watchButtons()
        this.sceneStarted = !this.opened
        this.resumed = this.opened
        this.opened = true
    }

    @JvmField val lights: GDLightMap = GDLightMap()

    @JvmField val topDown: GDTopDownMotion = GDTopDownMotion()

    @JvmField val roomCamera: GDRoomCamera = GDRoomCamera()

    @JvmField val unitSelection: GDRtsSelection = GDRtsSelection()

    @JvmField val sliderNumbers: HashMap<String?, Double?> = HashMap<String?, Double?>()

    @JvmField val paths: GDPathMotion = GDPathMotion()

    @JvmField val navigation: GDPathMotion = GDPathMotion()

    private val flashes: WeakHashMap<GDGameLayer?, HashMap<String?, GDFlash?>?> = WeakHashMap<GDGameLayer?, HashMap<String?, GDFlash?>?>()

    open fun flash(layer: GDGameLayer?, behavior: String?, kind: String?, period: Double): GDFlash? {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, HashMap<String?, GDFlash?>())
        }
        val group: HashMap<String?, GDFlash?>? = this.flashes.get(layer)
        if (!group!!.containsKey(behavior)) {
            group!!.put(behavior, GDFlash(kind, period))
        }
        return group!!.get(behavior)
    }

    open fun updateFlash(layer: GDGameLayer?, behavior: String?, kind: String?, period: Double, delta: Long) {
        this.flash(layer, behavior, kind, period)!!.step(layer, this, delta)
    }

    open fun childKeys(scene: GDSceneGlobals?, path: String?): Array<String?>? {
        return this.variables.childKeys(scene, path)
    }

    open fun bindNestedChild(scene: GDSceneGlobals?, path: String?, key: String?, keyVariable: String?, valueVariable: String?): Boolean {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable)
    }

    open fun structureKeys(structure: Any?, declared: Array<String?>?): Array<String?>? {
        return this.variables.structureKeys(structure, declared)
    }

    open fun childCount(scene: GDSceneGlobals?, name: String?): Int {
        return this.variables.count(scene, name)
    }

    open fun bindArrayChild(scene: GDSceneGlobals?, name: String?, index: Int, keyVariable: String?, valueVariable: String?): Boolean {
        val children: Any? = this.variables.get(scene, name)
        val key: String? = java.lang.Integer.toString(index)
        if (!this.variables.has(children, key)) {
            return false
        }
        if (!keyVariable!!.isEmpty()) {
            this.variables.set(scene, keyVariable, index)
        }
        if (!valueVariable!!.isEmpty()) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key))
        }
        return true
    }

    open fun bindChild(scene: GDSceneGlobals?, structure: Any?, key: String?, keyVariable: String?, valueVariable: String?): Boolean {
        if (!this.variables.has(structure, key)) {
            return false
        }
        this.variables.set(scene, keyVariable, key)
        this.variables.set(scene, valueVariable, this.variables.get(structure, key))
        return true
    }

    @JvmField val platforms: GDPlatformMotion = GDPlatformMotion()

    @JvmField val hedgehog: GDHedgehogMotion = GDHedgehogMotion()

    private val worlds: ArrayList<GDPhysicsWorld?> = ArrayList<GDPhysicsWorld?>(1)

    open fun hasPhysics(): Boolean {
        return !this.worlds.isEmpty()
    }

    private val jointConnectors: WeakHashMap<GDGameLayer?, GDJointConnector?> = WeakHashMap<GDGameLayer?, GDJointConnector?>()

    private var externalX: Int = 0

    private var externalY: Int = 0

    open fun jointConnector(marker: GDGameLayer?): GDJointConnector? {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, GDJointConnector())
        }
        return this.jointConnectors.get(marker)
    }

    open fun placeExternalLayout(scene: GDSceneGlobals?, game: GDGlobals?, layout: GDNode?, x: String?, y: String?) {
        val priorX: Int = this.externalX
        val priorY: Int = this.externalY
        try {
            this.externalX = Math.round(this.readDecimal(scene, game, x)).toInt()
            this.externalY = Math.round(this.readDecimal(scene, game, y)).toInt()
            layout!!.process()
        } finally {
            this.externalX = priorX
            this.externalY = priorY
        }
    }

    open fun offsetExternalObject(anyType: GDObject?) {
        anyType!!.setX(anyType!!.X() + this.externalX)
        anyType!!.setY(anyType!!.Y() + this.externalY)
    }

    open fun physics(): GDPhysicsWorld? {
        if (this.worlds.isEmpty()) {
            this.worlds.add(GDPhysicsWorld())
        }
        return this.worlds.get(0)
    }

    private fun physicsCoordinate(layer: GDGameLayer?, point: GPoint?, horizontal: Boolean): Double {
        val pixel: Int = if (horizontal) point!!.getX() else point!!.getY()
        val origin: Int = if (horizontal) layer!!.viewOriginX else layer!!.viewOriginY
        if (layer!!.viewZoom == 1.0) {
            return (origin + pixel).toDouble()
        }
        val util: GDUtil? = GDUtil.getInstance()
        val center: Double = (if (horizontal) util!!.SceneWindowWidth() else util!!.SceneWindowHeight()).toDouble() * 0.5
        return origin.toDouble() + center + (pixel.toDouble() - center) / layer!!.viewZoom
    }

    open fun physicsPress(layer: GDGameLayer?): Int {
        for (id in this.touchStarts) {
            if (!this.touchPoints.containsKey(id)) {
                continue
            }
            val start: GPoint? = this.pressedPoints.get(id)
            val x: Int = Math.round(this.physicsCoordinate(layer, start, true)).toInt()
            val y: Int = Math.round(this.physicsCoordinate(layer, start, false)).toInt()
            if (this.inside(layer, x, y)) {
                return id!!
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER
    }

    open fun physicsHeld(id: Int): Boolean {
        return this.touchPoints.containsKey(id)
    }

    open fun physicsPointer(layer: GDGameLayer?, id: Int, start: Boolean, horizontal: Boolean): Double {
        return this.physicsCoordinate(layer, if (start) this.pressedPoints.get(id) else this.touchPoints.get(id), horizontal)
    }

    open fun pointerReleased(button: String?): Boolean {
        val code: Int = if ("Right".equals(button, ignoreCase = true)) 3 else if ("Middle".equals(button, ignoreCase = true)) 2 else 1
        return this.hasTouchEnded() && this.pressedButton == code
    }

    private val worldImages: HashMap<String?, Array<GDWorldImage?>?> = HashMap<String?, Array<GDWorldImage?>?>()

    open fun worldImage(resource: String?): Array<GDWorldImage?>? {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, arrayOf<GDWorldImage?>(GDWorldImage(resource)))
        }
        return this.worldImages.get(resource)
    }

    open fun spriteEffect(layer: GDGameLayer?, resource: String?, name: String?, type: String?, size: Double, color: String?) {
        val base: Array<GDWorldImage?>? = this.worldImage(resource)
        if (!java.lang.Boolean.parseBoolean(this.effects(layer)!!.getOrDefault(name, "false"))) {
            layer!!.worldImage = base
            return
        }
        val key: String = resource + "/" + type + "/" + size + "/" + color
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, arrayOf<GDWorldImage?>(base!![0]!!.filter(type, Math.round(size).toInt(), GDInstruction.tintColor(color))))
        }
        layer!!.worldImage = this.worldImages.get(key)
    }

    private val followedViews: HashMap<String?, DoubleArray?> = HashMap<String?, DoubleArray?>()

    private val followLimits: HashMap<String?, IntArray?> = HashMap<String?, IntArray?>()

    open fun limitFollow(layer: String?, left: Int, top: Int, right: Int, bottom: Int, width: Int, height: Int) {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, IntArray(7))
        }
        val limits: IntArray? = this.followLimits.get(layer)
        limits!![0] = left
        limits!![1] = top
        limits!![2] = right
        limits!![3] = bottom
        limits!![4] = width
        limits!![5] = height
        limits!![6] = this.frameIndex.toInt()
    }

    open fun projectedOrigin(layer: String?, horizontal: Boolean): Int {
        if (!this.followedViews.containsKey(layer)) {
            return 0
        }
        return if (horizontal) this.cameraLeft(layer) else this.cameraTop(layer)
    }

    open fun follow(layers: BasicArrayList?, halfWidth: Int, halfHeight: Int, elapsed: Long, horizontal: Boolean, vertical: Boolean, offsetX: Double, offsetY: Double, left: Double, right: Double, up: Double, down: Double) {
        if (layers!!.size() == 0) {
            return
        }
        val target: GDGameLayer = layers!!.get(0) as GDGameLayer
        val name: String? = target.gdObject.gdLayerName
        val x: Double = if (horizontal) target.gdObject.CenterX().toDouble() + offsetX - halfWidth.toDouble() else 0.0
        val y: Double = if (vertical) target.gdObject.CenterY().toDouble() + offsetY - halfHeight.toDouble() else 0.0
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, doubleArrayOf(x, y))
        }
        val view: DoubleArray? = this.followedViews.get(name)
        view!![0] = GDInstructionState.followAxis(view!![0], x, if (view!![0] > x) left else right, elapsed)
        view!![1] = GDInstructionState.followAxis(view!![1], y, if (view!![1] > y) up else down, elapsed)
        if (this.followLimits.containsKey(name) && this.followLimits.get(name)!![6] == this.frameIndex.toInt()) {
            val limits: IntArray? = this.followLimits.get(name)
            view!![0] = GDInstruction.clamp(Math.round(view!![0]).toInt(), limits!![0], limits!![2], limits!![4]).toDouble()
            view!![1] = GDInstruction.clamp(Math.round(view!![1]).toInt(), limits!![1], limits!![3], limits!![5]).toDouble()
        }
        this.projectView(name, Math.round(view!![0]).toInt(), Math.round(view!![1]).toInt())
    }

    open fun easeView(name: String?, left: Double, top: Double, targetZoom: Double, ratio: Double) {
        this.groupCamera = true
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, doubleArrayOf(this.cameraLeft(name).toDouble(), this.cameraTop(name).toDouble()))
        }
        val view: DoubleArray? = this.followedViews.get(name)
        view!![0] += (left - view!![0]) * ratio
        view!![1] += (top - view!![1]) * ratio
        this.projectView(name, Math.round(view!![0]).toInt(), Math.round(view!![1]).toInt())
        val zoom: Double = this.cameraZoom(name)
        this.setCameraZoom(name, zoom + (targetZoom - zoom) * ratio)
    }

    open fun centerWorldView(name: String?, x: Int, y: Int) {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, DoubleArray(2))
        }
        val view: DoubleArray? = this.followedViews.get(name)
        view!![0] = x.toDouble()
        view!![1] = y.toDouble()
        this.projectView(name, x, y)
    }

    private fun projectView(name: String?, originX: Int, originY: Int) {
        this.cameraX.put(name, originX)
        this.cameraY.put(name, originY)
        var index: Int = 0
        while (index < this.layerManager!!.getSize()) {
            if (this.layerManager!!.getLayerAt(index) is GDGameLayer) {
                val item: GDGameLayer = this.layerManager!!.getLayerAt(index) as GDGameLayer
                if (name!!.equals(item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if (this.dungeonLayers.contains(name)) {
                        item.viewZoom = this.cameraZoom(name)
                    }
                }
            }
            index++
        }
    }

    open fun reset() {
        this.frameIndex++
        this.touchSticks.clear()
        this.initialDepthChecked = false
        this.initialDepthPending = false
        this.selectorStart = -1L
        this.quests.reset()
        this.orbits.clear()
        this.sceneFractions.clear()
        this.attachments.clear()
        this.oscillations.clear()
        this.objectSwipe.enabled = false
        this.objectSwipe.active = false
        this.objectSwipe.endFrame = -1L
        this.attracted.clear()
        this.swipe.enabled = false
        this.swipe.active = false
        this.swipe.endFrame = -1L
        this.swipe.start = 0L
        this.swipe.end = 0L
        this.swipe.x = 0.also { this.swipe.lastX = it }
        this.swipe.y = 0.also { this.swipe.lastY = it }
        this.swipe.layer = ""
        this.groupCamera = false
        this.followedViews.clear()
        this.followLimits.clear()
        this.worldImages.clear()
        this.noise.setSeed(0)
        this.noiseFrequencies.clear()
        this.noiseOctaves.clear()
        this.fieldPaths.clear()
        this.strokeLayers.clear()
        this.noisePersistence.clear()
        this.noiseLacunarity.clear()
        this.cameraPitch = 0.0
        this.cameraYaw = 0.0
        this.hasViewRay = false
        this.switches.clear()
        this.previousSwitches.clear()
        this.selectedTool = "None"
        this.shadows.clear()
        this.panelControls.reset()
        this.joystickPads.clear()
        this.stickAngles.clear()
        this.eventForces.reset()
        this.sliderValues.clear()
        this.sliderMaximum.clear()
        this.controlPointers.clear()
        this.viewControls.clear()
        this.sampled = false
        this.disabledBehaviors.clear()
        this.lights.reset()
        this.topDown.reset()
        this.roomCamera.reset()
        this.unitSelection.reset()
        this.sliderNumbers.clear()
        this.paths.clear()
        this.navigation.clear()
        this.spritePoints.clear()
        this.reflections.clear()
        this.releasedGroups.clear()
        this.stacks.clear()
        this.dialogs.clear()
        this.bombCandidates.clear()
        this.flipNames.clear()
        this.flashes.clear()
        this.platforms.reset()
        this.hedgehog.reset()
        this.worlds.clear()
        this.generation++
        this.opened = false
        this.resumed = false
        this.touchStarted = false
        this.touchStarts.clear()
        this.touchEnds.clear()
        this.dropped.clear()
        this.eventNumbers.clear()
        this.clickStarts.clear()
        this.clickEnds.clear()
        this.clickedObject = ""
        this.timeScale = 1.0
        this.drags.clear()
        this.dragOrigins.clear()
        this.dragReturns.clear()
        this.cancelledDrags.clear()
        this.touchPoints.clear()
        this.relativePointer.reset()
        this.down.clear()
        this.heldEvents.clear()
        this.pressed.clear()
        this.released.clear()
        this.releasedControllers.clear()
        this.controllerPresses.clear()
        this.controllerReleases.clear()
        this.heldButtons.clear()
        this.controllerDown.clear()
        this.sceneStarted = false
        for (layer in this.originalColors.keys) {
            layer!!.gdObject.basicColor = this.originalColors.get(layer)
            layer!!.setBasicColor(layer!!.gdObject.basicColor)
        }
        this.originalColors.clear()
        this.effects.clear()
        this.cameraZooms.clear()
        this.dungeonLayers.clear()
        this.layersVisible.clear()
        this.spawners.clear()
        this.linkMotion.clear()
        this.cameraAngles.clear()
        this.cameraX.clear()
        this.cameraY.clear()
        this.tweens.clear()
        this.layerTimeScale.clear()
        this.layerDeltas.clear()
        this.layerRemainders.clear()
        this.sceneRemainder = 0.0
        this.listenForOrientation(false)
        this.saves.clear()
        this.flock.clear()
        this.titleClicks.clear()
        this.vibration.stop()
        this.sceneMillis = 0L
        this.jointConnectors.clear()
        this.cursorSampleFrame = -1L
        this.lastCursorMotion = 0L
        this.cursorX = 0
        this.cursorY = 0
        this.frameTimes.clear()
        this.framesPerSecond = 0.0
        kotlin.synchronized(this) {
            this.deferred.clear()
        }
        this.timerStarts.clear()
        this.pausedTimers.clear()
        this.pressedPoints.clear()
        this.objectTimers.clear()
        this.storage.clear()
        this.fades.clear()
        this.responses.clear()
        this.variables.reset()
    }

    private var lastPressedCode: Int = 0

    private var keySeen: Boolean = false

    private var polledLetters: Int = 0

    open fun polledLetterMask(): Int {
        return this.polledLetters
    }

    open fun lastPressedKey(): String? {
        this.polledLetters = (1 shl 26) - 1
        if (!this.keySeen) {
            return ""
        }
        if (this.lastPressedCode == Canvas.UP) {
            return "Up"
        }
        if (this.lastPressedCode == Canvas.DOWN) {
            return "Down"
        }
        if (this.lastPressedCode == Canvas.LEFT) {
            return "Left"
        }
        if (this.lastPressedCode == Canvas.RIGHT) {
            return "Right"
        }
        if (this.lastPressedCode == 32) {
            return "Space"
        }
        if (ABToGBUtil.getInstance().abCanvas != null) {
            try {
                return ABToGBUtil.getInstance().abCanvas.getKeyName(this.lastPressedCode)
            } catch (unmapped: Exception) {
            }
        }
        return java.lang.String.valueOf(this.lastPressedCode.toChar())
    }

    private val controllerNames: HashMap<Int?, String?> = HashMap<Int?, String?>()

    private val controllerButtons: HashMap<Int?, HashMap<String?, String?>?> = HashMap<Int?, HashMap<String?, String?>?>()

    private val lastButtonIds: HashMap<Int?, Int?> = HashMap<Int?, Int?>()

    open fun gamepadButtonState(player: Int, controller: String?, layout: String?, button: String?, id: Int, held: Boolean) {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id)
        } else if (this.controllerDown.containsKey(player) && this.controllerDown.get(player)!!.remove(id)) {
            this.releasedControllers.add(player)
            this.heldButtons.get(player)!!.remove(button)
            if (!this.controllerReleases.containsKey(player)) {
                this.controllerReleases.put(player, HashSet<String?>())
            }
            this.controllerReleases.get(player)!!.add(button)
        }
    }

    open fun gamepadCount(): Int {
        return this.controllerNames.size
    }

    open fun buttonHeld(player: Int, button: String?): Boolean {
        return this.heldButtons.containsKey(player) && (if (button!!.isEmpty()) !this.heldButtons.get(player)!!.isEmpty() else this.heldButtons.get(player)!!.contains(button))
    }

    open fun buttonReleased(player: Int, button: String?): Boolean {
        return this.controllerReleases.containsKey(player) && this.controllerReleases.get(player)!!.contains(button)
    }

    open fun stick(player: Int, name: String?, angle: Boolean): Double {
        val x: Double = this.axisValue(player, name, "Horizontal").toDouble()
        val y: Double = this.axisValue(player, name, "Vertical").toDouble()
        return if (angle) Math.toDegrees(Math.atan2(y, x)) else Math.min(1.0, Math.sqrt(x * x + y * y))
    }

    open fun anyGamepadButtonReleased(player: Int): Boolean {
        return this.releasedControllers.contains(player)
    }

    open fun gamepadJustPressed(player: Int, button: String?): Boolean {
        return this.controllerPresses.containsKey(player) && this.controllerPresses.get(player)!!.contains(button)
    }

    private val stickPositions: HashMap<Int?, FloatArray?> = HashMap<Int?, FloatArray?>()

    open fun gamepadButton(player: Int, controller: String?, layout: String?, button: String?, id: Int) {
        this.gamepadButton(player, controller, layout, button)
        this.lastButtonIds.put(player, id)
        if (!this.controllerDown.containsKey(player)) {
            this.controllerDown.put(player, HashSet<Int?>())
        }
        if (this.controllerDown.get(player)!!.add(id)) {
            if (!this.heldButtons.containsKey(player)) {
                this.heldButtons.put(player, HashSet<String?>())
            }
            this.heldButtons.get(player)!!.add(button)
            if (!this.controllerPresses.containsKey(player)) {
                this.controllerPresses.put(player, HashSet<String?>())
            }
            this.controllerPresses.get(player)!!.add(button)
        }
    }

    open fun lastButtonId(player: Int): Int {
        return this.lastButtonIds.getOrDefault(player, -1)!!
    }

    open fun gamepadStick(player: Int, controller: String?, right: Boolean, x: Float, y: Float) {
        this.controllerNames.put(player, controller)
        if (!this.stickPositions.containsKey(player)) {
            this.stickPositions.put(player, FloatArray(4))
        }
        val axes: FloatArray? = this.stickPositions.get(player)
        val index: Int = if (right) 2 else 0
        axes!![index] = Math.max(-1.0f, Math.min(1.0f, x))
        axes!![index + 1] = Math.max(-1.0f, Math.min(1.0f, y))
    }

    open fun axisValue(player: Int, stick: String?, direction: String?): Float {
        if (!this.stickPositions.containsKey(player)) {
            return 0.0f
        }
        val axes: FloatArray? = this.stickPositions.get(player)
        val index: Int = if ("right".equals(stick, ignoreCase = true)) 2 else 0
        if ("horizontal".equals(direction, ignoreCase = true)) {
            return axes!![index]
        }
        if ("vertical".equals(direction, ignoreCase = true)) {
            return axes!![index + 1]
        }
        if ("left".equals(direction, ignoreCase = true)) {
            return Math.max(0.0f, -axes!![index])
        }
        if ("right".equals(direction, ignoreCase = true)) {
            return Math.max(0.0f, axes!![index])
        }
        if ("up".equals(direction, ignoreCase = true)) {
            return Math.max(0.0f, -axes!![index + 1])
        }
        if ("down".equals(direction, ignoreCase = true)) {
            return Math.max(0.0f, axes!![index + 1])
        }
        return 0.0f
    }

    open fun gamepadButton(player: Int, controller: String?, layout: String?, button: String?) {
        this.controllerNames.put(player, controller)
        if (!this.controllerButtons.containsKey(player)) {
            this.controllerButtons.put(player, HashMap<String?, String?>())
        }
        this.controllerButtons.get(player)!!.put(layout, button)
    }

    open fun disconnectGamepad(player: Int) {
        this.lastButtonIds.remove(player)
        this.controllerDown.remove(player)
        this.controllerPresses.remove(player)
        this.controllerReleases.remove(player)
        this.heldButtons.remove(player)
        this.releasedControllers.remove(player)
        this.stickPositions.remove(player)
        this.controllerNames.remove(player)
        this.controllerButtons.remove(player)
    }

    open fun gamepadType(player: Int): String? {
        return this.controllerNames.getOrDefault(player, "")
    }

    open fun lastGamepadButton(player: Int, layout: String?): String? {
        if (!this.controllerButtons.containsKey(player)) {
            return ""
        }
        return this.controllerButtons.get(player)!!.getOrDefault(layout, "")
    }

    open fun updateTextEntries(entries: BasicArrayList?) {
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < entries!!.size())) {
                break
            }
            val entry: GDGameLayer = entries!!.get(index) as GDGameLayer
            if (!entry.textEntryActive) {
                entry.textEntryActive = true
                entry.textEntryValue = ""
                continue
            }
            for (item in this.pressed) {
                var code: Int = item!!
                if (code == 8 && !entry.textEntryValue.isEmpty()) {
                    entry.textEntryValue = entry.textEntryValue.substring(0, entry.textEntryValue.length - 1)
                } else if (code >= 32 && code <= 126) {
                    entry.textEntryValue = entry.textEntryValue + code.toChar()
                }
            }
        }
    }

    open fun key(code: Int, held: Boolean) {
        if (held) {
            if (this.down.add(code)) {
                this.pressed.add(code)
                this.lastPressedCode = code
                this.keySeen = true
            }
        } else {
            if (this.down.remove(code)) {
                this.released.add(code)
            }
        }
    }

    open fun justPressed(name: String?): Boolean {
        return this.hasKey(this.pressed, name)
    }

    open fun held(name: String?): Boolean {
        return this.hasKey(this.down, name)
    }

    open fun anyKeyPressed(): Boolean {
        return !this.down.isEmpty()
    }

    open fun anyKeyReleased(): Boolean {
        return !this.released.isEmpty()
    }

    open fun justReleased(name: String?): Boolean {
        return this.hasKey(this.released, name)
    }

    private var pollsSpace: Boolean = false

    private var pollsControl: Boolean = false

    open fun pollsPhysicalKey(code: Int): Boolean {
        return code == 32 && this.pollsSpace || code == 17 && this.pollsControl
    }

    private fun hasKey(keys: HashSet<Int?>?, name: String?): Boolean {
        if (name!!.length == 1) {
            val letter: Char = java.lang.Character.toUpperCase(name!![0])
            if (letter.code >= 65 && letter.code <= 90) {
                this.polledLetters = this.polledLetters or (1 shl letter.code - 65)
            }
        }
        if ("Add".equals(name, ignoreCase = true)) {
            return keys!!.contains(107) || keys!!.contains(43)
        }
        if ("Subtract".equals(name, ignoreCase = true)) {
            return keys!!.contains(109) || keys!!.contains(45)
        }
        if ("LShift".equals(name, ignoreCase = true) || "RShift".equals(name, ignoreCase = true)) {
            return keys!!.contains(16)
        }
        if ("LControl".equals(name, ignoreCase = true)) {
            this.pollsControl = true
            return keys!!.contains(17)
        }
        if ("Back".equals(name, ignoreCase = true) || "Backspace".equals(name, ignoreCase = true)) {
            return keys!!.contains(8)
        }
        if (name!!.length == 4 && name!!.startsWith("Num") && java.lang.Character.isDigit(name!![3])) {
            return keys!!.contains(name!![3].code)
        }
        if (name!!.length == 7 && name!!.startsWith("Numpad") && java.lang.Character.isDigit(name!![6])) {
            return keys!!.contains(name!![6].code)
        }
        if ("Escape".equals(name, ignoreCase = true)) {
            return keys!!.contains(27)
        }
        if ("Delete".equals(name, ignoreCase = true)) {
            return keys!!.contains(127)
        }
        if ("Space".equals(name, ignoreCase = true)) {
            this.pollsSpace = true
            return keys!!.contains(32)
        }
        if ("Up".equals(name, ignoreCase = true)) {
            return keys!!.contains(Canvas.UP)
        }
        if ("Down".equals(name, ignoreCase = true)) {
            return keys!!.contains(Canvas.DOWN)
        }
        if ("Left".equals(name, ignoreCase = true)) {
            return keys!!.contains(Canvas.LEFT)
        }
        if ("Right".equals(name, ignoreCase = true)) {
            return keys!!.contains(Canvas.RIGHT)
        }
        if ("Return".equals(name, ignoreCase = true) || "NumpadReturn".equals(name, ignoreCase = true) || "Fire".equals(name, ignoreCase = true)) {
            return keys!!.contains(Canvas.KEY_NUM0)
        }
        for (code in keys!!) {
            if (name!!.length == 1 && java.lang.Character.toLowerCase(code!!.toChar()).code == java.lang.Character.toLowerCase(name!![0]).code) {
                return true
            }
            if (name!!.length == 1 && code!! >= 32 && code!! <= 126) {
                continue
            }
            try {
                if (ABToGBUtil.getInstance().abCanvas != null && name!!.equals(ABToGBUtil.getInstance().abCanvas.getKeyName(code!!), ignoreCase = true)) {
                    return true
                }
            } catch (unmapped: Exception) {
            }
        }
        return false
    }

    @JvmField val releasedGroups: HashMap<String?, GDGameLayer?> = HashMap<String?, GDGameLayer?>()

    private val linkedPresses: ArrayDeque<GDInstructionState.LinkedPress?> = ArrayDeque<GDInstructionState.LinkedPress?>()

    open class LinkedPress : java.lang.Object {
        internal var slots: Array<GDGameLayer?>? = null

        internal var sourceSlot: Int = 0

        internal var targetSlot: Int = 0

        internal var previousSource: GDGameLayer? = null

        internal var previousTarget: GDGameLayer? = null

        internal var previousPicks: HashMap<String?, GDGameLayer?>? = null

        internal constructor(slots: Array<GDGameLayer?>?, sourceSlot: Int, targetSlot: Int, picks: HashMap<String?, GDGameLayer?>?) : super() {
            this.slots = slots
            this.sourceSlot = sourceSlot
            this.targetSlot = targetSlot
            this.previousSource = slots!![sourceSlot]
            this.previousTarget = slots!![targetSlot]
            this.previousPicks = HashMap<String?, GDGameLayer?>(picks)
        }

    }

    open fun beginLinkedPress(scene: GDSceneGlobals?, sourceName: String?, targetName: String?, pointerId: Int, slots: Array<GDGameLayer?>?, sourceSlot: Int, targetSlot: Int): Boolean {
        if (!this.pressedPoints.containsKey(pointerId) || !this.touchPoints.containsKey(pointerId)) {
            return false
        }
        val sources: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, sourceName, sources)
        val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, targetName, targets)
        var index: Int = sources.size - 1
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index--
            }
            if (!(index >= 0)) {
                break
            }
            val source: GDGameLayer? = sources.get(index)
            if (source!!.isDestroyed() || !source!!.isVisible() || !source!!.sceneLayerVisible || !this.inside(source, this.pressedPoints.get(pointerId)) || !this.inside(source, this.touchPoints.get(pointerId))) {
                continue
            }
            for (target in targets) {
                if (target!!.isDestroyed() || !(source!!.linkedGDGameLayerList.contains(target!!) || target!!.linkedGDGameLayerList.contains(source!!))) {
                    continue
                }
                this.linkedPresses.push(GDInstructionState.LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups))
                this.releasedGroups.put(sourceName, source)
                this.releasedGroups.put(targetName, target)
                slots!![sourceSlot] = source
                slots!![targetSlot] = target
                return true
            }
            return false
        }
        return false
    }

    open fun endLinkedPress() {
        val saved: GDInstructionState.LinkedPress? = this.linkedPresses.pop()
        saved!!.slots!![saved!!.sourceSlot] = saved!!.previousSource
        saved!!.slots!![saved!!.targetSlot] = saved!!.previousTarget
        this.releasedGroups.clear()
        this.releasedGroups.putAll(saved!!.previousPicks!!)
    }

    open fun pickPressedGroup(scene: GDSceneGlobals?, game: GDGlobals?, group: String?, button: String?): Boolean {
        if (!this.pointerDown(button)) {
            return false
        }
        for (start in this.pressedPoints.values) {
            if (this.pickGroupAt(scene, game, group, start!!.getX(), start!!.getY())) {
                return true
            }
        }
        return false
    }

    open fun pickGroupAt(scene: GDSceneGlobals?, game: GDGlobals?, group: String?, x: Int, y: Int): Boolean {
        val objects: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, group, objects)
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects)
        }
        val rectangles: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        var index: Int = objects.size - 1
        while (index >= 0) {
            val anyType: GDGameLayer? = objects.get(index)
            if (!anyType!!.isDestroyed() && this.layerVisible(anyType!!.gdObject.gdLayerName) && rectangles.isInside(anyType!!.getXP(), anyType!!.getYP(), anyType!!.getX2(), anyType!!.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false)) && (!this.releasedGroups.containsKey(group) || this.releasedGroups.get(group)!!.getZP() < anyType!!.getZP())) {
                this.releasedGroups.put(group, anyType)
            }
            index--
        }
        return this.releasedGroups.containsKey(group)
    }

    open fun groupPick(group: String?): GDGameLayer? {
        return this.releasedGroups.get(group)
    }

    open fun endGroupPick(group: String?) {
        this.releasedGroups.remove(group)
    }

    open fun deleteGroupPick(group: String?): Boolean {
        if (!this.releasedGroups.containsKey(group)) {
            return false
        }
        val picked: GDGameLayer? = this.releasedGroups.get(group)
        if (!picked!!.isDestroyed()) {
            picked!!.setDestroyed(true)
        }
        return true
    }

    open fun pickAt(layers: BasicArrayList?, x: Int, y: Int): Int {
        val rectangles: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        var selected: Int = -1
        var top: Int = java.lang.Integer.MIN_VALUE
        var i: Int = layers!!.size() - 1
        while (i >= 0) {
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (this.layerVisible(layer.gdObject.gdLayerName) && (selected < 0 || layer.getZP() > top) && !layer.isDestroyed() && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                selected = i
                top = layer.getZP()
            }
            i--
        }
        return selected
    }

    @JvmField val nearestByNode: HashMap<Int?, GDGameLayer?> = HashMap<Int?, GDGameLayer?>()

    @JvmField val instanceRandom: Random = Random()

    private val instancePicks: HashMap<Int?, GDInstanceSelection?> = HashMap<Int?, GDInstanceSelection?>()

    open fun selectedLayers(scene: GDSceneGlobals?, name: String?, node: Int): Array<GDGameLayer?>? {
        val layers: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, name, layers)
        this.picks(node)!!.restrict(layers)
        return (layers as java.util.Collection<Any?>).toArray(arrayOfNulls<GDGameLayer>(0)) as Array<GDGameLayer?>
    }

    open fun picks(node: Int): GDInstanceSelection? {
        if (!this.instancePicks.containsKey(node)) {
            this.instancePicks.put(node, GDInstanceSelection())
        }
        return this.instancePicks.get(node)
    }

    open fun isPicked(node: Int, layer: GDGameLayer?): Boolean {
        return this.picks(node)!!.includes(layer)
    }

    open fun pickedLayer(scene: GDSceneGlobals?, name: String?, node: Int): GDGameLayer? {
        val candidates: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
        this.variables.collect(scene, name, candidates)
        for (layer in candidates) {
            if (this.isPicked(node, layer)) {
                return layer
            }
        }
        throw IllegalStateException("No selected instance of " + name)
    }

    open fun finishFrame() {
        this.cancelledDrags.clear()
        this.relativePointer.finishFrame()
        this.nearestByNode.clear()
        for (selection in this.instancePicks.values) {
            selection!!.reset()
        }
        this.touchStarted = false
        this.touchStarts.clear()
        this.touchEnds.clear()
        this.dropped.clear()
        this.eventNumbers.clear()
        this.clickStarts.clear()
        this.clickEnds.clear()
        this.clickedObject = ""
        this.resumed = false
        this.pressed.clear()
        this.released.clear()
        this.releasedControllers.clear()
        this.controllerPresses.clear()
        this.controllerReleases.clear()
        this.sceneStarted = false
    }

    open fun setLoopIndex(key: String?, index: Int) {
        this.eventNumbers.put(key, index.toDouble())
    }

    open fun eventNumber(key: String?): Int {
        return this.eventNumbers.getOrDefault(key, 0.0)!!.toInt()
    }

    open fun structureNumber(array: String?, index: String?, key: String?): Int {
        val path: String = array + "[" + this.eventNumber(index) + "]." + key
        return java.lang.Double.parseDouble(this.structureStrings.getOrDefault(path, "0")).toInt()
    }

    open fun readText(scene: GDSceneGlobals?, game: GDGlobals?, expression: String?): String? {
        return GDInstructionOperands(scene, game).text(expression)
    }

    open fun readColor(scene: GDSceneGlobals?, game: GDGlobals?, expression: String?): Int {
        return -16777216 or GDRichText.rgb(this.readText(scene, game, expression))
    }

    open fun readNumber(scene: GDSceneGlobals?, game: GDGlobals?, expression: String?): Int {
        return this.readDecimal(scene, game, expression).toInt()
    }

    open fun readDecimal(scene: GDSceneGlobals?, game: GDGlobals?, expression: String?): Double {
        return GDInstructionOperands(scene, game).number(expression)
    }

    open fun repeatExtensionCount(scene: GDSceneGlobals?, game: GDGlobals?, expression: GDNode?, argument: String?): Int {
        val operands: GDInstructionOperands = GDInstructionOperands(scene, game)
        val args: Array<Any?> = if (argument!!.isEmpty()) arrayOfNulls<Any>(1) else arrayOf<Any?>("", operands.number(argument))
        expression!!.processExtensionParams(args, IntArray(args.size), LongArray(args.size), FloatArray(args.size))
        return (expression!!.getReturnValue() as Number?)!!.toInt()
    }

    open fun repeatCount(scene: GDSceneGlobals?, game: GDGlobals?, expression: String?): Int {
        return GDInstructionOperands(scene, game).number(expression).toInt()
    }

    private val oscillations: WeakHashMap<GDGameLayer?, DoubleArray?> = WeakHashMap<GDGameLayer?, DoubleArray?>()

    open fun sineMotion(layers: BasicArrayList?, behavior: String?, x: Double, y: Double, horizontal: Double, vertical: Double, speedX: Double, speedY: Double, phaseX: Double, phaseY: Double, elapsed: Long) {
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
            if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                continue
            }
            if (!this.oscillations.containsKey(layer)) {
                val initial: Boolean = x == 0.0 && y == 0.0
                this.oscillations.put(layer, doubleArrayOf(if (initial) layer.gdObject.X().toDouble() else x, if (initial) layer.gdObject.Y().toDouble() else y, phaseX, phaseY))
            }
            val location: DoubleArray? = this.oscillations.get(layer)
            val left: Int = if (horizontal == 0.0) layer.gdObject.X() else Math.round(location!![0] + Math.cos(Math.toRadians(location!![2])) * horizontal).toInt()
            val top: Int = if (vertical == 0.0) layer.gdObject.Y() else Math.round(location!![1] + Math.sin(Math.toRadians(location!![3])) * vertical).toInt()
            layer.setPosition(left, top, layer.getZP())
            layer.updateGDObject(0L)
            location!![2] = (location!![2] + speedX * elapsed.toDouble() * 0.001) % 360.0
            location!![3] = (location!![3] + speedY * elapsed.toDouble() * 0.001) % 360.0
        }
    }

    open fun attached(child: GDGameLayer?, base: GDGameLayer?): Boolean {
        return this.attachments.containsKey(child) && this.attachments.get(child)!!.base === base && !base!!.isDestroyed()
    }

    open class Attachment : java.lang.Object {
        @JvmField var base: GDGameLayer? = null

        @JvmField var dx: Int = 0

        @JvmField var dy: Int = 0

        @JvmField var start: Int = 0

        @JvmField var offset: Int = 0

        @JvmField var baseX: Float = 0.0f

        @JvmField var baseY: Float = 0.0f

        @JvmField var lastX: Float = 0.0f

        @JvmField var lastY: Float = 0.0f

        constructor(child: GDGameLayer?, base: GDGameLayer?) : super() {
            this.base = base
            this.start = base!!.gdObject.Angle().toInt()
            this.baseX = Math.max(1.0E-4f, Math.abs(base!!.gdObject.scaleX))
            this.baseY = Math.max(1.0E-4f, Math.abs(base!!.gdObject.scaleY))
            this.lastX = this.baseX
            this.lastY = this.baseY
            this.offset = child!!.gdObject.Angle().toInt() - this.start
            this.dx = child!!.gdObject.CenterX() - base!!.gdObject.CenterX()
            this.dy = child!!.gdObject.CenterY() - base!!.gdObject.CenterY()
        }

        open fun apply(child: GDGameLayer?) {
            val angle: Int = this.base!!.gdObject.Angle().toInt()
            val radians: Double = Math.toRadians((angle - this.start).toDouble())
            val cos: Double = Math.cos(radians)
            val sin: Double = Math.sin(radians)
            val sx: Float = Math.max(1.0E-4f, Math.abs(this.base!!.gdObject.scaleX))
            val sy: Float = Math.max(1.0E-4f, Math.abs(this.base!!.gdObject.scaleY))
            val dx: Double = (this.dx.toFloat() * sx / this.baseX).toDouble()
            val dy: Double = (this.dy.toFloat() * sy / this.baseY).toDouble()
            if (sx != this.lastX || sy != this.lastY) {
                child!!.gdObject.scaleX *= sx / this.lastX
                child!!.gdObject.scaleY *= sy / this.lastY
                child!!.updateSize()
                this.lastX = sx
                this.lastY = sy
            }
            child!!.setPosition(this.base!!.gdObject.CenterX() + Math.round(dx * cos - dy * sin).toInt() - child!!.gdObject.width / 2, this.base!!.gdObject.CenterY() + Math.round(dx * sin + dy * cos).toInt() - child!!.gdObject.height / 2, child!!.getZP())
            child!!.gdObject.setAngle((angle + this.offset).toShort(), child)
            child!!.updateGDObject(0L)
        }

    }

    private val attachments: WeakHashMap<GDGameLayer?, GDInstructionState.Attachment?> = WeakHashMap<GDGameLayer?, GDInstructionState.Attachment?>()

    open fun stick(child: GDGameLayer?, base: GDGameLayer?) {
        if (child !== base) {
            this.attachments.put(child, GDInstructionState.Attachment(child, base))
        }
    }

    open fun unstick(child: GDGameLayer?) {
        this.attachments.remove(child)
    }

    open fun updateAttachments() {
        if (!this.attachments.isEmpty()) {
            for (child in this.attachments.keys) {
                val attachment: GDInstructionState.Attachment? = this.attachments.get(child)
                if (!child!!.isDestroyed() && !attachment!!.base!!.isDestroyed()) {
                    attachment!!.apply(child)
                }
            }
        }
    }

    private val depthOffsets: HashMap<String?, Int?> = HashMap<String?, Int?>()

    private val creationDepths: HashMap<String?, Int?> = HashMap<String?, Int?>()

    open fun registerPlacementDepth(anyType: GDObject?, logicalDepth: Int, zeroDefault: Boolean) {
        val layer: String? = anyType!!.gdLayerName
        val offset: Int = anyType!!.zOrder - logicalDepth
        anyType!!.placementDepthBase = offset
        this.depthOffsets.put(layer, offset)
        val next: Int = if (zeroDefault) offset else if (anyType!!.zOrder == java.lang.Integer.MAX_VALUE) java.lang.Integer.MAX_VALUE else anyType!!.zOrder + 1
        if (!this.creationDepths.containsKey(layer) || next > this.creationDepths.get(layer)!!) {
            this.creationDepths.put(layer, next)
        }
    }

    open fun layerDepthOffset(layer: String?): Int {
        return this.depthOffsets.getOrDefault(layer, if (layer!!.isEmpty()) 200 else 0)!!
    }

    open fun creationDepth(layer: String?): Int {
        return this.creationDepths.getOrDefault(layer, this.layerDepthOffset(layer))!!
    }

    private var initialDepthPending: Boolean = false

    private var initialDepthChecked: Boolean = false

    open fun sortByY(layer: GDGameLayer?) {
        val depth: Int = layer!!.gdObject.placementDepthBase + layer!!.getYP()
        if (depth != layer!!.getZP()) {
            layer!!.gdObject.zOrder = depth
            layer!!.setPosition(layer!!.getXP(), layer!!.getYP(), depth)
            this.updateDepth(layer)
        }
    }

    open fun updateDepth(layer: GDGameLayer?) {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true
        }
        this.layerManager!!.update(layer!!)
    }

    private fun initializeDepthOrder() {
        val count: Int = this.layerManager!!.getSize()
        if (count == 0) {
            return
        }
        var previous: Int = java.lang.Integer.MAX_VALUE
        var i: Int = 0
        while (i < count) {
            if (this.layerManager!!.getLayerAt(i) is AllBinaryLayer) {
                val item: AllBinaryLayer = this.layerManager!!.getLayerAt(i) as AllBinaryLayer
                if (item.getZP() > previous) {
                    this.layerManager!!.update(item)
                } else {
                    previous = item.getZP()
                }
            }
            i++
        }
        this.initialDepthChecked = true
        this.initialDepthPending = false
    }

    open fun update(scene: GDSceneGlobals?) {
        if (!this.shadows.isEmpty()) {
            val trails: MutableIterator<GDShadowClones?>? = this.shadows.values.iterator()
            while (trails!!.hasNext()) {
                if (trails!!.next()!!.expired()) {
                    trails!!.remove()
                }
            }
        }
        if (this.initialDepthPending) {
            this.initializeDepthOrder()
        }
        this.resumeDueCalls()
        this.tweens.update(this.sceneMillis)
        this.finishDragReturns()
        val now: Long = System.currentTimeMillis()
        var i: Int = this.fades.size - 1
        while (i >= 0) {
            if (this.fades.get(i)!!.step(now)) {
                this.fades.removeAt(i)
            }
            i--
        }
        var response: GDInstructionState.Response? = null
        while (this.responses.poll().also { response = it } != null) {
            if (response!!.generation == this.generation) {
                this.variables.set(scene, response!!.destination, response!!.body)
                for (action in response!!.continuation!!) {
                    action!!.process()
                }
            }
        }
    }

    open class Fade : java.lang.Object {
        internal var channels: HashMap<Int?, GDGlobals.Channel?>? = null

        internal var index: Int = 0

        private var channel: GDGlobals.Channel? = null

        private var initial: Int = 0

        private var target: Int = 0

        private val start: Long = System.currentTimeMillis()

        private var duration: Long = 0L

        constructor(channels: HashMap<Int?, GDGlobals.Channel?>?, index: Int, target: Int, duration: Long) : super() {
            this.channels = channels
            this.index = index
            this.channel = channels!!.get(index)
            this.initial = this.channel!!.volume
            this.target = Math.max(0, Math.min(100, target))
            this.duration = duration
        }

        open fun step(now: Long): Boolean {
            if (this.channels!!.get(this.index) !== this.channel) {
                return true
            }
            val ratio: Double = if (this.duration <= 0L) 1.0 else Math.min(1.0, Math.max(0L, now - this.start).toDouble() / this.duration.toDouble())
            val volume: Int = Math.round(this.initial.toDouble() + (this.target - this.initial).toDouble() * ratio).toInt()
            this.channel!!.setVolume(volume)
            this.channel!!.volumeFraction = 0.0
            return ratio >= 1.0
        }

    }

    open fun channel(game: GDGlobals?, index: Int, action: String?, volume: Int, seconds: Double) {
        if ("FadeMusicVolume".equals(action) || "FadeSoundVolume".equals(action)) {
            val channels: HashMap<Int?, GDGlobals.Channel?> = if ("FadeSoundVolume".equals(action)) game!!.soundChannels else game!!.musicChannels
            if (!channels.containsKey(index)) {
                return
            }
            var j: Int = this.fades.size - 1
            while (j >= 0) {
                val current: GDInstructionState.Fade? = this.fades.get(j)
                if (current!!.channels === channels && current!!.index == index) {
                    this.fades.removeAt(j)
                }
                j--
            }
            val fade: GDInstructionState.Fade = GDInstructionState.Fade(channels, index, volume, (seconds * 1000.0).toLong())
            if (!fade.step(System.currentTimeMillis())) {
                this.fades.add(fade)
            }
            return
        }
        val music: Boolean = "PauseMusicChannel".equals(action) || "ResumeMusicChannel".equals(action)
        val sound: GDGlobals.Channel? = (if (music) game!!.musicChannels else game!!.soundChannels).get(index)
        if (sound == null) {
            return
        }
        if ("PauseSoundCanal".equals(action) || "PauseMusicChannel".equals(action)) {
            if (!sound!!.paused) {
                sound!!.player.stop()
                sound!!.paused = true
            }
        } else if (sound!!.paused) {
            val pausedAt: Long = sound!!.player.getMediaTime()
            if (pausedAt > 0L) {
                sound!!.player.setMediaTime(pausedAt)
                sound!!.player.getPlayerP().start()
            } else {
                sound!!.player.start()
            }
            sound!!.paused = false
        }
    }

    open fun effects(layer: GDGameLayer?): HashMap<String?, String?>? {
        if (!this.effects.containsKey(layer)) {
            this.effects.put(layer, HashMap<String?, String?>())
        }
        return this.effects.get(layer)
    }

    open fun deleteStorage(name: String?, client: AbeClientInformationInterface?) {
        val storageFile: JSONPersistance = JSONPersistance(name)
        storageFile.loadAll(client!!)
        storageFile.deleteAll(client!!)
        this.unloadStorage(name)
    }

    open fun unloadStorage(name: String?) {
        this.storage.remove(name)
    }

    open fun storeValue(name: String?, record: JSONObject?, path: String?, value: Any?, client: AbeClientInformationInterface?) {
        var parent: JSONObject? = record
        var begin: Int = 0
        var slash: Int = (path!! as java.lang.String).indexOf(47)
        while (slash >= 0) {
            val key: String = path!!.substring(begin, slash)
            if (!parent!!.has(key)) {
                parent!!.put(key, JSONObject())
            }
            parent = parent!!.getJSONObject(key)
            begin = slash + 1
            slash = (path!! as java.lang.String).indexOf(47, begin)
        }
        val key_1: String = path!!.substring(begin)
        if (parent!!.has(key_1) && !(parent!!.get(key_1) is JSONObject)) {
            parent!!.put(key_1, value!!)
        } else {
            if (!parent!!.has(key_1)) {
                parent!!.put(key_1, JSONObject())
            }
            parent!!.getJSONObject(key_1).put("value", value!!)
        }
        JSONPersistance(name).save(client!!, record!!.toString())
        this.refreshStorage(name, record)
    }

    open fun refreshStorage(name: String?, record: JSONObject?) {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record)
        }
    }

    open fun load(name: String?, client: AbeClientInformationInterface?, cache: Boolean): JSONObject? {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name)
        }
        val persistence: JSONPersistance = JSONPersistance(name)
        persistence.loadAll(client!!)
        val json: String = persistence.getJSONAsString()
        val result: JSONObject = if (json.isEmpty()) JSONObject() else JSONTokener(json).nextValue() as JSONObject
        if (cache) {
            this.storage.put(name, result)
        }
        return result
    }

    open class Response : java.lang.Object {
        @JvmField var generation: Int = 0

        @JvmField var destination: String? = null

        @JvmField var body: String? = null

        @JvmField var continuation: Array<GDNode?>? = null

        constructor(generation: Int, destination: String?, body: String?, continuation: Array<GDNode?>?) : super() {
            this.continuation = continuation
            this.generation = generation
            this.destination = destination
            this.body = body
        }

    }

    open fun request(url: String?, body: String?, method: String?, contentType: String?, result: String?, error: String?, continuation: Array<GDNode?>?) {
        val token: Int = this.generation
        val worker: Thread = Thread(object : Runnable {
            public override fun run() {
                try {
                    val connection: HttpURLConnection? = URL(url).openConnection() as HttpURLConnection?
                    try {
                        connection!!.setConnectTimeout(10000)
                        connection!!.setReadTimeout(15000)
                        connection!!.setRequestMethod(if (method!!.length == 0) "GET" else method)
                        connection!!.setRequestProperty("Content-Type", if (contentType!!.length == 0) "application/x-www-form-urlencoded" else contentType)
                        if (body!!.length != 0 && !"GET".equals(connection!!.getRequestMethod(), ignoreCase = true)) {
                            connection!!.setDoOutput(true)
                            val output: OutputStream? = connection!!.getOutputStream()
                            try {
                                output!!.write((body!! as java.lang.String).getBytes("UTF-8"))
                            } finally {
                                output!!.close()
                            }
                        }
                        val input: InputStream? = connection!!.getInputStream()
                        try {
                            val data: ByteArrayOutputStream = ByteArrayOutputStream()
                            val buffer: ByteArray = ByteArray(4096)
                            var length: Int = 0
                            while (input!!.read(buffer).also { length = it } != -1) {
                                data.write(buffer, 0, length)
                            }
                            this@GDInstructionState.responses.add(GDInstructionState.Response(token, result, data.toString("UTF-8"), continuation))
                        } finally {
                            input!!.close()
                        }
                    } finally {
                        connection!!.disconnect()
                    }
                } catch (problem: Exception) {
                    this@GDInstructionState.responses.add(GDInstructionState.Response(token, error, problem.toString(), continuation))
                }
            }

        }, "GD request")
        worker.setDaemon(true)
        worker.start()
    }

}


