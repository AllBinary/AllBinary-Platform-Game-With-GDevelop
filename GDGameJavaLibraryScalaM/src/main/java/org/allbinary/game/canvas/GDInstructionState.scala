/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.io.ByteArrayOutputStream
import _root_.java.io.InputStream
import _root_.java.io.OutputStream
import _root_.java.net.HttpURLConnection
import _root_.java.net.URL
import _root_.java.util.ArrayList
import _root_.java.util.ArrayDeque
import _root_.java.util.HashMap
import _root_.java.util.Iterator
import _root_.java.util.HashSet
import _root_.java.util.Random
import _root_.java.util.WeakHashMap
import _root_.java.util.concurrent.ConcurrentLinkedQueue
import _root_.javax.microedition.lcdui.Canvas
import _root_.org.allbinary.game.configuration.persistance.JSONPersistance
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDStrokeSurface
import _root_.org.allbinary.game.layer.GDLightMap
import _root_.org.allbinary.game.layer.GDRichText
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.game.layer.GDViewControl
import _root_.org.allbinary.game.layout.GDUtil
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layer.GDWorldImage
import _root_.org.allbinary.game.layer.GDButtonEffect
import _root_.org.allbinary.game.layer.GDBitmapText
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.game.layout.GDPointer
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.math.RectangleCollisionUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import _root_.org.json.me.JSONObject
import _root_.org.json.me.JSONTokener

/** Mutable state shared by the instruction nodes of one scene. */
final class GDInstructionState {
    import _root_.org.allbinary.game.canvas.GDInstructionState.{NO_PHYSICS_POINTER as _, *}
    def NO_PHYSICS_POINTER : Int = _root_.org.allbinary.game.canvas.GDInstructionState.NO_PHYSICS_POINTER

    val dialogue : GDDialogueTree = new GDDialogueTree()

    var layerManager : AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance()

    val variables : GDInstructionVariables = new GDInstructionVariables()

    val quests : GDQuestUI = new GDQuestUI()

    val layerTimeScale : HashMap[String, _root_.java.lang.Double] = new HashMap()

    private val cameraZooms : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val dungeonLayers : HashSet[String] = new HashSet()

    val cameraAngles : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val cameraX : HashMap[String, Integer] = new HashMap()

    val cameraY : HashMap[String, Integer] = new HashMap()

    val originalColors : WeakHashMap[GDGameLayer, BasicColor] = new WeakHashMap()

    val effects_GDInstructionState : WeakHashMap[GDGameLayer, HashMap[String, String]] = new WeakHashMap()

    private val storage : HashMap[String, JSONObject] = new HashMap()

    private val down : HashSet[Integer] = new HashSet()

    private val pressed : HashSet[Integer] = new HashSet()

    private val released : HashSet[Integer] = new HashSet()

    private val releasedControllers : HashSet[Integer] = new HashSet()

    var voiceRecognition : GDVoiceRecognition = new GDVoiceRecognition()

    private val controllerPresses : HashMap[Integer, HashSet[String]] = new HashMap()

    private val controllerReleases : HashMap[Integer, HashSet[String]] = new HashMap()

    private val heldButtons : HashMap[Integer, HashSet[String]] = new HashMap()

    private val controllerDown : HashMap[Integer, HashSet[Integer]] = new HashMap()

    var sceneStarted : Boolean = scala.compiletime.uninitialized

    private val fades : ArrayList[Fade] = new ArrayList()

    private val responses : ConcurrentLinkedQueue[Response] = new ConcurrentLinkedQueue()

    private val heldEvents : HashSet[Integer] = new HashSet()

    private var opened : Boolean = scala.compiletime.uninitialized

    var resumed : Boolean = scala.compiletime.uninitialized

    var touchStarted : Boolean = scala.compiletime.uninitialized

    val attracted : WeakHashMap[GDGameLayer, _root_.java.lang.Boolean] = new WeakHashMap()

    val curves : GDCurvePath = new GDCurvePath()

    val swipe : Swipe = new Swipe()

    val objectSwipe : Swipe = new Swipe()

    private val touchStarts : ArrayList[Integer] = new ArrayList()

    private val touchEnds : HashSet[Integer] = new HashSet()

    /** The objects of the scene by name for a platform without reflection such as the browser. */
    val layerListMap : HashMap[String, BasicArrayList] = new HashMap()

    private val touchPoints : HashMap[Integer, GPoint] = new HashMap()

    val structureStrings : HashMap[String, String] = new HashMap()

    var clickedObject : String = ""

    private val pressedPoints : HashMap[Integer, GPoint] = new HashMap()

    private val clickStarts : ArrayList[GPoint] = new ArrayList()

    private val clickEnds : ArrayList[GPoint] = new ArrayList()

    private val layersVisible : HashMap[String, _root_.java.lang.Boolean] = new HashMap()

    private val disabledBehaviors : WeakHashMap[GDGameLayer, HashSet[String]] = new WeakHashMap()

    val bombCandidates : ArrayList[GDGameLayer] = new ArrayList()

    private val stacks : WeakHashMap[GDGameLayer, ArrayList[GDGameLayer]] = new WeakHashMap()

    private val flipNames : WeakHashMap[GDGameLayer, Array[String]] = new WeakHashMap()

    private val spritePoints : HashMap[String, Array[Int]] = new HashMap()

    val reflections : WeakHashMap[GDGameLayer, HashMap[String, GDGameLayer]] = new WeakHashMap()

    private var pressedButton : Int = 1

    private var pressNumber_GDInstructionState : Long = scala.compiletime.uninitialized

    private var randomIndex_GDInstructionState : Int = scala.compiletime.uninitialized

    private var selectorStart : Long = -1

    private val switches : WeakHashMap[GDGameLayer, _root_.java.lang.Boolean] = new WeakHashMap()

    private val previousSwitches : WeakHashMap[GDGameLayer, _root_.java.lang.Boolean] = new WeakHashMap()

    var selectedTool : String = "None"

    val shadows : HashMap[GDGameLayer, GDShadowClones] = new HashMap()

    val panelControls : GDPanelControls = new GDPanelControls()

    val eventForces : GDEventForces = new GDEventForces()

    private val joystickPads : HashMap[GDGameLayer, GDGameLayer] = new HashMap()

    private val stickAngles : HashMap[GDGameLayer, _root_.java.lang.Double] = new HashMap()

    private val touchSticks : HashMap[String, BasicArrayList] = new HashMap()

    private val idlePoint : GPoint = new GPoint(0, 0, 0)

    val dialogs : GDSettingsDialog.Values = new GDSettingsDialog.Values()

    val titleClicks : HashMap[String, String] = new HashMap()

    val orbits : WeakHashMap[GDGameLayer, HashMap[String, Orbit]] = new WeakHashMap()

    val sceneFractions : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val eventNumbers : HashMap[String, _root_.java.lang.Double] = new HashMap()

    private var groupCamera : Boolean = scala.compiletime.uninitialized

    private val drags : HashMap[Integer, Drag] = new HashMap()

    private val dropped_GDInstructionState : HashSet[GDGameLayer] = new HashSet()

    private val dragOrigins : WeakHashMap[GDGameLayer, DragOrigin] = new WeakHashMap()

    private val dragReturns : HashMap[GDGameLayer, DragOrigin] = new HashMap()

    private val cancelledDrags : HashSet[GDGameLayer] = new HashSet()

    private val spawners : WeakHashMap[GDGameLayer, GDObjectSpawner] = new WeakHashMap()

    val linkMotion : WeakHashMap[GDGameLayer, GDLinkedGrid.Motion] = new WeakHashMap()

    val sliderValues : WeakHashMap[GDGameLayer, _root_.java.lang.Double] = new WeakHashMap()

    val sliderMaximum : WeakHashMap[GDGameLayer, _root_.java.lang.Double] = new WeakHashMap()

    private val viewControls : ArrayList[GDGameLayer] = new ArrayList()

    private val controlPointers : HashMap[Integer, GDGameLayer] = new HashMap()

    private var sampledX : Int = scala.compiletime.uninitialized

    private var sampledY : Int = scala.compiletime.uninitialized

    private var sampledColor : Int = scala.compiletime.uninitialized

    private var sampled : Boolean = scala.compiletime.uninitialized

    private val strokeLayers : ArrayList[GDGameLayer] = new ArrayList()

    private var strokeBackground : Int = scala.compiletime.uninitialized

    private var displayImageUnavailable : Boolean = scala.compiletime.uninitialized

    val noise : GDNoise2D = new GDNoise2D()

    val fieldPaths : WeakHashMap[GDGameLayer, GDFieldPath] = new WeakHashMap()

    val noiseFrequencies : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val noiseOctaves : HashMap[String, Integer] = new HashMap()

    val noisePersistence : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val noiseLacunarity : HashMap[String, _root_.java.lang.Double] = new HashMap()

    var rayX : Double = scala.compiletime.uninitialized

    var rayY : Double = scala.compiletime.uninitialized

    var rayZ : Double = scala.compiletime.uninitialized

    var rayDX : Double = scala.compiletime.uninitialized

    var rayDY : Double = scala.compiletime.uninitialized

    var rayDZ : Double = scala.compiletime.uninitialized

    var intersectionX : Double = scala.compiletime.uninitialized

    var intersectionY : Double = scala.compiletime.uninitialized

    var hasViewRay : Boolean = scala.compiletime.uninitialized

    var cameraPitch : Double = scala.compiletime.uninitialized

    var cameraYaw : Double = scala.compiletime.uninitialized

    val relativePointer : GDRelativePointer = new GDRelativePointer()

    var timeScale : Double = 1

    var dialogueDelta : Double = scala.compiletime.uninitialized

    @volatile
    private var orientationListening : Boolean = scala.compiletime.uninitialized

    @volatile
    private var orientationAvailable : Boolean = scala.compiletime.uninitialized

    @volatile
    private var orientationFromDevice : Boolean = scala.compiletime.uninitialized

    @volatile
    private var alpha : Double = scala.compiletime.uninitialized

    @volatile
    private var beta : Double = scala.compiletime.uninitialized

    @volatile
    private var gamma : Double = scala.compiletime.uninitialized

    val saves : GDSceneSave = new GDSceneSave()

    val flock : GDFlock = new GDFlock()

    val vibration : GDDeviceVibration = new GDDeviceVibration()

    @volatile
    private var sceneMillis : Long = scala.compiletime.uninitialized

    private val objectTimers : WeakHashMap[GDObject, HashMap[String, ObjectTimer]] = new WeakHashMap()

    val tweens : GDPositionTweens = new GDPositionTweens()

    private var cursorSampleFrame : Long = -1

    private var lastCursorMotion : Long = scala.compiletime.uninitialized

    private var cursorX : Int = scala.compiletime.uninitialized

    private var cursorY : Int = scala.compiletime.uninitialized

    private var movedCursor : Boolean = scala.compiletime.uninitialized

    private val deferred : ArrayList[DeferredCall] = new ArrayList()

    private val timerStarts : HashMap[String, _root_.java.lang.Long] = new HashMap()

    private val pausedTimers : HashMap[String, _root_.java.lang.Long] = new HashMap()

    private var sceneRemainder : Double = scala.compiletime.uninitialized

    private val layerRemainders : HashMap[String, _root_.java.lang.Double] = new HashMap()

    private val layerDeltas : HashMap[String, _root_.java.lang.Long] = new HashMap()

    // Compute once per tick so every object on a layer advances by the same amount.
    private val frameTimes : ArrayDeque[_root_.java.lang.Long] = new ArrayDeque()

    private var framesPerSecond : Double = scala.compiletime.uninitialized

    private var frameIndex_GDInstructionState : Long = scala.compiletime.uninitialized

    private var generation : Int = scala.compiletime.uninitialized

    val lights : GDLightMap = new GDLightMap()

    val topDown : GDTopDownMotion = new GDTopDownMotion()

    val roomCamera : GDRoomCamera = new GDRoomCamera()

    val unitSelection : GDRtsSelection = new GDRtsSelection()

    val sliderNumbers : HashMap[String, _root_.java.lang.Double] = new HashMap()

    val paths : GDPathMotion = new GDPathMotion()

    val navigation : GDPathMotion = new GDPathMotion()

    private val flashes : WeakHashMap[GDGameLayer, HashMap[String, GDFlash]] = new WeakHashMap()

    val platforms : GDPlatformMotion = new GDPlatformMotion()

    val hedgehog : GDHedgehogMotion = new GDHedgehogMotion()

    private val worlds : ArrayList[GDPhysicsWorld] = new ArrayList(1)

    private val jointConnectors : WeakHashMap[GDGameLayer, GDJointConnector] = new WeakHashMap()

    private var externalX : Int = scala.compiletime.uninitialized

    private var externalY : Int = scala.compiletime.uninitialized

    private val worldImages : HashMap[String, Array[GDWorldImage]] = new HashMap()

    private val followedViews : HashMap[String, Array[Double]] = new HashMap()

    private val followLimits : HashMap[String, Array[Int]] = new HashMap()

    private var lastPressedCode : Int = scala.compiletime.uninitialized

    private var keySeen : Boolean = scala.compiletime.uninitialized

    private var polledLetters : Int = scala.compiletime.uninitialized

    private val controllerNames : HashMap[Integer, String] = new HashMap()

    private val controllerButtons : HashMap[Integer, HashMap[String, String]] = new HashMap()

    private val lastButtonIds : HashMap[Integer, Integer] = new HashMap()

    private val stickPositions : HashMap[Integer, Array[Float]] = new HashMap()

    // Extensions may poll Space without generating a separate KeyPressed node.
    private var pollsSpace : Boolean = scala.compiletime.uninitialized

    private var pollsControl : Boolean = scala.compiletime.uninitialized

    /** Return one foreground instance, preferring the most recent on equal Z. */
    val releasedGroups : HashMap[String, GDGameLayer] = new HashMap()

    // Create expressions. Restore both contexts even if a child deletes a target.
    private val linkedPresses : ArrayDeque[LinkedPress] = new ArrayDeque()

    val nearestByNode : HashMap[Integer, GDGameLayer] = new HashMap()

    val instanceRandom : Random = new Random()

    private val instancePicks : HashMap[Integer, GDInstanceSelection] = new HashMap()

    private val oscillations : WeakHashMap[GDGameLayer, Array[Double]] = new WeakHashMap()

    private val attachments : WeakHashMap[GDGameLayer, Attachment] = new WeakHashMap()

    // Scene placements use separate numeric bands for layers. Events see logical Z values.
    private val depthOffsets : HashMap[String, Integer] = new HashMap()

    private val creationDepths : HashMap[String, Integer] = new HashMap()

    private var initialDepthPending : Boolean = scala.compiletime.uninitialized

    private var initialDepthChecked : Boolean = scala.compiletime.uninitialized

    def cameraZoom(layer : String) : Double = {
        return this.cameraZooms.getOrDefault(layer, _root_.java.lang.Double.valueOf(1.0))
    }

    def setCameraZoom(layer : String, zoom : Double) : Unit = {
        if ((zoom > 0) && _root_.java.lang.Double.isFinite(zoom)) {
            this.cameraZooms.put(layer, _root_.java.lang.Double.valueOf(zoom))
            if (this.dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer))
            }
        }
    }

    def copyCameraAngle(source : String, destination : String) : Unit = {
        this.cameraAngles.put(destination, this.cameraAngles.getOrDefault(source, _root_.java.lang.Double.valueOf(0.0)))
    }

    def cameraLeft(layer : String) : Int = {
        return this.cameraX.getOrDefault(layer, Integer.valueOf(0))
    }

    def cameraTop(layer : String) : Int = {
        return this.cameraY.getOrDefault(layer, Integer.valueOf(0))
    }

    def installVoiceRecognition(service : GDVoiceRecognition) : Unit = {
        this.voiceRecognition = service
    }

    def firstMatch(event : Int, active : Boolean) : Boolean = {
        if (active) {
            return this.heldEvents.add(Integer.valueOf(event))
        }
        this.heldEvents.remove(Integer.valueOf(event))
        return false
    }

    def booleanArgument(values : Array[Object], numbers : Array[Int], index : Int) : Boolean = {
        if (((values != null) && (index < values.length)) && (values(index) != null)) {
            val value : String = values(index).toString()
            return (_root_.java.lang.Boolean.parseBoolean(value) || "1".equals(value)) || "yes".equalsIgnoreCase(value)
        }
        return ((numbers != null) && (index < numbers.length)) && (numbers(index) != 0)
    }

    def swipePoint(expression : String) : Int = {
        return this.objectSwipe.measure(expression).toInt
    }

    def layerVisible(name : String) : Boolean = {
        return this.layersVisible.getOrDefault(name, _root_.java.lang.Boolean.valueOf(true))
    }

    def setLayerVisible(name : String, visible : Boolean) : Unit = {
        this.layersVisible.put(name, _root_.java.lang.Boolean.valueOf(visible))
    }

    def initiallyHidden(name : String) : Unit = {
        this.layersVisible.putIfAbsent(name, _root_.java.lang.Boolean.valueOf(false))
    }

    private def inside(layer : GDGameLayer, point : GPoint) : Boolean = {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false))
    }

    private def inside(layer : GDGameLayer, x : Int, y : Int) : Boolean = {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false))
    }

    def enableBehavior(layer : GDGameLayer, behavior : String, enabled : Boolean) : Unit = {
        if (enabled) {
            if (this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.get(layer).remove(behavior)
            }
        } else {
            if (!this.disabledBehaviors.containsKey(layer)) {
                this.disabledBehaviors.put(layer, new HashSet[String]())
            }
            this.disabledBehaviors.get(layer).add(behavior)
        }
    }

    /** Bind the instance settings before the scene's player count and bomb-setting events. */
    def initializeBombPlayer(layer : GDGameLayer, behavior : String, id : Double, capacity : Double, range : Double, bombKey : String) : Unit = {
        val prefix : String = ("__behavior." + behavior) + "."
        this.variables.set(layer.gdObject, prefix + "Id", _root_.java.lang.Double.valueOf(id))
        this.variables.set(layer.gdObject, prefix + "InitialBombCapacity", _root_.java.lang.Double.valueOf(capacity))
        this.variables.set(layer.gdObject, prefix + "InitialBombRange", _root_.java.lang.Double.valueOf(range))
        this.variables.set(layer.gdObject, prefix + "BombCapacity", _root_.java.lang.Double.valueOf(capacity))
        this.variables.set(layer.gdObject, prefix + "BombRange", _root_.java.lang.Double.valueOf(range))
        this.variables.set(layer.gdObject, prefix + "IsDead", _root_.java.lang.Boolean.valueOf(false))
        if (!bombKey.isEmpty()) {
            this.variables.set(layer.gdObject, "Keys.Bomb", bombKey)
        }
    }

    def enabled(layer : GDGameLayer, behavior : String) : Boolean = {
        return !this.disabledBehaviors.containsKey(layer) || !this.disabledBehaviors.get(layer).contains(behavior)
    }

    def stack(owner : GDGameLayer) : ArrayList[GDGameLayer] = {
        if (!this.stacks.containsKey(owner)) {
            this.stacks.put(owner, new ArrayList())
        }
        val stack : ArrayList[GDGameLayer] = this.stacks.get(owner)

        {
            var i : Int = stack.size() - 1
            while (i >= 0) {
                if (stack.get(i).isDestroyed()) {
                    stack.remove(i)
                }
                i -= 1
            }
        }
        return stack
    }

    def configureFlip(layer : GDGameLayer, front : String, back : String) : Unit = {
        if (!this.flipNames.containsKey(layer)) {
            this.flipNames.put(layer, Array[String](front, back))
        }
    }

    def flipped(layer : GDGameLayer) : Boolean = {
        return this.flipNames.containsKey(layer) && this.flipNames.get(layer)(1).equals(layer.gdObject.getAnimationFromIndex(layer.gdObject.animation))
    }

    def flip(layer : GDGameLayer, back : Boolean) : Unit = {
        if (this.flipNames.containsKey(layer)) {
            val name : String = this.flipNames.get(layer)((if (back) 1 else 0))
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation()
            }
        }
    }

    def needsSpritePoints() : Boolean = {
        return this.spritePoints.isEmpty()
    }

    def registerPoint(name : String, animation : Int, point : String, x : Int, y : Int) : Unit = {
        this.registerPoint(name, animation, point, x, y, 0, 0)
    }

    def registerPoint(name : String, animation : Int, point : String, x : Int, y : Int, originX : Int, originY : Int) : Unit = {
        this.spritePoints.put((((name + "/") + animation) + "/") + point, Array[Int](x, y, originX, originY))
    }

    def hasOffsetOrigin(anyType : GDObject, point : String) : Boolean = {
        val xy : Array[Int] = this.spritePoints.get((((anyType.name + "/") + anyType.animation) + "/") + point)
        return (xy != null) && ((xy(2) != 0) || (xy(3) != 0))
    }

    def spriteWorldPoint(anyType : GDObject, point : String, horizontal : Boolean) : Int = {
        val xy : Array[Int] = this.spritePoints.get((((anyType.name + "/") + anyType.animation) + "/") + point)
        val base : Int = (if (horizontal) anyType.X() else anyType.Y())
        if (xy == null) {
            return base
        }
        val x : Double = (xy(0) - xy(2)) * anyType.scaleX
        val y : Double = (xy(1) - xy(3)) * anyType.scaleY
        val angle : Double = Math.toRadians(anyType.Angle())
        val offset : Double = (if (horizontal) (x * Math.cos(angle)) - (y * Math.sin(angle)) else (x * Math.sin(angle)) + (y * Math.cos(angle)))
        return base + Math.round(offset).toInt
    }

    def pointOffset(layer : GDGameLayer, point : String, axis : Int, fallback : Int) : Int = {
        if (this.spritePoints.isEmpty()) {
            return fallback
        }
        val key : String = (((layer.gdObject.name + "/") + layer.gdObject.animation) + "/") + point
        return (if (this.spritePoints.containsKey(key)) this.spritePoints.get(key)(axis) else fallback)
    }

    def pointerDown(name : String) : Boolean = {
        val code : Int = (if ("Right".equalsIgnoreCase(name)) 3 else (if ("Middle".equalsIgnoreCase(name)) 2 else 1))
        return this.pointerDown() && (this.pressedButton == code)
    }

    def pressNumber() : Long = {
        return this.pressNumber_GDInstructionState
    }

    def touchBeganOnSide(left : Boolean, width : Int) : Boolean = {

        {
            val iterator_N121247 = this.touchStarts.iterator()
            while (iterator_N121247.hasNext()) {
                val id : Integer = iterator_N121247.next().asInstanceOf[Integer]
                if (this.pressedPoints.containsKey(id) && ((this.pressedPoints.get(id).getX() < (width / 2)) == left)) {
                    return true
                }
            }
        }
        return false
    }

    def pointerDown() : Boolean = {
        return !this.pressedPoints.isEmpty()
    }

    def randomIndex() : Int = {
        return this.randomIndex_GDInstructionState
    }

    def chooseRandom(layers : BasicArrayList, visibility : Int) : Boolean = {
        var count : Int = 0
        this.randomIndex_GDInstructionState = 0

        {
            var index : Int = 0
            while (index < layers.size()) {
                scala.util.boundary { (continue_N121665 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(index).asInstanceOf[GDGameLayer]
                    if (layer.isDestroyed() || ((visibility != 0) && ((visibility > 0) != layer.isVisible()))) {
                        scala.util.boundary.break()(using continue_N121665)
                    }
                    count += 1
                    if ((Math.random() * count) < 1) {
                        this.randomIndex_GDInstructionState = index
                    }
                }
                index += 1
            }
        }
        return count > 0
    }

    def pressedCenter(objects : BasicArrayList, horizontal : Boolean, fallback : Int) : Int = {

        {
            var index : Int = 0
            while (index < objects.size()) {
                val layer : GDGameLayer = objects.get(index).asInstanceOf[GDGameLayer]
                if (this.pressing(layer)) {
                    return (if (horizontal) layer.gdObject.CenterX() else layer.gdObject.CenterY())
                }
                index += 1
            }
        }
        return fallback
    }

    def startingSelectors() : Boolean = {
        return (this.selectorStart >= 0) && (this.selectorStart == this.frameIndex_GDInstructionState)
    }

    def updateSelector(layer : GDGameLayer) : Unit = {
        if (this.selectorStart < 0) {
            this.selectorStart = this.frameIndex_GDInstructionState
        }
        layer.selector.chosen = 0

        {
            var index : Int = 0
            while (index < this.clickEnds.size()) {
                val point : GPoint = this.clickEnds.get(index)
                if (this.inside(layer, this.clickStarts.get(index)) && this.inside(layer, point)) {
                    layer.selector.click(point.getX() - layer.getXP(), point.getY() - layer.getYP())
                }
                index += 1
            }
        }
    }

    def pressingAny(objects : BasicArrayList) : Boolean = {

        {
            var i : Int = 0
            while (i < objects.size()) {
                if (this.pressing(objects.get(i).asInstanceOf[GDGameLayer])) {
                    return true
                }
                i += 1
            }
        }
        return false
    }

    def hasPointerInput() : Boolean = {
        return !this.pressedPoints.isEmpty() || !this.clickEnds.isEmpty()
    }

    def updateSwitch(layer : GDGameLayer, initial : Boolean) : Unit = {
        val value : Boolean = this.switches.getOrDefault(layer, initial)
        // The layout calls this after its event sheet. Preserve the edge until the next sheet runs.
        this.previousSwitches.put(layer, _root_.java.lang.Boolean.valueOf(value))
        if (!this.switches.containsKey(layer)) {
            this.setSwitch(layer, value)
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value)
        }
    }

    def setSwitch(layer : GDGameLayer, checked : Boolean) : Unit = {
        this.switches.put(layer, _root_.java.lang.Boolean.valueOf(checked))
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((if (checked) 1 else 0)))) {
            layer.resetAnimation()
        }
    }

    def checked(layer : GDGameLayer) : Boolean = {
        return this.switches.getOrDefault(layer, false)
    }

    def justSwitched(layer : GDGameLayer, value : Boolean) : Boolean = {
        return (this.checked(layer) == value) && (this.previousSwitches.getOrDefault(layer, false) != value)
    }

    def registerTouchStick(player : Int, identifier : String, layers : BasicArrayList) : Unit = {
        this.touchSticks.put((String.valueOf(player) + ":") + identifier, layers)
    }

    def touchStick(player : Int, identifier : String, angle : Boolean) : Double = {
        val layers : BasicArrayList = this.touchSticks.get((String.valueOf(player) + ":") + identifier)
        if ((layers == null) || (layers.size() == 0)) {
            return 0
        }

        {
            var index : Int = 0
            while (index < layers.size()) {
                val layer : GDGameLayer = layers.get(index).asInstanceOf[GDGameLayer]
                if (this.stickPosition(layer) ne this.idlePoint) {
                    return this.joystick(layer, angle)
                }
                index += 1
            }
        }
        return (if (angle) this.joystick(layers.get(0).asInstanceOf[GDGameLayer], true) else 0)
    }

    private def stickPosition(layer : GDGameLayer) : GPoint = {

        {
            val iterator_N125428 = this.pressedPoints.keySet().iterator()
            while (iterator_N125428.hasNext()) {
                val id : Integer = iterator_N125428.next().asInstanceOf[Integer]
                if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                    return this.touchPoints.get(id)
                }
            }
        }
        return this.idlePoint
    }

    def joystick(layer : GDGameLayer, angle : Boolean) : Double = {
        val point : GPoint = this.stickPosition(layer)
        if (point eq this.idlePoint) {
            return (if (angle) this.stickAngles.getOrDefault(layer, _root_.java.lang.Double.valueOf(0.0)) else 0)
        }
        val x : Double = point.getX() - layer.gdObject.CenterX()
        val y : Double = point.getY() - layer.gdObject.CenterY()
        val radius : Double = Math.max(1, Math.min(layer.gdObject.width, layer.gdObject.height) * 0.5)
        if ((x != 0) || (y != 0)) {
            this.stickAngles.put(layer, _root_.java.lang.Double.valueOf(Math.toDegrees(Math.atan2(y, x))))
        }
        return (if (angle) this.stickAngles.getOrDefault(layer, _root_.java.lang.Double.valueOf(0.0)) else Math.min(1, Math.hypot(x, y) / radius))
    }

    def activateJoystick(layer : GDGameLayer, pad : GDExtensionObjectList) : Unit = {
        if (!this.joystickPads.containsKey(layer)) {
            this.joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName))
        }
        val handle : GDGameLayer = this.joystickPads.get(layer)
        val radians : Double = Math.toRadians(this.joystick(layer, true))
        val distance : Double = (this.joystick(layer, false) * Math.min(layer.gdObject.width, layer.gdObject.height)) * 0.5
        val x : Int = (layer.gdObject.CenterX() - (handle.gdObject.width / 2)) + Math.round(distance * Math.cos(radians)).toInt
        val y : Int = (layer.gdObject.CenterY() - (handle.gdObject.height / 2)) + Math.round(distance * Math.sin(radians)).toInt
        handle.setPosition(x, y, layer.getZP() + 1)
        handle.updateGDObject(0)
    }

    def pressingX(layer : GDGameLayer) : Int = {

        {
            val iterator_N127435 = this.pressedPoints.keySet().iterator()
            while (iterator_N127435.hasNext()) {
                val id : Integer = iterator_N127435.next().asInstanceOf[Integer]
                if (this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) {
                    val point : GPoint = this.touchPoints.get(id)
                    return layer.sliderCoordinate(point.getX(), point.getY(), true)
                }
            }
        }
        return layer.getXP()
    }

    def pressedOutside(layer : GDGameLayer) : Boolean = {

        {
            val iterator_N127782 = this.pressedPoints.keySet().iterator()
            while (iterator_N127782.hasNext()) {
                val id : Integer = iterator_N127782.next().asInstanceOf[Integer]
                if ((this.inside(layer, this.pressedPoints.get(id)) && this.touchPoints.containsKey(id)) && !this.inside(layer, this.touchPoints.get(id))) {
                    return true
                }
            }
        }
        return false
    }

    def pressing(layer : GDGameLayer) : Boolean = {

        {
            val iterator_N128064 = this.pressedPoints.keySet().iterator()
            while (iterator_N128064.hasNext()) {
                val id : Integer = iterator_N128064.next().asInstanceOf[Integer]
                if (this.inside(layer, this.pressedPoints.get(id)) && this.inside(layer, this.touchPoints.get(id))) {
                    return true
                }
            }
        }
        return false
    }

    def overPointer(layer : GDGameLayer, x : Int, y : Int) : Boolean = {

        {
            val iterator_N128313 = this.clickEnds.iterator()
            while (iterator_N128313.hasNext()) {
                val point : GPoint = iterator_N128313.next().asInstanceOf[GPoint]
                if (this.inside(layer, point)) {
                    return true
                }
            }
        }
        if (!this.clickEnds.isEmpty()) {
            return false
        }
        return this.hovered(layer, x, y)
    }

    def hovered(layer : GDGameLayer, x : Int, y : Int) : Boolean = {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }

        {
            val iterator_N128654 = this.touchPoints.values().iterator()
            while (iterator_N128654.hasNext()) {
                val point : GPoint = iterator_N128654.next().asInstanceOf[GPoint]
                if (this.inside(layer, point)) {
                    return true
                }
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y)
    }

    def clickedIndex(layers : BasicArrayList) : Int = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                if (!layer.isDestroyed() && this.clicked(layer)) {
                    return i
                }
                i += 1
            }
        }
        return -1
    }

    def updateInputFocus(layer : GDGameLayer) : Unit = {
        if (!this.clickEnds.isEmpty()) {
            val last : Int = this.clickEnds.size() - 1
            val focused : Boolean = ((layer.isVisible() && layer.sceneLayerVisible) && this.inside(layer, this.clickStarts.get(last))) && this.inside(layer, this.clickEnds.get(last))
            GDTextInputFocus.getInstance().click(layer, focused)
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, this.clickEnds.get(last).getX() - layer.getXP())
            }
        }
    }

    def dialogCoordinate(layer : GDGameLayer, horizontal : Boolean) : Int = {
        if (this.clickEnds.isEmpty()) {
            return -1
        }
        val index : Int = this.clickEnds.size() - 1
        val start : GPoint = this.clickStarts.get(index)
        if ((((start.getX() < layer.getXP()) || (start.getX() >= layer.getX2())) || (start.getY() < layer.getYP())) || (start.getY() >= layer.getY2())) {
            return -1
        }
        val end : GPoint = this.clickEnds.get(index)
        return (if (horizontal) end.getX() - layer.getXP() else end.getY() - layer.getYP())
    }

    def titleHit(layer : GDGameLayer, bounds : Array[Int]) : Int = {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1
        }

        {
            var i : Int = 0
            while (i < this.clickEnds.size()) {

                {
                    var start : Int = 2
                    while ((start + 3) < bounds.length) {
                        if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                            return (start - 2) / 4
                        }
                        start += 4
                    }
                }
                i += 1
            }
        }
        return -1
    }

    def choiceClicked(layer : GDGameLayer, bounds : Array[Int]) : Boolean = {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }

        {
            var i : Int = 0
            while (i < this.clickEnds.size()) {

                {
                    var start : Int = 2
                    while ((start + 3) < bounds.length) {
                        if (GDInstructionState.insideChoice(layer, this.clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, this.clickEnds.get(i), bounds, start)) {
                            return true
                        }
                        start += 4
                    }
                }
                i += 1
            }
        }
        return false
    }

    def hasDialogueClick() : Boolean = {
        return !this.clickEnds.isEmpty()
    }

    def clicked(layer : GDGameLayer) : Boolean = {

        {
            var i : Int = 0
            while (i < this.clickEnds.size()) {
                if (this.inside(layer, this.clickStarts.get(i)) && this.inside(layer, this.clickEnds.get(i))) {
                    this.clickedObject = layer.gdObject.name
                    return true
                }
                i += 1
            }
        }
        return false
    }

    private def groupCoordinate(layer : GDGameLayer, pixel : Int, horizontal : Boolean) : Int = {
        val name : String = layer.gdObject.gdLayerName
        if (!this.groupCamera || !this.followedViews.containsKey(name)) {
            return pixel
        }
        val util : GDUtil = GDUtil.getInstance()
        val center : Int = ((if (horizontal) util.SceneWindowWidth() else util.SceneWindowHeight())) / 2
        return (this.projectedOrigin(name, horizontal) + center) + Math.round((pixel - center) / this.cameraZoom(name)).toInt
    }

    def overNamedObjects(scene : GDSceneGlobals, game : GDGlobals, name : String, point : GPoint) : Boolean = {
        val members : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, name, members)
        if (members.isEmpty()) {
            this.variables.collect(game, name, members)
        }

        {
            val iterator_N136071 = members.iterator()
            while (iterator_N136071.hasNext()) {
                val item : GDGameLayer = iterator_N136071.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N136071 : scala.util.boundary.Label[Unit]) ?=>
                    if ((item.isDestroyed() || !item.isVisible()) || !this.layerVisible(item.gdObject.gdLayerName)) {
                        scala.util.boundary.break()(using continue_N136071)
                    }
                    val x : Int = this.groupCoordinate(item, point.getX(), true)
                    val y : Int = this.groupCoordinate(item, point.getY(), false)
                    if (item.viewControl ne GDViewControl.EMPTY) {
                        if (item.viewControl.contains(x - item.getXP(), y - item.getYP())) {
                            return true
                        }
                    } else if ((((x >= item.getXP()) && (x < item.getX2())) && (y >= item.getYP())) && (y < item.getY2())) {
                        return true
                    }
                }
            }
        }
        return false
    }

    def usesGroupCamera(layer : String) : Boolean = {
        return this.groupCamera && this.followedViews.containsKey(layer)
    }

    def dragCancelled(layer : GDGameLayer) : Boolean = {
        return this.cancelledDrags.contains(layer)
    }

    def cancelDrag(layer : GDGameLayer, duration : Long, easing : String) : Unit = {
        val origin : DragOrigin = this.dragOrigins.get(layer)
        if (((((origin == null) || (origin.anyType ne layer.gdObject)) || layer.isDestroyed()) || this.dragging(layer, origin.behavior)) || this.dragReturns.containsKey(layer)) {
            return
        }
        this.tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), Math.max(0, duration), false)
        this.enableBehavior(layer, origin.behavior, false)
        this.dragReturns.put(layer, origin)
        this.dragOrigins.remove(layer)
    }

    private def finishDragReturns() : Unit = {
        if (this.dragReturns.isEmpty()) {
            return
        }
        val layers : Iterator[GDGameLayer] = this.dragReturns.keySet().iterator()

        {
            while (layers.hasNext()) {
                val layer : GDGameLayer = layers.next()
                val origin : DragOrigin = this.dragReturns.get(layer)
                if (layer.isDestroyed() || (layer.gdObject ne origin.anyType)) {
                    layers.remove()
                } else if (this.tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                    this.enableBehavior(layer, origin.behavior, true)
                    this.cancelledDrags.add(layer)
                    layers.remove()
                }
            }
        }
    }

    def dragging(layer : GDGameLayer, behavior : String) : Boolean = {

        {
            val iterator_N139238 = this.drags.values().iterator()
            while (iterator_N139238.hasNext()) {
                val drag : Drag = iterator_N139238.next().asInstanceOf[Drag]
                if ((drag.layer eq layer) && behavior.equals(drag.behavior)) {
                    return true
                }
            }
        }
        return false
    }

    def dropped(layer : GDGameLayer) : Boolean = {
        return this.dropped_GDInstructionState.contains(layer)
    }

    def beginDrag(id : Int, candidates : BasicArrayList, behavior : String, originX : Double, originY : Double) : Unit = {
        if (!this.pressedPoints.containsKey(Integer.valueOf(id))) {
            return
        }
        val point : GPoint = this.pressedPoints.get(Integer.valueOf(id))
        val selected : Int = this.pickAt(candidates, point.getX() + Math.round(originX).toInt, point.getY() + Math.round(originY).toInt)
        if (selected < 0) {
            return
        }
        val layer : GDGameLayer = candidates.get(selected).asInstanceOf[GDGameLayer]
        if (!this.enabled(layer, behavior) || !layer.isVisible()) {
            return
        }
        if (this.drags.containsKey(Integer.valueOf(id)) && (this.drags.get(Integer.valueOf(id)).layer.getZP() > layer.getZP())) {
            return
        }

        {
            val iterator_N140116 = this.drags.values().iterator()
            while (iterator_N140116.hasNext()) {
                val active : Drag = iterator_N140116.next().asInstanceOf[Drag]
                if (active.layer eq layer) {
                    return
                }
            }
        }
        this.dragOrigins.put(layer, new DragOrigin(layer, behavior))
        this.drags.put(Integer.valueOf(id), new Drag(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)))
    }

    def startTouch(id : Int, point : GPoint) : Unit = {
        this.relativePointer.pressed(id, point)
        this.drags.remove(Integer.valueOf(id))
        this.pressedButton = GDPointer.getInstance().latestButton()
        if (this.pressedButton == 1) {
            this.controlInput(id, point, true, false)
        }
        this.pressNumber_GDInstructionState += 1
        this.touchStarted = true
        if (this.pressedButton == 1) {
            this.swipe.begin(id, point, this.sceneMillis)
            this.objectSwipe.begin(id, point, this.sceneMillis)
        }
        this.touchStarts.add(Integer.valueOf(id))
        this.pressedPoints.put(Integer.valueOf(id), point)
        this.touchPoints.put(Integer.valueOf(id), point)
    }

    def moveTouch(id : Int, point : GPoint, ended : Boolean) : Unit = {
        this.controlInput(id, point, false, ended)
        this.swipe.move(id, point, ended, this.sceneMillis, this.frameIndex_GDInstructionState)
        this.objectSwipe.move(id, point, ended, this.sceneMillis, this.frameIndex_GDInstructionState)
        if (this.drags.containsKey(Integer.valueOf(id))) {
            val drag : Drag = this.drags.get(Integer.valueOf(id))
            if (!drag.layer.isDestroyed() && this.enabled(drag.layer, drag.behavior)) {
                // A release at the last pointer position must preserve event adjustments such as grid snapping.
                val previous : GPoint = this.touchPoints.getOrDefault(Integer.valueOf(id), point)
                if ((!ended || (previous.getX() != point.getX())) || (previous.getY() != point.getY())) {
                    drag.layer.setPosition(this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX, this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY, drag.layer.getZP())
                    drag.layer.updateGDObject(0)
                }
                if (ended) {
                    this.dropped_GDInstructionState.add(drag.layer)
                }
            } else {
                this.drags.remove(Integer.valueOf(id))
            }
            if (ended) {
                this.drags.remove(Integer.valueOf(id))
            }
        }
        this.relativePointer.moved(id, point, ended)
        if (ended) {
            this.touchEnds.add(Integer.valueOf(id))
            if (this.pressedPoints.containsKey(Integer.valueOf(id))) {
                this.clickStarts.add(this.pressedPoints.remove(Integer.valueOf(id)))
                this.clickEnds.add(point)
            }
            this.touchPoints.remove(Integer.valueOf(id))
        } else if (this.touchPoints.containsKey(Integer.valueOf(id))) {
            this.touchPoints.put(Integer.valueOf(id), point)
        }
    }

    def updateButton(layer : GDGameLayer, `type` : String, asset : String, idle : String, focused : String, pressed : String, easeIn : String, easeOut : String, fadeIn : Long, fadeOut : Long, thickness : Int, outline : String, x : Int, y : Int) : Unit = {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            return
        }
        // Bitmap labels share one font sheet. Centering and hit tests must use the laid-out glyphs.
        if ((((layer.bitmapText ne GDBitmapText.EMPTY) && (layer.bitmapText.width() > 0)) && (layer.bitmapText.height() > 0)) && ((((layer.gdObject.width != layer.bitmapText.width()) || (layer.gdObject.height != layer.bitmapText.height())) || (layer.getWidth() != layer.bitmapText.width())) || (layer.getHeight() != layer.bitmapText.height()))) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height())
        }
        val down : Boolean = this.pressing(layer)
        val over : Boolean = !this.pressedOutside(layer) && this.hovered(layer, x, y)
        val active : Boolean = down || over
        if (layer.bitmapText ne GDBitmapText.EMPTY) {
            val effect : String = (if (down) pressed else (if (over) focused else idle))
            if (`type`.endsWith("ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline((if (effect.isEmpty()) 0 else thickness), outline)
            } else if (`type`.endsWith("ButtonColorTintTween") && !effect.isEmpty()) {
                layer.bitmapText.setTint(GDRichText.rgb(effect))
            }
            return
        }
        if (layer.buttonEffect eq GDButtonEffect.EMPTY) {
            layer.buttonEffect = new GDButtonEffect(`type`, asset, thickness, outline)
        }
        layer.buttonEffect.update(layer, (if (down) "Pressed" else (if (over) "Focused" else "Idle")), (if (down) pressed else (if (over) focused else idle)), this.sceneTime(), (if (active) easeIn else easeOut), (if (active) fadeIn else fadeOut))
    }

    def spawner(layer : GDGameLayer) : GDObjectSpawner = {
        if (!this.spawners.containsKey(layer)) {
            this.spawners.put(layer, new GDObjectSpawner())
        }
        return this.spawners.get(layer)
    }

    def stepLinkedPaths(layers : BasicArrayList, behavior : String, elapsed : Long, acceleration : Double, maximum : Double, rotate : Boolean, rotationSpeed : Double, offset : Double) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                val actor : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                if (actor.isDestroyed()) {
                    this.linkMotion.remove(actor)
                } else if (this.linkMotion.containsKey(actor) && this.enabled(actor, behavior)) {
                    this.linkMotion.get(actor).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
                }
                i += 1
            }
        }
    }

    def stepTurrets(layers : BasicArrayList, name : String, elapsed : Long) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                if (!layer.isDestroyed() && this.enabled(layer, name)) {
                    layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed))
                }
                i += 1
            }
        }
    }

    def updateAbilities(layer : GDGameLayer) : Unit = {
        layer.abilities.begin(this.sceneTime())
        if ((layer.isDestroyed() || !layer.sceneLayerVisible) || !layer.isVisible()) {
            return
        }
        if (layer.abilities.keys()) {

            {
                var index : Int = 0
                while (index < layer.abilities.count()) {
                    val key : String = layer.abilities.key(index)
                    if (!key.isEmpty()) {
                        layer.abilities.input(index, this.held(key), this.justPressed(key))
                    }
                    index += 1
                }
            }
        }

        {
            var index : Int = 0
            while (index < this.clickStarts.size()) {
                val down : GPoint = this.clickStarts.get(index)
                val up : GPoint = this.clickEnds.get(index)
                layer.abilities.click(down.getX() - layer.getXP(), down.getY() - layer.getYP(), up.getX() - layer.getXP(), up.getY() - layer.getYP())
                index += 1
            }
        }
    }

    def updateScroll(layer : GDGameLayer) : Unit = {
        if (!layer.sceneLayerVisible || layer.isDestroyed()) {
            layer.scrollView.end()
            return
        }
        val x : Int = layer.getXP()
        val y : Int = layer.getYP()

        {
            val iterator_N146721 = this.pressedPoints.keySet().iterator()
            while (iterator_N146721.hasNext()) {
                val id : Int = iterator_N146721.next().asInstanceOf[Int]
                val start : GPoint = this.pressedPoints.get(Integer.valueOf(id))
                if (this.touchPoints.containsKey(Integer.valueOf(id))) {
                    layer.scrollView.drag(id, start.getX() - x, start.getY() - y, this.touchPoints.get(Integer.valueOf(id)).getY() - y, false)
                }
            }
        }

        {
            var i : Int = 0
            while (i < this.clickStarts.size()) {
                val start : GPoint = this.clickStarts.get(i)
                layer.scrollView.drag(0, start.getX() - x, start.getY() - y, this.clickEnds.get(i).getY() - y, true)
                i += 1
            }
        }
        if (this.pressedPoints.isEmpty()) {
            layer.scrollView.end()
        }
    }

    def pinching() : Boolean = {
        return this.touchPoints.size() == 2
    }

    def pinchCenter(horizontal : Boolean, layer : String) : Double = {
        if (!this.pinching()) {
            return 0
        }
        var sum : Double = 0

        {
            val iterator_N147572 = this.touchPoints.values().iterator()
            while (iterator_N147572.hasNext()) {
                val point : GPoint = iterator_N147572.next().asInstanceOf[GPoint]
                sum += (if (horizontal) point.getX() else point.getY())
            }
        }
        return (sum / 2) + ((if (horizontal) this.cameraLeft(layer) else this.cameraTop(layer)))
    }

    def startedTouches() : Int = {
        return this.touchStarts.size()
    }

    def hasPointer(id : Int) : Boolean = {
        return this.touchPoints.containsKey(Integer.valueOf(id))
    }

    def startedId(index : Int) : Int = {
        if ((index < 0) || (index >= this.touchStarts.size())) {
            return -1
        }
        return this.touchStarts.get(index)
    }

    def hasTouchEnded() : Boolean = {
        return !this.touchEnds.isEmpty()
    }

    def ended(id : Int) : Boolean = {
        return this.touchEnds.contains(Integer.valueOf(id))
    }

    def touchCoordinate(id : Int, horizontal : Boolean) : Int = {
        if (!this.touchPoints.containsKey(Integer.valueOf(id))) {
            return 0
        }
        val point : GPoint = this.touchPoints.get(Integer.valueOf(id))
        return (if (horizontal) point.getX() else point.getY())
    }

    def draggingControl(layer : GDGameLayer) : Boolean = {
        return this.controlPointers.containsValue(layer)
    }

    def hasViewControl(layer : GDGameLayer) : Boolean = {
        return this.viewControls.contains(layer)
    }

    def addViewControl(layer : GDGameLayer) : Unit = {
        if (!this.viewControls.contains(layer)) {
            this.viewControls.add(layer)
        }
    }

    private def controlInput(id : Int, point : GPoint, press : Boolean, ended : Boolean) : Unit = {
        if (press) {
            this.controlPointers.remove(Integer.valueOf(id))

            {
                val iterator_N149104 = this.viewControls.iterator()
                scala.util.boundary { (break_N149104 : scala.util.boundary.Label[Unit]) ?=>
                    while (iterator_N149104.hasNext()) {
                        val control : GDGameLayer = iterator_N149104.next().asInstanceOf[GDGameLayer]
                        if (((control.isVisible() && !control.isDestroyed()) && this.layerVisible(control.gdObject.gdLayerName)) && control.viewControl.contains(point.getX() - control.getXP(), point.getY() - control.getYP())) {
                            this.controlPointers.put(Integer.valueOf(id), control)
                            scala.util.boundary.break()(using break_N149104)
                        }
                    }
                }
            }
        }
        if (this.controlPointers.containsKey(Integer.valueOf(id))) {
            val control : GDGameLayer = this.controlPointers.get(Integer.valueOf(id))
            control.viewControl.input(point.getX() - control.getXP(), press)
            this.sliderValues.put(control, _root_.java.lang.Double.valueOf(control.viewControl.value()))
            if (ended) {
                this.controlPointers.remove(Integer.valueOf(id))
            }
        }
    }

    def addStrokeSurface(layer : GDGameLayer, width : Int, height : Int, background : Int, color : Int) : Unit = {
        if ((width <= 0) || (height <= 0)) {
            return
        }
        layer.strokeSurface = new GDStrokeSurface(width, height)
        layer.strokeSurface.setColor(color)
        this.strokeBackground = 0xff000000 | background
        if (!this.strokeLayers.contains(layer)) {
            this.strokeLayers.add(layer)
        }
    }

    def renderStroke(source : GDGameLayer, target : GDGameLayer) : Boolean = {
        if ((source.strokeSurface.width() == 0) || (source eq target)) {
            return false
        }
        val copy : GDStrokeSurface = source.strokeSurface.snapshot()
        target.strokeSurface = copy
        target.gdObject.setX(source.getXP() + source.strokeSurface.left())
        target.gdObject.setY(source.getYP() + source.strokeSurface.top())
        target.gdObject.updateSize(copy.width(), copy.height())
        target.updateSize()
        target.updatePosition()
        this.strokeLayers.remove(target)
        this.strokeLayers.add(target)
        return true
    }

    def forgetStroke(layer : GDGameLayer) : Unit = {
        if (layer.strokeSurface ne GDStrokeSurface.EMPTY) {
            this.strokeLayers.remove(layer)
        }
    }

    private def strokePixel(x : Int, y : Int) : Int = {
        var color : Int = this.strokeBackground
        var depth : Int = Integer.MIN_VALUE

        {
            var i : Int = this.strokeLayers.size() - 1
            while (i >= 0) {
                scala.util.boundary { (continue_N151188 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = this.strokeLayers.get(i)
                    if (layer.isDestroyed() || (layer.strokeSurface eq GDStrokeSurface.EMPTY)) {
                        this.strokeLayers.remove(i)
                        scala.util.boundary.break()(using continue_N151188)
                    }
                    if ((!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName)) || (layer.getZP() <= depth)) {
                        scala.util.boundary.break()(using continue_N151188)
                    }
                    val sample : Int = layer.strokeSurface.pixel(x - layer.getXP(), y - layer.getYP())
                    if ((sample >>> 24) != 0) {
                        color = sample
                        depth = layer.getZP()
                    }
                }
                i -= 1
            }
        }
        return color
    }

    // The SWT display image is optional. Keep its classes out of the mobile runtime.
    def channel(function : String, x : Int, y : Int) : Int = {
        if (!this.strokeLayers.isEmpty()) {
            val component : Int = (if (function.endsWith("Alpha")) 24 else (if (function.endsWith("Red")) 16 else (if (function.endsWith("Green")) 8 else 0)))
            return (this.strokePixel(x, y) >>> component) & 255
        }
        if (this.displayImageUnavailable) {
            return 0
        }
        if ((!this.sampled || (this.sampledX != x)) || (this.sampledY != y)) {
            var frame : Object = null
            try {
                val device : Object = Class.forName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(null).asInstanceOf[Object]
                val display : Object = device.getClass().getMethod("getDeviceDisplay").invoke(device).asInstanceOf[Object]
                frame = display.getClass().getMethod("getDisplayImage").invoke(display).asInstanceOf[Object]
            } catch {
                case unavailable : ClassNotFoundException => {
                    this.displayImageUnavailable = true
                    return 0
                }
                case unavailable : NoSuchMethodException => {
                    // No readable framebuffer on this backend. A missing sample is transparent.
                    this.displayImageUnavailable = true
                    return 0
                }
            }
            val image : Object = frame.getClass().getField("image").get(frame).asInstanceOf[Object]
            val data : Object = image.getClass().getMethod("getImageData").invoke(image).asInstanceOf[Object]
            val `type` : Class[?] = data.getClass()
            if ((((x < 0) || (y < 0)) || (x >= `type`.getField("width").getInt(data))) || (y >= `type`.getField("height").getInt(data))) {
                return 0
            }
            val pixel : Int = `type`.getMethod("getPixel", Integer.TYPE, Integer.TYPE).invoke(data, x, y).asInstanceOf[Integer]
            val palette : Object = `type`.getField("palette").get(data).asInstanceOf[Object]
            val rgb : Object = palette.getClass().getMethod("getRGB", Integer.TYPE).invoke(palette, pixel).asInstanceOf[Object]
            val alpha : Int = `type`.getMethod("getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, x, y).asInstanceOf[Integer]
            this.sampledColor = (((alpha << 24) | (rgb.getClass().getField("red").getInt(rgb) << 16)) | (rgb.getClass().getField("green").getInt(rgb) << 8)) | rgb.getClass().getField("blue").getInt(rgb)
            this.sampledX = x
            this.sampledY = y
            this.sampled = true
        }
        val shift : Int = (if (function.endsWith("Alpha")) 24 else (if (function.endsWith("Red")) 16 else (if (function.endsWith("Green")) 8 else 0)))
        return (this.sampledColor >>> shift) & 255
    }

    def addFieldPath(layer : GDGameLayer, width : Double, height : Double, minimumLength : Double) : Unit = {
        this.fieldPaths.put(layer, new GDFieldPath(width, height, minimumLength))
    }

    def noise2d(generator : String, x : Double, y : Double) : Double = {
        var frequency : Double = this.noiseFrequencies.getOrDefault(generator, _root_.java.lang.Double.valueOf(1.0))
        val persistence : Double = this.noisePersistence.getOrDefault(generator, _root_.java.lang.Double.valueOf(0.5))
        val lacunarity : Double = this.noiseLacunarity.getOrDefault(generator, _root_.java.lang.Double.valueOf(2.0))
        val octaves : Int = this.noiseOctaves.getOrDefault(generator, Integer.valueOf(1))
        var amplitude : Double = 1
        var weights : Double = 0
        var total : Double = 0

        {
            var i : Int = 0
            while (i < octaves) {
                total += amplitude * this.noise.value(x * frequency, y * frequency)
                weights += Math.abs(amplitude)
                amplitude *= persistence
                frequency *= lacunarity
                i += 1
            }
        }
        return (if (weights == 0) 0 else total / weights)
    }

    def setViewRay(x : Double, y : Double, z : Double, dx : Double, dy : Double, dz : Double) : Unit = {
        val length : Double = Math.sqrt(((dx * dx) + (dy * dy)) + (dz * dz))
        if (!(length > 0) || !_root_.java.lang.Double.isFinite(length)) {
            throw new IllegalArgumentException("Invalid view direction")
        }
        this.rayX = x
        this.rayY = y
        this.rayZ = z
        this.rayDX = dx / length
        this.rayDY = dy / length
        this.rayDZ = dz / length
        this.hasViewRay = true
    }

    def listenForOrientation(enabled : Boolean) : Unit = {
        this.orientationListening = enabled
        if (!enabled) {
            this.orientationAvailable = false
            this.orientationFromDevice = false
            this.alpha = 0
            this.beta = 0
            this.gamma = 0
        }
    }

    def orientationActive() : Boolean = {
        return this.orientationListening && this.orientationAvailable
    }

    // A platform listener supplies the three DeviceOrientation angles in degrees.
    def orientationSample(heading : Double, pitch : Double, roll : Double) : Unit = {
        if (((!this.orientationListening || !_root_.java.lang.Double.isFinite(heading)) || !_root_.java.lang.Double.isFinite(pitch)) || !_root_.java.lang.Double.isFinite(roll)) {
            return
        }
        this.orientationFromDevice = true
        this.alpha = ((heading % 360) + 360) % 360
        this.beta = pitch
        this.gamma = roll
        this.orientationAvailable = true
    }

    // Until the host delivers a sensor sample, allow keyboard tilt and compass input.
    private def keyboardOrientation(elapsed : Long) : Unit = {
        if (!this.orientationListening || this.orientationFromDevice) {
            return
        }
        val spin : Int = ((if (this.held("E")) 1 else 0)) - ((if (this.held("Q")) 1 else 0))
        val roll : Int = ((if (this.held("Right")) 1 else 0)) - ((if (this.held("Left")) 1 else 0))
        val pitch : Int = ((if (this.held("Down")) 1 else 0)) - ((if (this.held("Up")) 1 else 0))
        if (((spin != 0) || (roll != 0)) || (pitch != 0)) {
            this.orientationAvailable = true
        }
        this.alpha = ((this.alpha + 360) + ((spin * Math.min(100L, elapsed)) * 0.12)) % 360
        this.beta = 20 * pitch
        this.gamma = 20 * roll
    }

    def orientationAlpha() : Double = {
        return this.alpha
    }

    def orientationBeta() : Double = {
        return this.beta
    }

    def orientationGamma() : Double = {
        return this.gamma
    }

    private def objectTimer(layer : GDGameLayer, name : String) : ObjectTimer = {
        if (!this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.put(layer.gdObject, new HashMap[String, ObjectTimer]())
        }
        val clocks : HashMap[String, ObjectTimer] = this.objectTimers.get(layer.gdObject)
        if (!clocks.containsKey(name)) {
            clocks.put(name, new ObjectTimer(this.sceneMillis))
        }
        return clocks.get(name)
    }

    def resetObjectTimer(layer : GDGameLayer, name : String) : Unit = {
        val clock : ObjectTimer = this.objectTimer(layer, name)
        clock.start = this.sceneMillis
        if (clock.pausedAt >= 0) {
            clock.pausedAt = clock.start
        }
    }

    def pauseObjectTimer(layer : GDGameLayer, name : String, paused : Boolean) : Unit = {
        val clock : ObjectTimer = this.objectTimer(layer, name)
        if (paused && (clock.pausedAt < 0)) {
            clock.pausedAt = this.sceneMillis
        } else if (!paused && (clock.pausedAt >= 0)) {
            clock.start += this.sceneMillis - clock.pausedAt
            clock.pausedAt = -1
        }
    }

    private def hasObjectTimer(layer : GDGameLayer, name : String) : Boolean = {
        return this.objectTimers.containsKey(layer.gdObject) && this.objectTimers.get(layer.gdObject).containsKey(name)
    }

    def objectTimerPaused(layer : GDGameLayer, name : String) : Boolean = {
        return this.hasObjectTimer(layer, name) && (this.objectTimers.get(layer.gdObject).get(name).pausedAt >= 0)
    }

    def objectTimerReached(layer : GDGameLayer, name : String, seconds : Double) : Boolean = {
        // The legacy condition creates a missing timer and reports false on that first check.
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name)
            return false
        }
        return this.objectSeconds(layer, name) >= seconds
    }

    def readObjectTimer(layer : GDGameLayer, name : String) : Double = {
        return (if (this.hasObjectTimer(layer, name)) this.objectSeconds(layer, name) else 0)
    }

    def removeObjectTimer(layer : GDGameLayer, name : String) : Unit = {
        if (this.objectTimers.containsKey(layer.gdObject)) {
            this.objectTimers.get(layer.gdObject).remove(name)
        }
    }

    def objectSeconds(layer : GDGameLayer, name : String) : Double = {
        return this.objectTimer(layer, name).elapsed(this.sceneMillis) * 0.001
    }

    def sceneTime() : Long = {
        return this.sceneMillis
    }

    def cursorMoving(x : Int, y : Int) : Boolean = {
        if (this.cursorSampleFrame != this.frameIndex_GDInstructionState) {
            this.cursorSampleFrame = this.frameIndex_GDInstructionState
            this.movedCursor = (this.cursorX != x) || (this.cursorY != y)
            this.cursorX = x
            this.cursorY = y
            if (this.movedCursor) {
                this.lastCursorMotion = this.sceneMillis
            }
        }
        return this.movedCursor
    }

    def cursorStill(x : Int, y : Int, seconds : Double) : Boolean = {
        return !this.cursorMoving(x, y) && ((this.sceneMillis - this.lastCursorMotion) >= (seconds * 1000))
    }

    /** Resume after elapsed scene time, excluding pauses and respecting the scene scale. */
    def afterSeconds(seconds : Double, action : Runnable) : Unit = this.synchronized {
        this.deferred.add(new DeferredCall(this.sceneMillis + Math.max(0L, Math.round(seconds * 1000)), action))
    }

    def afterSeconds(seconds : Double, action : GDNode) : Unit = {
        this.afterSeconds(seconds, new Runnable {
                override def run() : Unit = {
                    try {
                        action.process()
                    } catch {
                        case failure : Exception => {
                            throw new IllegalStateException(failure)
                        }
                    }
                }

            })
    }

    private def resumeDueCalls() : Unit = {
        var ready : ArrayList[DeferredCall] = null
        this.synchronized {
            if (this.deferred.isEmpty()) {
                return
            }
            ready = new ArrayList()

            {
                var i : Int = 0
                while (i < this.deferred.size()) {
                    if (this.deferred.get(i).due <= this.sceneMillis) {
                        ready.add(this.deferred.remove(i))
                    } else {
                        i += 1
                    }
                }
            }
        }

        {
            val iterator_N162416 = ready.iterator()
            while (iterator_N162416.hasNext()) {
                val call : DeferredCall = iterator_N162416.next().asInstanceOf[DeferredCall]
                call.action.run()
            }
        }
    }

    def removeTimer(timer : String) : Unit = {
        this.timerStarts.remove(timer)
        this.pausedTimers.remove(timer)
    }

    def timerPaused(timer : String) : Boolean = {
        return this.pausedTimers.containsKey(timer)
    }

    def pauseTimer(timer : String, paused : Boolean) : Unit = {
        if (paused) {
            this.pausedTimers.putIfAbsent(timer, _root_.java.lang.Long.valueOf(this.sceneMillis))
        } else if (this.pausedTimers.containsKey(timer)) {
            val duration : Long = this.sceneMillis - this.pausedTimers.remove(timer)
            this.timerStarts.put(timer, this.timerStarts.getOrDefault(timer, _root_.java.lang.Long.valueOf(0L)) + duration)
        }
    }

    def resetTimer(timer : String) : Unit = {
        this.pausedTimers.remove(timer)
        this.timerStarts.put(timer, _root_.java.lang.Long.valueOf(this.sceneMillis))
    }

    def repeatEvery(timer : String, interval : Double) : Boolean = {
        this.timerStarts.putIfAbsent(timer, _root_.java.lang.Long.valueOf(this.sceneMillis))
        if (this.timerSeconds(timer) < interval) {
            return false
        }
        this.resetTimer(timer)
        return true
    }

    def timerSeconds(timer : String) : Double = {
        return (this.pausedTimers.getOrDefault(timer, _root_.java.lang.Long.valueOf(this.sceneMillis)) - this.timerStarts.getOrDefault(timer, _root_.java.lang.Long.valueOf(0L))) * 0.001
    }

    def recordFrame(now : Long) : Unit = {
        if (!this.frameTimes.isEmpty() && (now < this.frameTimes.getLast())) {
            this.frameTimes.clear()
        }
        val duration : Long = (if (this.frameTimes.isEmpty()) 0 else now - this.frameTimes.getFirst())
        if (duration > 0) {
            this.framesPerSecond = (this.frameTimes.size() * 1000.0) / duration
        }

        {
            while (!this.frameTimes.isEmpty() && (this.frameTimes.getFirst() < (now - 1000))) {
                this.frameTimes.removeFirst()
            }
        }
        this.frameTimes.addLast(_root_.java.lang.Long.valueOf(now))
    }

    def frameRate() : Double = {
        return this.framesPerSecond
    }

    def showFrameRate(labels : BasicArrayList, prefix : String, decimals : Int) : Unit = {
        val factor : Double = Math.pow(10, Math.max(0, decimals))
        val rounded : Double = Math.round(this.framesPerSecond * factor) / factor
        var value : String = (if (decimals <= 0) _root_.java.lang.Long.toString(rounded.toLong) else _root_.java.lang.Double.toString(rounded))
        if ((decimals > 0) && (value.indexOf('.') >= 0)) {

            {
                while (((value.length() - value.indexOf('.')) - 1) < decimals) {
                    value += "0"
                }
            }
        }
        val text : String = prefix + value

        {
            var i : Int = 0
            while (i < labels.size()) {
                val label : GDGameLayer = labels.get(i).asInstanceOf[GDGameLayer]
                if (!text.equals(label.Text())) {
                    label.setText(text)
                }
                i += 1
            }
        }
    }

    def frameIndex() : Long = {
        return this.frameIndex_GDInstructionState
    }

    def beginFrame(elapsed : Long) : Long = {
        return this.beginFrame(elapsed, 0)
    }

    def beginFrame(elapsed : Long, minimumFPS : Int) : Long = {
        this.frameIndex_GDInstructionState += 1
        this.dialogueDelta = Math.max(0, Math.min(elapsed, 100)) / 1000.0

        {
            val iterator_N165478 = this.viewControls.iterator()
            while (iterator_N165478.hasNext()) {
                val control : GDGameLayer = iterator_N165478.next().asInstanceOf[GDGameLayer]
                control.viewControl.beginFrame()
            }
        }
        this.sampled = false
        this.layerDeltas.clear()
        // Match GDevelop's time manager before applying scene and layer scales.
        val bounded : Double = (if (minimumFPS > 0) Math.min(elapsed, 1000.0 / minimumFPS) else elapsed.toDouble)
        val scaled : Double = (bounded * this.timeScale) + this.sceneRemainder
        val delta : Long = scaled.toLong
        this.sceneRemainder = scaled - delta
        this.sceneMillis += delta
        this.vibration.advance(elapsed)
        GDInstructionState.orientationSource.update(this, this.orientationListening)
        this.keyboardOrientation(elapsed)
        return delta
    }

    def layerDelta(layer : String, elapsed : Long) : Long = {
        if (!this.layerTimeScale.containsKey(layer)) {
            return elapsed
        }
        if (!this.layerDeltas.containsKey(layer)) {
            val scaled : Double = (elapsed * this.layerTimeScale.get(layer)) + this.layerRemainders.getOrDefault(layer, _root_.java.lang.Double.valueOf(0.0))
            val delta : Long = scaled.toLong
            this.layerRemainders.put(layer, _root_.java.lang.Double.valueOf(scaled - delta))
            this.layerDeltas.put(layer, _root_.java.lang.Long.valueOf(delta))
        }
        return this.layerDeltas.get(layer)
    }

    def open() : Unit = {
        GDPointer.getInstance().watchButtons()
        this.sceneStarted = !this.opened
        this.resumed = this.opened
        this.opened = true
    }

    def flash(layer : GDGameLayer, behavior : String, kind : String, period : Double) : GDFlash = {
        if (!this.flashes.containsKey(layer)) {
            this.flashes.put(layer, new HashMap())
        }
        val group : HashMap[String, GDFlash] = this.flashes.get(layer)
        if (!group.containsKey(behavior)) {
            group.put(behavior, new GDFlash(kind, period))
        }
        return group.get(behavior)
    }

    def updateFlash(layer : GDGameLayer, behavior : String, kind : String, period : Double, delta : Long) : Unit = {
        this.flash(layer, behavior, kind, period).step(layer, this, delta)
    }

    def childKeys(scene : GDSceneGlobals, path : String) : Array[String] = {
        return this.variables.childKeys(scene, path)
    }

    def bindNestedChild(scene : GDSceneGlobals, path : String, key : String, keyVariable : String, valueVariable : String) : Boolean = {
        return this.bindChild(scene, this.variables.get(scene, path), key, keyVariable, valueVariable)
    }

    def structureKeys(structure : Object, declared : Array[String]) : Array[String] = {
        return this.variables.structureKeys(structure, declared)
    }

    def childCount(scene : GDSceneGlobals, name : String) : Int = {
        return this.variables.count(scene, name)
    }

    def bindArrayChild(scene : GDSceneGlobals, name : String, index : Int, keyVariable : String, valueVariable : String) : Boolean = {
        val children : Object = this.variables.get(scene, name)
        val key : String = Integer.toString(index)
        if (!this.variables.has(children, key)) {
            return false
        }
        if (!keyVariable.isEmpty()) {
            this.variables.set(scene, keyVariable, Integer.valueOf(index))
        }
        if (!valueVariable.isEmpty()) {
            this.variables.set(scene, valueVariable, this.variables.get(children, key))
        }
        return true
    }

    def bindChild(scene : GDSceneGlobals, structure : Object, key : String, keyVariable : String, valueVariable : String) : Boolean = {
        if (!this.variables.has(structure, key)) {
            return false
        }
        this.variables.set(scene, keyVariable, key)
        this.variables.set(scene, valueVariable, this.variables.get(structure, key))
        return true
    }

    def hasPhysics() : Boolean = {
        return !this.worlds.isEmpty()
    }

    def jointConnector(marker : GDGameLayer) : GDJointConnector = {
        if (!this.jointConnectors.containsKey(marker)) {
            this.jointConnectors.put(marker, new GDJointConnector())
        }
        return this.jointConnectors.get(marker)
    }

    def placeExternalLayout(scene : GDSceneGlobals, game : GDGlobals, layout : GDNode, x : String, y : String) : Unit = {
        val priorX : Int = this.externalX
        val priorY : Int = this.externalY
        try {
            this.externalX = Math.round(this.readDecimal(scene, game, x)).toInt
            this.externalY = Math.round(this.readDecimal(scene, game, y)).toInt
            layout.process()
        } finally {
            this.externalX = priorX
            this.externalY = priorY
        }
    }

    def offsetExternalObject(anyType : GDObject) : Unit = {
        anyType.setX(anyType.X() + this.externalX)
        anyType.setY(anyType.Y() + this.externalY)
    }

    def physics() : GDPhysicsWorld = {
        if (this.worlds.isEmpty()) {
            this.worlds.add(new GDPhysicsWorld())
        }
        return this.worlds.get(0)
    }

    // Bodies remain in world space even when the camera follows a different layer.
    private def physicsCoordinate(layer : GDGameLayer, point : GPoint, horizontal : Boolean) : Double = {
        val pixel : Int = (if (horizontal) point.getX() else point.getY())
        val origin : Int = (if (horizontal) layer.viewOriginX else layer.viewOriginY)
        if (layer.viewZoom == 1.0) {
            return origin + pixel
        }
        val util : GDUtil = GDUtil.getInstance()
        val center : Double = ((if (horizontal) util.SceneWindowWidth() else util.SceneWindowHeight())) * 0.5
        return (origin + center) + ((pixel - center) / layer.viewZoom)
    }

    def physicsPress(layer : GDGameLayer) : Int = {

        {
            val iterator_N171243 = this.touchStarts.iterator()
            while (iterator_N171243.hasNext()) {
                val id : Integer = iterator_N171243.next().asInstanceOf[Integer]
                scala.util.boundary { (continue_N171243 : scala.util.boundary.Label[Unit]) ?=>
                    if (!this.touchPoints.containsKey(id)) {
                        scala.util.boundary.break()(using continue_N171243)
                    }
                    val start : GPoint = this.pressedPoints.get(id)
                    val x : Int = Math.round(this.physicsCoordinate(layer, start, true)).toInt
                    val y : Int = Math.round(this.physicsCoordinate(layer, start, false)).toInt
                    if (this.inside(layer, x, y)) {
                        return id
                    }
                }
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER
    }

    def physicsHeld(id : Int) : Boolean = {
        return this.touchPoints.containsKey(Integer.valueOf(id))
    }

    def physicsPointer(layer : GDGameLayer, id : Int, start : Boolean, horizontal : Boolean) : Double = {
        return this.physicsCoordinate(layer, (if (start) this.pressedPoints.get(Integer.valueOf(id)) else this.touchPoints.get(Integer.valueOf(id))), horizontal)
    }

    def pointerReleased(button : String) : Boolean = {
        val code : Int = (if ("Right".equalsIgnoreCase(button)) 3 else (if ("Middle".equalsIgnoreCase(button)) 2 else 1))
        return this.hasTouchEnded() && (this.pressedButton == code)
    }

    def worldImage(resource : String) : Array[GDWorldImage] = {
        if (!this.worldImages.containsKey(resource)) {
            this.worldImages.put(resource, Array[GDWorldImage](new GDWorldImage(resource)))
        }
        return this.worldImages.get(resource)
    }

    def spriteEffect(layer : GDGameLayer, resource : String, name : String, `type` : String, size : Double, color : String) : Unit = {
        val base : Array[GDWorldImage] = this.worldImage(resource)
        if (!_root_.java.lang.Boolean.parseBoolean(this.effects(layer).getOrDefault(name, "false"))) {
            layer.worldImage = base
            return
        }
        val key : String = (((((resource + "/") + `type`) + "/") + size) + "/") + color
        if (!this.worldImages.containsKey(key)) {
            this.worldImages.put(key, Array[GDWorldImage](base(0).filter(`type`, Math.round(size).toInt, GDInstruction.tintColor(color))))
        }
        layer.worldImage = this.worldImages.get(key)
    }

    def limitFollow(layer : String, left : Int, top : Int, right : Int, bottom : Int, width : Int, height : Int) : Unit = {
        if (!this.followLimits.containsKey(layer)) {
            this.followLimits.put(layer, new Array[Int](7))
        }
        val limits : Array[Int] = this.followLimits.get(layer)
        limits(0) = left
        limits(1) = top
        limits(2) = right
        limits(3) = bottom
        limits(4) = width
        limits(5) = height
        limits(6) = this.frameIndex_GDInstructionState.toInt
    }

    def projectedOrigin(layer : String, horizontal : Boolean) : Int = {
        if (!this.followedViews.containsKey(layer)) {
            return 0
        }
        return (if (horizontal) this.cameraLeft(layer) else this.cameraTop(layer))
    }

    def follow(layers : BasicArrayList, halfWidth : Int, halfHeight : Int, elapsed : Long, horizontal : Boolean, vertical : Boolean, offsetX : Double, offsetY : Double, left : Double, right : Double, up : Double, down : Double) : Unit = {
        if (layers.size() == 0) {
            return
        }
        val target : GDGameLayer = layers.get(0).asInstanceOf[GDGameLayer]
        val name : String = target.gdObject.gdLayerName
        val x : Double = (if (horizontal) (target.gdObject.CenterX() + offsetX) - halfWidth else 0)
        val y : Double = (if (vertical) (target.gdObject.CenterY() + offsetY) - halfHeight else 0)
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, Array[Double](x, y))
        }
        val view : Array[Double] = this.followedViews.get(name)
        view(0) = GDInstructionState.followAxis(view(0), x, (if (view(0) > x) left else right), elapsed)
        view(1) = GDInstructionState.followAxis(view(1), y, (if (view(1) > y) up else down), elapsed)
        // Follow runs after ordinary events. Keep any clamp issued this frame in effect.
        if (this.followLimits.containsKey(name) && (this.followLimits.get(name)(6) == this.frameIndex_GDInstructionState.toInt)) {
            val limits : Array[Int] = this.followLimits.get(name)
            view(0) = GDInstruction.clamp(Math.round(view(0)).toInt, limits(0), limits(2), limits(4))
            view(1) = GDInstruction.clamp(Math.round(view(1)).toInt, limits(1), limits(3), limits(5))
        }
        this.projectView(name, Math.round(view(0)).toInt, Math.round(view(1)).toInt)
    }

    def easeView(name : String, left : Double, top : Double, targetZoom : Double, ratio : Double) : Unit = {
        this.groupCamera = true
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, Array[Double](this.cameraLeft(name), this.cameraTop(name)))
        }
        val view : Array[Double] = this.followedViews.get(name)
        view(0) += (left - view(0)) * ratio
        view(1) += (top - view(1)) * ratio
        this.projectView(name, Math.round(view(0)).toInt, Math.round(view(1)).toInt)
        val zoom : Double = this.cameraZoom(name)
        this.setCameraZoom(name, zoom + ((targetZoom - zoom) * ratio))
    }

    def centerWorldView(name : String, x : Int, y : Int) : Unit = {
        if (!this.followedViews.containsKey(name)) {
            this.followedViews.put(name, new Array[Double](2))
        }
        val view : Array[Double] = this.followedViews.get(name)
        view(0) = x
        view(1) = y
        this.projectView(name, x, y)
    }

    private def projectView(name : String, originX : Int, originY : Int) : Unit = {
        this.cameraX.put(name, Integer.valueOf(originX))
        this.cameraY.put(name, Integer.valueOf(originY))
        // Keep the bodies in physics world coordinates. Only offset their rendering.

        {
            var index : Int = 0
            while (index < this.layerManager.getSize()) {
                if (this.layerManager.getLayerAt(index).isInstanceOf[GDGameLayer]) {
                    val item : GDGameLayer = this.layerManager.getLayerAt(index).asInstanceOf[GDGameLayer]
                    if (name.equals(item.gdObject.gdLayerName)) {
                        item.viewOriginX = originX
                        item.viewOriginY = originY
                        if (this.dungeonLayers.contains(name)) {
                            item.viewZoom = this.cameraZoom(name)
                        }
                    }
                }
                index += 1
            }
        }
    }

    def reset() : Unit = {
        // A scene restart separates consecutive evaluations of shared Once nodes.
        this.frameIndex_GDInstructionState += 1
        this.touchSticks.clear()
        this.initialDepthChecked = false
        this.initialDepthPending = false
        this.selectorStart = -1
        this.quests.reset()
        this.orbits.clear()
        this.sceneFractions.clear()
        this.attachments.clear()
        this.oscillations.clear()
        this.objectSwipe.enabled = false
        this.objectSwipe.active = false
        this.objectSwipe.endFrame = -1
        this.attracted.clear()
        this.swipe.enabled = false
        this.swipe.active = false
        this.swipe.endFrame = -1
        this.swipe.start = 0
        this.swipe.end = 0
        this.swipe.x = { this.swipe.lastX = 0; this.swipe.lastX }
        this.swipe.y = { this.swipe.lastY = 0; this.swipe.lastY }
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
        this.cameraPitch = 0
        this.cameraYaw = 0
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
        this.generation += 1
        this.opened = false
        this.resumed = false
        this.touchStarted = false
        this.touchStarts.clear()
        this.touchEnds.clear()
        this.dropped_GDInstructionState.clear()
        this.eventNumbers.clear()
        this.clickStarts.clear()
        this.clickEnds.clear()
        this.clickedObject = ""
        this.timeScale = 1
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

        {
            val iterator_N180133 = this.originalColors.keySet().iterator()
            while (iterator_N180133.hasNext()) {
                val layer : GDGameLayer = iterator_N180133.next().asInstanceOf[GDGameLayer]
                layer.gdObject.basicColor = this.originalColors.get(layer)
                layer.setBasicColor(layer.gdObject.basicColor)
            }
        }
        this.originalColors.clear()
        this.effects_GDInstructionState.clear()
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
        this.sceneRemainder = 0
        this.listenForOrientation(false)
        this.saves.clear()
        this.flock.clear()
        this.titleClicks.clear()
        this.vibration.stop()
        this.sceneMillis = 0
        this.jointConnectors.clear()
        this.cursorSampleFrame = -1
        this.lastCursorMotion = 0
        this.cursorX = 0
        this.cursorY = 0
        this.frameTimes.clear()
        this.framesPerSecond = 0
        this.synchronized {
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

    def polledLetterMask() : Int = {
        return this.polledLetters
    }

    def lastPressedKey() : String = {
        // A remapping screen needs the next letter even if no action is bound to it yet.
        this.polledLetters = (1 << 26) - 1
        if (!this.keySeen) {
            return ""
        }
        // Game actions use control codes that SWT would otherwise display as control characters.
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
            } catch {
                case unmapped : Exception => {
                }
            }
        }
        return String.valueOf(Character.valueOf(this.lastPressedCode.toChar))
    }

    def gamepadButtonState(player : Int, controller : String, layout : String, button : String, id : Int, held : Boolean) : Unit = {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id)
        } else if (this.controllerDown.containsKey(Integer.valueOf(player)) && this.controllerDown.get(Integer.valueOf(player)).remove(id)) {
            this.releasedControllers.add(Integer.valueOf(player))
            this.heldButtons.get(Integer.valueOf(player)).remove(button)
            if (!this.controllerReleases.containsKey(Integer.valueOf(player))) {
                this.controllerReleases.put(Integer.valueOf(player), new HashSet())
            }
            this.controllerReleases.get(Integer.valueOf(player)).add(button)
        }
    }

    def gamepadCount() : Int = {
        return this.controllerNames.size()
    }

    def buttonHeld(player : Int, button : String) : Boolean = {
        return this.heldButtons.containsKey(Integer.valueOf(player)) && ((if (button.isEmpty()) !this.heldButtons.get(Integer.valueOf(player)).isEmpty() else this.heldButtons.get(Integer.valueOf(player)).contains(button)))
    }

    def buttonReleased(player : Int, button : String) : Boolean = {
        return this.controllerReleases.containsKey(Integer.valueOf(player)) && this.controllerReleases.get(Integer.valueOf(player)).contains(button)
    }

    def stick(player : Int, name : String, angle : Boolean) : Double = {
        val x : Double = this.axisValue(player, name, "Horizontal")
        val y : Double = this.axisValue(player, name, "Vertical")
        return (if (angle) Math.toDegrees(Math.atan2(y, x)) else Math.min(1, Math.sqrt((x * x) + (y * y))))
    }

    def anyGamepadButtonReleased(player : Int) : Boolean = {
        return this.releasedControllers.contains(Integer.valueOf(player))
    }

    def gamepadJustPressed(player : Int, button : String) : Boolean = {
        return this.controllerPresses.containsKey(Integer.valueOf(player)) && this.controllerPresses.get(Integer.valueOf(player)).contains(button)
    }

    def gamepadButton(player : Int, controller : String, layout : String, button : String, id : Int) : Unit = {
        this.gamepadButton(player, controller, layout, button)
        this.lastButtonIds.put(Integer.valueOf(player), Integer.valueOf(id))
        if (!this.controllerDown.containsKey(Integer.valueOf(player))) {
            this.controllerDown.put(Integer.valueOf(player), new HashSet())
        }
        if (this.controllerDown.get(Integer.valueOf(player)).add(id)) {
            if (!this.heldButtons.containsKey(Integer.valueOf(player))) {
                this.heldButtons.put(Integer.valueOf(player), new HashSet())
            }
            this.heldButtons.get(Integer.valueOf(player)).add(button)
            if (!this.controllerPresses.containsKey(Integer.valueOf(player))) {
                this.controllerPresses.put(Integer.valueOf(player), new HashSet())
            }
            this.controllerPresses.get(Integer.valueOf(player)).add(button)
        }
    }

    def lastButtonId(player : Int) : Int = {
        return this.lastButtonIds.getOrDefault(Integer.valueOf(player), Integer.valueOf(-1))
    }

    def gamepadStick(player : Int, controller : String, right : Boolean, x : Float, y : Float) : Unit = {
        this.controllerNames.put(Integer.valueOf(player), controller)
        if (!this.stickPositions.containsKey(Integer.valueOf(player))) {
            this.stickPositions.put(Integer.valueOf(player), new Array[Float](4))
        }
        val axes : Array[Float] = this.stickPositions.get(Integer.valueOf(player))
        val index : Int = (if (right) 2 else 0)
        axes(index) = Math.max(-1, Math.min(1, x))
        axes(index + 1) = Math.max(-1, Math.min(1, y))
    }

    def axisValue(player : Int, stick : String, direction : String) : Float = {
        if (!this.stickPositions.containsKey(Integer.valueOf(player))) {
            return 0
        }
        val axes : Array[Float] = this.stickPositions.get(Integer.valueOf(player))
        val index : Int = (if ("right".equalsIgnoreCase(stick)) 2 else 0)
        if ("horizontal".equalsIgnoreCase(direction)) {
            return axes(index)
        }
        if ("vertical".equalsIgnoreCase(direction)) {
            return axes(index + 1)
        }
        if ("left".equalsIgnoreCase(direction)) {
            return Math.max(0, -axes(index))
        }
        if ("right".equalsIgnoreCase(direction)) {
            return Math.max(0, axes(index))
        }
        if ("up".equalsIgnoreCase(direction)) {
            return Math.max(0, -axes(index + 1))
        }
        if ("down".equalsIgnoreCase(direction)) {
            return Math.max(0, axes(index + 1))
        }
        return 0
    }

    def gamepadButton(player : Int, controller : String, layout : String, button : String) : Unit = {
        this.controllerNames.put(Integer.valueOf(player), controller)
        if (!this.controllerButtons.containsKey(Integer.valueOf(player))) {
            this.controllerButtons.put(Integer.valueOf(player), new HashMap())
        }
        this.controllerButtons.get(Integer.valueOf(player)).put(layout, button)
    }

    def disconnectGamepad(player : Int) : Unit = {
        this.lastButtonIds.remove(Integer.valueOf(player))
        this.controllerDown.remove(Integer.valueOf(player))
        this.controllerPresses.remove(Integer.valueOf(player))
        this.controllerReleases.remove(Integer.valueOf(player))
        this.heldButtons.remove(Integer.valueOf(player))
        this.releasedControllers.remove(Integer.valueOf(player))
        this.stickPositions.remove(Integer.valueOf(player))
        this.controllerNames.remove(Integer.valueOf(player))
        this.controllerButtons.remove(Integer.valueOf(player))
    }

    def gamepadType(player : Int) : String = {
        return this.controllerNames.getOrDefault(Integer.valueOf(player), "")
    }

    def lastGamepadButton(player : Int, layout : String) : String = {
        if (!this.controllerButtons.containsKey(Integer.valueOf(player))) {
            return ""
        }
        return this.controllerButtons.get(Integer.valueOf(player)).getOrDefault(layout, "")
    }

    // Legacy TextEntry is invisible. A separate text object reads its String() expression.
    def updateTextEntries(entries : BasicArrayList) : Unit = {

        {
            var index : Int = 0
            while (index < entries.size()) {
                scala.util.boundary { (continue_N186758 : scala.util.boundary.Label[Unit]) ?=>
                    val entry : GDGameLayer = entries.get(index).asInstanceOf[GDGameLayer]
                    if (!entry.textEntryActive) {
                        entry.textEntryActive = true
                        entry.textEntryValue = ""
                        scala.util.boundary.break()(using continue_N186758)
                    }

                    {
                        val iterator_N186932 = this.pressed.iterator()
                        while (iterator_N186932.hasNext()) {
                            val code : Int = iterator_N186932.next().asInstanceOf[Int]
                            if ((code == 8) && !entry.textEntryValue.isEmpty()) {
                                entry.textEntryValue = entry.textEntryValue.substring(0, entry.textEntryValue.length() - 1)
                            } else if ((code >= 32) && (code <= 126)) {
                                entry.textEntryValue += code.toChar
                            }
                        }
                    }
                }
                index += 1
            }
        }
    }

    def key(code : Int, held : Boolean) : Unit = {
        if (held) {
            if (this.down.add(Integer.valueOf(code))) {
                this.pressed.add(Integer.valueOf(code))
                this.lastPressedCode = code
                this.keySeen = true
            }
        } else {
            if (this.down.remove(Integer.valueOf(code))) {
                this.released.add(Integer.valueOf(code))
            }
        }
    }

    def justPressed(name : String) : Boolean = {
        return this.hasKey(this.pressed, name)
    }

    def held(name : String) : Boolean = {
        return this.hasKey(this.down, name)
    }

    def anyKeyPressed() : Boolean = {
        return !this.down.isEmpty()
    }

    def anyKeyReleased() : Boolean = {
        return !this.released.isEmpty()
    }

    def justReleased(name : String) : Boolean = {
        return this.hasKey(this.released, name)
    }

    def pollsPhysicalKey(code : Int) : Boolean = {
        return ((code == 32) && this.pollsSpace) || ((code == 17) && this.pollsControl)
    }

    private def hasKey(keys : HashSet[Integer], name : String) : Boolean = {
        if (name.length() == 1) {
            val letter : Char = Character.toUpperCase(name.charAt(0))
            if ((letter >= 'A') && (letter <= 'Z')) {
                this.polledLetters |= 1 << (letter - 'A')
            }
        }
        if ("Add".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(107)) || keys.contains(Integer.valueOf(43))
        }
        if ("Subtract".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(109)) || keys.contains(Integer.valueOf(45))
        }
        if ("LShift".equalsIgnoreCase(name) || "RShift".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(16))
        }
        if ("LControl".equalsIgnoreCase(name)) {
            this.pollsControl = true
            return keys.contains(Integer.valueOf(17))
        }
        if ("Back".equalsIgnoreCase(name) || "Backspace".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(8))
        }
        if (((name.length() == 4) && name.startsWith("Num")) && Character.isDigit(name.charAt(3))) {
            return keys.contains(Integer.valueOf(name.charAt(3).toInt))
        }
        if (((name.length() == 7) && name.startsWith("Numpad")) && Character.isDigit(name.charAt(6))) {
            return keys.contains(Integer.valueOf(name.charAt(6).toInt))
        }
        if ("Escape".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(27))
        }
        if ("Delete".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(127))
        }
        if ("Space".equalsIgnoreCase(name)) {
            this.pollsSpace = true
            return keys.contains(Integer.valueOf(32))
        }
        if ("Up".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(Canvas.UP))
        }
        if ("Down".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(Canvas.DOWN))
        }
        if ("Left".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(Canvas.LEFT))
        }
        if ("Right".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(Canvas.RIGHT))
        }
        if (("Return".equalsIgnoreCase(name) || "NumpadReturn".equalsIgnoreCase(name)) || "Fire".equalsIgnoreCase(name)) {
            return keys.contains(Integer.valueOf(Canvas.KEY_NUM0))
        }

        {
            val iterator_N189779 = keys.iterator()
            while (iterator_N189779.hasNext()) {
                val code : Integer = iterator_N189779.next().asInstanceOf[Integer]
                scala.util.boundary { (continue_N189779 : scala.util.boundary.Label[Unit]) ?=>
                    if ((name.length() == 1) && (Character.toLowerCase(code.intValue().toChar) == Character.toLowerCase(name.charAt(0)))) {
                        return true
                    }
                    // different letter through the canvas can initialize a device before one exists.
                    if (((name.length() == 1) && (code >= 32)) && (code <= 126)) {
                        scala.util.boundary.break()(using continue_N189779)
                    }
                    try {
                        if ((ABToGBUtil.getInstance().abCanvas != null) && name.equalsIgnoreCase(ABToGBUtil.getInstance().abCanvas.getKeyName(code))) {
                            return true
                        }
                    } catch {
                        case unmapped : Exception => {
                        }
                    }
                }
            }
        }
        return false
    }

    def beginLinkedPress(scene : GDSceneGlobals, sourceName : String, targetName : String, pointerId : Int, slots : Array[GDGameLayer], sourceSlot : Int, targetSlot : Int) : Boolean = {
        if (!this.pressedPoints.containsKey(Integer.valueOf(pointerId)) || !this.touchPoints.containsKey(Integer.valueOf(pointerId))) {
            return false
        }
        val sources : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, sourceName, sources)
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, targetName, targets)

        {
            var index : Int = sources.size() - 1
            while (index >= 0) {
                scala.util.boundary { (continue_N191348 : scala.util.boundary.Label[Unit]) ?=>
                    val source : GDGameLayer = sources.get(index)
                    if ((((source.isDestroyed() || !source.isVisible()) || !source.sceneLayerVisible) || !this.inside(source, this.pressedPoints.get(Integer.valueOf(pointerId)))) || !this.inside(source, this.touchPoints.get(Integer.valueOf(pointerId)))) {
                        scala.util.boundary.break()(using continue_N191348)
                    }

                    {
                        val iterator_N191623 = targets.iterator()
                        while (iterator_N191623.hasNext()) {
                            val target : GDGameLayer = iterator_N191623.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N191623 : scala.util.boundary.Label[Unit]) ?=>
                                if (target.isDestroyed() || !(source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))) {
                                    scala.util.boundary.break()(using continue_N191623)
                                }
                                this.linkedPresses.push(new LinkedPress(slots, sourceSlot, targetSlot, this.releasedGroups))
                                this.releasedGroups.put(sourceName, source)
                                this.releasedGroups.put(targetName, target)
                                slots(sourceSlot) = source
                                slots(targetSlot) = target
                                return true
                            }
                        }
                    }
                    return false
                }
                index -= 1
            }
        }
        return false
    }

    def endLinkedPress() : Unit = {
        val saved : LinkedPress = this.linkedPresses.pop()
        saved.slots(saved.sourceSlot) = saved.previousSource
        saved.slots(saved.targetSlot) = saved.previousTarget
        this.releasedGroups.clear()
        this.releasedGroups.putAll(saved.previousPicks)
    }

    def pickPressedGroup(scene : GDSceneGlobals, game : GDGlobals, group : String, button : String) : Boolean = {
        if (!this.pointerDown(button)) {
            return false
        }

        {
            val iterator_N192644 = this.pressedPoints.values().iterator()
            while (iterator_N192644.hasNext()) {
                val start : GPoint = iterator_N192644.next().asInstanceOf[GPoint]
                if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                    return true
                }
            }
        }
        return false
    }

    def pickGroupAt(scene : GDSceneGlobals, game : GDGlobals, group : String, x : Int, y : Int) : Boolean = {
        val objects : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, group, objects)
        if (objects.isEmpty()) {
            this.variables.collect(game, group, objects)
        }
        val rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance()

        {
            var index : Int = objects.size() - 1
            while (index >= 0) {
                val anyType : GDGameLayer = objects.get(index)
                if (((!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName)) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false))) && (!this.releasedGroups.containsKey(group) || (this.releasedGroups.get(group).getZP() < anyType.getZP()))) {
                    this.releasedGroups.put(group, anyType)
                }
                index -= 1
            }
        }
        return this.releasedGroups.containsKey(group)
    }

    def groupPick(group : String) : GDGameLayer = {
        return this.releasedGroups.get(group)
    }

    def endGroupPick(group : String) : Unit = {
        this.releasedGroups.remove(group)
    }

    def deleteGroupPick(group : String) : Boolean = {
        if (!this.releasedGroups.containsKey(group)) {
            return false
        }
        val picked : GDGameLayer = this.releasedGroups.get(group)
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true)
        }
        return true
    }

    def pickAt(layers : BasicArrayList, x : Int, y : Int) : Int = {
        val rectangles : RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        var selected : Int = -1
        var top : Int = Integer.MIN_VALUE

        {
            var i : Int = layers.size() - 1
            while (i >= 0) {
                val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                if (((this.layerVisible(layer.gdObject.gdLayerName) && ((selected < 0) || (layer.getZP() > top))) && !layer.isDestroyed()) && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false))) {
                    selected = i
                    top = layer.getZP()
                }
                i -= 1
            }
        }
        return selected
    }

    def selectedLayers(scene : GDSceneGlobals, name : String, node : Int) : Array[GDGameLayer] = {
        val layers : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, name, layers)
        this.picks(node).restrict(layers)
        return layers.toArray(new Array[GDGameLayer](0))
    }

    def picks(node : Int) : GDInstanceSelection = {
        if (!this.instancePicks.containsKey(Integer.valueOf(node))) {
            this.instancePicks.put(Integer.valueOf(node), new GDInstanceSelection())
        }
        return this.instancePicks.get(Integer.valueOf(node))
    }

    def isPicked(node : Int, layer : GDGameLayer) : Boolean = {
        return this.picks(node).includes(layer)
    }

    def pickedLayer(scene : GDSceneGlobals, name : String, node : Int) : GDGameLayer = {
        val candidates : ArrayList[GDGameLayer] = new ArrayList()
        this.variables.collect(scene, name, candidates)

        {
            val iterator_N195956 = candidates.iterator()
            while (iterator_N195956.hasNext()) {
                val layer : GDGameLayer = iterator_N195956.next().asInstanceOf[GDGameLayer]
                if (this.isPicked(node, layer)) {
                    return layer
                }
            }
        }
        throw new IllegalStateException("No selected instance of " + name)
    }

    def finishFrame() : Unit = {
        this.cancelledDrags.clear()
        this.relativePointer.finishFrame()
        this.nearestByNode.clear()

        {
            val iterator_N196275 = this.instancePicks.values().iterator()
            while (iterator_N196275.hasNext()) {
                val selection : GDInstanceSelection = iterator_N196275.next().asInstanceOf[GDInstanceSelection]
                selection.reset()
            }
        }
        this.touchStarted = false
        this.touchStarts.clear()
        this.touchEnds.clear()
        this.dropped_GDInstructionState.clear()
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

    def setLoopIndex(key : String, index : Int) : Unit = {
        this.eventNumbers.put(key, _root_.java.lang.Double.valueOf(index.toDouble))
    }

    def eventNumber(key : String) : Int = {
        return this.eventNumbers.getOrDefault(key, _root_.java.lang.Double.valueOf(0.0)).intValue()
    }

    def structureNumber(array : String, index : String, key : String) : Int = {
        val path : String = (((array + "[") + this.eventNumber(index)) + "].") + key
        return _root_.java.lang.Double.parseDouble(this.structureStrings.getOrDefault(path, "0")).toInt
    }

    def readText(scene : GDSceneGlobals, game : GDGlobals, expression : String) : String = {
        return new GDInstructionOperands(scene, game).text(expression)
    }

    def readColor(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int = {
        return 0xff000000 | GDRichText.rgb(this.readText(scene, game, expression))
    }

    def readNumber(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int = {
        return this.readDecimal(scene, game, expression).toInt
    }

    def readDecimal(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Double = {
        return new GDInstructionOperands(scene, game).number(expression)
    }

    def repeatExtensionCount(scene : GDSceneGlobals, game : GDGlobals, expression : GDNode, argument : String) : Int = {
        val operands : GDInstructionOperands = new GDInstructionOperands(scene, game)
        val args : Array[Object] = (if (argument.isEmpty()) new Array[Object](1) else Array[Object]("", _root_.java.lang.Double.valueOf(operands.number(argument))))
        expression.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
        return (expression.getReturnValue().asInstanceOf[Number]).intValue()
    }

    def repeatCount(scene : GDSceneGlobals, game : GDGlobals, expression : String) : Int = {
        return new GDInstructionOperands(scene, game).number(expression).toInt
    }

    def sineMotion(layers : BasicArrayList, behavior : String, x : Double, y : Double, horizontal : Double, vertical : Double, speedX : Double, speedY : Double, phaseX : Double, phaseY : Double, elapsed : Long) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N198645 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (layer.isDestroyed() || !this.enabled(layer, behavior)) {
                        scala.util.boundary.break()(using continue_N198645)
                    }
                    if (!this.oscillations.containsKey(layer)) {
                        val initial : Boolean = (x == 0) && (y == 0)
                        this.oscillations.put(layer, Array[Double]((if (initial) layer.gdObject.X().toDouble else x), (if (initial) layer.gdObject.Y().toDouble else y), phaseX, phaseY))
                    }
                    val location : Array[Double] = this.oscillations.get(layer)
                    val left : Int = (if (horizontal == 0) layer.gdObject.X() else Math.round(location(0) + (Math.cos(Math.toRadians(location(2))) * horizontal)).toInt)
                    val top : Int = (if (vertical == 0) layer.gdObject.Y() else Math.round(location(1) + (Math.sin(Math.toRadians(location(3))) * vertical)).toInt)
                    layer.setPosition(left, top, layer.getZP())
                    layer.updateGDObject(0)
                    location(2) = (location(2) + ((speedX * elapsed) * 0.001)) % 360
                    location(3) = (location(3) + ((speedY * elapsed) * 0.001)) % 360
                }
                i += 1
            }
        }
    }

    def attached(child : GDGameLayer, base : GDGameLayer) : Boolean = {
        return (this.attachments.containsKey(child) && (this.attachments.get(child).base eq base)) && !base.isDestroyed()
    }

    def stick(child : GDGameLayer, base : GDGameLayer) : Unit = {
        if (child ne base) {
            this.attachments.put(child, new Attachment(child, base))
        }
    }

    def unstick(child : GDGameLayer) : Unit = {
        this.attachments.remove(child)
    }

    def updateAttachments() : Unit = {
        if (!this.attachments.isEmpty()) {

            {
                val iterator_N202807 = this.attachments.keySet().iterator()
                while (iterator_N202807.hasNext()) {
                    val child : GDGameLayer = iterator_N202807.next().asInstanceOf[GDGameLayer]
                    val attachment : Attachment = this.attachments.get(child)
                    if (!child.isDestroyed() && !attachment.base.isDestroyed()) {
                        attachment.apply(child)
                    }
                }
            }
        }
    }

    def registerPlacementDepth(anyType : GDObject, logicalDepth : Int, zeroDefault : Boolean) : Unit = {
        val layer : String = anyType.gdLayerName
        val offset : Int = anyType.zOrder - logicalDepth
        anyType.placementDepthBase = offset
        this.depthOffsets.put(layer, Integer.valueOf(offset))
        val next : Int = (if (zeroDefault) offset else (if (anyType.zOrder == Integer.MAX_VALUE) Integer.MAX_VALUE else anyType.zOrder + 1))
        if (!this.creationDepths.containsKey(layer) || (next > this.creationDepths.get(layer))) {
            this.creationDepths.put(layer, Integer.valueOf(next))
        }
    }

    def layerDepthOffset(layer : String) : Int = {
        return this.depthOffsets.getOrDefault(layer, Integer.valueOf((if (layer.isEmpty()) 200 else 0)))
    }

    def creationDepth(layer : String) : Int = {
        return this.creationDepths.getOrDefault(layer, Integer.valueOf(this.layerDepthOffset(layer)))
    }

    def sortByY(layer : GDGameLayer) : Unit = {
        val depth : Int = layer.gdObject.placementDepthBase + layer.getYP()
        if (depth != layer.getZP()) {
            layer.gdObject.zOrder = depth
            layer.setPosition(layer.getXP(), layer.getYP(), depth)
            this.updateDepth(layer)
        }
    }

    def updateDepth(layer : GDGameLayer) : Unit = {
        if (!this.initialDepthChecked) {
            this.initialDepthPending = true
        }
        this.layerManager.update(layer)
    }

    // LayerManager.update inserts into a sorted list, so restore its ordering once at the next tick.
    private def initializeDepthOrder() : Unit = {
        val count : Int = this.layerManager.getSize()
        if (count == 0) {
            return
        }
        var previous : Int = Integer.MAX_VALUE

        {
            var i : Int = 0
            while (i < count) {
                if (this.layerManager.getLayerAt(i).isInstanceOf[AllBinaryLayer]) {
                    val item : AllBinaryLayer = this.layerManager.getLayerAt(i).asInstanceOf[AllBinaryLayer]
                    if (item.getZP() > previous) {
                        this.layerManager.update(item)
                    } else {
                        previous = item.getZP()
                    }
                }
                i += 1
            }
        }
        this.initialDepthChecked = true
        this.initialDepthPending = false
    }

    def update(scene : GDSceneGlobals) : Unit = {
        if (!this.shadows.isEmpty()) {
            val trails : Iterator[GDShadowClones] = this.shadows.values().iterator()

            {
                while (trails.hasNext()) {
                    if (trails.next().expired()) {
                        trails.remove()
                    }
                }
            }
        }
        if (this.initialDepthPending) {
            this.initializeDepthOrder()
        }
        this.resumeDueCalls()
        this.tweens.update(this.sceneMillis)
        this.finishDragReturns()
        val now : Long = System.currentTimeMillis()

        {
            var i : Int = this.fades.size() - 1
            while (i >= 0) {
                if (this.fades.get(i).step(now)) {
                    this.fades.remove(i)
                }
                i -= 1
            }
        }
        var response : Response = null

        {
            while (({ response = this.responses.poll(); response }) != null) {
                if (response.generation == this.generation) {
                    this.variables.set(scene, response.destination, response.body)

                    {
                        val array_N205659 = response.continuation
                        var index_N205659 : Int = 0
                        while (index_N205659 < array_N205659.length) {
                            val action : GDNode = array_N205659(index_N205659)
                            index_N205659 += 1
                            action.process()
                        }
                    }
                }
            }
        }
    }

    def channel(game : GDGlobals, index : Int, action : String, volume : Int, seconds : Double) : Unit = {
        if ("FadeMusicVolume".equals(action) || "FadeSoundVolume".equals(action)) {
            val channels : HashMap[Integer, ? <: GDGlobals#Channel] = (if ("FadeSoundVolume".equals(action)) game.soundChannels else game.musicChannels)
            if (!channels.containsKey(Integer.valueOf(index))) {
                return
            }

            {
                var j : Int = this.fades.size() - 1
                while (j >= 0) {
                    val current : Fade = this.fades.get(j)
                    if ((current.channels eq channels) && (current.index == index)) {
                        this.fades.remove(j)
                    }
                    j -= 1
                }
            }
            val fade : Fade = new Fade(channels, index, volume, (seconds * 1000).toLong)
            if (!fade.step(System.currentTimeMillis())) {
                this.fades.add(fade)
            }
            return
        }
        val music : Boolean = "PauseMusicChannel".equals(action) || "ResumeMusicChannel".equals(action)
        val sound : GDGlobals#Channel = ((if (music) game.musicChannels else game.soundChannels)).get(Integer.valueOf(index))
        if (sound == null) {
            return
        }
        if ("PauseSoundCanal".equals(action) || "PauseMusicChannel".equals(action)) {
            if (!sound.paused) {
                sound.player.stop()
                sound.paused = true
            }
        } else if (sound.paused) {
            val pausedAt : Long = sound.player.getMediaTime()
            if (pausedAt > 0) {
                // A resume must not be throttled like a new, rapidly repeated sound.
                sound.player.setMediaTime(pausedAt)
                sound.player.getPlayerP().start()
            } else {
                sound.player.start()
            }
            sound.paused = false
        }
    }

    def effects(layer : GDGameLayer) : HashMap[String, String] = {
        if (!this.effects_GDInstructionState.containsKey(layer)) {
            this.effects_GDInstructionState.put(layer, new HashMap[String, String]())
        }
        return this.effects_GDInstructionState.get(layer)
    }

    def deleteStorage(name : String, client : AbeClientInformationInterface) : Unit = {
        val storageFile : JSONPersistance = new JSONPersistance(name)
        // BasicPersitance.deleteAll uses the record IDs collected by this instance.
        storageFile.loadAll(client)
        storageFile.deleteAll(client)
        this.unloadStorage(name)
    }

    def unloadStorage(name : String) : Unit = {
        this.storage.remove(name)
    }

    def storeValue(name : String, record : JSONObject, path : String, value : Object, client : AbeClientInformationInterface) : Unit = {
        var parent : JSONObject = record
        var begin : Int = 0
        var slash : Int = path.indexOf('/')

        {
            while (slash >= 0) {
                val key : String = path.substring(begin, slash)
                if (!parent.has(key)) {
                    parent.put(key, new JSONObject())
                }
                parent = parent.getJSONObject(key)
                begin = slash + 1
                slash = path.indexOf('/', begin)
            }
        }
        val key : String = path.substring(begin)
        if (parent.has(key) && !(parent.get(key).isInstanceOf[JSONObject])) {
            // Retain the legacy flat record shape when updating an existing field.
            parent.put(key, value)
        } else {
            if (!parent.has(key)) {
                parent.put(key, new JSONObject())
            }
            parent.getJSONObject(key).put("value", value)
        }
        new JSONPersistance(name).save(client, record.toString())
        this.refreshStorage(name, record)
    }

    def refreshStorage(name : String, record : JSONObject) : Unit = {
        if (this.storage.containsKey(name)) {
            this.storage.put(name, record)
        }
    }

    def load(name : String, client : AbeClientInformationInterface, cache : Boolean) : JSONObject = {
        if (!cache && this.storage.containsKey(name)) {
            return this.storage.get(name)
        }
        val persistence : JSONPersistance = new JSONPersistance(name)
        persistence.loadAll(client)
        val json : String = persistence.getJSONAsString()
        val result : JSONObject = (if (json.isEmpty()) new JSONObject() else new JSONTokener(json).nextValue().asInstanceOf[JSONObject])
        if (cache) {
            this.storage.put(name, result)
        }
        return result
    }

    def request(url : String, body : String, method : String, contentType : String, result : String, error : String, continuation : Array[GDNode]) : Unit = {
        val token : Int = this.generation
        val worker : Thread = new Thread(new Runnable {
                override def run() : Unit = {
                    try {
                        val connection : HttpURLConnection = new URL(url).openConnection().asInstanceOf[HttpURLConnection]
                        try {
                            connection.setConnectTimeout(10000)
                            connection.setReadTimeout(15000)
                            connection.setRequestMethod((if (method.length() == 0) "GET" else method))
                            connection.setRequestProperty("Content-Type", (if (contentType.length() == 0) "application/x-www-form-urlencoded" else contentType))
                            if ((body.length() != 0) && !"GET".equalsIgnoreCase(connection.getRequestMethod())) {
                                connection.setDoOutput(true)
                                val output : OutputStream = connection.getOutputStream()
                                try {
                                    output.write(body.getBytes("UTF-8"))
                                } finally {
                                    output.close()
                                }
                            }
                            val input : InputStream = connection.getInputStream()
                            try {
                                val data : ByteArrayOutputStream = new ByteArrayOutputStream()
                                val buffer : Array[Byte] = new Array[Byte](4096)
                                var length : Int = 0

                                {
                                    while (({ length = input.read(buffer); length }) != -1) {
                                        data.write(buffer, 0, length)
                                    }
                                }
                                GDInstructionState.this.responses.add(new Response(token, result, data.toString("UTF-8"), continuation))
                            } finally {
                                input.close()
                            }
                        } finally {
                            connection.disconnect()
                        }
                    } catch {
                        case problem : Exception => {
                            GDInstructionState.this.responses.add(new Response(token, error, problem.toString(), continuation))
                        }
                    }
                }

            }, "GD request")
        worker.setDaemon(true)
        worker.start()
    }

}

object GDInstructionState {
    // The SwipeGesture extension tracks a single left button or touch in scene time.
    final class Swipe {

        var enabled : Boolean = scala.compiletime.uninitialized

        var active : Boolean = scala.compiletime.uninitialized

        var pointer : Int = scala.compiletime.uninitialized

        var start : Long = scala.compiletime.uninitialized

        var end : Long = scala.compiletime.uninitialized

        var endFrame : Long = -1

        var x : Int = scala.compiletime.uninitialized

        var y : Int = scala.compiletime.uninitialized

        var lastX : Int = scala.compiletime.uninitialized

        var lastY : Int = scala.compiletime.uninitialized

        var layer : String = ""

        def begin(pointer : Int, point : GPoint, now : Long) : Unit = {
            if (!this.enabled || this.active) {
                return
            }
            this.active = true
            this.pointer = pointer
            this.start = now
            this.x = point.getX()
            this.y = point.getY()
            this.lastX = this.x
            this.lastY = this.y
        }

        def move(pointer : Int, point : GPoint, ended : Boolean, now : Long, frame : Long) : Unit = {
            if (!this.active || (pointer != this.pointer)) {
                return
            }
            this.lastX = point.getX()
            this.lastY = point.getY()
            if (ended) {
                this.active = false
                this.end = now
                this.endFrame = frame
            }
        }

        def measure(expression : String) : Double = {
            val dx : Int = this.lastX - this.x
            val dy : Int = this.lastY - this.y
            val length : Double = Math.ceil(Math.hypot(dx, dy))
            expression.substring(expression.lastIndexOf(':') + 1).replace("this.gdUtil.", "").replace("()", "") match {
                case "StartPointX" => {
                    return this.x
                }
                case "StartPointY" => {
                    return this.y
                }
                case "EndPointX" => {
                    return this.lastX
                }
                case "EndPointY" => {
                    return this.lastY
                }
                case "DirectionX" => {
                    return dx
                }
                case "DirectionY" => {
                    return dy
                }
                case "DirectionNormX" => {
                    return (if (length == 0) 0 else dx / length)
                }
                case "DirectionNormY" => {
                    return (if (length == 0) 0 else dy / length)
                }
                case "Length" => {
                    return length
                }
                case "Angle" => {
                    return Math.toDegrees(Math.atan2(dy, dx))
                }
                case _ => {
                    throw new IllegalArgumentException(expression)
                }
            }
            throw new IllegalStateException()
        }

        def average(diagonal : Boolean) : String = {
            val index : Int = Math.floorMod(Math.floor((this.measure("Angle") / ((if (diagonal) 45 else 90))) + 0.5).toInt, (if (diagonal) 8 else 4))
            return (if (diagonal) Array[String]("RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT")(index) else Array[String]("RIGHT", "DOWN", "LEFT", "UP")(index))
        }

        def value(function : String, now : Long) : Double = {
            val dx : Int = this.lastX - this.x
            val dy : Int = this.lastY - this.y
            function.substring(function.lastIndexOf(':') + 1).replace("this.gdUtil.", "") match {
                case "StartX" => {
                    return this.x
                }
                case "StartY" => {
                    return this.y
                }
                case "EndX" => {
                    return (if (this.active) 0 else this.lastX)
                }
                case "EndY" => {
                    return (if (this.active) 0 else this.lastY)
                }
                case "DistanceX" => {
                    return Math.abs(dx)
                }
                case "DistanceY" => {
                    return Math.abs(dy)
                }
                case "Distance" => {
                    return Math.sqrt((dx.toDouble * dx) + (dy.toDouble * dy))
                }
                case "Angle" => {
                    return Math.toDegrees(Math.atan2(dy, dx))
                }
                case "Duration" => {
                    return (((if (this.active) now else this.end)) - this.start) * 0.001
                }
                case _ => {
                    throw new IllegalArgumentException(function)
                }
            }
            throw new IllegalStateException()
        }

        def direction(expected : String) : Boolean = {
            val dx : Int = this.lastX - this.x
            val dy : Int = this.lastY - this.y
            return expected.equals((if (Math.abs(dx) > Math.abs(dy)) ((if (dx < 0) "Left" else "Right")) else ((if (dy < 0) "Up" else "Down"))))
        }

    }

    private def insideChoice(layer : GDGameLayer, point : GPoint, bounds : Array[Int], start : Int) : Boolean = {
        val x : Int = (point.getX() - layer.getXP()) * bounds(0)
        val y : Int = (point.getY() - layer.getYP()) * bounds(1)
        val width : Int = layer.gdObject.width
        val height : Int = layer.gdObject.height
        return (((x >= (bounds(start) * width)) && (x < ((bounds(start) + bounds(start + 2)) * width))) && (y >= (bounds(start + 1) * height))) && (y < ((bounds(start + 1) + bounds(start + 3)) * height))
    }

    final class Orbit {

        var quantity : Double = scala.compiletime.uninitialized

        var speed : Double = scala.compiletime.uninitialized

        var radiusX : Double = scala.compiletime.uninitialized

        var radiusY : Double = scala.compiletime.uninitialized

        var spin : Double = scala.compiletime.uninitialized

        var angle : Double = scala.compiletime.uninitialized

        var depth : Int = scala.compiletime.uninitialized

        var fillGap : Boolean = scala.compiletime.uninitialized

        val offsets : WeakHashMap[GDGameLayer, _root_.java.lang.Double] = new WeakHashMap()

        def animate(state : GDInstructionState, center : GDGameLayer, factory : GDExtensionObjectList, seconds : Double) : Unit = {
            val children : ArrayList[GDGameLayer] = new ArrayList()

            {
                var index : Int = 0
                while (index < factory.instances.size()) {
                    val child : GDGameLayer = factory.instances.get(index).asInstanceOf[GDGameLayer]
                    if (!child.isDestroyed() && center.linkedGDGameLayerList.contains(child)) {
                        children.add(child)
                    }
                    index += 1
                }
            }
            val count : Int = Math.max(0, this.quantity.toInt)
            val changed : Boolean = count != children.size()

            {
                while (children.size() > count) {
                    val removed : GDGameLayer = children.remove(children.size() - 1)
                    center.linkedGDGameLayerList.remove(removed)
                    removed.linkedGDGameLayerList.remove(center)
                    this.offsets.remove(removed)
                    removed.setDestroyed(true)
                }
            }

            {
                while (children.size() < count) {
                    val child : GDGameLayer = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName)
                    center.linkedGDGameLayerList.add(child)
                    child.linkedGDGameLayerList.add(center)
                    children.add(child)
                }
            }
            this.angle = (this.angle + (this.speed * seconds)) % 360

            {
                var index : Int = 0
                while (index < count) {
                    val child : GDGameLayer = children.get(index)
                    if (!this.offsets.containsKey(child) || (changed && this.fillGap)) {
                        this.offsets.put(child, _root_.java.lang.Double.valueOf((360.0 * (index + 1)) / count))
                    }
                    val radians : Double = Math.toRadians(this.angle + this.offsets.get(child))
                    val x : Int = center.getXP() + Math.round(((center.gdObject.width - child.gdObject.width) * 0.5) + (this.radiusX * Math.cos(radians))).toInt
                    val y : Int = center.getYP() + Math.round(((center.gdObject.height - child.gdObject.height) * 0.5) + (this.radiusY * Math.sin(radians))).toInt
                    val z : Int = center.getZP() + this.depth
                    val reorder : Boolean = child.getZP() != z
                    child.setPosition(x, y, z)
                    child.gdObject.zOrder = z
                    child.updateGDObject(0)
                    if (reorder) {
                        state.updateDepth(child)
                    }
                    if (this.spin != 0) {
                        state.eventForces.rotate(child, this.spin * seconds)
                    }
                    index += 1
                }
            }
        }

    }

    final class Drag(param_layer : GDGameLayer, param_behavior : String, param_x : Int, param_y : Int) {

        var layer : GDGameLayer = scala.compiletime.uninitialized

        var behavior : String = scala.compiletime.uninitialized

        var offsetX : Int = scala.compiletime.uninitialized

        var offsetY : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val behavior : String = param_behavior
            val x : Int = param_x
            val y : Int = param_y
            this.layer = layer
            this.behavior = behavior
            this.offsetX = x - layer.getXP()
            this.offsetY = y - layer.getYP()
        }

    }

    private val RETURN_TWEEN : String = "__CancellableDraggable"

    final class DragOrigin(param_layer : GDGameLayer, param_behavior : String) {

        var anyType : GDObject = scala.compiletime.uninitialized

        var behavior : String = scala.compiletime.uninitialized

        var x : Int = scala.compiletime.uninitialized

        var y : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val behavior : String = param_behavior
            this.anyType = layer.gdObject
            this.behavior = behavior
            this.x = layer.getXP()
            this.y = layer.getYP()
        }

    }

    class OrientationSource {

        def update(state : GDInstructionState, listening : Boolean) : Unit = {
        }

    }

    @volatile
    var orientationSource : OrientationSource = new OrientationSource()

    final class ObjectTimer(param_now : Long) {

        var start : Long = scala.compiletime.uninitialized

        var pausedAt : Long = -1

        //Constructor
        {
            val now : Long = param_now
            this.start = now
        }

        def elapsed(now : Long) : Long = {
            return ((if (this.pausedAt < 0) now else this.pausedAt)) - this.start
        }

    }

    final class DeferredCall(param_due : Long, param_action : Runnable) {

        var due : Long = scala.compiletime.uninitialized

        var action : Runnable = scala.compiletime.uninitialized

        //Constructor
        {
            val due : Long = param_due
            val action : Runnable = param_action
            this.due = due
            this.action = action
        }

    }

    val NO_PHYSICS_POINTER : Int = Integer.MIN_VALUE

    private def followAxis(current : Double, desired : Double, rate : Double, elapsed : Long) : Double = {
        val speed : Double = Math.max(0, Math.min(1, rate))
        return desired + ((current - desired) * Math.pow(1 - speed, elapsed * 0.001))
    }

    final class LinkedPress private[GDInstructionState](param_slots : Array[GDGameLayer], param_sourceSlot : Int, param_targetSlot : Int, param_picks : HashMap[String, GDGameLayer]) {

        private[GDInstructionState] var slots : Array[GDGameLayer] = scala.compiletime.uninitialized

        private[GDInstructionState] var sourceSlot : Int = scala.compiletime.uninitialized

        private[GDInstructionState] var targetSlot : Int = scala.compiletime.uninitialized

        private[GDInstructionState] var previousSource : GDGameLayer = scala.compiletime.uninitialized

        private[GDInstructionState] var previousTarget : GDGameLayer = scala.compiletime.uninitialized

        private[GDInstructionState] var previousPicks : HashMap[String, GDGameLayer] = scala.compiletime.uninitialized

        //Constructor
        {
            val slots : Array[GDGameLayer] = param_slots
            val sourceSlot : Int = param_sourceSlot
            val targetSlot : Int = param_targetSlot
            val picks : HashMap[String, GDGameLayer] = param_picks
            this.slots = slots
            this.sourceSlot = sourceSlot
            this.targetSlot = targetSlot
            this.previousSource = slots(sourceSlot)
            this.previousTarget = slots(targetSlot)
            this.previousPicks = new HashMap(picks)
        }

    }

    final class Attachment(param_child : GDGameLayer, param_base : GDGameLayer) {

        var base : GDGameLayer = scala.compiletime.uninitialized

        var dx : Int = scala.compiletime.uninitialized

        var dy : Int = scala.compiletime.uninitialized

        var start : Int = scala.compiletime.uninitialized

        var offset : Int = scala.compiletime.uninitialized

        var baseX : Float = scala.compiletime.uninitialized

        var baseY : Float = scala.compiletime.uninitialized

        var lastX : Float = scala.compiletime.uninitialized

        var lastY : Float = scala.compiletime.uninitialized

        //Constructor
        {
            val child : GDGameLayer = param_child
            val base : GDGameLayer = param_base
            this.base = base
            this.start = base.gdObject.Angle()
            this.baseX = Math.max(0.0001f, Math.abs(base.gdObject.scaleX))
            this.baseY = Math.max(0.0001f, Math.abs(base.gdObject.scaleY))
            this.lastX = this.baseX
            this.lastY = this.baseY
            this.offset = child.gdObject.Angle() - this.start
            this.dx = child.gdObject.CenterX() - base.gdObject.CenterX()
            this.dy = child.gdObject.CenterY() - base.gdObject.CenterY()
        }

        def apply(child : GDGameLayer) : Unit = {
            val angle : Int = this.base.gdObject.Angle()
            val radians : Double = Math.toRadians(angle - this.start)
            val cos : Double = Math.cos(radians)
            val sin : Double = Math.sin(radians)
            val sx : Float = Math.max(0.0001f, Math.abs(this.base.gdObject.scaleX))
            val sy : Float = Math.max(0.0001f, Math.abs(this.base.gdObject.scaleY))
            val dx : Double = (this.dx * sx) / this.baseX
            val dy : Double = (this.dy * sy) / this.baseY
            if ((sx != this.lastX) || (sy != this.lastY)) {
                child.gdObject.scaleX *= sx / this.lastX
                child.gdObject.scaleY *= sy / this.lastY
                child.updateSize()
                this.lastX = sx
                this.lastY = sy
            }
            child.setPosition((this.base.gdObject.CenterX() + Math.round((dx * cos) - (dy * sin)).toInt) - (child.gdObject.width / 2), (this.base.gdObject.CenterY() + Math.round((dx * sin) + (dy * cos)).toInt) - (child.gdObject.height / 2), child.getZP())
            child.gdObject.setAngle((angle + this.offset).toShort, child)
            child.updateGDObject(0)
        }

    }

    final class Fade(param_channels : HashMap[Integer, ? <: GDGlobals#Channel], param_index : Int, param_target : Int, param_duration : Long) {

        private[GDInstructionState] var channels : HashMap[Integer, ? <: GDGlobals#Channel] = scala.compiletime.uninitialized

        private[GDInstructionState] var index : Int = scala.compiletime.uninitialized

        private[GDInstructionState] var channel : GDGlobals#Channel = scala.compiletime.uninitialized

        private[GDInstructionState] var initial : Int = scala.compiletime.uninitialized

        private[GDInstructionState] var target : Int = scala.compiletime.uninitialized

        private[GDInstructionState] val start : Long = System.currentTimeMillis()

        private[GDInstructionState] var duration : Long = scala.compiletime.uninitialized

        //Constructor
        {
            val channels : HashMap[Integer, ? <: GDGlobals#Channel] = param_channels
            val index : Int = param_index
            val target : Int = param_target
            val duration : Long = param_duration
            this.channels = channels
            this.index = index
            this.channel = channels.get(Integer.valueOf(index))
            this.initial = this.channel.volume
            this.target = Math.max(0, Math.min(100, target))
            this.duration = duration
        }

        def step(now : Long) : Boolean = {
            if (this.channels.get(Integer.valueOf(this.index)) ne this.channel) {
                return true
            }
            val ratio : Double = (if (this.duration <= 0) 1 else Math.min(1, Math.max(0, now - this.start) / this.duration.toDouble))
            val volume : Int = Math.round(this.initial + ((this.target - this.initial) * ratio)).toInt
            this.channel.setVolume(volume)
            this.channel.volumeFraction = 0
            return ratio >= 1
        }

    }

    final class Response(param_generation : Int, param_destination : String, param_body : String, param_continuation : Array[GDNode]) {

        var generation : Int = scala.compiletime.uninitialized

        var destination : String = scala.compiletime.uninitialized

        var body : String = scala.compiletime.uninitialized

        var continuation : Array[GDNode] = scala.compiletime.uninitialized

        //Constructor
        {
            val generation : Int = param_generation
            val destination : String = param_destination
            val body : String = param_body
            val continuation : Array[GDNode] = param_continuation
            this.continuation = continuation
            this.generation = generation
            this.destination = destination
            this.body = body
        }

    }

}


