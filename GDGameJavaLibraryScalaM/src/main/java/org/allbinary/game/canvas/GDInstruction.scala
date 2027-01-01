/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.lang.reflect.Field
import _root_.java.lang.reflect.Modifier
import _root_.org.allbinary.game.configuration.persistance.GDStructure
import _root_.java.util.HashMap
import _root_.java.util.IdentityHashMap
import _root_.java.util.Map
import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.AllBinaryGameLayerManager
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDMarchingField
import _root_.org.allbinary.game.layer.GDRectanglePath
import _root_.org.allbinary.game.layer.GDStrokeSurface
import _root_.org.allbinary.game.layer.GDWorldImage
import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.game.layer.GDRenderView
import _root_.org.allbinary.game.layer.GDChatBubble
import _root_.org.allbinary.game.layer.GDRichText
import _root_.org.allbinary.game.layer.GDPrimitiveDrawing
import _root_.org.allbinary.game.layer.SoftJoystickInterface
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.game.layout.GDScreenshot
import _root_.org.allbinary.game.layout.GDPointer
import _root_.org.allbinary.game.layout.GDConfig
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.input.motion.button.TouchScreenFactory
import _root_.org.allbinary.input.motion.button.TouchScreenTypesFactory
import _root_.org.allbinary.graphics.color.BasicColorUtil
import _root_.org.allbinary.graphics.color.SmallBasicColorCacheFactory
import _root_.org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.json.me.JSONArray
import _root_.org.json.me.JSONObject

/** One generated instruction. Parameter indices follow the original JSON, including code-only slots. */
final class GDInstruction(param_scene : GDSceneGlobals, param_game : GDGlobals, param_channels : Array[BasicArrayList], param_type : String, param_inverted : Boolean, param_parameters : Array[String]) extends GDInstructionOperands(param_scene, param_game) {
    import _root_.org.allbinary.game.canvas.GDInstruction.{*}

    private var `type` : String = scala.compiletime.uninitialized

    private var parameters : Array[String] = scala.compiletime.uninitialized

    private var inverted : Boolean = scala.compiletime.uninitialized

    private var channels : Array[BasicArrayList] = scala.compiletime.uninitialized

    private var seenSubmissions : Int = scala.compiletime.uninitialized

    private val creationBindings : ArrayList[GDExtensionObjectList] = new ArrayList()

    private var orbitDefaults : GDInstructionState.Orbit = GDInstruction.NO_ORBIT

    private val namedObjects : HashMap[String, GDExtensionObjectList] = new HashMap()

    private val dungeonImages : HashMap[String, String] = new HashMap()

    private val sliceImages : HashMap[String, String] = new HashMap()

    private var recolorImages : Array[Array[GDWorldImage]] = GDInstruction.NO_RECOLOR_IMAGES

    private var recolorNames : Array[Array[String]] = GDInstruction.NO_RECOLOR_NAMES

    private var targetCollision : Int = -1

    private var maskAnchorX : Double = scala.compiletime.uninitialized

    private var maskAnchorY : Double = scala.compiletime.uninitialized

    private var collisionContext : Array[GDGameLayer] = GDInstruction.NO_PICK

    private var createSource : Array[GDGameLayer] = GDInstruction.NO_PICK

    private var collisionActionOffset : Int = -1

    private var choiceBounds : Array[Int] = new Array[Int](0)

    private var choiceName : String = ""

    private var selectionBoxes : Array[GDExtensionObjectList] = new Array[GDExtensionObjectList](0)

    private var boxColor : Int = scala.compiletime.uninitialized

    private var drawingStyle : Boolean = scala.compiletime.uninitialized

    private var roomView : Boolean = scala.compiletime.uninitialized

    private var initialMotionSetting : Double = scala.compiletime.uninitialized

    private var floodTiles : Array[GDExtensionObjectList] = new Array[GDExtensionObjectList](0)

    private var bubble : GDChatBubble = GDChatBubble.NONE

    private var bubbleText : Array[GDExtensionObjectList] = new Array[GDExtensionObjectList](0)

    private var bubbleInitial : Array[String] = new Array[String](0)

    private var resultNode : Int = -1

    private var saveBindings : GDSceneSave.Definition = GDInstruction.NO_SAVE_BINDINGS

    private var sceneConditionArguments : Int = -1

    private var noticeDistance : Double = scala.compiletime.uninitialized

    private var noticeSeconds : Double = scala.compiletime.uninitialized

    private var directoryResult : String = ""

    private var testerControls : Array[Array[String]] = GDInstruction.NO_TESTER_CONTROLS

    private var testerWidth : Int = scala.compiletime.uninitialized

    private var testerHeight : Int = scala.compiletime.uninitialized

    private var testerSceneWidth : Int = scala.compiletime.uninitialized

    private var testerSceneHeight : Int = scala.compiletime.uninitialized

    private var absorptionSource : Int = -1

    private var absorptionTarget : Int = -1

    private val numberFilters : ArrayList[Array[String]] = new ArrayList()

    private val stringFilters : ArrayList[Array[String]] = new ArrayList()

    private val captionFilters : ArrayList[Array[String]] = new ArrayList()

    private val behaviorExpressions : HashMap[String, GDNode] = new HashMap()

    private var behaviorAction : Boolean = scala.compiletime.uninitialized

    private var behaviorDefaults : Array[String] = GDInstruction.NO_DEFAULTS

    private var accumulatedForce : Boolean = scala.compiletime.uninitialized

    private var healthDefaults : Array[Array[String]] = GDInstruction.NO_HEALTH_DEFAULTS

    private var swipeSeconds : Double = scala.compiletime.uninitialized

    private var swipeDistance : Double = scala.compiletime.uninitialized

    private var pointerFilter : Boolean = scala.compiletime.uninitialized

    private var buttonFilter : String = ""

    private var buttonInverted : Boolean = scala.compiletime.uninitialized

    private var originX : Double = scala.compiletime.uninitialized

    private var originY : Double = scala.compiletime.uninitialized

    private var objectSlot : Int = -1

    private var createdOrbitTarget : Boolean = scala.compiletime.uninitialized

    private var fieldCellWidth : Int = scala.compiletime.uninitialized

    private var fieldCellHeight : Int = scala.compiletime.uninitialized

    private var newestStackMember : Boolean = scala.compiletime.uninitialized

    private var platformCollisionSelection : Boolean = scala.compiletime.uninitialized

    private var collisionSlot : Int = -1

    private var iteratedCollisionTarget : Boolean = scala.compiletime.uninitialized

    private var pairSelection : Boolean = scala.compiletime.uninitialized

    private var movingPair : Boolean = scala.compiletime.uninitialized

    private var pairFrame : Long = -1

    private var previousPairX : Int = scala.compiletime.uninitialized

    private var previousPairY : Int = scala.compiletime.uninitialized

    private var unlinkOnDelete : Boolean = scala.compiletime.uninitialized

    private var cameraPointer : Int = -1

    private var previousPointerX : Int = scala.compiletime.uninitialized

    private var previousPointerY : Int = scala.compiletime.uninitialized

    private var distanceTargets : Boolean = scala.compiletime.uninitialized

    private val spawnTarget : Array[GDExtensionObjectList] = new Array[GDExtensionObjectList](1)

    private var rayMasks : Array[RayMask] = GDInstruction.NO_MASKS

    //Constructor
    {
        val scene : GDSceneGlobals = param_scene
        val game : GDGlobals = param_game
        val channels : Array[BasicArrayList] = param_channels
        val `type` : String = param_type
        val inverted : Boolean = param_inverted
        val parameters : Array[String] = param_parameters
        this.`type` = `type`
        if ((((("DialogueTree::KeyPressed".equals(`type`) || "DialogueTree::KeyReleased".equals(`type`)) || "KeyFromTextPressed".equals(`type`)) || "KeyFromTextReleased".equals(`type`)) || "AnyKeyPressed".equals(`type`)) || "AnyKeyReleased".equals(`type`)) {
            GDGameInputProcessor.registerLetterInput(scene)
        }
        this.inverted = inverted
        this.channels = channels
        this.parameters = parameters
    }

    /** True once for each time Enter was pressed in the text input. */
    private def isSubmitted(layer : GDGameLayer) : Boolean = {
        val submissions : Int = GDTextInputFocus.getInstance().submissions(layer)
        val submitted : Boolean = submissions > this.seenSubmissions
        this.seenSubmissions = submissions
        return submitted
    }

    def withDungeonObject(name : String, image : String, binding : GDExtensionObjectList) : GDInstruction = {
        this.dungeonImages.put(name, image)
        return this.withNamedObject(name, binding)
    }

    def withRecolorFrames(names : Array[Array[String]]) : GDInstruction = {
        this.recolorNames = names
        return this
    }

    private def recolor(layer : GDGameLayer) : Unit = {
        if (this.recolorImages.length == 0) {
            if (this.recolorNames.length == 0) {
                throw new IllegalStateException("Missing Recolorizer frames " + layer.gdObject.name)
            }
            val images : Array[Array[GDWorldImage]] = new Array[Array[GDWorldImage]](this.recolorNames.length)

            {
                var i : Int = 0
                while (i < this.recolorNames.length) {
                    val names : Array[String] = this.recolorNames(i)
                    if (names.length == 0) {
                        throw new IllegalStateException("Empty Recolorizer animation " + i)
                    }
                    images(i) = new Array[GDWorldImage](names.length)

                    {
                        var j : Int = 0
                        while (j < names.length) {
                            images(i)(j) = this.state.worldImage(names(j))(0)
                            j += 1
                        }
                    }
                    i += 1
                }
            }
            this.recolorImages = images
        }
        val from : Int = GDInstruction.tintColor(this.s(2))
        val to : Int = (if (this.p(3).contains("RandomColor::")) this.util.Random(0xffffff) else GDInstruction.tintColor(this.s(3)))
        layer.recolorizer = new GDRecolorizer(layer.recolorizer, this.recolorImages, new GDRecolorizer.Rule(from, to, this.n(4), this.n(5), this.n(6)))
    }

    def withSliceSource(name : String, resource : String) : GDInstruction = {
        this.sliceImages.put(name, resource)
        return this
    }

    private def sliceObjects(picked : Array[GDGameLayer]) : Boolean = {
        val factory : GDExtensionObjectList = this.namedObjects.get(this.p(2))
        if (factory == null) {
            return false
        }
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val source : GDGameLayer = this.sourceLayer(this.selection)
        if ((source == null) || !source.isVisible()) {
            return false
        }
        val path : String = this.sliceImages.get(source.gdObject.name)
        if ((path == null) || path.isEmpty()) {
            return false
        }
        val image : Image = GDWorldImage.load(path)
        val width : Int = source.gdObject.width
        val height : Int = source.gdObject.height
        val columns : Int = Math.max(1, this.n(3).toInt)
        val rows : Int = Math.max(1, this.n((if (this.p(6).isEmpty()) 4 else 6)).toInt)
        val dx : Int = Math.max(1, Math.round(width.toFloat / columns))
        val dy : Int = Math.max(1, Math.round(height.toFloat / rows))
        val pixels : Array[Int] = new Array[Int](image.getWidth() * image.getHeight())
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
        // Draw the sampled colour at the fragment's physical dimensions, even for a one-pixel template.
        val surface : Array[GDWorldImage] = Array[GDWorldImage](new GDWorldImage(Image.createRGBImage(Array[Int](0xffffffff), 1, 1, true)))
        var created : Boolean = false

        {
            var y : Int = 0
            while (y < height) {
                val h : Int = Math.min(height - y, dy)
                val scan : Int = (((y + (h / 2)) * image.getHeight()) / height) * image.getWidth()

                {
                    var x : Int = 0
                    while (x < width) {
                        scala.util.boundary { (continue_N111588 : scala.util.boundary.Label[Unit]) ?=>
                            val w : Int = Math.min(width - x, dx)
                            val pixel : Int = pixels(scan + (((x + (w / 2)) * image.getWidth()) / width))
                            if ((pixel >>> 24) == 0) {
                                scala.util.boundary.break()(using continue_N111588)
                            }
                            val part : GDGameLayer = factory.create(this.state, source.gdObject.X() + x, source.gdObject.Y() + y, source.gdObject.gdLayerName)
                            part.gdObject.updateSize(w, h)
                            part.updateSize()
                            part.worldImage = surface
                            part.gdObject.basicColor = this.util.createTint(pixel)
                            part.setBasicColor(part.gdObject.basicColor)
                            part.linkedGDGameLayerList.add(source)
                            source.linkedGDGameLayerList.add(part)
                            this.pick(picked, part)
                            created = true
                        }
                        x += dx
                    }
                }
                y += dy
            }
        }
        return created
    }

    def withNamedObject(name : String, binding : GDExtensionObjectList) : GDInstruction = {
        this.namedObjects.put(name, binding)
        return this
    }

    def withMaskAnchor(x : Double, y : Double) : GDInstruction = {
        this.maskAnchorX = x
        this.maskAnchorY = y
        return this
    }

    def withCreateSource(context : Array[GDGameLayer]) : GDInstruction = {
        this.createSource = context
        return this
    }

    def withCollisionActionContext(context : Array[GDGameLayer], secondOffset : Int) : GDInstruction = {
        this.collisionContext = context
        this.collisionActionOffset = secondOffset
        return this
    }

    def withCollisionTargets(node : Int, context : Array[GDGameLayer]) : GDInstruction = {
        this.targetCollision = node
        this.collisionContext = context
        return this
    }

    def withChoices(name : String, bounds : Array[Int]) : GDInstruction = {
        this.choiceName = name
        this.choiceBounds = bounds
        return this
    }

    def withDrawingStyle() : GDInstruction = {
        this.drawingStyle = true
        return this
    }

    def withSelectionBox(binding : GDExtensionObjectList, color : Int) : GDInstruction = {
        this.selectionBoxes = Array[GDExtensionObjectList](binding)
        this.boxColor = color
        return this
    }

    private def gridCell() : Boolean = {
        val snap : Boolean = this.`type`.equals("TileMapTools::SnapOnTile")
        val remove : Boolean = this.`type`.equals("TileMapTools::RemoveTileAtObject")
        val cursorIndex : Int = (if (snap || remove) 1 else 3)
        this.collect(this.p(cursorIndex), this.selection)
        val maps : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(cursorIndex + 1), maps)
        if (maps.isEmpty() || this.selection.isEmpty()) {
            return false
        }
        val map : GDGameLayer = maps.get(0)
        val cursor : GDGameLayer = this.sourceLayer(this.selection)
        val cell : Int = map.grid.at(map, cursor)
        if (snap) {
            map.grid.snap(map, cursor, cell)
        } else if (remove) {
            map.grid.set(map, cell, -1)
        } else if (this.`type`.equals("TileMapTools::TileIdAtObject")) {
            return this.inverted != ((cell >= 0) && this.matches(map.grid.id(cell), 1))
        } else {
            map.grid.set(map, cell, this.adjusted(map.grid.id(cell), 1).toInt)
        }
        return true
    }

    def withMotionSetting(initial : Double) : GDInstruction = {
        this.initialMotionSetting = initial
        return this
    }

    def withRoomView() : GDInstruction = {
        this.roomView = true
        return this
    }

    def withFloodTiles(tiles : GDExtensionObjectList) : GDInstruction = {
        this.floodTiles = Array[GDExtensionObjectList](tiles)
        return this
    }

    def withBubbleText(binding : GDExtensionObjectList, initial : String) : GDInstruction = {
        val count : Int = this.bubbleText.length
        val labels : Array[GDExtensionObjectList] = new Array[GDExtensionObjectList](count + 1)
        val initialValues : Array[String] = new Array[String](count + 1)
        System.arraycopy(this.bubbleText, 0, labels, 0, count)
        System.arraycopy(this.bubbleInitial, 0, initialValues, 0, count)
        labels(count) = binding
        initialValues(count) = initial
        this.bubbleText = labels
        this.bubbleInitial = initialValues
        return this
    }

    def withBubbleColor(background : String, tag : String) : GDInstruction = {
        this.bubble = new GDChatBubble(background, tag)
        return this
    }

    private def bubbleString(index : Int) : String = {
        if (index >= this.bubbleText.length) {
            return ""
        }
        val label : GDExtensionObjectList = this.bubbleText(index)
        if (label.instances.size() == 0) {
            val layer : GDGameLayer = label.create(this.state, 0, 0, this.s(5))
            layer.setText(this.bubbleInitial(index))
        }
        // off-screen. Paint the composite with its visible text instead.
        val layer : GDGameLayer = label.instances.get(0).asInstanceOf[GDGameLayer]
        if (index == 0) {
            layer.chatBubble = this.bubble
        } else {
            this.bubble.nameLayer(layer)
            layer.gdObject.setX(-layer.gdObject.width - 32)
            layer.updatePosition()
        }
        return layer.Text()
    }

    def withSatellite(binding : GDExtensionObjectList) : GDInstruction = {
        this.creationBindings.add(binding)
        return this
    }

    def withOrbit(quantity : Double, speed : Double, radiusX : Double, radiusY : Double, spin : Double, offset : Double, depth : Double, fillGap : Boolean) : GDInstruction = {
        val defaults : GDInstructionState.Orbit = new GDInstructionState.Orbit()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = depth.toInt
        defaults.fillGap = fillGap
        this.orbitDefaults = defaults
        return this
    }

    private def orbit(layer : GDGameLayer) : Unit = {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, new HashMap[String, GDInstructionState.Orbit]())
        }
        val behaviors : HashMap[String, GDInstructionState.Orbit] = this.state.orbits.get(layer)
        val name : String = this.p(1)
        if (!behaviors.containsKey(name)) {
            val defaults : GDInstructionState.Orbit = this.orbitDefaults
            val initial : GDInstructionState.Orbit = new GDInstructionState.Orbit()
            initial.quantity = defaults.quantity
            initial.speed = defaults.speed
            initial.radiusX = defaults.radiusX
            initial.radiusY = defaults.radiusY
            initial.spin = defaults.spin
            initial.angle = defaults.angle
            initial.depth = defaults.depth
            initial.fillGap = defaults.fillGap
            behaviors.put(name, initial)
        }
        val orbit : GDInstructionState.Orbit = behaviors.get(name)
        this.`type`.substring(this.`type`.lastIndexOf("::") + 2) match {
            case "SetRadiusX" => {
                orbit.radiusX = this.adjusted(orbit.radiusX, 2)

            }
            case "SetRadiusY" => {
                orbit.radiusY = this.adjusted(orbit.radiusY, 2)

            }
            case "SetQuantity" => {
                orbit.quantity = this.adjusted(orbit.quantity, 2)

            }
            case "SetOrbitAngularSpeed" => {
                orbit.speed = this.adjusted(orbit.speed, 2)

            }
            case "SetSpiningSpeed" => {
                orbit.spin = this.adjusted(orbit.spin, 2)

            }
            case "AnimateOrbitingObjects" => {
                if (!this.creationBindings.isEmpty()) {
                    orbit.animate(this.state, layer, this.creationBindings.get(0), this.util.TimeDelta())
                }

            }
            case _ => {
                throw new IllegalArgumentException(this.`type`)
            }
        }
    }

    def withJoystick(binding : GDExtensionObjectList) : GDInstruction = {
        this.creationBindings.add(binding)
        return this
    }

    def withPoint(x : Int, y : Int) : GDInstruction = {
        this.pointOffsetX = x
        this.pointOffsetY = y
        return this
    }

    def withInstanceFilters(outputNode : Int, inputs : Array[Int]) : GDInstruction = {
        if (outputNode >= 0) {
            this.resultNode = outputNode
        }
        if (this.instanceFilters.length == 0) {
            this.instanceFilters = inputs
        } else if (inputs.length > 0) {
            // A nested timer predicate may add a narrower selection to the parent's filter.
            val combined : Array[Int] = new Array[Int](this.instanceFilters.length + inputs.length)
            System.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters.length)
            System.arraycopy(inputs, 0, combined, this.instanceFilters.length, inputs.length)
            this.instanceFilters = combined
        }
        return this
    }

    def withPositionFilter(target : String, horizontal : Boolean, op : String, threshold : String, inverted : Boolean) : GDInstruction = {
        this.addPositionFilter(target, horizontal, op, threshold, inverted)
        return this
    }

    def parameterCount() : Int = {
        return this.parameters.length
    }

    def p(index : Int) : String = {
        val value : String = (if (index < this.parameters.length) this.parameters(index) else "")
        if (value.isEmpty() && (index < this.behaviorDefaults.length)) {
            return this.behaviorDefaults(index)
        }
        return value
    }

    def n(index : Int) : Double = {
        return this.number(this.p(index))
    }

    private def s(index : Int) : String = {
        val expression : String = this.p(index)
        if ((expression.startsWith("ObjectVarToJSON(") || expression.startsWith("this.gdUtil.ObjectVarToJSON(")) && expression.endsWith(")")) {
            val comma : Int = expression.indexOf(',')
            if (comma > 0) {
                val source : String = this.structurePath(expression.substring(expression.indexOf('(') + 1, comma))
                val path : String = this.structurePath(expression.substring(comma + 1, expression.length() - 1))
                val layers : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(source, layers)
                if (layers.isEmpty()) {
                    return ""
                }
                val anyType : GDObject = this.sourceLayer(layers).gdObject
                if (!this.variables.has(anyType, path)) {
                    return ""
                }
                val wrapper : JSONArray = new JSONArray()
                wrapper.put(this.storageJson(this.variables.get(anyType, path)))
                val encoded : String = wrapper.toString()
                return encoded.substring(1, encoded.length() - 1)
            }
        }
        if ((expression.startsWith("GlobalVarToJSON(") || expression.startsWith("this.gdUtil.GlobalVarToJSON(")) && expression.endsWith(")")) {
            val path : String = this.structurePath(expression.substring(expression.indexOf('(') + 1, expression.length() - 1))
            // Plain values stay unquoted, like GDUtil.GlobalVarToJSON, so the reading side gets the same text back.
            return (if (this.variables.has(this.game, path)) GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) else "")
        }
        return this.text(expression)
    }

    def executeAwaited(continuation : Array[GDNode]) : Boolean = {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation)
        return true
    }

    def execute() : Boolean = {
        return this.execute(-1, GDInstruction.NO_PICK)
    }

    def executeIndex(index : Int) : Boolean = {
        return this.execute(index, GDInstruction.NO_PICK)
    }

    def executePicked(picked : Array[GDGameLayer]) : Boolean = {
        return this.execute(-1, picked)
    }

    // Carry only its named input so previous collision slots cannot replace the caller's pick.
    def executeLinkSource(picked : Array[GDGameLayer], slot : Int) : Boolean = {
        if ((((slot < 0) || (slot >= picked.length)) || (picked(slot) == null)) || picked(slot).isDestroyed()) {
            return false
        }
        return this.execute(-1, Array[GDGameLayer](picked(slot)))
    }

    // both object lists here would link every previously created label to every cell.
    def linkCreated(created : GDGameLayer, source : GDGameLayer) : Boolean = {
        if ((((created == null) || (source == null)) || created.isDestroyed()) || source.isDestroyed()) {
            return false
        }
        GDInstruction.link(created, source)
        return true
    }

    def scaleCreatedText(created : Array[GDGameLayer]) : Boolean = {
        this.context = GDInstruction.NO_PICK
        this.selection.clear()

        {
            val array_N122984 = created
            var index_N122984 : Int = 0
            while (index_N122984 < array_N122984.length) {
                val layer : GDGameLayer = array_N122984(index_N122984)
                index_N122984 += 1
                if ((layer != null) && !layer.isDestroyed()) {
                    this.selection.add(layer)
                }
            }
        }

        {
            this.selected = 0
            while (this.selected < this.selection.size()) {
                this.change(this.selection.get(this.selected))
                this.selected += 1
            }
        }
        return !this.selection.isEmpty()
    }

    def executeExtension(names : Array[String], objects : Array[Object], ints : Array[Int], longs : Array[Long], floats : Array[Float]) : Boolean = {
        this.arguments.clear()
        // Keep the compact, zero-based API for direct calls without a task slot.
        val first : Int = (if ((names.length > 0) && names(0).isEmpty()) 1 else 0)
        if (this.`type`.equals("BuiltinAsync::ResolveAsyncEventsFunction")) {
            if ((((first == 1) && (objects != null)) && (objects.length > 0)) && objects(0).isInstanceOf[Runnable]) {
                (objects(0).asInstanceOf[Runnable]).run()
            }
            return true
        }

        {
            var i : Int = first
            while (i < names.length) {
                if (((objects != null) && (i < objects.length)) && (objects(i) != null)) {
                    val argument : Object = objects(i)
                    if (this.`type`.equals("CopyArgumentToVariable2") && argument.getClass().isArray()) {
                        val length : Int = _root_.java.lang.reflect.Array.getLength(argument)
                        val copy : Object = _root_.java.lang.reflect.Array.newInstance(argument.getClass().getComponentType(), length)
                        System.arraycopy(argument, 0, copy, 0, length)
                        this.arguments.put(names(i), copy)
                    } else {
                        this.arguments.put(names(i), argument)
                    }
                } else if ((ints != null) && (i < ints.length)) {
                    this.arguments.put(names(i), Integer.valueOf(ints(i)))
                } else if ((floats != null) && (i < floats.length)) {
                    this.arguments.put(names(i), _root_.java.lang.Float.valueOf(floats(i)))
                } else if ((longs != null) && (i < longs.length)) {
                    this.arguments.put(names(i), _root_.java.lang.Long.valueOf(longs(i)))
                }
                i += 1
            }
        }
        return this.execute()
    }

    def storagePicked(client : Object, layers : Array[GDGameLayer]) : Boolean = {
        this.context = layers
        try {
            return this.storage(client.asInstanceOf[AbeClientInformationInterface])
        } finally {
            this.context = GDInstruction.NO_PICK
        }
        throw new IllegalStateException()
    }

    def storageExists(client : Object) : Boolean = {
        return this.storagePicked(client, GDInstruction.NO_PICK)
    }

    def withSavedVariable(name : String, global : Boolean) : GDInstruction = {
        if (this.saveBindings eq GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition()
        }
        this.saveBindings.variable(name, global)
        return this
    }

    def withSavedSprite(name : String, factory : GDExtensionObjectList, standard : Boolean, profiles : String) : GDInstruction = {
        if (this.saveBindings eq GDInstruction.NO_SAVE_BINDINGS) {
            this.saveBindings = new GDSceneSave.Definition()
        }
        this.saveBindings.anyType(name, factory, standard, profiles)
        return this
    }

    def storage(client : AbeClientInformationInterface) : Boolean = {
        if ("SaveState::CreateGameSaveStateInStorage".equals(this.`type`) || "SaveState::RestoreGameSaveStateFromStorage".equals(this.`type`)) {
            this.state.saves.run(this.state, this.scene, this.game, this.saveBindings, this.s(1), this.s(2), "SaveState::CreateGameSaveStateInStorage".equals(this.`type`), client)
            return true
        }
        if ("DeleteFichier".equals(this.`type`)) {
            this.state.deleteStorage(this.s(0), client)
            return true
        }
        val cache : Boolean = this.`type`.equals("LoadFile")
        val record : JSONObject = this.state.load(this.s(0), client, cache)
        if ("GroupExists".equals(this.`type`)) {
            var current : JSONObject = record
            var key : String = this.s(1)

            {
                while (!current.has(key)) {
                    val split : Int = key.indexOf('/')
                    if (split < 0) {
                        return false
                    }
                    val group : String = key.substring(0, split)
                    if (!current.has(group) || !(current.get(group).isInstanceOf[JSONObject])) {
                        return false
                    }
                    current = current.getJSONObject(group)
                    key = key.substring(split + 1)
                }
            }
            return true
        }
        if ("EcrireFichierExp".equals(this.`type`)) {
            this.state.storeValue(this.s(0), record, this.s(1), _root_.java.lang.Double.valueOf(this.n(2)), client)
            return true
        }
        if ("EcrireFichierTxt".equals(this.`type`)) {
            val text : String = this.p(2)
            var serialized : String = null
            if ((text.startsWith("ToJSON(") || text.startsWith("this.gdUtil.ToJSON(")) && text.endsWith(")")) {
                val path : String = this.structurePath(text.substring(text.indexOf('(') + 1, text.length() - 1))
                serialized = this.storageJson(this.variables.get(this.owner(path), path)).toString()
            } else {
                serialized = this.s(2)
            }
            this.state.storeValue(this.s(0), record, this.s(1), serialized, client)
            return true
        }
        return cache || this.readNumber(record, this.s(1))
    }

    private def storageJson(value : Object) : Object = {
        if (value == null) {
            return Integer.valueOf(0)
        }
        if (value.isInstanceOf[Map[Object, Object]]) {
            val fields : JSONObject = new JSONObject()

            {
                val iterator_N127711 = (value.asInstanceOf[Map[? <: Object, ? <: Object]]).entrySet().iterator()
                while (iterator_N127711.hasNext()) {
                    val entry : Map.Entry[? <: Object, ? <: Object] = iterator_N127711.next().asInstanceOf[Map.Entry[? <: Object, ? <: Object]]
                    fields.put(entry.getKey().toString(), this.storageJson(entry.getValue()))
                }
            }
            return fields
        }
        if (value.getClass().isArray()) {
            val items : JSONArray = new JSONArray()

            {
                var index : Int = 0
                while (index < _root_.java.lang.reflect.Array.getLength(value)) {
                    items.put(this.storageJson(_root_.java.lang.reflect.Array.get(value, index)))
                    index += 1
                }
            }
            return items
        }
        if (value.isInstanceOf[GDStructure]) {
            val fields : JSONObject = new JSONObject()

            {
                val array_N128234 = value.getClass().getDeclaredFields()
                var index_N128234 : Int = 0
                while (index_N128234 < array_N128234.length) {
                    val field : Field = array_N128234(index_N128234)
                    index_N128234 += 1
                    scala.util.boundary { (continue_N128234 : scala.util.boundary.Label[Unit]) ?=>
                        val key : String = field.getName()
                        if (((!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers())) || field.isSynthetic()) || (key.endsWith("Index") && this.variables.has(value, key.substring(0, key.length() - 5)))) {
                            scala.util.boundary.break()(using continue_N128234)
                        }
                        if (!key.endsWith("JSONObject") && !key.endsWith("JSONArray")) {
                            fields.put(key, this.storageJson(field.get(value)))
                        }
                    }
                }
            }

            {
                val array_N128723 = this.variables.structureKeys(value, new Array[String](0))
                var index_N128723 : Int = 0
                while (index_N128723 < array_N128723.length) {
                    val member : String = array_N128723(index_N128723)
                    index_N128723 += 1
                    if (!fields.has(member)) {
                        fields.put(member, this.storageJson(this.variables.get(value, member)))
                    }
                }
            }
            return fields
        }
        return value
    }

    def readNumber(record : JSONObject, path : String) : Boolean = {
        var current : JSONObject = record
        var key : String = path
        // A flat AllBinary record can contain the entire key, including slashes.

        {
            while (!current.has(key)) {
                val slash : Int = key.indexOf('/')
                if (slash < 0) {
                    return false
                }
                val segment : String = key.substring(0, slash)
                if (!current.has(segment) || !(current.get(segment).isInstanceOf[JSONObject])) {
                    return false
                }
                current = current.getJSONObject(segment)
                key = key.substring(slash + 1)
            }
        }
        if (current.get(key).isInstanceOf[JSONObject]) {
            current = current.getJSONObject(key)
            key = "value"
            if (!current.has(key)) {
                return false
            }
        }
        val value : Object = current.get(key)
        if ("ReadStringFromStorage".equals(this.`type`) || "LireFichierTxt".equals(this.`type`)) {
            this.variables.set(this.owner(this.p(3)), this.p(3), value.toString())
            return true
        }
        if (!(value.isInstanceOf[Number]) && !(value.isInstanceOf[String])) {
            return false
        }
        var number : Double = 0.0
        try {
            number = _root_.java.lang.Double.parseDouble(value.toString())
        } catch {
            case invalid : NumberFormatException => {
                return false
            }
        }
        if (_root_.java.lang.Double.isNaN(number) || _root_.java.lang.Double.isInfinite(number)) {
            return false
        }
        this.variables.set(this.scene, this.p(3), _root_.java.lang.Double.valueOf(number))
        return true
    }

    private def copyToArgument(argument : String, source : String) : Boolean = {
        val target : Object = this.arguments.get(GDInstructionOperands.unquote(argument))
        if (target == null) {
            return false
        }
        val owner : Object = (if (this.`type`.equals("CopyVariableToArgument")) this.scene else this.owner(source))
        if (!this.variables.has(owner, source)) {
            return false
        }
        val copy : Object = GDInstruction.copyValue(this.variables.get(owner, source))
        // A scene variable reference is passed by name. A caller may also pass its mutable structure.
        if (target.isInstanceOf[String]) {
            val path : String = target.asInstanceOf[String]
            this.variables.set(this.owner(path), path, copy)
            return true
        }
        if (target.isInstanceOf[Map[Object, Object]] && copy.isInstanceOf[Map[Object, Object]]) {
            val destination : Map[Object, Object] = target.asInstanceOf[Map[Object, Object]]
            destination.clear()
            destination.putAll(copy.asInstanceOf[Map[? <: Object, ? <: Object]])
            return true
        }
        if (target.isInstanceOf[ArrayList[Object]] && copy.isInstanceOf[ArrayList[Object]]) {
            val destination : ArrayList[Object] = target.asInstanceOf[ArrayList[Object]]
            destination.clear()
            destination.addAll(copy.asInstanceOf[ArrayList[? <: Object]])
            return true
        }
        if (((target.getClass() == copy.getClass()) && target.getClass().isArray()) && (_root_.java.lang.reflect.Array.getLength(target) == _root_.java.lang.reflect.Array.getLength(copy))) {
            System.arraycopy(copy, 0, target, 0, _root_.java.lang.reflect.Array.getLength(copy))
            return true
        }
        return false
    }

    private def adjusted(original : Double) : Double = {
        return this.adjusted(original, 2)
    }

    private def adjusted(original : Double, operator : Int) : Double = {
        val delta : Double = this.n(operator + 1)
        this.p(operator) match {
            case "+" => {
                return original + delta
            }
            case "-" => {
                return original - delta
            }
            case "*" => {
                return original * delta
            }
            case "/" => {
                return (if (delta == 0) original else original / delta)
            }
            case "=" => {
                return delta
            }
            case _ => {
                throw new IllegalArgumentException("Audio operator " + this.p(operator))
            }
        }
        throw new IllegalStateException()
    }

    private def adjustAudioChannel() : Boolean = {
        val index : Int = this.n(1).toInt
        val channel : GDGlobals#Channel = ((if (("ModPlayingOffsetSoundChannel".equals(this.`type`) || "SetSoundChannelPitch".equals(this.`type`)) || "SetSoundChannelVolume".equals(this.`type`)) this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(index))
        if (channel == null) {
            return false
        }
        if ("ModPitchMusicChannel".equals(this.`type`) || "SetSoundChannelPitch".equals(this.`type`)) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)))
        } else if (this.`type`.startsWith("ModPlayingOffset")) {
            val position : Double = this.adjusted(channel.player.getMediaTime() / 1000000.0)
            channel.player.setMediaTime((Math.max(0, position) * 1000000).toLong)
        } else {
            val music : GDGlobals#Channel = channel
            val volume : Double = Math.max(0, Math.min(100, this.adjusted(music.volume + music.volumeFraction)))
            val rounded : Int = Math.round(volume).toInt
            if (rounded != music.volume) {
                music.setVolume(rounded)
            }
            music.volume = rounded
            music.volumeFraction = volume - rounded
        }
        return true
    }

    // The value of an action that sets a boolean: True, False or Toggle.
    private def flag(current : Boolean) : Boolean = {
        return (if ("Toggle".equals(this.p(1))) !current else _root_.java.lang.Boolean.parseBoolean(this.p(1)))
    }

    private def toggle(owner : Object, path : String) : Unit = {
        this.variables.set(owner, path, _root_.java.lang.Boolean.valueOf(!_root_.java.lang.Boolean.TRUE.equals(this.variables.get(owner, path))))
    }

    private def matches(left : Double, op : Int) : Boolean = {
        return GDInstructionOperands.compare(left, this.p(op), this.n(op + 1))
    }

    private def readStructure(destination : Object, source : JSONObject) : Unit = {

        {
            val array_N134967 = source.keysAsArray()
            var index_N134967 : Int = 0
            while (index_N134967 < array_N134967.length) {
                val key : Object = array_N134967(index_N134967)
                index_N134967 += 1
                scala.util.boundary { (continue_N134967 : scala.util.boundary.Label[Unit]) ?=>
                    val child : String = key.toString()
                    val value : Object = source.get(child)
                    if (value.isInstanceOf[JSONObject] && this.variables.has(destination, child)) {
                        val nested : Object = this.variables.get(destination, child)
                        if ((!(nested.isInstanceOf[String]) && !(nested.isInstanceOf[Number])) && !(nested.isInstanceOf[_root_.java.lang.Boolean])) {
                            this.readStructure(nested, value.asInstanceOf[JSONObject])
                            scala.util.boundary.break()(using continue_N134967)
                        }
                    }
                    this.variables.set(destination, child, this.jsonValue(value))
                }
            }
        }
    }

    private def jsonValue(item : Object) : Object = {
        if (item eq JSONObject.NULL) {
            return ""
        }
        if (item.isInstanceOf[JSONObject]) {
            val structure : HashMap[String, Object] = new HashMap()
            this.readStructure(structure, item.asInstanceOf[JSONObject])
            return structure
        }
        if (item.isInstanceOf[JSONArray]) {
            val array : JSONArray = item.asInstanceOf[JSONArray]
            val values : Array[Object] = new Array[Object](array.length())

            {
                var i : Int = 0
                while (i < array.length()) {
                    values(i) = this.jsonValue(array.get(i))
                    i += 1
                }
            }
            return values
        }
        return item
    }

    private def followGroup() : Boolean = {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val layerName : String = this.selection.get(0).gdObject.gdLayerName
        var left : Double = _root_.java.lang.Double.POSITIVE_INFINITY
        var top : Double = _root_.java.lang.Double.POSITIVE_INFINITY
        var right : Double = _root_.java.lang.Double.NEGATIVE_INFINITY
        var bottom : Double = _root_.java.lang.Double.NEGATIVE_INFINITY

        {
            val iterator_N136513 = this.selection.iterator()
            while (iterator_N136513.hasNext()) {
                val layer : GDGameLayer = iterator_N136513.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N136513 : scala.util.boundary.Label[Unit]) ?=>
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N136513)
                    }
                    val anyType : GDObject = layer.gdObject
                    left = Math.min(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
                    top = Math.min(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
                    right = Math.max(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
                    bottom = Math.max(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
                }
            }
        }
        if (!_root_.java.lang.Double.isFinite(left)) {
            return false
        }
        val width : Double = (right - left) + (2 * this.n(2))
        val height : Double = (bottom - top) + (2 * this.n(3))
        val wrapper : Boolean = this.`type`.equals("FollowObjectsWithCamera::FollowObjectsWithCamera")
        val maximum : Double = this.n((if (wrapper) 5 else 4))
        val speed : Double = this.n((if (wrapper) 8 else 5))
        val ratio : Double = (if (speed > 0) speed else 0.05)
        val screenWidth : Int = this.util.SceneWindowWidth()
        val screenHeight : Int = this.util.SceneWindowHeight()
        val targetZoom : Double = Math.min((if (maximum == 0) 1 else maximum), Math.min(screenWidth / Math.max(1, width), screenHeight / Math.max(1, height)))
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", _root_.java.lang.Double.valueOf(width))
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", _root_.java.lang.Double.valueOf(height))
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", _root_.java.lang.Double.valueOf(targetZoom))
        this.state.easeView(layerName, ((left + right) - screenWidth) / 2, ((top + bottom) - screenHeight) / 2, targetZoom, ratio)
        return true
    }

    private def copyView() : Boolean = {
        val source : String = this.s(1)
        val destination : String = this.s(3)
        val left : Int = (if (this.copySetting(5)) this.state.cameraLeft(source) else this.state.cameraLeft(destination))
        val top : Int = (if (this.copySetting(6)) this.state.cameraTop(source) else this.state.cameraTop(destination))
        this.state.centerWorldView(destination, left, top)
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source))
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(destination, this.state.cameraAngles.getOrDefault(source, _root_.java.lang.Double.valueOf(0.0)))
        }
        return true
    }

    private def copySetting(index : Int) : Boolean = {
        val flag : String = this.p(index)
        return ((flag.isEmpty() || "yes".equalsIgnoreCase(flag)) || "true".equalsIgnoreCase(flag)) || "oui".equalsIgnoreCase(flag)
    }

    private def travel(index : Int, picked : Array[GDGameLayer]) : Boolean = {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }

        {
            this.selected = 0
            while (this.selected < this.selection.size()) {
                scala.util.boundary { (continue_N138955 : scala.util.boundary.Label[Unit]) ?=>
                    val actor : GDGameLayer = this.selection.get(this.selected)
                    if ((index >= 0) && (index != this.selected)) {
                        scala.util.boundary.break()(using continue_N138955)
                    }
                    if ((picked.length > 0) && (actor ne this.sourceLayerForTravel(picked))) {
                        scala.util.boundary.break()(using continue_N138955)
                    }
                    if ((this.state.paths.speed(actor) > 0) || this.state.paths.found(actor)) {
                        scala.util.boundary.break()(using continue_N138955)
                    }
                    val minimum : Int = Math.abs(this.n(3)).toInt
                    val maximum : Int = Math.abs(this.n(4)).toInt
                    val distance : Int = this.util.RandomInRange((if (minimum == 0) 100 else minimum), (if (maximum == 0) 200 else maximum))
                    val spread : Int = (180 * (1 - this.n(6))).toInt
                    val direction : Double = Math.toRadians(this.n(5) + this.util.RandomInRange(-spread, spread))
                    this.state.paths.destination(actor, actor.getXP() + Math.round(distance * Math.cos(direction)).toInt, actor.getYP() + Math.round(distance * Math.sin(direction)).toInt)
                }
                this.selected += 1
            }
        }
        return true
    }

    private def sourceLayerForTravel(picked : Array[GDGameLayer]) : GDGameLayer = {

        {
            val array_N140133 = picked
            var index_N140133 : Int = 0
            while (index_N140133 < array_N140133.length) {
                val layer : GDGameLayer = array_N140133(index_N140133)
                index_N140133 += 1
                if ((layer != null) && this.selection.contains(layer)) {
                    return layer
                }
            }
        }
        return this.selection.get(this.selected)
    }

    def withSceneCondition(node : GDNode, count : Int) : GDInstruction = {
        this.behaviorExpressions.put(this.`type`, node)
        this.sceneConditionArguments = count
        return this
    }

    private def evaluateSceneCondition(index : Int, picked : Array[GDGameLayer]) : Boolean = {
        val node : GDNode = this.behaviorExpressions.get(this.`type`)
        if (this.sceneConditionArguments == 0) {
            node.processExtensionParams(new Array[Object](1), new Array[Int](1), new Array[Long](1), new Array[Float](1))
            return this.inverted != _root_.java.lang.Boolean.TRUE.equals(node.getReturnValue())
        }
        this.collect(this.p(1), this.selection)

        {
            var i : Int = 0
            while (i < this.selection.size()) {
                scala.util.boundary { (continue_N140858 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = this.selection.get(i)
                    if ((index >= 0) && (index != i)) {
                        scala.util.boundary.break()(using continue_N140858)
                    }
                    if ((picked.length > 0) && (this.sourceLayer(this.selection) ne layer)) {
                        scala.util.boundary.break()(using continue_N140858)
                    }
                    node.processExtensionParams(Array[Object]("", layer), new Array[Int](2), new Array[Long](2), new Array[Float](2))
                    if (_root_.java.lang.Boolean.TRUE.equals(node.getReturnValue())) {
                        return !this.inverted
                    }
                }
                i += 1
            }
        }
        return this.inverted
    }

    def withSettingsClient(client : AbeClientInformationInterface) : GDInstruction = {
        this.state.dialogs.bind(client)
        return this
    }

    def withFloatingLabel(distance : Double, seconds : Double) : GDInstruction = {
        this.noticeDistance = distance
        this.noticeSeconds = seconds
        return this
    }

    def afterDirectoryCreation(result : String) : GDInstruction = {
        this.directoryResult = result
        return this
    }

    private def transition(start : Boolean) : Boolean = {
        this.collect(this.p(0), this.selection)
        var matched : Boolean = false

        {
            val iterator_N141935 = this.selection.iterator()
            while (iterator_N141935.hasNext()) {
                val layer : GDGameLayer = iterator_N141935.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N141935 : scala.util.boundary.Label[Unit]) ?=>
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N141935)
                    }
                    if (!start) {
                        matched |= (layer.transition.length != 0) && layer.transition(0).ended()
                    } else if ((layer.transition.length == 0) || layer.transition(0).ended()) {
                        val color : String = this.s(2)
                        layer.transition = Array[GDFlashTransition](new GDFlashTransition(this.state, (if (color.isEmpty()) 0 else GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (if (this.p(6).isEmpty()) 255 else this.n(6).toInt)))
                        matched = true
                    }
                }
            }
        }
        return this.inverted != matched
    }

    private def dialogueBox() : Boolean = {
        this.collect(this.p(0), this.selection)
        val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
        val frame : Long = this.state.frameIndex()
        var matches : Boolean = false

        {
            val iterator_N142825 = this.selection.iterator()
            while (iterator_N142825.hasNext()) {
                val layer : GDGameLayer = iterator_N142825.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N142825 : scala.util.boundary.Label[Unit]) ?=>
                    val box : GDDialogueBox = layer.dialogueBox
                    if (box eq GDDialogueBox.EMPTY) {
                        scala.util.boundary.break()(using continue_N142825)
                    }
                    box.input(this.state, layer)
                    operation match {
                        case "IsOpen" => {
                            matches |= box.isOpen()
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "IsTyping" => {
                            matches |= box.typing()
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "IsWaitingForChoice" => {
                            matches |= box.waiting()
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "WasFinished" => {
                            matches |= box.finished(frame)
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "HasJustAdvanced" => {
                            matches |= box.advanced(frame)
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "WasTypedCharacter" => {
                            matches |= box.typed(frame)
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "WasChoicePicked" => {
                            matches |= box.chose(frame)
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "IsChoicePicked" => {
                            matches |= box.chose(frame) && box.picked(frame).equals(this.s(1))
                            scala.util.boundary.break()(using continue_N142825)
                        }
                        case "Open" => {
                            box.open(this.state)

                        }
                        case "Close" => {
                            box.close(this.state)

                        }
                        case "Clear" => {
                            box.clear()

                        }
                        case "SkipTyping" => {
                            box.skip()

                        }
                        case "Advance" => {
                            box.advance(this.state)

                        }
                        case "AddLine" | "ShowLine" => {
                            box.addLine(this.state, this.s(1), this.s(2), this.s(3), operation.equals("ShowLine"))

                        }
                        case "AddChoice" => {
                            box.addChoice(this.s(1), this.s(2))

                        }
                        case "SetTypingSpeed" => {
                            box.setSpeed(this.n(1))

                        }
                        case "SetShouldPauseGame" => {
                            box.setPause(this.state, "yes".equalsIgnoreCase(this.p(1)) || _root_.java.lang.Boolean.parseBoolean(this.p(1)))

                        }
                        case "SetShouldShowPortrait" => {
                            box.setPortrait("yes".equalsIgnoreCase(this.p(1)) || _root_.java.lang.Boolean.parseBoolean(this.p(1)))

                        }
                        case _ => {
                            return false
                        }
                    }
                    matches = true
                }
            }
        }
        return this.inverted != matches
    }

    def withGamepadTester(controls : Array[Array[String]], width : Int, height : Int, sceneWidth : Int, sceneHeight : Int) : GDInstruction = {
        this.testerControls = controls
        this.testerWidth = width
        this.testerHeight = height
        this.testerSceneWidth = sceneWidth
        this.testerSceneHeight = sceneHeight
        return this
    }

    private def weaponHud() : Boolean = {
        this.collect(this.p(0), this.selection)
        val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
        var matched : Boolean = false

        {
            val iterator_N145123 = this.selection.iterator()
            while (iterator_N145123.hasNext()) {
                val layer : GDGameLayer = iterator_N145123.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N145123 : scala.util.boundary.Label[Unit]) ?=>
                    val hud : GDWeaponHud = layer.weaponHud
                    if (hud eq GDWeaponHud.EMPTY) {
                        scala.util.boundary.break()(using continue_N145123)
                    }
                    operation match {
                        case "WasWeaponChanged" => {
                            matched |= hud.changed(this.state, layer)
                            scala.util.boundary.break()(using continue_N145123)
                        }
                        case "SetSlot" => {
                            hud.setSlot(this.n(1).toInt, this.s(3), this.n(5).toInt, this.n(6).toInt, this.n(7).toInt, "yes".equals(this.p(8)) || _root_.java.lang.Boolean.parseBoolean(this.p(8)))

                        }
                        case "SelectSlot" => {
                            hud.select(this.n(1).toInt, this.state.frameIndex())

                        }
                        case "SetAmmo" => {
                            hud.ammo(this.n(1).toInt, this.n(2).toInt, this.n(3).toInt)

                        }
                        case "SetReloadTimeLeft" => {
                            hud.reload(this.n(1), this.n(2))

                        }
                        case "TriggerFireFlash" | "TriggerEmptyFlash" => {
                            hud.flash(System.currentTimeMillis(), operation.equals("TriggerEmptyFlash"))

                        }
                        case _ => {
                            return false
                        }
                    }
                    matched = true
                }
            }
        }
        return this.inverted != matched
    }

    private def upgradePicker() : Boolean = {
        this.collect(this.p(0), this.selection)
        val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
        val frame : Long = this.state.frameIndex()
        var matches : Boolean = false

        {
            val iterator_N146292 = this.selection.iterator()
            while (iterator_N146292.hasNext()) {
                val layer : GDGameLayer = iterator_N146292.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N146292 : scala.util.boundary.Label[Unit]) ?=>
                    val picker : GDUpgradePicker = layer.upgradePicker
                    if (picker eq GDUpgradePicker.EMPTY) {
                        scala.util.boundary.break()(using continue_N146292)
                    }
                    picker.input(this.state, layer)
                    operation match {
                        case "IsOpen" => {
                            matches |= picker.isOpen()
                            scala.util.boundary.break()(using continue_N146292)
                        }
                        case "WasCardPicked" => {
                            matches |= picker.wasPicked(frame)
                            scala.util.boundary.break()(using continue_N146292)
                        }
                        case "IsCardPicked" => {
                            matches |= picker.picked(frame, this.s(1))
                            scala.util.boundary.break()(using continue_N146292)
                        }
                        case "WasRerolled" => {
                            matches |= picker.rerolled(frame)
                            scala.util.boundary.break()(using continue_N146292)
                        }
                        case "Clear" => {
                            picker.clear()

                        }
                        case "AddCard" => {
                            picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7))

                        }
                        case "SetTitle" => {
                            picker.title = this.s(1)

                        }
                        case "SetSubtitle" => {
                            picker.subtitle = this.s(1)

                        }
                        case "SetRerollText" => {
                            picker.rerollText = this.s(1)

                        }
                        case "SetRerollCount" => {
                            picker.rerolls = Math.max(0, this.n(1).toInt)

                        }
                        case "Open" => {
                            picker.open(this.state)

                        }
                        case "Close" => {
                            picker.close(this.state)

                        }
                        case _ => {
                            return false
                        }
                    }
                    matches = true
                }
            }
        }
        return this.inverted != matches
    }

    private def inventory() : Boolean = {
        this.collect(this.p(0), this.selection)
        val op : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
        var matched : Boolean = false

        {
            val iterator_N147613 = this.selection.iterator()
            while (iterator_N147613.hasNext()) {
                val layer : GDGameLayer = iterator_N147613.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N147613 : scala.util.boundary.Label[Unit]) ?=>
                    val shop : GDShopDialog = layer.shop
                    if (shop eq GDShopDialog.EMPTY) {
                        scala.util.boundary.break()(using continue_N147613)
                    }
                    shop.input(this.state, layer)
                    op match {
                        case "IsOpen" => {
                            matched |= layer.isVisible()
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "IsItemBought" => {
                            matched |= !shop.bought().isEmpty()
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "WasItemBought" => {
                            matched |= shop.bought().equals(this.s(1))
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "IsPurchaseFailed" => {
                            matched |= !shop.failure().isEmpty()
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "WasClosed" => {
                            matched |= shop.closed(this.state.frameIndex())
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "IsItemLocked" => {
                            matched |= shop.known(this.s(1)) && shop.item(this.s(1)).locked
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "Open" => {
                            shop.open(layer, this.state.frameIndex())

                        }
                        case "Amount" => {
                            matched |= this.matches(shop.amount(), 1)
                            scala.util.boundary.break()(using continue_N147613)
                        }
                        case "SetAmount" => {
                            shop.amount(this.adjusted(shop.amount(), 1).toInt)

                        }
                        case "SetAmountInstantly" => {
                            shop.amount(this.n(1).toInt)

                        }
                        case "SetMoney" => {
                            shop.money(this.s(1), this.n(2).toInt)

                        }
                        case "AddItem" => {
                            shop.add(this.s(1), this.s(2), this.s(3), this.n(4).toInt, this.s(5), this.s(6))

                        }
                        case "AddItemsFromVariable" => {
                            val source : String = this.p(1)
                            val values : Object = this.variables.get(this.owner(source), source)

                            {
                                var i : Int = 0
                                while (this.variables.has(values, Integer.toString(i))) {
                                    val row : Object = this.variables.get(values, Integer.toString(i))
                                    shop.add(this.variables.get(row, "Id").toString(), this.variables.get(row, "Title").toString(), this.variables.get(row, "Description").toString(), this.numericVariable(row, "Price").toInt, this.variables.get(row, "Icon").toString(), this.variables.get(row, "Category").toString())
                                    i += 1
                                }
                            }

                        }
                        case "SaveToVariable" | "LoadFromVariable" => {
                            val path : String = this.p(1) + ".ShopInventory"
                            if ("SaveToVariable".equals(op)) {
                                this.variables.set(this.owner(path), path, shop.save())
                            } else if (this.variables.has(this.owner(path), path)) {
                                shop.load(this.variables.get(this.owner(path), path).toString())
                            }

                        }
                        case _ => {
                            val id : String = this.s(1)
                            if (!shop.known(id)) {
                                scala.util.boundary.break()(using continue_N147613)
                            }
                            val item : GDShopDialog.Item = shop.item(id)
                            op match {
                                case "SetItemMaxLevel" => {
                                    item.max = Math.max(0, this.n(2).toInt)

                                }
                                case "SetItemLevel" => {
                                    item.level = Math.max(0, this.n(2).toInt)

                                }
                                case "SetItemPriceMultiplier" => {
                                    item.multiplier = Math.max(0, this.n(2))

                                }
                                case "SetItemCurrency" => {
                                    item.currency = this.s(2)

                                }
                                case "SetItemCanBeEquipped" => {
                                    item.equip = "yes".equals(this.p(2)) || _root_.java.lang.Boolean.parseBoolean(this.p(2))

                                }
                                case "EquipItem" => {
                                    shop.equip(item)

                                }
                                case "LockItem" => {
                                    item.locked = "yes".equals(this.p(2)) || _root_.java.lang.Boolean.parseBoolean(this.p(2))
                                    item.lockReason = this.s(3)

                                }
                                case _ => {
                                    return false
                                }
                            }

                        }
                    }
                    matched = true
                }
            }
        }
        return this.inverted != matched
    }

    private def dialog() : Boolean = {
        if (this.`type`.equals("SettingsDialog::IsToggleOn")) {
            return this.inverted != (this.state.dialogs.number(this.s(1)) >= 0.5)
        }
        if (this.`type`.equals("SettingsDialog::ChoiceValue")) {
            return this.inverted != GDInstructionOperands.compare(this.state.dialogs.label(this.s(3)).compareTo(this.s(2)), this.p(1), 0)
        }
        this.collect(this.p(0), this.selection)
        val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
        var matched : Boolean = false

        {
            val iterator_N151199 = this.selection.iterator()
            while (iterator_N151199.hasNext()) {
                val layer : GDGameLayer = iterator_N151199.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N151199 : scala.util.boundary.Label[Unit]) ?=>
                    val dialog : GDSettingsDialog = layer.dialog
                    if (dialog eq GDSettingsDialog.EMPTY) {
                        scala.util.boundary.break()(using continue_N151199)
                    }
                    dialog.input(this.state, layer)
                    operation match {
                        case "AddSlider" => {
                            dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8))

                        }
                        case "AddChoice" => {
                            dialog.choice(this.state, this.s(1), this.s(2), this.s(3), this.n(4).toInt, this.s(5))

                        }
                        case "AddToggle" => {
                            dialog.toggle(this.state, this.s(1), this.s(2), "yes".equalsIgnoreCase(this.p(3)) || _root_.java.lang.Boolean.parseBoolean(this.p(3)), this.s(4))

                        }
                        case "SetDescription" => {
                            dialog.describe(this.s(1), this.s(2))

                        }
                        case "Open" => {
                            dialog.open(this.state, layer)

                        }
                        case "IsOpen" => {
                            matched |= layer.isVisible()
                            scala.util.boundary.break()(using continue_N151199)
                        }
                        case "WasClosed" => {
                            matched |= dialog.wasClosed(this.state.frameIndex())
                            scala.util.boundary.break()(using continue_N151199)
                        }
                        case "WasAnySettingChanged" => {
                            matched |= dialog.changed(this.state.frameIndex())
                            scala.util.boundary.break()(using continue_N151199)
                        }
                        case "IsSelectionMoved" => {
                            matched |= dialog.moved(this.state.frameIndex())
                            scala.util.boundary.break()(using continue_N151199)
                        }
                        case "IsButtonClicked" => {
                            matched |= dialog.clicked(this.s(1))
                            scala.util.boundary.break()(using continue_N151199)
                        }
                        case _ => {
                            return false
                        }
                    }
                    matched = true
                }
            }
        }
        return this.inverted != matched
    }

    def withAbsorptionSlots(source : Int, target : Int) : GDInstruction = {
        this.absorptionSource = source
        this.absorptionTarget = target
        return this
    }

    private def execute(index : Int, picked : Array[GDGameLayer]) : Boolean = {
        this.context = picked
        this.selection.clear()
        this.selected = 0
        if (!this.directoryResult.isEmpty() && !GDDirectories.OK.equals(this.variables.get(this.scene, this.directoryResult))) {
            return false
        }
        if (((this.`type`.equals("Absorbus::PlaceImage") || this.`type`.equals("Absorbus::RemoveWithImage")) || this.`type`.equals("Absorbus::Absorb")) || this.`type`.equals("Absorbus::AreGoingNearer")) {
            return this.inverted != GDAbsorbus.execute(this, this.`type`, picked, this.absorptionSource, this.absorptionTarget)
        }
        if (this.`type`.startsWith("JointConnector::")) {
            return GDJointConnector.execute(this, this.`type`, picked, index)
        }
        if (this.`type`.equals("DungeonGenerator::GenerateDungeonRooms") || this.`type`.equals("DungeonGenerator::GenerateDungeonCave")) {
            return GDDungeonGenerator.generate(this, this.`type`.endsWith("Cave"), this.namedObjects, this.dungeonImages)
        }
        if (this.`type`.equals("DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection)
            return this.inverted != (!this.selection.isEmpty() && (this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0))
        }
        if (this.`type`.startsWith("DialogueTree::")) {
            return this.inverted != this.state.dialogue.execute(this, this.`type`.substring("DialogueTree::".length()), this.state.frameIndex())
        }
        if (this.`type`.startsWith("BoidsMovement::BoidsMovement::")) {
            val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
            if ("MoveToObject".equals(operation)) {
                this.collect(this.p(2), this.selection)
                if (this.selection.isEmpty()) {
                    return false
                }
                val target : GDGameLayer = this.selection.get(0)
                this.collect(this.p(0), this.selection)
                val weight : Double = this.n(3)

                {
                    val iterator_N155264 = this.selection.iterator()
                    while (iterator_N155264.hasNext()) {
                        val bird : GDGameLayer = iterator_N155264.next().asInstanceOf[GDGameLayer]
                        this.state.flock.seek(bird, target, weight)
                    }
                }
            } else if ("MoveToPosition".equals(operation)) {
                val x : Double = this.n(2)
                val y : Double = this.n(3)
                val weight : Double = this.n(4)
                this.collect(this.p(0), this.selection)

                {
                    val iterator_N154898 = this.selection.iterator()
                    while (iterator_N154898.hasNext()) {
                        val bird : GDGameLayer = iterator_N154898.next().asInstanceOf[GDGameLayer]
                        this.state.flock.seek(bird, x, y, weight)
                    }
                }
            } else if ("AvoidObject".equals(operation)) {
                val radius : Double = this.n(3)
                val weight : Double = this.n(4)
                val obstacles : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), obstacles)
                this.collect(this.p(0), this.selection)

                {
                    val iterator_N154460 = this.selection.iterator()
                    while (iterator_N154460.hasNext()) {
                        val bird : GDGameLayer = iterator_N154460.next().asInstanceOf[GDGameLayer]

                        {
                            val iterator_N154468 = obstacles.iterator()
                            while (iterator_N154468.hasNext()) {
                                val obstacle : GDGameLayer = iterator_N154468.next().asInstanceOf[GDGameLayer]
                                if (bird ne obstacle) {
                                    this.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight)
                                }
                            }
                        }
                    }
                }
            } else if (operation.startsWith("Set")) {
                this.collect(this.p(0), this.selection)
                val key : String = operation.substring(3)
                val value : Double = this.n(2)

                {
                    val iterator_N154096 = this.selection.iterator()
                    while (iterator_N154096.hasNext()) {
                        val bird : GDGameLayer = iterator_N154096.next().asInstanceOf[GDGameLayer]
                        this.state.flock.set(bird, key, value)
                    }
                }
            }
            return true
        }
        if (this.`type`.equals("GameOverDialog::GameOverDialog::SetScore") || this.`type`.equals("GameOverDialog::GameOverDialog::IsRetryClicked")) {
            this.collect(this.p(0), this.selection)
            var accepted : Boolean = false

            {
                val iterator_N155527 = this.selection.iterator()
                while (iterator_N155527.hasNext()) {
                    val dialogLayer : GDGameLayer = iterator_N155527.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N155527 : scala.util.boundary.Label[Unit]) ?=>
                        val gameOver : GDGameOverDialog = dialogLayer.gameOverDialog
                        if (gameOver eq GDGameOverDialog.EMPTY) {
                            scala.util.boundary.break()(using continue_N155527)
                        }
                        if (this.`type`.endsWith("::SetScore")) {
                            gameOver.setScore(this.n(1).toInt)
                            accepted = true
                        } else {
                            accepted |= gameOver.retryClicked(this.state, dialogLayer)
                        }
                    }
                }
            }
            return this.inverted != accepted
        }
        if (this.state.quests.enabled && ((((((this.`type`.startsWith("InventoryUI::") || this.`type`.startsWith("Objectives::")) || this.`type`.startsWith("ObjectiveMarker::")) || this.`type`.startsWith("PauseMenu::PauseDialog::")) || this.`type`.equals("Inventories::SetItemCount")) || this.`type`.equals("Inventories::SetIsItemEquipped")) || this.`type`.equals("Inventories::RemoveItem"))) {
            return this.inverted != this.state.quests.process(this, this.`type`)
        }
        if (this.`type`.startsWith("CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection)
            val operation : String = this.`type`.substring(this.`type`.lastIndexOf("::") + 2)
            var matched : Boolean = false

            {
                val iterator_N156394 = this.selection.iterator()
                while (iterator_N156394.hasNext()) {
                    val layer : GDGameLayer = iterator_N156394.next().asInstanceOf[GDGameLayer]
                    if (layer.characterSelector ne GDCharacterSelector.EMPTY) {
                        matched |= layer.characterSelector.process(this, layer, operation)
                    }
                }
            }
            return this.inverted != matched
        }
        if (this.`type`.startsWith("WeaponHUD::WeaponHUD::")) {
            return this.weaponHud()
        }
        if (this.`type`.startsWith("UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker()
        }
        if (this.`type`.startsWith("DialogueBox::DialogueBox::")) {
            return this.dialogueBox()
        }
        if (this.`type`.equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true)
        }
        if (this.`type`.equals("FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false)
        }
        if (this.`type`.startsWith("Shop::ShopDialog::") || this.`type`.startsWith("Shop::CurrencyCounter::")) {
            return this.inventory()
        }
        if (this.`type`.equals("FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection)
            if (this.selection.isEmpty()) {
                return false
            }
            val label : GDGameLayer = this.selection.get(this.selection.size() - 1)
            label.floatingLabel = this.s(2)
            this.state.tweens.start(label, "Notice", false, label.getYP() - this.noticeDistance, "easeOutQuad", this.state.sceneTime(), (1000 * this.noticeSeconds).toLong, true)
            return true
        }
        if (this.`type`.startsWith("SettingsDialog::") || this.`type`.startsWith("PauseMenu::PauseDialog::")) {
            return this.dialog()
        }
        if (this.`type`.startsWith("TitleMenu::TitleMenu::")) {
            val name : String = this.p(0)
            this.collect(name, this.selection)
            val check : Boolean = this.`type`.endsWith("::WasAnyButtonClicked")
            var clicked : Boolean = false

            {
                val iterator_N157632 = this.selection.iterator()
                while (iterator_N157632.hasNext()) {
                    val layer : GDGameLayer = iterator_N157632.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N157632 : scala.util.boundary.Label[Unit]) ?=>
                        val menu : GDTitleMenu = layer.titleMenu
                        if (menu eq GDTitleMenu.EMPTY) {
                            scala.util.boundary.break()(using continue_N157632)
                        }
                        if (check && menu.input(this.state, layer)) {
                            this.state.titleClicks.put(name, menu.clicked())
                            clicked = true
                        } else if (this.`type`.endsWith("::SetButtonEnabled")) {
                            menu.enable(this.s(1), "yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))
                        } else if (this.`type`.endsWith("::ShowMenu") || this.`type`.endsWith("::HideMenu")) {
                            menu.show(layer, this.`type`.endsWith("::ShowMenu"))
                        }
                    }
                }
            }
            if (check && !clicked) {
                this.state.titleClicks.remove(name)
            }
            return !check || (this.inverted != clicked)
        }
        if (this.choiceBounds.length > 0) {
            this.collect(this.choiceName, this.selection)

            {
                val iterator_N158396 = this.selection.iterator()
                while (iterator_N158396.hasNext()) {
                    val choice : GDGameLayer = iterator_N158396.next().asInstanceOf[GDGameLayer]
                    if (this.state.choiceClicked(choice, this.choiceBounds)) {
                        return !this.inverted
                    }
                }
            }
            return this.inverted
        }
        if ("RTSUnitSelection::IsSelected".equals(this.`type`) || "RTSUnitSelection::IsPreSelected".equals(this.`type`)) {
            this.collect(this.p(1), this.selection)
            val pending : Boolean = this.`type`.endsWith("::IsPreSelected")

            {
                val array_N158706 = picked
                var index_N158706 : Int = 0
                while (index_N158706 < array_N158706.length) {
                    val unit : GDGameLayer = array_N158706(index_N158706)
                    index_N158706 += 1
                    if ((unit != null) && this.selection.contains(unit)) {
                        return this.inverted != this.state.unitSelection.contains(unit, pending)
                    }
                }
            }

            {
                var i : Int = 0
                while (i < this.selection.size()) {
                    scala.util.boundary { (continue_N158883 : scala.util.boundary.Label[Unit]) ?=>
                        val candidate : GDGameLayer = this.selection.get(i)
                        if ((index >= 0) && (i != index)) {
                            scala.util.boundary.break()(using continue_N158883)
                        }
                        if (this.inverted != this.state.unitSelection.contains(candidate, pending)) {
                            return true
                        }
                    }
                    i += 1
                }
            }
            return false
        }
        if (this.`type`.equals("TileMapTools::TileIdAtObject")) {
            return this.gridCell()
        }
        if (this.sceneConditionArguments >= 0) {
            return this.evaluateSceneCondition(index, picked)
        }
        val name : String = this.p(0)
        this.`type` match {
            case "ObjectSlicer::SliceObjectIntoPieces" => {
                return this.sliceObjects(picked)
            }
            case "CreateByName" => {

                {
                    val requested : String = this.s(2)
                    if (!this.namedObjects.containsKey(requested)) {
                        return false
                    }
                    val created : GDGameLayer = this.namedObjects.get(requested).create(this.state, this.n(3).toInt, this.n(4).toInt, this.s(5))
                    this.pick(picked, created)
                    return true
                }
                return this.gridCell()
            }
            case "TileMapTools::SnapOnTile" | "TileMapTools::SetTileIdAtObject" | "TileMapTools::RemoveTileAtObject" => {
                return this.gridCell()
            }
            case "RTSUnitSelection::RTSUnitSelection" => {

                {
                    if (this.selectionBoxes.length == 0) {
                        return false
                    }
                    val boxes : GDExtensionObjectList = this.selectionBoxes(0)
                    if (boxes.instances.size() == 0) {
                        boxes.create(this.state, 0, 0, this.s(3))
                    }
                    val painter : GDGameLayer = boxes.instances.get(0).asInstanceOf[GDGameLayer]
                    painter.gdObject.zOrder = this.n(4).toInt
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                    this.state.updateDepth(painter)
                    this.collect(this.p(1), this.selection)
                    this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), this.boxColor)
                    return true
                }
                return this.inverted != this.state.roomCamera.changed
            }
            case "RoomBasedCameraMovement::ActiveRoomChanged" => {
                return this.inverted != this.state.roomCamera.changed
            }
            case "RoomBasedCameraMovement::IsCameraMoving" => {
                return this.inverted != this.state.roomCamera.moving
            }
            case "RoomBasedCameraMovement::IsCameraZooming" => {
                return this.inverted != this.state.roomCamera.zooming
            }
            case "RoomBasedCameraMovement::MoveCameraToActiveRoom" => {

                {
                    this.collect(this.p(1), this.selection)
                    val triggers : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), triggers)
                    if (triggers.isEmpty()) {
                        return false
                    }
                    this.state.roomCamera.follow(this.state, this.selection, triggers.get(0).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight())
                    return true
                }
                this.state.noiseFrequencies.putIfAbsent(this.s(1), _root_.java.lang.Double.valueOf(1.0))
                return true
            }
            case "Noise::Create" => {
                this.state.noiseFrequencies.putIfAbsent(this.s(1), _root_.java.lang.Double.valueOf(1.0))
                return true
            }
            case "Noise::SetSeed" => {
                this.state.noise.setSeed(this.n(1).toInt)
                return true
            }
            case "Noise::SetFrequency" => {
                this.state.noiseFrequencies.put(this.s(2), _root_.java.lang.Double.valueOf(this.n(1)))
                return true
            }
            case "Noise::SetOctaves" => {
                this.state.noiseOctaves.put(this.s(2), Integer.valueOf(Math.max(1, this.n(1).toInt)))
                return true
            }
            case "Noise::SetPersistence" => {
                this.state.noisePersistence.put(this.s(2), _root_.java.lang.Double.valueOf(this.n(1)))
                return true
            }
            case "Noise::SetLacunarity" => {
                this.state.noiseLacunarity.put(this.s(2), _root_.java.lang.Double.valueOf(this.n(1)))
                return true
            }
            case "Checkpoints::SaveCheckpoint" | "Checkpoints::CheckpointExist" | "Checkpoints::LoadCheckpoint" => {

                {
                    this.collect(this.p(1), this.selection)
                    val save : Boolean = this.`type`.endsWith("::SaveCheckpoint")
                    val exists : Boolean = this.`type`.endsWith("::CheckpointExist")
                    if (this.selection.isEmpty()) {
                        return exists && this.inverted
                    }
                    val key : String = this.s((if (save) 4 else (if (exists) 2 else 3)))
                    val horizontal : String = "__Checkpoints.Position.X" + key
                    val vertical : String = "__Checkpoints.Position.Y" + key
                    if (save) {
                        val x : Double = this.n(2)
                        val y : Double = this.n(3)
                        var selectedOwner : Boolean = false

                        {
                            val array_N162268 = this.context
                            var index_N162268 : Int = 0
                            scala.util.boundary { (break_N162268 : scala.util.boundary.Label[Unit]) ?=>
                                while (index_N162268 < array_N162268.length) {
                                    val candidate : GDGameLayer = array_N162268(index_N162268)
                                    index_N162268 += 1
                                    if (this.selection.contains(candidate)) {
                                        selectedOwner = true
                                        scala.util.boundary.break()(using break_N162268)
                                    }
                                }
                            }
                        }

                        {
                            val iterator_N162385 = this.selection.iterator()
                            while (iterator_N162385.hasNext()) {
                                val owner : GDGameLayer = iterator_N162385.next().asInstanceOf[GDGameLayer]
                                scala.util.boundary { (continue_N162385 : scala.util.boundary.Label[Unit]) ?=>
                                    if (selectedOwner && (owner ne this.sourceLayer(this.selection))) {
                                        scala.util.boundary.break()(using continue_N162385)
                                    }
                                    this.variables.set(owner.gdObject, horizontal, _root_.java.lang.Double.valueOf(x))
                                    this.variables.set(owner.gdObject, vertical, _root_.java.lang.Double.valueOf(y))
                                }
                            }
                        }
                        return true
                    }
                    val owner : GDObject = this.sourceLayer(this.selection).gdObject
                    val present : Boolean = this.variables.has(owner, horizontal) && this.variables.has(owner, vertical)
                    if (exists) {
                        return this.inverted != present
                    }
                    if (!present && ("yes".equalsIgnoreCase(this.p(4)) || "true".equalsIgnoreCase(this.p(4)))) {
                        return true
                    }
                    val x : Int = (if (present) this.numericVariable(owner, horizontal).toInt else 0)
                    val y : Int = (if (present) this.numericVariable(owner, vertical).toInt else 0)
                    val targets : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), targets)

                    {
                        val iterator_N163237 = targets.iterator()
                        while (iterator_N163237.hasNext()) {
                            val target : GDGameLayer = iterator_N163237.next().asInstanceOf[GDGameLayer]
                            target.setPosition(x, y, target.getZP())
                            target.updateGDObject(0)
                        }
                    }
                    return true
                }

                {
                    val copies : GDExtensionObjectList = this.namedObjects.get(this.p(1))
                    if (copies == null) {
                        return false
                    }
                    copies.createGrid(this.state, this.n(2).toInt, this.n(3).toInt, this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), this.n(10).toInt)
                    return true
                }

                {
                    if (this.floodTiles.length == 0) {
                        return false
                    }
                    this.collect(this.p(1), this.selection)

                    {
                        val iterator_N163853 = this.selection.iterator()
                        while (iterator_N163853.hasNext()) {
                            val rectangle : GDGameLayer = iterator_N163853.next().asInstanceOf[GDGameLayer]
                            this.floodTiles(0).fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), this.n(6).toInt)
                        }
                    }
                    return true
                }
                this.collect(name, this.selection)
                if (this.selection.isEmpty() || (this.bubble eq GDChatBubble.NONE)) {
                    return false
                }
                this.bubble.update(this.n(2).toInt, this.n(3).toInt, this.bubbleString(0), this.bubbleString(1))
                return true
            }
            case "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" => {

                {
                    val copies : GDExtensionObjectList = this.namedObjects.get(this.p(1))
                    if (copies == null) {
                        return false
                    }
                    copies.createGrid(this.state, this.n(2).toInt, this.n(3).toInt, this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), this.n(10).toInt)
                    return true
                }

                {
                    if (this.floodTiles.length == 0) {
                        return false
                    }
                    this.collect(this.p(1), this.selection)

                    {
                        val iterator_N163853 = this.selection.iterator()
                        while (iterator_N163853.hasNext()) {
                            val rectangle : GDGameLayer = iterator_N163853.next().asInstanceOf[GDGameLayer]
                            this.floodTiles(0).fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), this.n(6).toInt)
                        }
                    }
                    return true
                }
                this.collect(name, this.selection)
                if (this.selection.isEmpty() || (this.bubble eq GDChatBubble.NONE)) {
                    return false
                }
                this.bubble.update(this.n(2).toInt, this.n(3).toInt, this.bubbleString(0), this.bubbleString(1))
                return true
            }
            case "RectangularFloodFill::RectangularFloodFill" => {

                {
                    if (this.floodTiles.length == 0) {
                        return false
                    }
                    this.collect(this.p(1), this.selection)

                    {
                        val iterator_N163853 = this.selection.iterator()
                        while (iterator_N163853.hasNext()) {
                            val rectangle : GDGameLayer = iterator_N163853.next().asInstanceOf[GDGameLayer]
                            this.floodTiles(0).fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), this.n(6).toInt)
                        }
                    }
                    return true
                }
                this.collect(name, this.selection)
                if (this.selection.isEmpty() || (this.bubble eq GDChatBubble.NONE)) {
                    return false
                }
                this.bubble.update(this.n(2).toInt, this.n(3).toInt, this.bubbleString(0), this.bubbleString(1))
                return true
            }
            case "ChatBubble::ChatBubble::DrawChatBubble" | "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" => {
                this.collect(name, this.selection)
                if (this.selection.isEmpty() || (this.bubble eq GDChatBubble.NONE)) {
                    return false
                }
                this.bubble.update(this.n(2).toInt, this.n(3).toInt, this.bubbleString(0), this.bubbleString(1))
                return true
            }
            case "SpriteMasking::Mask" => {
                val masks : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), masks)
                if (masks.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)

                {
                    val iterator_N164520 = this.selection.iterator()
                    while (iterator_N164520.hasNext()) {
                        val masked : GDGameLayer = iterator_N164520.next().asInstanceOf[GDGameLayer]
                        masked.clipToSprite(masks.get(0), this.maskAnchorX, this.maskAnchorY)
                    }
                }
                return !this.selection.isEmpty()
            }
            case "SpriteMasking::MaskWithShapePainter" => {
                val painters : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), painters)
                if (painters.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)

                {
                    val iterator_N164869 = this.selection.iterator()
                    while (iterator_N164869.hasNext()) {
                        val masked : GDGameLayer = iterator_N164869.next().asInstanceOf[GDGameLayer]
                        masked.fieldMask = painters.get(0).field
                    }
                }
                return !this.selection.isEmpty()
            }
            case "CurvedMovement::CreatePathFromSvg" => {
                this.state.curves.create(this.s(1), this.s(2))
                return true
            }
            case "CurvedMovement::ScalePath" => {
                this.state.curves.scale(this.s(1), this.n(2), this.n(3))
                return true
            }
            case "SetSceneVariableAsBoolean" => {
                val beforeFlag : Object = (if (this.variables.has(this.scene, name)) this.variables.get(this.scene, name) else null)
                val sceneFlag : Boolean = this.flag((if (beforeFlag.isInstanceOf[Number]) (beforeFlag.asInstanceOf[Number]).doubleValue() != 0 else _root_.java.lang.Boolean.TRUE.equals(beforeFlag)))
                if (beforeFlag.isInstanceOf[Number]) {
                    this.variables.set(this.scene, name, Integer.valueOf((if (sceneFlag) 1 else 0)))
                } else {
                    this.variables.set(this.scene, name, _root_.java.lang.Boolean.valueOf(sceneFlag))
                }
                return true
            }
            case "SceneVariableAsBoolean" => {
                val flagValue : Object = this.variables.get(this.scene, name)
                val actualFlag : Boolean = (if (flagValue.isInstanceOf[Number]) (flagValue.asInstanceOf[Number]).doubleValue() != 0 else _root_.java.lang.Boolean.TRUE.equals(flagValue))
                return this.inverted != (actualFlag == _root_.java.lang.Boolean.parseBoolean(this.p(1)))
            }
            case "ToggleSceneVariableAsBoolean" => {
                this.toggle(this.scene, name)
                return true
            }
            case "ToggleGlobalVariableAsBoolean" => {
                this.toggle(this.game, name)
                return true
            }
            case "PushNumber" | "SceneVariablePushNumber" => {
                this.variables.resize((if (this.`type`.equals("PushNumber")) this.owner(name) else this.scene), name, 0, this.n(1), true)
                return true
            }
            case "GlobalVariablePushString" | "PushString" => {
                this.variables.pushString((if (this.`type`.equals("GlobalVariablePushString")) this.game else this.owner(name)), name, this.s(1))
                return true
            }
            case "ArrayTools::AppendAll" => {
                this.variables.appendAll(this.scene, this.p(1), this.p(2))
                return true
            }
            case "ArrayTools::ObjectShuffle" => {
                this.collect(this.p(1), this.selection)

                {
                    val iterator_N166547 = this.selection.iterator()
                    while (iterator_N166547.hasNext()) {
                        val targetLayer : GDGameLayer = iterator_N166547.next().asInstanceOf[GDGameLayer]
                        this.variables.reorder(targetLayer.gdObject, this.p(2), true)
                    }
                }
                return true
            }
            case "ArrayTools::Shuffle" | "ArrayTools::Sort" => {
                this.variables.reorder(this.scene, this.p(1), this.`type`.equals("ArrayTools::Shuffle"))
                return true
            }
            case "VariableClearChildren" | "ClearVariableChildren" => {
                val owner : Object = this.owner(name)
                val children : Object = this.variables.get(owner, name)
                if (children.isInstanceOf[Array[Array[String]]]) {
                    this.variables.set(owner, name, Array.ofDim[String](0, 0))
                } else if ((children != null) && children.getClass().isArray()) {
                    this.variables.set(owner, name, _root_.java.lang.reflect.Array.newInstance(children.getClass().getComponentType(), 0))
                } else if (children.isInstanceOf[HashMap[Object, Object]]) {
                    (children.asInstanceOf[HashMap[? <: Object, ? <: Object]]).clear()
                }
                return true
            }
            case "SceneVariableRemoveAt" | "GlobalVariableRemoveAt" => {
                this.variables.removeAt((if (this.`type`.equals("GlobalVariableRemoveAt")) this.game else this.scene), name, this.n(1).toInt)
                return true
            }
            case "SceneVariableChildCount" => {
                return this.inverted != this.matches(this.variables.count(this.scene, name), 1)
            }
            case "RemoveVariableAt" => {
                this.variables.resize(this.owner(name), name, this.n(1).toInt, 0, false)
                return true
            }
            case "VariableRemoveChild" => {
                this.variables.removeChild(this.owner(name), name, this.s(1))
                return true
            }
            case "VariableChildExists2" => {
                return this.inverted != this.variables.has(this.owner(name), (name + ".") + this.s(1))
            }
            case "VariableChildCount" => {
                return this.inverted != this.matches(this.variables.count(this.owner(name), name), 1)
            }
            case "CompareArgumentAsNumber" => {
                return this.inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1)
            }
            case "CopyVariableToArgument" | "CopyVariableToArgument2" => {
                return this.copyToArgument(name, this.structurePath(this.p(1)))
            }
            case "CopyArgumentToVariable2" => {
                val key : String = GDInstructionOperands.unquote(name)
                if (!this.arguments.containsKey(key)) {
                    return false
                }
                val destination : String = this.structurePath(this.p(1))
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key)))
                return true
            }
            case "SendAsyncRequest" => {
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), new Array[GDNode](0))
                return true
            }
            case "UnloadFile" => {
                this.state.unloadStorage(this.s(0))
                return true
            }
            case "SpatialSound::SetSoundPosition" => {
                this.game.positionSound(this.n(1).toInt, this.n(2), this.n(3), this.n(4))
                return true
            }
            case "SpatialSound::SetListenerPosition" => {
                this.game.moveListener(this.n(0), this.n(1), this.n(2))
                return true
            }
            case "GlobalVariableAsBoolean" => {
                val globalFlag : Object = this.variables.get(this.game, name)
                val activeFlag : Boolean = (if (globalFlag.isInstanceOf[Number]) (globalFlag.asInstanceOf[Number]).doubleValue() != 0 else _root_.java.lang.Boolean.TRUE.equals(globalFlag))
                return this.inverted != (activeFlag == _root_.java.lang.Boolean.parseBoolean(this.p(1)))
            }
            case "SetGlobalVariableAsBoolean" => {
                this.variables.set(this.game, name, _root_.java.lang.Boolean.valueOf(_root_.java.lang.Boolean.parseBoolean(this.p(1))))
                return true
            }
            case "GlobalVolume" => {
                return this.inverted != this.matches(this.game.masterVolume(), 1)
            }
            case "Toolbar::SelectedTool" => {
                return this.inverted != GDInstructionOperands.compare(this.state.selectedTool.compareTo(this.s(2)), this.p(1), 0)
            }
            case "Toolbar::SetTool" => {
                this.state.selectedTool = this.s(2)
                this.collect(this.p(1), this.selection)

                {
                    val iterator_N169654 = this.selection.iterator()
                    while (iterator_N169654.hasNext()) {
                        val button : GDGameLayer = iterator_N169654.next().asInstanceOf[GDGameLayer]
                        this.state.setSwitch(button, this.state.selectedTool.equals(this.variables.get(button.gdObject, "BuildingName")))
                    }
                }
                return true
            }
            case "Toolbar::UpdateToolSelection" => {
                this.collect(this.p(1), this.selection)

                {
                    val iterator_N169883 = this.selection.iterator()
                    scala.util.boundary { (break_N169883 : scala.util.boundary.Label[Unit]) ?=>
                        while (iterator_N169883.hasNext()) {
                            val button : GDGameLayer = iterator_N169883.next().asInstanceOf[GDGameLayer]
                            if (this.state.justSwitched(button, true)) {

                                {
                                    val iterator_N169933 = this.selection.iterator()
                                    while (iterator_N169933.hasNext()) {
                                        val otherButton : GDGameLayer = iterator_N169933.next().asInstanceOf[GDGameLayer]
                                        if (otherButton ne button) {
                                            this.state.setSwitch(otherButton, false)
                                        }
                                    }
                                }
                                scala.util.boundary.break()(using break_N169883)
                            }
                        }
                    }
                }
                this.state.selectedTool = "None"

                {
                    val iterator_N170137 = this.selection.iterator()
                    scala.util.boundary { (break_N170137 : scala.util.boundary.Label[Unit]) ?=>
                        while (iterator_N170137.hasNext()) {
                            val button : GDGameLayer = iterator_N170137.next().asInstanceOf[GDGameLayer]
                            if (this.state.checked(button)) {
                                this.state.selectedTool = String.valueOf(this.variables.get(button.gdObject, "BuildingName"))
                                scala.util.boundary.break()(using break_N170137)
                            }
                        }
                    }
                }
                return true
            }
            case "SetGlobalVolume" | "ModGlobalVolume" => {
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1))
                return true
            }
            case "SetSoundChannelPitch" | "SetSoundChannelVolume" | "SetMusicChannelVolume" | "ModVolumeMusicCanal" | "ModPitchMusicChannel" | "ModPlayingOffsetMusicChannel" | "ModPlayingOffsetSoundChannel" => {
                return this.adjustAudioChannel()
            }
            case "SoundChannelPlayingOffset" | "MusicChannelPlayingOffset" => {
                val playback : GDGlobals#Channel = ((if ("SoundChannelPlayingOffset".equals(this.`type`)) this.game.soundChannels else this.game.musicChannels)).get(Integer.valueOf(this.n(1).toInt))
                return this.inverted != this.matches((if (playback == null) 0 else playback.player.getMediaTime() / 1000000.0), 2)
            }
            case "SoundChannelPitch" => {
                return this.inverted != this.matches(GDGlobals.pitch(this.game.soundChannels.get(Integer.valueOf(this.n(1).toInt))), 2)
            }
            case "StopSoundChannel" => {
                this.game.stopSoundChannel(this.n(1).toInt)
                return true
            }
            case "StopMusicChannel" => {
                this.game.stopMusicChannel(this.n(1).toInt)
                return true
            }
            case "UnloadAllAudio" => {
                this.game.unloadAllAudio(this.channels)
                return true
            }
            case "MusicPlaying" => {
                return this.inverted != this.game.musicPlaying(this.n(1).toInt)
            }
            case "MusicPaused" => {
                return this.inverted != this.game.musicPaused(this.n(1).toInt)
            }
            case "SoundChannelVolume" => {

                {
                    val channel : GDGlobals#Channel = this.game.soundChannels.get(Integer.valueOf(this.n(1).toInt))
                    return this.inverted != this.matches((if (channel == null) 0 else channel.volume + channel.volumeFraction), 2)
                }
                val music : GDGlobals#Channel = this.game.musicChannels.get(Integer.valueOf(this.n(1).toInt))
                return this.inverted != this.matches((if (music == null) 0 else music.volume + music.volumeFraction), 2)
            }
            case "MusicChannelVolume" | "MusicCanalVolume" => {
                val music : GDGlobals#Channel = this.game.musicChannels.get(Integer.valueOf(this.n(1).toInt))
                return this.inverted != this.matches((if (music == null) 0 else music.volume + music.volumeFraction), 2)
            }
            case "FileSystem::MakeDirectory" | "FileSystem.MakeDirectory" => {

                {
                    val created : Boolean = GDDirectories.getInstance().makeDirectory(this.s(0))
                    if (!this.p(1).isEmpty()) {
                        this.variables.set(this.scene, this.p(1), (if (created) GDDirectories.OK else GDDirectories.ERROR))
                    }
                    return created
                }
                GDScreenshot.getInstance().save(this.s(1))
                return true
            }
            case "Screenshot::TakeScreenshot" => {
                GDScreenshot.getInstance().save(this.s(1))
                return true
            }
            case "ShowLayer" | "HideLayer" => {
                this.state.setLayerVisible(this.s(1), this.`type`.equals("ShowLayer"))
                return true
            }
            case "LayerVisible" => {
                return this.inverted != this.state.layerVisible(this.s(1))
            }
            case "SetWindowTitle" => {
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1))
                return true
            }
            case "SetAdaptGameResolutionAtRuntime" => {
                this.util.setAdaptResolution(("yes".equals(this.p(1)) || "oui".equals(this.p(1))) || _root_.java.lang.Boolean.parseBoolean(this.p(1)), (if (this.parameters.length >= 4) this.n(2).toInt else 0), (if (this.parameters.length >= 4) this.n(3).toInt else 0))
                return true
            }
            case "SetGameResolutionResizeMode" => {
                this.util.setResizeMode(this.s(1))
                return true
            }
            case "HideCursor" | "CacheSouris" => {
                GDPointer.getInstance().setVisible(false)
                return true
            }
            case "ShowCursor" | "MontreSouris" => {
                GDPointer.getInstance().setVisible(true)
                return true
            }
            case "IsMouseInsideCanvas" => {
                return this.inverted != this.util.mouseInsideCanvas()
            }
            case "CameraBorderLeft" => {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)), 3)
            }
            case "CameraBorderTop" => {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)), 3)
            }
            case "CameraBorderRight" => {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(1)) + this.util.SceneWindowWidth(), 3)
            }
            case "CameraBorderBottom" => {
                return this.inverted != this.matches(this.state.cameraTop(this.s(1)) + this.util.SceneWindowHeight(), 3)
            }
            case "CameraAngle" => {
                return this.inverted != this.matches(this.state.cameraAngles.getOrDefault(this.s(3), _root_.java.lang.Double.valueOf(0.0)), 1)
            }
            case "SetCameraAngle" | "RotateCamera" => {
                val angleLayer : String = this.s(3)
                val previousAngle : Double = this.state.cameraAngles.getOrDefault(angleLayer, _root_.java.lang.Double.valueOf(0.0))
                var angleValue : Double = this.n(2)
                this.p(1) match {
                    case "+" => {
                        angleValue = previousAngle + angleValue

                    }
                    case "-" => {
                        angleValue = previousAngle - angleValue

                    }
                    case "*" => {
                        angleValue = previousAngle * angleValue

                    }
                    case "/" => {
                        if (angleValue == 0) {
                            return false
                        }
                        angleValue = previousAngle / angleValue

                    }
                    case "=" | "" => {

                    }
                    case _ => {
                        throw new IllegalArgumentException("Camera rotation operator " + this.p(1))
                    }
                }
                this.state.cameraAngles.put(angleLayer, _root_.java.lang.Double.valueOf(angleValue))
                return true
            }
            case "SetGameResolutionSize" => {
                this.util.setResolution(this.n(1).toInt, this.n(2).toInt)
                return true
            }
            case "FollowObjectsWithCamera::FollowObjectsWithCamera" | "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" => {
                return this.followGroup()
            }
            case "CopyCameraSettings::CopyCameraSettings" => {
                return this.copyView()
            }
            case "TravelToRandomPositions::TravelToRandomPositions" => {
                return this.travel(index, picked)
            }
            case "Tween::TweenSceneVariableNumber3" => {
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), Math.round(1000 * this.n(5)))
                return true
            }
            case "Tween::TweenCameraPosition" => {
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), this.n(2) - (this.util.SceneWindowWidth() / 2.0), this.n(3) - (this.util.SceneWindowHeight() / 2.0), this.s(6), Math.round(this.n(5)))
                return true
            }
            case "ZoomCamera" => {
                this.state.setCameraZoom(this.s(2), this.n(1))
                return true
            }
            case "SetCameraCenterX" => {
                return this.moveCamera(true)
            }
            case "SetCameraCenterY" => {
                return this.moveCamera(false)
            }
            case "ClampCamera" => {
                this.clampCamera()
                return true
            }
            case "DragCameraWithPointer::DragCameraWithPointer" => {
                this.dragCamera()
                return true
            }
            case "PauseMusicChannel" | "ResumeMusicChannel" | "RePlaySoundCanal" | "PauseSoundCanal" | "FadeMusicVolume" | "FadeSoundVolume" => {
                val channel : Int = this.n(1).toInt
                if (channel >= 0) {
                    this.state.channel(this.game, channel, this.`type`, this.n(2).toInt, this.n(3))
                }
                return true
            }
            case "MouseX" | "CursorX" => {
                return this.inverted != this.matches(this.util.MouseX() + this.state.cameraX.getOrDefault(this.s(3), Integer.valueOf(0)), 1)
            }
            case "MouseY" | "SourisY" => {
                return this.inverted != this.matches(this.util.MouseY() + this.state.cameraY.getOrDefault(this.s(3), Integer.valueOf(0)), 1)
            }
            case "SoundPaused" => {
                return this.inverted != this.game.soundPaused(this.n(1).toInt)
            }
            case "SoundStopped" => {
                return this.inverted != this.game.soundStopped(this.n(1).toInt)
            }
            case "SoundPlaying" => {
                val soundIndex : Int = this.n(1).toInt
                return this.inverted != (!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex))
            }
            case "VarScene" => {
                if (name.contains("[")) {
                    val reference : String = this.structurePath(name)
                    val left : Double = (if (this.variables.has(this.scene, reference)) (this.variables.get(this.scene, reference).asInstanceOf[Number]).doubleValue() else 0)
                    return this.inverted != this.matches(left, 1)
                }
                return this.inverted != this.matches(this.number(name), 1)
            }
            case "NumberVariable" => {
                return this.inverted != this.matches(this.number(name), 1)
            }
            case "StringVariable" => {
                val stringField : String = (if (name.contains("].")) this.structurePath(name) else name)
                val stringOwner : Object = this.owner(stringField)
                val currentText : String = (if (this.variables.has(stringOwner, stringField)) this.variables.get(stringOwner, stringField).toString() else "")
                return this.inverted != GDInstructionOperands.compare(currentText.compareTo(this.s(2)), this.p(1), 0)
            }
            case "SetStringVariable" => {
                this.variables.set(this.owner(name), (if (name.contains("].")) this.structurePath(name) else name), this.s(2))
                return true
            }
            case "JSONToVariableStructure2" | "JSONToGlobalVariableStructure" => {
                val serialized : String = this.s(0)
                if (serialized.isEmpty()) {
                    return false
                }
                val parsed : JSONObject = new JSONObject(serialized)
                val destinationPath : String = this.p(1)
                val destinationOwner : Object = (if (this.`type`.equals("JSONToVariableStructure2")) this.scene else this.game)
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed)
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed))
                }
                return true
            }
            case "ModVarGlobalTxt" => {
                val globalTextPath : String = this.structurePath(name)
                val fieldDot : Int = globalTextPath.indexOf('.')
                // Dynamic variables in the scene resolver are lost on a scene change.
                val rootField : String = (if (fieldDot > 0) globalTextPath.substring(0, fieldDot) else globalTextPath)
                if (this.game.implicitStructureStrings.containsKey(globalTextPath) || !this.variables.has(this.game, rootField)) {
                    this.game.implicitStructureStrings.put(globalTextPath, this.s(2))
                    return true
                }
                this.variables.set(this.game, globalTextPath, this.s(2))
                return true
            }
            case "ModVarGlobal" => {
                this.variables.set(this.game, name, _root_.java.lang.Double.valueOf(this.adjusted(this.numericVariable(this.game, name), 1)))
                return true
            }
            case "ModVarSceneTxt" => {
                val textPath : String = this.structurePath(name)
                val textPrefix : String = (if ("+".equals(this.p(1)) && this.variables.has(this.scene, textPath)) String.valueOf(this.variables.get(this.scene, textPath)) else "")
                this.variables.set(this.scene, textPath, textPrefix + this.s(2))
                return true
            }
            case "ModVarScene" => {
                val numericPath : String = this.structurePath(name)
                val next : Double = this.n(2)
                val accumulate : Boolean = this.p(2).contains("TimeDelta(") && ("+".equals(this.p(1)) || "-".equals(this.p(1)))
                val stored : Double = (if ("=".equals(this.p(1)) || !this.variables.has(this.scene, numericPath)) 0 else (this.variables.get(this.scene, numericPath).asInstanceOf[Number]).doubleValue())
                val prior : Double = (if (accumulate) stored + this.state.sceneFractions.getOrDefault(numericPath, _root_.java.lang.Double.valueOf(0.0)) else stored)
                var result : Double = 0.0
                this.p(1) match {
                    case "+" => {
                        result = prior + next

                    }
                    case "-" => {
                        result = prior - next

                    }
                    case "*" => {
                        result = prior * next

                    }
                    case "/" => {
                        result = prior / next

                    }
                    case _ => {
                        result = next
                    }
                }
                this.variables.set(this.scene, numericPath, _root_.java.lang.Double.valueOf(result))
                // initial scene value made the generated variable an integer.
                if (this.p(2).contains(".DraggableSliderControl::") || (("=".equals(this.p(1)) && (this.p(2).contains("/") || this.p(2).contains("ExtendedMath::"))) && (result != Math.rint(result)))) {
                    this.state.sliderNumbers.put(numericPath, _root_.java.lang.Double.valueOf(result))
                } else {
                    this.state.sliderNumbers.remove(numericPath)
                }
                if (accumulate) {
                    val written : Double = (this.variables.get(this.scene, numericPath).asInstanceOf[Number]).doubleValue()
                    this.state.sceneFractions.put(numericPath, _root_.java.lang.Double.valueOf(result - written))
                } else {
                    this.state.sceneFractions.remove(numericPath)
                }
                return true
            }
            case "SetNumberVariable" => {
                if (name.contains("].") && (name.indexOf('[') > 0)) {
                    val field : String = this.structurePath(name)
                    val root : Object = this.owner(field)
                    val priorChildValue : Double = (if ("=".equals(this.p(1))) 0 else this.numericVariable(root, field))
                    this.variables.set(root, field, _root_.java.lang.Double.valueOf(this.adjusted(priorChildValue, 1)))
                    return true
                }
                if (((name.contains(".") && !name.startsWith("this.")) && this.variables.has(this.owner(name), name.substring(0, name.indexOf('.')))) || (((name.indexOf('[') > 0) && name.endsWith("]")) && this.variables.has(this.owner(name), name.substring(0, name.indexOf('['))))) {
                    val path : String = this.structurePath(name)
                    val variableOwner : Object = this.owner(path)
                    val oldValue : Double = (if ("=".equals(this.p(1))) 0 else this.numericVariable(variableOwner, path))
                    this.variables.set(variableOwner, path, _root_.java.lang.Double.valueOf(this.adjusted(oldValue, 1)))
                    return true
                }
                if ("=".equals(this.p(1)) && this.variables.has(this.owner(name), name)) {
                    this.variables.set(this.owner(name), name, _root_.java.lang.Double.valueOf(this.n(2)))
                    return true
                }
                val previous : Double = this.state.eventNumbers.getOrDefault(name, _root_.java.lang.Double.valueOf(0.0))
                val operand : Double = this.n(2)
                this.p(1) match {
                    case "+" => {
                        this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf(previous + operand))

                    }
                    case "-" => {
                        this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf(previous - operand))

                    }
                    case "*" => {
                        this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf(previous * operand))

                    }
                    case "/" => {
                        this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf(previous / operand))

                    }
                    case _ => {
                        this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf(operand))
                    }
                }
                return true
            }
            case "PinchGesture::IsPinching" => {
                return this.inverted != this.state.pinching()
            }
            case "TouchX" | "TouchY" => {
                val horizontal : Boolean = this.`type`.equals("TouchX")
                return this.inverted != this.matches(this.state.touchCoordinate(this.n(1).toInt, horizontal) + ((if (horizontal) this.state.cameraLeft(this.s(4)) else this.state.cameraTop(this.s(4)))), 2)
            }
            case "HasTouchEnded" => {
                return this.inverted != this.state.ended(this.n(1).toInt)
            }
            case "SystemInfo::HasTouchScreen" => {
                //A desktop build says that it can be touched, but only a real touch screen has a type
                val touchScreenFactory : TouchScreenFactory = TouchScreenFactory.getInstance()
                return this.inverted != (touchScreenFactory.isTouch() && (!GDConfig.getInstance().isFingerControls() || (touchScreenFactory.getTouchScreenType() ne TouchScreenTypesFactory.getInstance().NOTOUCH)))
            }
            case "SystemInfo::IsPreview" => {
                return this.inverted
            }
            case "AnyKeyReleased" => {
                return this.inverted != this.state.anyKeyReleased()
            }
            case "VoiceRecognition::StartListening" => {
                this.state.voiceRecognition.listen(this.s(1))
                return true
            }
            case "VoiceRecognition::OnSuccess" => {
                return this.inverted != this.state.voiceRecognition.success()
            }
            case "VoiceRecognition::OnError" => {
                return this.inverted != this.state.voiceRecognition.failed()
            }
            case "Gamepads::C_Any_Button_pressed" => {
                return this.inverted != this.state.buttonHeld(this.n(1).toInt, "")
            }
            case "Gamepads::C_Button_released" => {
                return this.inverted != this.state.buttonReleased(this.n(1).toInt, this.s(2))
            }
            case "SpriteMultitouchJoystick::StickForce" | "SpriteMultitouchJoystick::StickAngle" => {
                return this.inverted != GDInstructionOperands.compare(this.state.touchStick(this.n(3).toInt, this.s(4), this.`type`.endsWith("StickAngle")), this.p(1), this.n(2))
            }
            case "Gamepads::StickForce" => {
                return this.inverted != GDInstructionOperands.compare(this.state.stick(this.n(3).toInt, this.s(4), false), this.p(1), this.n(2))
            }
            case "Gamepads::IsButtonJustPressed" => {
                return this.inverted != this.state.gamepadJustPressed(this.n(1).toInt, this.s(2))
            }
            case "Gamepads::C_any_button_released" => {
                return this.inverted != this.state.anyGamepadButtonReleased(this.n(1).toInt)
            }
            case "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" => {
                return this.inverted != this.state.touchBeganOnSide("Left".equalsIgnoreCase(this.s(2)), this.util.SceneWindowWidth())
            }
            case "Player::IsSteppingOnFloor" => {

                {
                    val end : Int = this.parameters.length - 1
                    val animationIndex : Int = Integer.parseInt(this.p(end))
                    this.collect(this.p(1), this.selection)

                    {
                        val iterator_N183405 = this.selection.iterator()
                        while (iterator_N183405.hasNext()) {
                            val player : GDGameLayer = iterator_N183405.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N183405 : scala.util.boundary.Label[Unit]) ?=>
                                if (!this.state.platforms.grounded(player) || !this.p(animationIndex).equals(player.gdObject.getAnimationFromIndex(player.gdObject.animation))) {
                                    scala.util.boundary.break()(using continue_N183405)
                                }
                                val frame : Int = player.getIndexedAnimationInterface().getFrame()

                                {
                                    var i : Int = animationIndex + 1
                                    while (i < end) {
                                        if (frame == Integer.parseInt(this.p(i))) {
                                            return !this.inverted
                                        }
                                        i += 1
                                    }
                                }
                            }
                        }
                    }
                    return this.inverted
                }
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY())
                return true
            }
            case "MousePointerLock::RequestPointerLock" => {
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY())
                return true
            }
            case "MousePointerLock::ExitPointerLock" => {
                this.state.relativePointer.exit()
                return true
            }
            case "MousePointerLock::isPointerActuallyLocked" => {
                return this.inverted
            }
            case "MousePointerLock::isPointerLockUnavailable" => {
                return !this.inverted
            }
            case "MousePointerLock::isPointerLocked" | "MousePointerLock::isEmulatingPointerLock" => {
                return this.inverted != this.state.relativePointer.active()
            }
            case "MousePointerLock::IsMoving" => {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                return this.inverted != ((this.state.relativePointer.dx != 0) || (this.state.relativePointer.dy != 0))
            }
            case "MousePointerLock::MovementX" | "MousePointerLock::MovementY" => {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                return this.inverted != this.matches((if (this.`type`.endsWith("MovementX")) this.state.relativePointer.dx else this.state.relativePointer.dy), 1)
            }
            case "MousePointerLock::TouchSpeedFactor" => {
                return this.inverted != this.matches(this.state.relativePointer.touchSpeed, 1)
            }
            case "MousePointerLock::SetMovementX" => {
                this.state.relativePointer.dx = this.adjusted(this.state.relativePointer.dx, 1)
                return true
            }
            case "MousePointerLock::SetMovementY" => {
                this.state.relativePointer.dy = this.adjusted(this.state.relativePointer.dy, 1)
                return true
            }
            case "MousePointerLock::SetTouchSpeedFactor" => {
                this.state.relativePointer.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1)
                return true
            }
            case "CursorMovement::CursorIsMoving" => {
                return this.inverted != this.state.cursorMoving(this.util.MouseX(), this.util.MouseY())
            }
            case "CursorMovement::CursorStayStill" => {
                return this.inverted != this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1))
            }
            case "Gamepads::C_Controller_X_is_connected" => {
                return this.inverted != !this.state.gamepadType(this.n(1).toInt).isEmpty()
            }
            case "Gamepads::C_Controller_type" => {

                {
                    val controllerPlayer : Double = this.n(1)
                    val controllerType : String = this.s(2)
                    // The extension accepts array indices 0 through 4. The state stores one-based player IDs.
                    if ((((controllerPlayer < 1) || (controllerPlayer > 5)) || (controllerPlayer != controllerPlayer.toInt)) || controllerType.isEmpty()) {
                        return this.inverted
                    }
                    val controllerName : String = this.state.gamepadType(controllerPlayer.toInt)
                    val length : Int = controllerType.length()

                    {
                        var offset : Int = 0
                        while (offset <= (controllerName.length() - length)) {
                            if (controllerName.regionMatches(true, offset, controllerType, 0, length)) {
                                return !this.inverted
                            }
                            offset += 1
                        }
                    }
                    return this.inverted
                }
                return this.inverted != this.state.held(this.s(3))
            }
            case "Gamepads::C_Axis_pushed" | "SpriteMultitouchJoystick::IsDirectionPushed4Way" => {
                return this.inverted != this.state.held(this.s(3))
            }
            case "Gamepads::C_Button_pressed" => {
                if (this.state.gamepadCount() > 0) {
                    return this.inverted != this.state.buttonHeld(this.n(1).toInt, this.s(2))
                }
                return this.inverted != this.state.held(this.s(2))
            }
            case "SpriteMultitouchJoystick::IsButtonPressed" => {
                return this.inverted != this.state.held(this.s(2))
            }
            case "BackButton::onBackButtonPressed" => {
                return this.inverted != this.state.justPressed("Escape")
            }
            case "KeyFromTextPressed" | "KeyPressed" => {
                return this.inverted != this.state.held(this.s(1))
            }
            case "DeviceVibration::StartVibration" => {
                this.state.vibration.start(this.n(0).toInt)
                return true
            }
            case "DeviceVibration::StartVibrationPattern" => {
                this.state.vibration.startPattern(this.s(0))
                return true
            }
            case "SaveState::SetVariableSaveConfiguration" => {
                this.state.saves.configure(this.p(1), "yes".equalsIgnoreCase(this.p(2)) || _root_.java.lang.Boolean.parseBoolean(this.p(2)), this.s(3))
                return true
            }
            case "SaveState::SaveJustSucceeded" | "SaveState::SaveJustFailed" | "SaveState::LoadJustSucceeded" | "SaveState::LoadJustFailed" => {
                return this.inverted != this.state.saves.completed(this.`type`.startsWith("SaveState::Save"), this.`type`.endsWith("Succeeded"), this.state.frameIndex())
            }
            case "SaveState::TimeSinceLastSave" | "SaveState::TimeSinceLastLoad" => {
                return this.inverted != this.matches(this.state.saves.elapsed(this.`type`.endsWith("Save"), this.state.sceneTime()), 1)
            }
            case "DeviceSensors::ActivateOrientationListener" => {
                this.state.listenForOrientation(true)
                return true
            }
            case "DeviceSensors::DeactivateOrientationListener" => {
                this.state.listenForOrientation(false)
                return true
            }
            case "DeviceSensors::OrientationSensorActive" => {
                return this.inverted != this.state.orientationActive()
            }
            case "DeviceVibration::StopVibration" => {
                this.state.vibration.stop()
                return true
            }
            case "ResetTimer" => {
                this.state.resetTimer(this.s(1))
                return true
            }
            case "NoCollisionPoint" | "AnyCollisionPoint" => {

                {
                    // A negated subevent tests the selection as a whole and does not pick an object.
                    val requireHit : Boolean = this.`type`.equals("AnyCollisionPoint")
                    val pointX : Double = this.n(1)
                    val pointY : Double = this.n(2)
                    this.collect(name, this.selection)

                    {
                        val iterator_N187494 = this.selection.iterator()
                        while (iterator_N187494.hasNext()) {
                            val candidate : GDGameLayer = iterator_N187494.next().asInstanceOf[GDGameLayer]
                            if (!candidate.isDestroyed() && this.state.platforms.contains(candidate, Math.round(pointX + (this.originX * Math.abs(candidate.gdObject.scaleX))).toInt, Math.round(pointY + (this.originY * Math.abs(candidate.gdObject.scaleY))).toInt)) {
                                return this.inverted != requireHit
                            }
                        }
                    }
                    return this.inverted == requireHit
                }
                val matchRequired : Boolean = this.`type`.equals("CursorOnAny")
                val visibleOnly : Boolean = this.`type`.equals("NoCursorOnVisibleObject")
                this.collect(name, this.selection)

                {
                    val iterator_N188068 = this.selection.iterator()
                    while (iterator_N188068.hasNext()) {
                        val candidate : GDGameLayer = iterator_N188068.next().asInstanceOf[GDGameLayer]
                        scala.util.boundary { (continue_N188068 : scala.util.boundary.Label[Unit]) ?=>
                            if (visibleOnly && !candidate.isVisible()) {
                                scala.util.boundary.break()(using continue_N188068)
                            }
                            if (!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                                return this.inverted != matchRequired
                            }
                        }
                    }
                }
                return this.inverted == matchRequired
            }
            case "NoCursorOnVisibleObject" | "NoCursorOnObject" | "CursorOnAny" => {
                val matchRequired : Boolean = this.`type`.equals("CursorOnAny")
                val visibleOnly : Boolean = this.`type`.equals("NoCursorOnVisibleObject")
                this.collect(name, this.selection)

                {
                    val iterator_N188068 = this.selection.iterator()
                    while (iterator_N188068.hasNext()) {
                        val candidate : GDGameLayer = iterator_N188068.next().asInstanceOf[GDGameLayer]
                        scala.util.boundary { (continue_N188068 : scala.util.boundary.Label[Unit]) ?=>
                            if (visibleOnly && !candidate.isVisible()) {
                                scala.util.boundary.break()(using continue_N188068)
                            }
                            if (!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY())) {
                                return this.inverted != matchRequired
                            }
                        }
                    }
                }
                return this.inverted == matchRequired
            }
            case "NoJoystickPressed" | "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" => {
                this.collect(name, this.selection)
                var joystickPressed : Boolean = false

                {
                    val iterator_N188422 = this.selection.iterator()
                    scala.util.boundary { (break_N188422 : scala.util.boundary.Label[Unit]) ?=>
                        while (iterator_N188422.hasNext()) {
                            val joystick : GDGameLayer = iterator_N188422.next().asInstanceOf[GDGameLayer]
                            if (this.state.pressing(joystick)) {
                                joystickPressed = true
                                scala.util.boundary.break()(using break_N188422)
                            }
                        }
                    }
                }
                return this.inverted != ((if ("NoJoystickPressed".equals(this.`type`)) !joystickPressed else joystickPressed))
            }
            case "MouseButtonFromTextPressed" | "SourisBouton" | "MouseButtonPressed" => {
                return this.inverted != this.state.pointerDown(this.s(1))
            }
            case "SwipeGesture::EnableSwipeDetection" => {
                this.state.swipe.enabled = _root_.java.lang.Boolean.parseBoolean(this.p(1))
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false
                }
                return true
            }
            case "SwipeGesture::SetLayer" => {
                this.state.swipe.layer = this.s(2)
                return true
            }
            case "SwipeGesture::DrawSwipe" => {
                this.collect(this.p(1), this.selection)
                if (this.state.swipe.active) {

                    {
                        val iterator_N189072 = this.selection.iterator()
                        while (iterator_N189072.hasNext()) {
                            val painter : GDGameLayer = iterator_N189072.next().asInstanceOf[GDGameLayer]
                            if (painter.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                                val swipe : GDInstructionState.Swipe = this.state.swipe
                                (painter.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]).draw(false, swipe.x - painter.getXP(), swipe.y - painter.getYP(), swipe.lastX - painter.getXP(), swipe.lastY - painter.getYP(), this.n(2).toInt)
                            }
                        }
                    }
                }
                return true
            }
            case "SwipeGesture::IsSwipeInProgress" => {
                return this.inverted != this.state.swipe.active
            }
            case "SwipeGesture::HasSwipeJustEnded" => {
                return this.inverted != (this.state.frameIndex() == this.state.swipe.endFrame)
            }
            case "SwipeGesture::SwipeDirection_4way" => {
                return this.inverted != this.state.swipe.direction(this.s(1))
            }
            case "SwipeGesture::Distance" | "SwipeGesture::Duration" => {
                return this.inverted != this.matches(this.state.swipe.value(this.`type`, this.state.sceneTime()), 1)
            }
            case "AnyKeyPressed" => {
                return this.inverted != this.state.anyKeyPressed()
            }
            case "NbObjet" => {
                return this.inverted != this.matches(this.countInstances(name, this.instanceFilters.length > 0), 1)
            }
            case "KeyReleased" => {
                return this.inverted != this.state.justReleased(this.s(1))
            }
            case "MouseButtonReleased" => {
                return this.inverted != this.state.pointerReleased(this.s(1))
            }
            case "Physics2::GravityY" => {
                this.state.physics().changeGravityY(this)
                return true
            }
            case "Physics2::PrismaticJointLimitsEnabled" | "Physics2::PrismaticJointMotorEnabled" | "Physics2::RevoluteJointLimitsEnabled" | "Physics2::RevoluteJointMotorEnabled" | "Physics2::WheelJointMotorEnabled" => {
                return this.inverted != (this.state.physics().jointValue(this.`type`.substring("Physics2::".length()), this.n(2).toInt) != 0)
            }
            case "Physics2::DistanceJointDampingRatio" | "Physics2::DistanceJointFrequency" | "Physics2::DistanceJointLength" | "Physics2::EnablePrismaticJointLimits" | "Physics2::EnablePrismaticJointMotor" | "Physics2::EnableRevoluteJointMotor" | "Physics2::EnableWheelJointMotor" | "Physics2::FrictionJointMaxForce" | "Physics2::FrictionJointMaxTorque" | "Physics2::GearJointRatio" | "Physics2::MotorJointAngularOffset" | "Physics2::MotorJointCorrectionFactor" | "Physics2::MotorJointMaxForce" | "Physics2::MotorJointMaxTorque" | "Physics2::MotorJointOffset" | "Physics2::MouseJointDampingRatio" | "Physics2::MouseJointFrequency" | "Physics2::MouseJointMaxForce" | "Physics2::PrismaticJointLimits" | "Physics2::PrismaticJointMaxMotorForce" | "Physics2::PrismaticJointMotorSpeed" | "Physics2::RevoluteJointLimits" | "Physics2::RevoluteJointMaxMotorTorque" | "Physics2::RopeJointMaxLength" | "Physics2::WeldJointDampingRatio" | "Physics2::WeldJointFrequency" | "Physics2::WheelJointDampingRatio" | "Physics2::WheelJointFrequency" | "Physics2::RevoluteJointMotorSpeed" | "Physics2::EnableRevoluteJointLimits" | "Physics2::WheelJointMaxMotorTorque" | "Physics2::WheelJointMotorSpeed" => {
                this.state.physics().adjustJoint(this.`type`, this)
                return true
            }
            case "Physics2::Gravity" => {
                this.state.physics().gravity(this.n(2), this.n(3))
                return true
            }
            case "Physics2::TimeScale" => {
                this.state.physics().timeScale(this.n(2))
                return true
            }
            case "Physics2::JointReactionForce" => {
                return this.inverted != this.matches(this.state.physics().reactionForce(this.n(2).toInt), 3)
            }
            case "Physics2::MouseJointTarget" => {
                this.state.physics().target(this.n(2).toInt, this.n(3), this.n(4))
                return true
            }
            case "Physics2::Remove joint" => {
                this.state.physics().remove(this.n(2).toInt)
                return true
            }
            case "HasAnyTouchOrMouseStarted" | "HasAnyTouchStarted" => {
                return this.inverted != this.state.touchStarted
            }
            case "KeyFromTextJustPressed" => {
                return this.inverted != this.state.justPressed(this.s(1))
            }
            case "SetBooleanVariable" => {
                if (name.contains(".")) {
                    val booleanOwner : Object = this.owner(name)
                    val current : Boolean = this.variables.has(booleanOwner, name) && _root_.java.lang.Boolean.TRUE.equals(this.variables.get(booleanOwner, name))
                    this.variables.set(booleanOwner, name, _root_.java.lang.Boolean.valueOf(this.flag(current)))
                    return true
                }
                this.state.eventNumbers.put(name, _root_.java.lang.Double.valueOf((if (this.flag(this.state.eventNumbers.getOrDefault(name, _root_.java.lang.Double.valueOf(0.0)) != 0)) 1.0 else 0.0)))
                return true
            }
            case "BooleanVariable" => {
                if (name.contains(".")) {
                    val booleanOwner : Object = this.owner(name)
                    val current : Boolean = this.variables.has(booleanOwner, name) && _root_.java.lang.Boolean.TRUE.equals(this.variables.get(booleanOwner, name))
                    return this.inverted != (current == _root_.java.lang.Boolean.parseBoolean(this.p(1)))
                }
                return this.inverted != ((this.state.eventNumbers.getOrDefault(name, _root_.java.lang.Double.valueOf(0.0)) != 0) == _root_.java.lang.Boolean.parseBoolean(this.p(1)))
            }
            case "VarGlobalTxt" => {

                {
                    val variable : String = this.structurePath(name)
                    val value : String = (if (this.variables.has(this.game, variable)) String.valueOf(this.variables.get(this.game, variable)) else this.game.implicitStructureStrings.getOrDefault(variable, ""))
                    return this.inverted != GDInstructionOperands.compare(value.compareTo(this.s(2)), this.p(1), 0)
                }
                if (name.endsWith(".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(name.substring(0, name.length() - ".ObjectName()".length()), this.selection)

                    {
                        val iterator_N192887 = this.selection.iterator()
                        while (iterator_N192887.hasNext()) {
                            val candidate : GDGameLayer = iterator_N192887.next().asInstanceOf[GDGameLayer]
                            if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare(candidate.gdObject.name.compareTo(this.s(2)), this.p(1), 0)) {
                                return !this.inverted
                            }
                        }
                    }
                    return this.inverted
                }
                return this.inverted != GDInstructionOperands.compare(this.s(0).compareTo(this.s(2)), this.p(1), 0)
            }
            case "BuiltinCommonInstructions::CompareStrings" => {
                if (name.endsWith(".ObjectName()") && this.state.hasPointerInput()) {
                    this.collect(name.substring(0, name.length() - ".ObjectName()".length()), this.selection)

                    {
                        val iterator_N192887 = this.selection.iterator()
                        while (iterator_N192887.hasNext()) {
                            val candidate : GDGameLayer = iterator_N192887.next().asInstanceOf[GDGameLayer]
                            if ((this.state.pressing(candidate) || this.state.clicked(candidate)) && GDInstructionOperands.compare(candidate.gdObject.name.compareTo(this.s(2)), this.p(1), 0)) {
                                return !this.inverted
                            }
                        }
                    }
                    return this.inverted
                }
                return this.inverted != GDInstructionOperands.compare(this.s(0).compareTo(this.s(2)), this.p(1), 0)
            }
            case "TimerPaused" => {
                return this.inverted != this.state.timerPaused(this.s(1))
            }
            case "PauseTimer" => {
                this.state.pauseTimer(this.s(1), true)
                return true
            }
            case "UnPauseTimer" => {
                this.state.pauseTimer(this.s(1), false)
                return true
            }
            case "RepeatEveryXSeconds::Repeat" => {
                return this.inverted != this.state.repeatEvery(this.s(1), this.n(2))
            }
            case "Timer" => {
                return this.inverted != (this.state.timerSeconds(this.s(2)) >= this.n(1))
            }
            case "KeyFromTextReleased" => {
                return this.inverted != this.state.justReleased(this.s(1))
            }
            case "CompareTimer" => {
                return this.inverted != this.matches(this.state.timerSeconds(this.s(1)), 2)
            }
            case "Inventories::HasItem" => {
                val item : String = this.s(2)
                val itemCount : String = ((("Inventories." + this.s(1)) + ".") + item) + ".Count"
                return this.inverted != ((!item.isEmpty() && this.variables.has(this.scene, itemCount)) && ((this.variables.get(this.scene, itemCount).asInstanceOf[Number]).doubleValue() > 0))
            }
            case "Inventories::AddItem" | "Inventories::RemoveItem" => {
                return this.behaviorExpressions.get(this.`type`).processExtensionParams(Array[Object]("", this.s(1), this.s(2)), new Array[Int](3), new Array[Long](3), new Array[Float](3))
            }
            case "Sticker::IsStuck" | "Sticker::Sticker::IsStuck" => {

                {
                    val first : Int = (if (this.`type`.equals("Sticker::IsStuck")) 1 else 0)
                    this.collect(this.p(first), this.selection)
                    val parents : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(first + 2), parents)
                    if (this.resultNode >= 0) {
                        val matches : GDInstanceSelection = this.state.picks(this.resultNode)
                        matches.reset()
                        var found : Boolean = false

                        {
                            val iterator_N194791 = this.selection.iterator()
                            while (iterator_N194791.hasNext()) {
                                val child : GDGameLayer = iterator_N194791.next().asInstanceOf[GDGameLayer]
                                matches.consider(child)
                                var attached : Boolean = false

                                {
                                    val iterator_N194857 = parents.iterator()
                                    scala.util.boundary { (break_N194857 : scala.util.boundary.Label[Unit]) ?=>
                                        while (iterator_N194857.hasNext()) {
                                            val parent : GDGameLayer = iterator_N194857.next().asInstanceOf[GDGameLayer]
                                            if (this.state.attached(child, parent)) {
                                                attached = true
                                                scala.util.boundary.break()(using break_N194857)
                                            }
                                        }
                                    }
                                }
                                if (attached != this.inverted) {
                                    matches.include(child)
                                    found = true
                                }
                            }
                        }
                        return found
                    }

                    {
                        val iterator_N195125 = this.selection.iterator()
                        while (iterator_N195125.hasNext()) {
                            val child : GDGameLayer = iterator_N195125.next().asInstanceOf[GDGameLayer]

                            {
                                val iterator_N195133 = parents.iterator()
                                while (iterator_N195133.hasNext()) {
                                    val parent : GDGameLayer = iterator_N195133.next().asInstanceOf[GDGameLayer]
                                    if (this.state.attached(child, parent)) {
                                        return !this.inverted
                                    }
                                }
                            }
                        }
                    }
                    return this.inverted
                }
                if (this.distanceTargets) {
                    return this.selectDistanceTargets()
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked)
                }
                this.collect(name, this.selection)
                val destinationsForDistance : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(1), destinationsForDistance)
                val distanceLimit : Double = this.n(2)

                {
                    val iterator_N195626 = this.selection.iterator()
                    while (iterator_N195626.hasNext()) {
                        val from : GDGameLayer = iterator_N195626.next().asInstanceOf[GDGameLayer]
                        scala.util.boundary { (continue_N195626 : scala.util.boundary.Label[Unit]) ?=>
                            if (from.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N195626)
                            }

                            {
                                val iterator_N195664 = destinationsForDistance.iterator()
                                while (iterator_N195664.hasNext()) {
                                    val to : GDGameLayer = iterator_N195664.next().asInstanceOf[GDGameLayer]
                                    scala.util.boundary { (continue_N195664 : scala.util.boundary.Label[Unit]) ?=>
                                        if ((from eq to) || to.isDestroyed()) {
                                            scala.util.boundary.break()(using continue_N195664)
                                        }
                                        val dx : Double = to.gdObject.CenterX() - from.gdObject.CenterX()
                                        val dy : Double = to.gdObject.CenterY() - from.gdObject.CenterY()
                                        if (this.inverted != (Math.sqrt((dx * dx) + (dy * dy)) < distanceLimit)) {
                                            this.pick(picked, from)
                                            return true
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return false
            }
            case "Distance" => {
                if (this.distanceTargets) {
                    return this.selectDistanceTargets()
                }
                if (this.resultNode >= 0) {
                    return this.objects(name, index, picked)
                }
                this.collect(name, this.selection)
                val destinationsForDistance : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(1), destinationsForDistance)
                val distanceLimit : Double = this.n(2)

                {
                    val iterator_N195626 = this.selection.iterator()
                    while (iterator_N195626.hasNext()) {
                        val from : GDGameLayer = iterator_N195626.next().asInstanceOf[GDGameLayer]
                        scala.util.boundary { (continue_N195626 : scala.util.boundary.Label[Unit]) ?=>
                            if (from.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N195626)
                            }

                            {
                                val iterator_N195664 = destinationsForDistance.iterator()
                                while (iterator_N195664.hasNext()) {
                                    val to : GDGameLayer = iterator_N195664.next().asInstanceOf[GDGameLayer]
                                    scala.util.boundary { (continue_N195664 : scala.util.boundary.Label[Unit]) ?=>
                                        if ((from eq to) || to.isDestroyed()) {
                                            scala.util.boundary.break()(using continue_N195664)
                                        }
                                        val dx : Double = to.gdObject.CenterX() - from.gdObject.CenterX()
                                        val dy : Double = to.gdObject.CenterY() - from.gdObject.CenterY()
                                        if (this.inverted != (Math.sqrt((dx * dx) + (dy * dy)) < distanceLimit)) {
                                            this.pick(picked, from)
                                            return true
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return false
            }
            case "LinkTools::LinkPathFinding::MoveTo" | "LinkTools::LinkPathFinding::ForgetPath" | "LinkTools::LinkPathFinding::HasReachedNode" | "LinkTools::LinkPathFinding::HasReachedDestination" | "LinkTools::LinkPathFinding::IsMoving" => {
                return this.inverted != GDLinkedGrid.pathAction(this, this.`type`.substring(this.`type`.lastIndexOf("::") + 2))
            }
            case "LinkTools::CanReach" => {
                return this.canReach(picked)
            }
            case "LinkTools::CanReachWithMaxWeight" | "LinkTools::CanReachWithMaxLength" => {
                return this.inverted != GDLinkedGrid.reach(this, this.resultNode, this.`type`.equals("LinkTools::CanReachWithMaxWeight"))
            }
            case "Isometry::SnapObjectToIsometricVirtualGrid" => {
                return GDLinkedGrid.snap(this)
            }
            case "LinkTools::LinkIsometricRectangularNeighbors" => {
                return GDLinkedGrid.linkIsometric(this)
            }
            case "MinesweeperFunctions::CalculateGridNeighbors" => {
                return this.calculateGridNeighbors()
            }
            case "LinkTools::LinkHexagonalNeighbors" => {
                return this.linkHexagonalNeighbors(picked)
            }
            case "LinkedObjects::PickObjectsLinkedTo" => {
                this.collect(this.p(1), this.selection)
                val sources : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), sources)
                if (!sources.isEmpty() && (picked.length > 0)) {
                    val source : GDGameLayer = this.sourceLayer(sources)
                    sources.clear()
                    sources.add(source)
                }
                val linked : GDInstanceSelection = this.state.picks(this.resultNode)
                linked.reset()
                var foundLink : Boolean = false

                {
                    val iterator_N197062 = this.selection.iterator()
                    while (iterator_N197062.hasNext()) {
                        val candidate : GDGameLayer = iterator_N197062.next().asInstanceOf[GDGameLayer]
                        linked.consider(candidate)

                        {
                            val iterator_N197101 = sources.iterator()
                            scala.util.boundary { (break_N197101 : scala.util.boundary.Label[Unit]) ?=>
                                while (iterator_N197101.hasNext()) {
                                    val source : GDGameLayer = iterator_N197101.next().asInstanceOf[GDGameLayer]
                                    if (candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate)) {
                                        linked.include(candidate)
                                        if (!foundLink) {
                                            this.pick(picked, candidate)
                                        }
                                        foundLink = true
                                        scala.util.boundary.break()(using break_N197101)
                                    }
                                }
                            }
                        }
                    }
                }
                return this.inverted != foundLink
            }
            case "LinkedObjects::RemoveLinkBetween" => {
                this.collect(this.p(1), this.selection)
                val linkedPartners : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), linkedPartners)

                {
                    val iterator_N197587 = this.selection.iterator()
                    while (iterator_N197587.hasNext()) {
                        val source : GDGameLayer = iterator_N197587.next().asInstanceOf[GDGameLayer]

                        {
                            val iterator_N197595 = linkedPartners.iterator()
                            while (iterator_N197595.hasNext()) {
                                val partner : GDGameLayer = iterator_N197595.next().asInstanceOf[GDGameLayer]
                                source.linkedGDGameLayerList.remove(partner)
                                partner.linkedGDGameLayerList.remove(source)
                            }
                        }
                    }
                }
                return true
            }
            case "LinkedObjects::RemoveAllLinksOf" => {
                this.collect(this.p(1), this.selection)

                {
                    val array_N197837 = picked
                    var index_N197837 : Int = 0
                    scala.util.boundary { (break_N197837 : scala.util.boundary.Label[Unit]) ?=>
                        while (index_N197837 < array_N197837.length) {
                            val selectedOwner : GDGameLayer = array_N197837(index_N197837)
                            index_N197837 += 1
                            if ((selectedOwner != null) && this.selection.contains(selectedOwner)) {
                                this.selection.clear()
                                this.selection.add(selectedOwner)
                                scala.util.boundary.break()(using break_N197837)
                            }
                        }
                    }
                }

                {
                    val iterator_N198008 = this.selection.iterator()
                    while (iterator_N198008.hasNext()) {
                        val linkedOwner : GDGameLayer = iterator_N198008.next().asInstanceOf[GDGameLayer]
                        GDInstruction.unlinkAll(linkedOwner)
                    }
                }
                return true
            }
            case "RectangleMovement::MoveToNearestCorner" | "RectangleMovement::MoveAlongBorderOfObject" => {
                return this.followRectangleBorder(picked)
            }
            case "LinkedObjects::LinkObjects" => {
                // At scene startup the two lists can contain preplaced global objects.
                this.collect(this.p(1), this.selection)
                if (this.createdOrbitTarget && (this.selection.size() > 1)) {
                    this.selection.subList(0, this.selection.size() - 1).clear()
                }
                val partners : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), partners)
                if ((this.instanceFilters.length > 0) && (picked.length == 1)) {
                    GDInstruction.restrictLinkSource(this.selection, picked(0))
                    GDInstruction.restrictLinkSource(partners, picked(0))
                }
                if ((this.nearestNode >= 0) && this.state.nearestByNode.containsKey(Integer.valueOf(this.nearestNode))) {
                    val nearest : GDGameLayer = this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))
                    if (this.selection.contains(nearest)) {
                        this.selection.clear()
                        this.selection.add(nearest)
                    }
                    if (partners.contains(nearest)) {
                        partners.clear()
                        partners.add(nearest)
                    }
                }

                {
                    val iterator_N198950 = this.selection.iterator()
                    while (iterator_N198950.hasNext()) {
                        val first : GDGameLayer = iterator_N198950.next().asInstanceOf[GDGameLayer]

                        {
                            val iterator_N198958 = partners.iterator()
                            while (iterator_N198958.hasNext()) {
                                val second : GDGameLayer = iterator_N198958.next().asInstanceOf[GDGameLayer]
                                GDInstruction.link(first, second)
                            }
                        }
                    }
                }
                return true
            }
            case "CharacterMovement::ChooseAnimationDirection" => {
                return this.objects(this.p(1), index, picked)
            }
            case "PickRandomInstance" | "AjoutHasard" => {
                return this.objects((if (this.p(1).isEmpty()) name else this.p(1)), index, picked)
            }
            case "ObjectStack::Contains" | "ObjectStack::ContainsAt" | "ObjectStack::HasOnTop" | "ObjectStack::ContainsBetween" => {
                return this.objects(this.p(3), index, picked)
            }
            case "SnapToGrid::SnapObjectToVirtualGrid" => {
                return this.objects(this.p(1), index, picked)
            }
            case "AjoutObjConcern" | "PickAllInstances" => {
                // A full scene selection succeeds even if the object list is empty.
                this.collect((if (this.p(1).isEmpty()) name else this.p(1)), this.selection)
                return !this.inverted
            }
            case "Raycaster3D::RaycastFromCameraCenter" => {
                return this.inverted != this.castViewRay(picked)
            }
            case "SceneInstancesCount" => {
                return this.inverted != this.matches(this.countInstances(this.p(1), false), 2)
            }
            case "BuiltinCommonInstructions::CompareNumbers" | "Egal" => {
                return this.inverted != this.matches(this.n(0), 1)
            }
            case "RenderToSprite::RenderObject" => {

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return false
                    }
                    val sprites : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), sprites)
                    if (sprites.isEmpty()) {
                        return false
                    }
                    val target : GDGameLayer = (if (this.createdOrbitTarget) sprites.get(sprites.size() - 1) else this.sourceLayer(sprites))
                    return this.state.renderStroke(this.sourceLayer(this.selection), target)
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val canvas : GDGameLayer = this.pickedViewLayer()
                    if (canvas.renderView eq GDRenderView.EMPTY) {
                        canvas.renderView = new GDRenderView()
                    }
                    canvas.renderView.showProject(this.s(2), this.n(3).toInt, this.n(4).toInt)
                    return true
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val target : GDGameLayer = this.pickedViewLayer()
                    if (target.renderView eq GDRenderView.EMPTY) {
                        target.renderView = new GDRenderView()
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2))
                    return true
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val focus : GDObject = this.pickedViewLayer().gdObject
                    val camera : String = this.s(6)
                    val width : Int = this.util.SceneWindowWidth()
                    val height : Int = this.util.SceneWindowHeight()
                    val left : Int = Math.max(this.n(2).toInt, Math.min(this.n(4).toInt - width, focus.X() + ((focus.width - width) / 2)))
                    val top : Int = Math.max(this.n(3).toInt, Math.min(this.n(5).toInt - height, focus.Y() + ((focus.height - height) / 2)))
                    this.state.centerWorldView(camera, left, top)
                    return true
                }
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus : GDObject = this.selection.get(0).gdObject
                    val camera : String = this.s(3)
                    val left : Int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                    val top : Int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    val physicsTarget : Boolean = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top)
                    }
                }
                return true
            }
            case "AllBinaryProject::Show" => {

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val canvas : GDGameLayer = this.pickedViewLayer()
                    if (canvas.renderView eq GDRenderView.EMPTY) {
                        canvas.renderView = new GDRenderView()
                    }
                    canvas.renderView.showProject(this.s(2), this.n(3).toInt, this.n(4).toInt)
                    return true
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val target : GDGameLayer = this.pickedViewLayer()
                    if (target.renderView eq GDRenderView.EMPTY) {
                        target.renderView = new GDRenderView()
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2))
                    return true
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val focus : GDObject = this.pickedViewLayer().gdObject
                    val camera : String = this.s(6)
                    val width : Int = this.util.SceneWindowWidth()
                    val height : Int = this.util.SceneWindowHeight()
                    val left : Int = Math.max(this.n(2).toInt, Math.min(this.n(4).toInt - width, focus.X() + ((focus.width - width) / 2)))
                    val top : Int = Math.max(this.n(3).toInt, Math.min(this.n(5).toInt - height, focus.Y() + ((focus.height - height) / 2)))
                    this.state.centerWorldView(camera, left, top)
                    return true
                }
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus : GDObject = this.selection.get(0).gdObject
                    val camera : String = this.s(3)
                    val left : Int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                    val top : Int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    val physicsTarget : Boolean = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top)
                    }
                }
                return true
            }
            case "RenderToSprite::RenderScene" => {

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val target : GDGameLayer = this.pickedViewLayer()
                    if (target.renderView eq GDRenderView.EMPTY) {
                        target.renderView = new GDRenderView()
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2))
                    return true
                }

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val focus : GDObject = this.pickedViewLayer().gdObject
                    val camera : String = this.s(6)
                    val width : Int = this.util.SceneWindowWidth()
                    val height : Int = this.util.SceneWindowHeight()
                    val left : Int = Math.max(this.n(2).toInt, Math.min(this.n(4).toInt - width, focus.X() + ((focus.width - width) / 2)))
                    val top : Int = Math.max(this.n(3).toInt, Math.min(this.n(5).toInt - height, focus.Y() + ((focus.height - height) / 2)))
                    this.state.centerWorldView(camera, left, top)
                    return true
                }
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus : GDObject = this.selection.get(0).gdObject
                    val camera : String = this.s(3)
                    val left : Int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                    val top : Int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    val physicsTarget : Boolean = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top)
                    }
                }
                return true
            }
            case "FixCamera" => {

                {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    val focus : GDObject = this.pickedViewLayer().gdObject
                    val camera : String = this.s(6)
                    val width : Int = this.util.SceneWindowWidth()
                    val height : Int = this.util.SceneWindowHeight()
                    val left : Int = Math.max(this.n(2).toInt, Math.min(this.n(4).toInt - width, focus.X() + ((focus.width - width) / 2)))
                    val top : Int = Math.max(this.n(3).toInt, Math.min(this.n(5).toInt - height, focus.Y() + ((focus.height - height) / 2)))
                    this.state.centerWorldView(camera, left, top)
                    return true
                }
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus : GDObject = this.selection.get(0).gdObject
                    val camera : String = this.s(3)
                    val left : Int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                    val top : Int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    val physicsTarget : Boolean = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top)
                    }
                }
                return true
            }
            case "CentreCamera" | "CenterCameraOnObject" => {
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    val focus : GDObject = this.selection.get(0).gdObject
                    val camera : String = this.s(3)
                    val left : Int = (focus.X() + (focus.width / 2)) - (this.util.SceneWindowWidth() / 2)
                    val top : Int = (focus.Y() + (focus.height / 2)) - (this.util.SceneWindowHeight() / 2)
                    if (this.roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    val physicsTarget : Boolean = this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center")
                    if (physicsTarget && ("yes".equalsIgnoreCase(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    // Adding the previous view origin again would move the camera every frame.
                    if (((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics()) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, this.state.cameraLeft(camera) + left, this.state.cameraTop(camera) + top)
                    }
                }
                return true
            }
            case "SceneJustResumed" => {
                return this.inverted != this.state.resumed
            }
            case "WithThreeJS::Rotate3DCameraLikeHead" => {
                val sign : Int = (if ("-".equals(this.p(1))) -1 else 1)
                if ("=".equals(this.p(1))) {
                    this.state.cameraPitch = 0
                    this.state.cameraYaw = 0
                }
                if (!this.p(2).isEmpty()) {
                    this.state.cameraPitch += sign * this.n(2)
                }
                if (!this.p(3).isEmpty()) {
                    this.state.cameraYaw += sign * this.n(3)
                }
                return true
            }
            case "ChangeTimeScale" => {
                val scale : Double = this.n(1)
                if ((scale >= 0) && _root_.java.lang.Double.isFinite(scale)) {
                    this.state.timeScale = scale
                }
                return true
            }
            case "ChangeLayerTimeScale" => {
                val layerScale : Double = this.n(2)
                if ((layerScale >= 0) && _root_.java.lang.Double.isFinite(layerScale)) {
                    this.state.layerTimeScale.put(this.s(1), _root_.java.lang.Double.valueOf(layerScale))
                }
                return true
            }
            case "TimeScale" => {
                return this.inverted != this.matches(this.state.timeScale, 1)
            }
            case "CameraCenterX" => {
                return this.inverted != this.matches(this.state.cameraLeft(this.s(3)) + (this.util.SceneWindowWidth() / 2.0), 1)
            }
            case "CameraCenterY" => {
                return this.inverted != this.matches(this.state.cameraTop(this.s(3)) + (this.util.SceneWindowHeight() / 2.0), 1)
            }
            case "LayerTimeScale" => {
                return this.inverted != this.matches(this.state.layerTimeScale.getOrDefault(this.s(1), _root_.java.lang.Double.valueOf(1.0)), 2)
            }
            case _ => {
                return this.objects(name, index, picked)
            }
        }
        throw new IllegalStateException()
    }

    def withNumberFilter(name : String, operator : String, value : String, inverted : Boolean) : GDInstruction = {
        this.numberFilters.add(Array[String](name, operator, value, _root_.java.lang.Boolean.toString(inverted)))
        return this
    }

    private def matchesNumbers(anyType : GDObject) : Boolean = {

        {
            val iterator_N204616 = this.numberFilters.iterator()
            while (iterator_N204616.hasNext()) {
                val filter : Array[String] = iterator_N204616.next().asInstanceOf[Array[String]]
                val value : Double = this.numericVariable(anyType, filter(0))
                if (_root_.java.lang.Boolean.parseBoolean(filter(3)) == GDInstructionOperands.compare(value, filter(1), this.number(filter(2)))) {
                    return false
                }
            }
        }
        return true
    }

    def withStringFilter(name : String, operator : String, text : String, inverted : Boolean) : GDInstruction = {
        this.stringFilters.add(Array[String](name, operator, text, _root_.java.lang.Boolean.toString(inverted)))
        return this
    }

    def withCaptionFilter(operator : String, text : String, inverted : Boolean) : GDInstruction = {
        this.captionFilters.add(Array[String](operator, text, _root_.java.lang.Boolean.toString(inverted)))
        return this
    }

    private def matchesCaptions(layer : GDGameLayer) : Boolean = {

        {
            val iterator_N205509 = this.captionFilters.iterator()
            while (iterator_N205509.hasNext()) {
                val filter : Array[String] = iterator_N205509.next().asInstanceOf[Array[String]]
                val comparison : Int = layer.Text().compareTo(this.text(filter(1)))
                if (_root_.java.lang.Boolean.parseBoolean(filter(2)) == GDInstructionOperands.compare(comparison, filter(0), 0)) {
                    return false
                }
            }
        }
        return true
    }

    private def matchesStrings(anyType : GDObject) : Boolean = {

        {
            val iterator_N205831 = this.stringFilters.iterator()
            while (iterator_N205831.hasNext()) {
                val filter : Array[String] = iterator_N205831.next().asInstanceOf[Array[String]]
                val stored : String = (if (this.variables.has(anyType, filter(0))) this.variables.get(anyType, filter(0)).toString() else "")
                if (_root_.java.lang.Boolean.parseBoolean(filter(3)) == GDInstructionOperands.compare(stored.compareTo(this.text(filter(2))), filter(1), 0)) {
                    return false
                }
            }
        }
        return true
    }

    def withAccumulatedForce() : GDInstruction = {
        this.accumulatedForce = true
        return this
    }

    def withBehaviorAction(node : GDNode, defaults : Array[String]) : GDInstruction = {
        this.behaviorAction = true
        this.behaviorExpressions.put(this.`type`, node)
        this.behaviorDefaults = defaults
        return this
    }

    def withHealthDefaults(initial : String, maximum : String) : GDInstruction = {
        this.healthDefaults = Array[Array[String]](Array[String]("Health", "Number", initial), Array[String]("CurrentHealth", "Number", initial), Array[String]("MaxHealth", "Number", maximum))
        return this
    }

    def withSwipe(seconds : Double, distance : Double) : GDInstruction = {
        this.swipeSeconds = seconds
        this.swipeDistance = distance
        return this
    }

    def withBehaviorExpression(function : String, node : GDNode) : GDInstruction = {
        this.behaviorExpressions.put(function, node)
        return this
    }

    override def behaviorValue(layer : GDGameLayer, function : String, argument : String) : Double = {
        val name : String = function.replace("::this.gdUtil.", "::")
        if (name.endsWith("::JoystickAngle")) {
            return this.state.joystick(layer, true)
        }
        if (name.endsWith("::JoystickForce")) {
            return this.state.joystick(layer, false)
        }
        if (name.endsWith(".ObjectStack::Height")) {
            return this.state.stack(layer).size()
        }
        if (name.endsWith(".ObjectStack::HeightOf")) {
            val elements : ArrayList[GDGameLayer] = new ArrayList()
            this.collect(argument.trim(), elements)
            if (elements.isEmpty()) {
                return -1
            }
            val stack : ArrayList[GDGameLayer] = this.state.stack(layer)
            if ((this.selected < this.selection.size()) && elements.contains(this.selection.get(this.selected))) {
                return stack.indexOf(this.selection.get(this.selected))
            }
            return stack.indexOf(this.sourceLayer(elements))
        }
        if (name.endsWith(".ObjectSpawner::SpawnerCapacity")) {
            return this.state.spawner(layer).capacity_GDObjectSpawner
        }
        if (name.endsWith(".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).period_GDObjectSpawner
        }
        if (name.endsWith("::AimingAngle") || name.contains(".PlayingCard::")) {
            return super.behaviorValue(layer, function, argument)
        }
        val expression : GDNode = this.behaviorExpressions.get(name)
        if (expression == null) {
            return super.behaviorValue(layer, function, argument)
        }
        val behavior : String = name.substring(name.indexOf('.') + 1, name.indexOf("::"))
        val arguments : Array[Object] = (if (argument.isEmpty()) Array[Object]("", layer, behavior) else Array[Object]("", layer, behavior, _root_.java.lang.Double.valueOf(this.number(argument))))
        expression.processExtensionParams(arguments, new Array[Int](arguments.length), new Array[Long](arguments.length), new Array[Float](arguments.length))
        return (expression.getReturnValue().asInstanceOf[Number]).doubleValue()
    }

    def withButtonFilter(`type` : String, inverted : Boolean) : GDInstruction = {
        this.buttonFilter = `type`
        this.buttonInverted = inverted
        return this
    }

    private def buttonMatches(layer : GDGameLayer, `type` : String) : Boolean = {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        if (`type`.endsWith("::IsClicked")) {
            return this.state.clicked(layer)
        }
        if (`type`.endsWith("::IsPressed")) {
            return this.state.pressing(layer)
        }
        if (`type`.endsWith("::IsPressedOutside")) {
            return this.state.pressedOutside(layer)
        }
        val over : Boolean = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
        if (`type`.endsWith("::IsHovered")) {
            return over && !this.state.pressing(layer)
        }
        return (!over && !this.state.pressing(layer)) && !this.state.pressedOutside(layer)
    }

    def withPointerSelection(name : String) : GDInstruction = {
        this.pointerSelection = name
        return this
    }

    def withCollisionOrigin(x : Double, y : Double) : GDInstruction = {
        this.originX = x
        this.originY = y
        return this
    }

    def withPointerSource() : GDInstruction = {
        this.pointerSource = true
        return this
    }

    def withPointerFilter() : GDInstruction = {
        this.pointerFilter = true
        return this
    }

    def withCreatedMarchingField(width : Int, height : Int) : GDInstruction = {
        this.fieldCellWidth = width
        this.fieldCellHeight = height
        return this.withNewestInstance()
    }

    def withNewestStackMember() : GDInstruction = {
        this.newestStackMember = true
        return this
    }

    def withCreatedOrbitTarget() : GDInstruction = {
        return this.withNewestInstance()
    }

    def withNewestInstance() : GDInstruction = {
        this.createdOrbitTarget = true
        return this
    }

    def withPlatformCollisionSelection() : GDInstruction = {
        this.platformCollisionSelection = true
        return this
    }

    def withIteratedCollisionTarget() : GDInstruction = {
        this.iteratedCollisionTarget = true
        return this
    }

    def withCollisionSlot(slot : Int) : GDInstruction = {
        this.collisionSlot = slot
        return this
    }

    private def followRectangleBorder(picked : Array[GDGameLayer]) : Boolean = {
        this.collect(this.p(1), this.selection)
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked(0))
        }
        val centers : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(3), centers)
        val chooseCorner : Boolean = this.`type`.equals("RectangleMovement::MoveToNearestCorner")

        {
            val iterator_N218518 = this.selection.iterator()
            while (iterator_N218518.hasNext()) {
                val moving : GDGameLayer = iterator_N218518.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N218518 : scala.util.boundary.Label[Unit]) ?=>
                    if (moving.isDestroyed() || (moving.rectanglePath eq GDRectanglePath.EMPTY)) {
                        scala.util.boundary.break()(using continue_N218518)
                    }
                    var selectedCenter : Int = -1
                    var distance : Double = _root_.java.lang.Double.POSITIVE_INFINITY

                    {
                        var i : Int = 0
                        scala.util.boundary { (break_N218669 : scala.util.boundary.Label[Unit]) ?=>
                            while (i < centers.size()) {
                                scala.util.boundary { (continue_N218669 : scala.util.boundary.Label[Unit]) ?=>
                                    val center : GDGameLayer = centers.get(i)
                                    if ((moving eq center) || center.isDestroyed()) {
                                        scala.util.boundary.break()(using continue_N218669)
                                    }
                                    if (moving.linkedGDGameLayerList.contains(center)) {
                                        selectedCenter = i
                                        scala.util.boundary.break()(using break_N218669)
                                    }
                                    val nextDistance : Double = GDInstructionOperands.distanceToClosestEdge(center, moving)
                                    if (nextDistance < distance) {
                                        distance = nextDistance
                                        selectedCenter = i
                                    }
                                }
                                i += 1
                            }
                        }
                    }
                    if (selectedCenter < 0) {
                        scala.util.boundary.break()(using continue_N218518)
                    }
                    val center : GDGameLayer = centers.get(selectedCenter)
                    if (!moving.linkedGDGameLayerList.contains(center)) {
                        GDInstruction.link(moving, center)
                        this.variables.set(moving.gdObject, "__RectangleMovement.Linked", _root_.java.lang.Boolean.valueOf(true))
                        this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", _root_.java.lang.Double.valueOf(distance))
                    }
                    val path : GDRectanglePath = moving.rectanglePath
                    path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"))
                    path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"))
                    path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"))
                    path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"))
                    if (chooseCorner) {
                        path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
                    }
                }
            }
        }
        return true
    }

    def withUnlinkOnDelete() : GDInstruction = {
        this.unlinkOnDelete = true
        return this
    }

    private def canPutBomb(player : GDGameLayer) : Boolean = {
        val settings : String = ("__behavior." + this.p(1)) + "."
        val capacity : Int = this.numericVariable(player.gdObject, settings + "BombCapacity").toInt
        val id : Int = this.numericVariable(player.gdObject, settings + "Id").toInt
        val x : Int = GDInstruction.bombCoordinate(player.gdObject.X())
        val y : Int = GDInstruction.bombCoordinate(player.gdObject.Y())
        this.collectScene(this.p(2), this.state.bombCandidates)
        var owned : Int = 0

        {
            val iterator_N221381 = this.state.bombCandidates.iterator()
            while (iterator_N221381.hasNext()) {
                val bomb : GDGameLayer = iterator_N221381.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N221381 : scala.util.boundary.Label[Unit]) ?=>
                    if (bomb.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N221381)
                    }
                    if ((bomb.gdObject.X() == x) && (bomb.gdObject.Y() == y)) {
                        return false
                    }
                    if (this.numericVariable(bomb.gdObject, ("__behavior." + this.p(3)) + ".PlayerId") == id) {
                        owned += 1
                    }
                }
            }
        }
        return owned < capacity
    }

    private def putBomb(player : GDGameLayer) : Unit = {
        val factory : GDExtensionObjectList = this.namedObjects.get(this.p(2))
        if ((factory == null) || !this.canPutBomb(player)) {
            return
        }
        val settings : String = ("__behavior." + this.p(1)) + "."
        val id : Int = this.numericVariable(player.gdObject, settings + "Id").toInt
        val range : Int = this.numericVariable(player.gdObject, settings + "BombRange").toInt
        val x : Int = GDInstruction.bombCoordinate(player.gdObject.X())
        val y : Int = GDInstruction.bombCoordinate(player.gdObject.Y())
        val bomb : GDGameLayer = factory.create(this.state, x, y, "")
        val behavior : String = ("__behavior." + this.p(3)) + "."
        this.variables.set(bomb.gdObject, behavior + "PlayerId", Integer.valueOf(id))
        this.variables.set(bomb.gdObject, this.p(3) + "::PlayerId", Integer.valueOf(id))
        this.variables.set(bomb.gdObject, behavior + "ExplosionRange", Integer.valueOf(range))
        this.variables.set(bomb.gdObject, "IsOverlaping." + id, _root_.java.lang.Boolean.valueOf(true))
        this.state.resetObjectTimer(bomb, "Detonator")
        bomb.gdObject.zOrder = (bomb.gdObject.placementDepthBase + y) + GDInstruction.BOMB_DEPTH
        bomb.moveDXYZ(0, 0, bomb.gdObject.zOrder - bomb.getZP())
        this.state.updateDepth(bomb)
    }

    private def bombContact(player : GDGameLayer, allow : Boolean) : Unit = {
        val key : String = "IsOverlaping." + this.numericVariable(player.gdObject, ("__behavior." + this.p(1)) + ".Id").toInt
        this.collectScene(this.p(2), this.state.bombCandidates)

        {
            val iterator_N223189 = this.state.bombCandidates.iterator()
            while (iterator_N223189.hasNext()) {
                val bomb : GDGameLayer = iterator_N223189.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N223189 : scala.util.boundary.Label[Unit]) ?=>
                    if (bomb.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N223189)
                    }
                    val touching : Boolean = GDInstruction.intersects(player, bomb)
                    if (allow) {
                        if (touching) {
                            this.variables.set(bomb.gdObject, key, _root_.java.lang.Boolean.valueOf(true))
                        }
                        scala.util.boundary.break()(using continue_N223189)
                    }
                    if (_root_.java.lang.Boolean.TRUE.equals(this.variables.get(bomb.gdObject, key))) {
                        val distance : Double = Math.hypot(player.gdObject.CenterX() - bomb.gdObject.CenterX(), player.gdObject.CenterY() - bomb.gdObject.CenterY())
                        if (distance <= GDInstruction.BOMB_CLEARANCE) {
                            scala.util.boundary.break()(using continue_N223189)
                        }
                        this.variables.set(bomb.gdObject, key, _root_.java.lang.Boolean.valueOf(false))
                    }
                    if (touching) {
                        this.state.topDown.separate(player, bomb)
                    }
                }
            }
        }
    }

    private def calculateGridNeighbors() : Boolean = {
        this.collect(this.p(1), this.selection)
        val neighbors : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(2), neighbors)

        {
            val iterator_N224077 = this.selection.iterator()
            while (iterator_N224077.hasNext()) {
                val cell : GDGameLayer = iterator_N224077.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N224077 : scala.util.boundary.Label[Unit]) ?=>
                    if (cell.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N224077)
                    }
                    val tile : GDObject = cell.gdObject
                    val centerX : Int = tile.CenterX()
                    val centerY : Int = tile.CenterY()
                    var count : Int = 0
                    // The source samples one tile width in either direction. A position counts at most once.

                    {
                        var row : Int = -1
                        while (row <= 1) {

                            {
                                var column : Int = -1
                                while (column <= 1) {
                                    val x : Int = centerX + (column * tile.width)
                                    val y : Int = centerY + (row * tile.width)

                                    {
                                        val iterator_N224444 = neighbors.iterator()
                                        scala.util.boundary { (break_N224444 : scala.util.boundary.Label[Unit]) ?=>
                                            while (iterator_N224444.hasNext()) {
                                                val neighbor : GDGameLayer = iterator_N224444.next().asInstanceOf[GDGameLayer]
                                                scala.util.boundary { (continue_N224444 : scala.util.boundary.Label[Unit]) ?=>
                                                    if ((neighbor eq cell) || neighbor.isDestroyed()) {
                                                        scala.util.boundary.break()(using continue_N224444)
                                                    }
                                                    if (this.linkPoint(neighbor, x + (this.originX * Math.abs(neighbor.gdObject.scaleX)), y + (this.originY * Math.abs(neighbor.gdObject.scaleY)))) {
                                                        count += 1
                                                        scala.util.boundary.break()(using break_N224444)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    column += 1
                                }
                            }
                            row += 1
                        }
                    }
                    this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, Integer.valueOf(count))
                }
            }
        }
        return true
    }

    private def linkHexagonalNeighbors(picked : Array[GDGameLayer]) : Boolean = {
        this.collect(this.p(1), this.selection)
        if (picked.length == 1) {
            GDInstruction.restrictLinkSource(this.selection, picked(0))
        }
        val neighbors : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(2), neighbors)
        val width : Double = this.n(3)
        val row : Double = this.n(4) * 0.75

        {
            val iterator_N225372 = this.selection.iterator()
            while (iterator_N225372.hasNext()) {
                val source : GDGameLayer = iterator_N225372.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N225372 : scala.util.boundary.Label[Unit]) ?=>
                    if (source.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N225372)
                    }

                    {
                        val iterator_N225410 = neighbors.iterator()
                        while (iterator_N225410.hasNext()) {
                            val neighbor : GDGameLayer = iterator_N225410.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N225410 : scala.util.boundary.Label[Unit]) ?=>
                                if ((neighbor eq source) || neighbor.isDestroyed()) {
                                    scala.util.boundary.break()(using continue_N225410)
                                }
                                val x : Double = source.gdObject.X() + (this.originX * Math.abs(neighbor.gdObject.scaleX))
                                val y : Double = source.gdObject.Y() + (this.originY * Math.abs(neighbor.gdObject.scaleY))
                                if (((((this.linkPoint(neighbor, x + width, y) || this.linkPoint(neighbor, x - width, y)) || this.linkPoint(neighbor, x + (width / 2), y + row)) || this.linkPoint(neighbor, x - (width / 2), y + row)) || this.linkPoint(neighbor, x + (width / 2), y - row)) || this.linkPoint(neighbor, x - (width / 2), y - row)) {
                                    GDInstruction.link(source, neighbor)
                                }
                            }
                        }
                    }
                }
            }
        }
        return true
    }

    private def linkPoint(neighbor : GDGameLayer, x : Double, y : Double) : Boolean = {
        return this.state.platforms.contains(neighbor, Math.round(x).toInt, Math.round(y).toInt)
    }

    // Its two object-list parameters have no depth limit (unlike CanReachWithMaxLength).
    private def canReach(picked : Array[GDGameLayer]) : Boolean = {
        val result : GDInstanceSelection = this.state.picks(this.resultNode)
        result.reset()
        this.collectScene(this.p(1), this.selection)

        {
            val iterator_N226680 = this.selection.iterator()
            while (iterator_N226680.hasNext()) {
                val candidate : GDGameLayer = iterator_N226680.next().asInstanceOf[GDGameLayer]
                result.consider(candidate)
            }
        }
        this.collect(this.p(1), this.selection)
        val remaining : IdentityHashMap[GDGameLayer, _root_.java.lang.Boolean] = new IdentityHashMap()

        {
            val iterator_N226877 = this.selection.iterator()
            while (iterator_N226877.hasNext()) {
                val candidate : GDGameLayer = iterator_N226877.next().asInstanceOf[GDGameLayer]
                if (!candidate.isDestroyed()) {
                    remaining.put(candidate, _root_.java.lang.Boolean.TRUE)
                }
            }
        }
        val queue : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(2), queue)
        var head : Int = 0
        var distance : Int = 0
        var found : Boolean = false

        {
            while (head < queue.size()) {
                val end : Int = queue.size()

                {
                    while (head < end) {
                        scala.util.boundary { (continue_N227246 : scala.util.boundary.Label[Unit]) ?=>
                            val source : GDGameLayer = queue.get({ val value_N227289 = head; head += 1; value_N227289 })
                            if (source.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N227246)
                            }
                            if (distance == 0) {
                                this.variables.set(source.gdObject, "__linkTools.weightSum", Integer.valueOf(0))
                            }
                            val links : BasicArrayList = source.linkedGDGameLayerList

                            {
                                var i : Int = 0
                                while (i < links.size()) {
                                    scala.util.boundary { (continue_N227478 : scala.util.boundary.Label[Unit]) ?=>
                                        val adjacent : GDGameLayer = links.get(i).asInstanceOf[GDGameLayer]
                                        if (remaining.remove(adjacent) == null) {
                                            scala.util.boundary.break()(using continue_N227478)
                                        }
                                        result.include(adjacent)
                                        this.variables.set(adjacent.gdObject, "__linkTools.weightSum", Integer.valueOf(distance + 1))
                                        queue.add(adjacent)
                                        if (!found) {
                                            this.pick(picked, adjacent)
                                        }
                                        found = true
                                    }
                                    i += 1
                                }
                            }
                        }
                    }
                }
                distance += 1
            }
        }
        return this.inverted != found
    }

    def withCollisionPair(output : Int, moving : Boolean) : GDInstruction = {
        this.resultNode = output
        this.pairSelection = true
        this.movingPair = moving
        return this
    }

    private def selectPhysicsPairs() : Boolean = {
        val matches : GDInstanceSelection = this.state.picks(this.resultNode)
        matches.reset()
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(2), targets)
        val started : Boolean = this.`type`.equals("Physics2::CollisionStarted")

        {
            val iterator_N228466 = this.selection.iterator()
            while (iterator_N228466.hasNext()) {
                val layer : GDGameLayer = iterator_N228466.next().asInstanceOf[GDGameLayer]
                matches.consider(layer)
            }
        }
        if (!this.inverted) {

            {
                val iterator_N228573 = targets.iterator()
                while (iterator_N228573.hasNext()) {
                    val target : GDGameLayer = iterator_N228573.next().asInstanceOf[GDGameLayer]
                    matches.consider(target)
                }
            }
        }
        var found : Boolean = false

        {
            val iterator_N228683 = this.selection.iterator()
            while (iterator_N228683.hasNext()) {
                val layer : GDGameLayer = iterator_N228683.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N228683 : scala.util.boundary.Label[Unit]) ?=>
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N228683)
                    }
                    var hit : Boolean = false

                    {
                        val iterator_N228748 = targets.iterator()
                        while (iterator_N228748.hasNext()) {
                            val target : GDGameLayer = iterator_N228748.next().asInstanceOf[GDGameLayer]
                            if (((layer ne target) && !target.isDestroyed()) && this.state.physics().touching(layer, target, started)) {
                                hit = true
                                if (!this.inverted) {
                                    matches.include(target)
                                }
                            }
                        }
                    }
                    if (hit != this.inverted) {
                        matches.include(layer)
                        found = true
                    }
                }
            }
        }
        return found
    }

    private def selectPair() : Boolean = {
        val matches : GDInstanceSelection = this.state.picks(this.resultNode)
        matches.reset()
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(1), targets)

        {
            val iterator_N229363 = this.selection.iterator()
            while (iterator_N229363.hasNext()) {
                val layer : GDGameLayer = iterator_N229363.next().asInstanceOf[GDGameLayer]
                matches.consider(layer)
            }
        }

        {
            val iterator_N229446 = targets.iterator()
            while (iterator_N229446.hasNext()) {
                val layer : GDGameLayer = iterator_N229446.next().asInstanceOf[GDGameLayer]
                matches.consider(layer)
            }
        }
        var found : Boolean = false

        {
            val iterator_N229553 = this.selection.iterator()
            while (iterator_N229553.hasNext()) {
                val source : GDGameLayer = iterator_N229553.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N229553 : scala.util.boundary.Label[Unit]) ?=>
                    if (source.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N229553)
                    }
                    var blocked : Boolean = false

                    {
                        val iterator_N229618 = targets.iterator()
                        scala.util.boundary { (break_N229618 : scala.util.boundary.Label[Unit]) ?=>
                            while (iterator_N229618.hasNext()) {
                                val target : GDGameLayer = iterator_N229618.next().asInstanceOf[GDGameLayer]
                                scala.util.boundary { (continue_N229618 : scala.util.boundary.Label[Unit]) ?=>
                                    if ((source eq target) || target.isDestroyed()) {
                                        scala.util.boundary.break()(using continue_N229618)
                                    }
                                    val a : GDObject = source.gdObject
                                    val b : GDObject = target.gdObject
                                    val x : Double = a.X() - (a.boxOriginX * Math.abs(a.scaleX))
                                    val y : Double = a.Y() - (a.boxOriginY * Math.abs(a.scaleY))
                                    val u : Double = b.X() - (b.boxOriginX * Math.abs(b.scaleX))
                                    val v : Double = b.Y() - (b.boxOriginY * Math.abs(b.scaleY))
                                    if (((((x + a.width) <= u) || (x >= (u + b.width))) || ((y + a.height) <= v)) || (y >= (v + b.height))) {
                                        scala.util.boundary.break()(using continue_N229618)
                                    }
                                    if (this.inverted) {
                                        blocked = true
                                        scala.util.boundary.break()(using break_N229618)
                                    }
                                    if (this.movingPair) {
                                        if (((this.pairFrame == this.state.frameIndex()) && (this.previousPairX == a.X())) && (this.previousPairY == a.Y())) {
                                            throw new IllegalStateException("Collision loop did not move " + a.name)
                                        }
                                        this.pairFrame = this.state.frameIndex()
                                        this.previousPairX = a.X()
                                        this.previousPairY = a.Y()
                                    }
                                    matches.include(source)
                                    matches.include(target)
                                    return true
                                }
                            }
                        }
                    }
                    if (this.inverted && !blocked) {
                        matches.include(source)
                        found = true
                    }
                }
            }
        }
        return found
    }

    private def saveActionPair(source : GDGameLayer, target : GDGameLayer) : Unit = {
        this.collisionContext(0) = source
        this.collisionContext(1) = target
        this.pick(this.collisionContext, source)
        val targetIndex : Int = this.collisionActionOffset + this.collisionSlot
        if ((this.collisionSlot >= 0) && (targetIndex < this.collisionContext.length)) {
            this.collisionContext(targetIndex) = target
        }
    }

    private def filteredContact(source : GDGameLayer, target : GDGameLayer) : Boolean = {
        val a : GDObject = source.gdObject
        val b : GDObject = target.gdObject
        if (((this.parameters.length > 4) && (a.Angle() == 0)) && (b.Angle() == 0)) {
            val tolerance : Int = (if ("yes".equals(this.p(4))) 1 else 0)
            return ((((a.X() + a.width) >= (b.X() + tolerance)) && ((b.X() + b.width) >= (a.X() + tolerance))) && ((a.Y() + a.height) >= (b.Y() + tolerance))) && ((b.Y() + b.height) >= (a.Y() + tolerance))
        }
        return GDInstruction.intersects(source, target)
    }

    private def collisionSelection(picked : Array[GDGameLayer]) : Boolean = {
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(1), targets)
        val filter : Boolean = this.`type`.equals("CollisionNP")
        val selection : GDInstanceSelection = this.state.picks(this.resultNode)
        if (filter) {
            selection.reset()
        }
        var matched : Boolean = false

        {
            val iterator_N232392 = this.selection.iterator()
            while (iterator_N232392.hasNext()) {
                val source : GDGameLayer = iterator_N232392.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N232392 : scala.util.boundary.Label[Unit]) ?=>
                    if (source.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N232392)
                    }
                    var overlap : Boolean = false

                    {
                        val iterator_N232457 = targets.iterator()
                        scala.util.boundary { (break_N232457 : scala.util.boundary.Label[Unit]) ?=>
                            while (iterator_N232457.hasNext()) {
                                val target : GDGameLayer = iterator_N232457.next().asInstanceOf[GDGameLayer]
                                scala.util.boundary { (continue_N232457 : scala.util.boundary.Label[Unit]) ?=>
                                    if ((source eq target) || target.isDestroyed()) {
                                        scala.util.boundary.break()(using continue_N232457)
                                    }
                                    overlap = (if (filter) this.filteredContact(source, target) else GDInstruction.intersects(source, target))
                                    if (overlap) {
                                        // Legacy sibling actions consume the first matching pair through the shared object slots.
                                        if (((filter && !matched) && !this.inverted) && (this.collisionActionOffset >= 0)) {
                                            this.saveActionPair(source, target)
                                        }
                                        scala.util.boundary.break()(using break_N232457)
                                    }
                                }
                            }
                        }
                    }
                    if (filter) {
                        selection.consider(source)
                        if (this.inverted != overlap) {
                            if (!matched) {
                                this.pick(picked, source)
                                this.pick(this.createSource, source)
                            }
                            selection.include(source)
                            matched = true
                        }
                    } else if (overlap != this.`type`.equals("AllCollide")) {
                        return this.inverted
                    }
                }
            }
        }
        return (if (filter) matched else !this.inverted)
    }

    private def colliding(picked : Array[GDGameLayer]) : Boolean = {
        val candidates : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(1), candidates)
        if ((this.iteratedCollisionTarget && (this.collisionSlot >= 0)) && (this.collisionSlot < picked.length)) {
            val iteration : GDGameLayer = picked(this.collisionSlot)
            if (!candidates.contains(iteration)) {
                return this.inverted
            }
            candidates.clear()
            candidates.add(iteration)
        }
        if (this.targetCollision >= 0) {
            val hits : GDInstanceSelection = this.state.picks(this.targetCollision)
            hits.reset()
            var found : Boolean = false

            {
                val iterator_N233744 = candidates.iterator()
                while (iterator_N233744.hasNext()) {
                    val second : GDGameLayer = iterator_N233744.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N233744 : scala.util.boundary.Label[Unit]) ?=>
                        hits.consider(second)
                        if (second.isDestroyed()) {
                            scala.util.boundary.break()(using continue_N233744)
                        }
                        var contact : Boolean = false

                        {
                            val iterator_N233840 = this.selection.iterator()
                            scala.util.boundary { (break_N233840 : scala.util.boundary.Label[Unit]) ?=>
                                while (iterator_N233840.hasNext()) {
                                    val first : GDGameLayer = iterator_N233840.next().asInstanceOf[GDGameLayer]
                                    if (((first ne second) && !first.isDestroyed()) && this.filteredContact(first, second)) {
                                        contact = true
                                        if (this.collisionActionOffset >= 0) {
                                            this.saveActionPair(first, second)
                                        } else {
                                            this.pick(this.collisionContext, first)
                                        }
                                        if ((this.collisionSlot >= 0) && (this.collisionSlot < this.collisionContext.length)) {
                                            this.collisionContext(this.collisionSlot) = second
                                        }
                                        scala.util.boundary.break()(using break_N233840)
                                    }
                                }
                            }
                        }
                        if (contact != this.inverted) {
                            hits.include(second)
                            found = true
                        }
                    }
                }
            }
            return found
        }

        {
            val iterator_N234375 = this.selection.iterator()
            while (iterator_N234375.hasNext()) {
                val first : GDGameLayer = iterator_N234375.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N234375 : scala.util.boundary.Label[Unit]) ?=>
                    if (first.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N234375)
                    }

                    {
                        val iterator_N234413 = candidates.iterator()
                        while (iterator_N234413.hasNext()) {
                            val second : GDGameLayer = iterator_N234413.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N234413 : scala.util.boundary.Label[Unit]) ?=>
                                if ((first eq second) || second.isDestroyed()) {
                                    scala.util.boundary.break()(using continue_N234413)
                                }
                                if (GDInstruction.intersects(first, second)) {
                                    if (this.inverted) {
                                        return false
                                    }
                                    if (this.collisionActionOffset >= 0) {
                                        this.saveActionPair(first, second)
                                    }
                                    this.pick(picked, first)
                                    if ((this.collisionSlot >= 0) && (this.collisionSlot < picked.length)) {
                                        picked(this.collisionSlot) = second
                                    }
                                    return true
                                }
                            }
                        }
                    }
                }
            }
        }
        return this.inverted
    }

    private def dragCamera() : Unit = {
        if ((this.state.startedTouches() > 0) && !this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = this.state.startedId(0)
            this.previousPointerX = this.state.touchCoordinate(this.cameraPointer, true)
            this.previousPointerY = this.state.touchCoordinate(this.cameraPointer, false)
        }
        if (!this.state.hasPointer(this.cameraPointer)) {
            this.cameraPointer = -1
            return
        }
        val name : String = this.s(2)
        val direction : String = this.s(3)
        val x : Int = this.state.touchCoordinate(this.cameraPointer, true)
        val y : Int = this.state.touchCoordinate(this.cameraPointer, false)
        val dx : Int = (if (direction.equals("vertical")) 0 else this.previousPointerX - x)
        val dy : Int = (if (direction.equals("horizontal")) 0 else this.previousPointerY - y)
        this.previousPointerX = x
        this.previousPointerY = y
        if (this.roomView) {
            val zoom : Double = this.state.cameraZoom(name)
            this.state.centerWorldView(name, this.state.cameraLeft(name) + Math.round(dx / zoom).toInt, this.state.cameraTop(name) + Math.round(dy / zoom).toInt)
            return
        }
        this.setCameraOrigin(name, this.state.cameraLeft(name) + dx, this.state.cameraTop(name) + dy)
    }

    def withDistanceTargets(output : Int) : GDInstruction = {
        this.distanceTargets = true
        this.resultNode = output
        return this
    }

    private def selectDistanceTargets() : Boolean = {
        val result : GDInstanceSelection = this.state.picks(this.resultNode)
        result.reset()
        this.collect(this.p(1), this.selection)
        val nearest : GDGameLayer = this.state.nearestByNode.get(Integer.valueOf(this.nearestNode))
        var matched : Boolean = false

        {
            this.selected = 0
            while (this.selected < this.selection.size()) {
                scala.util.boundary { (continue_N236618 : scala.util.boundary.Label[Unit]) ?=>
                    val target : GDGameLayer = this.selection.get(this.selected)
                    result.consider(target)
                    if ((((nearest == null) || (nearest eq target)) || nearest.isDestroyed()) || target.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N236618)
                    }
                    val dx : Double = target.gdObject.CenterX() - nearest.gdObject.CenterX()
                    val dy : Double = target.gdObject.CenterY() - nearest.gdObject.CenterY()
                    if (this.inverted != (Math.hypot(dx, dy) < this.n(2))) {
                        result.include(target)
                        matched = true
                    }
                }
                this.selected += 1
            }
        }
        return matched
    }

    def withNearestNode(node : Int) : GDInstruction = {
        this.nearestNode = node
        return this
    }

    def withObjectSlot(slot : Int) : GDInstruction = {
        this.objectSlot = slot
        return this
    }

    private def pick(picked : Array[GDGameLayer], layer : GDGameLayer) : Unit = {
        if ((this.objectSlot >= 0) && (this.objectSlot < picked.length)) {
            picked(this.objectSlot) = layer
        }
    }

    private def objects(name : String, index : Int, picked : Array[GDGameLayer]) : Boolean = {
        val sceneIndex : Boolean = ((index >= 0) && name.equals(this.pointerSelection)) && !name.isEmpty()
        if (this.arguments.get(name).isInstanceOf[GDGameLayer]) {
            this.selection.add(this.arguments.get(name).asInstanceOf[GDGameLayer])
        } else if (sceneIndex) {
            // The caller passes the original layer index. Filtering first renumbers the clicked layer.
            this.collectScene(name, this.selection)
        } else {
            this.collect(name, this.selection)
        }
        // the instruction's own slot when the generator has identified it.
        if ((((((((((this.`type`.equals("VarObjet") && this.p(3).contains(".Variable(")) && !this.p(3).startsWith(name + ".")) || this.platformCollisionSelection) || this.`type`.equals("Raycast")) || this.`type`.equals("RaycastToPosition")) || this.`type`.equals("CollisionPoint")) || this.`type`.equals("PickRandomInstance")) || this.`type`.equals("AjoutHasard")) || this.`type`.startsWith("ObjectStack::Contains")) || this.`type`.equals("ObjectStack::HasOnTop")) {
        } else if ((this.objectSlot >= 0) && (this.objectSlot < picked.length)) {
            val layer : GDGameLayer = picked(this.objectSlot)
            if ((((layer != null) && (this.instanceFilters.length > 0)) && name.equals(layer.gdObject.name)) && !this.selection.contains(layer)) {
                return false
            }
            if ((layer != null) && (name.equals(layer.gdObject.name) || this.selection.contains(layer))) {
                this.selection.clear()
                this.selection.add(layer)
            }
        } else {

            {
                val array_N238381 = picked
                var index_N238381 : Int = 0
                scala.util.boundary { (break_N238381 : scala.util.boundary.Label[Unit]) ?=>
                    while (index_N238381 < array_N238381.length) {
                        val layer : GDGameLayer = array_N238381(index_N238381)
                        index_N238381 += 1
                        if ((((layer != null) && (this.instanceFilters.length > 0)) && name.equals(layer.gdObject.name)) && !this.selection.contains(layer)) {
                            return false
                        }
                        if ((layer != null) && (name.equals(layer.gdObject.name) || this.selection.contains(layer))) {
                            this.selection.clear()
                            this.selection.add(layer)
                            scala.util.boundary.break()(using break_N238381)
                        }
                    }
                }
            }
        }
        if ((this.createdOrbitTarget && (index < 0)) && (this.selection.size() > 1)) {
            // A direct Create appends its instance. Retain a single explicit selection if supplied.
            this.selection.subList(0, this.selection.size() - 1).clear()
        }
        if (index >= 0) {
            if (index >= this.selection.size()) {
                this.selection.clear()
            } else {
                val layer : GDGameLayer = this.selection.get(index)
                this.selection.clear()
                if (!sceneIndex || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                    this.selection.add(layer)
                    if (sceneIndex) {

                        {
                            val array_N239605 = this.instanceFilters
                            var index_N239605 : Int = 0
                            while (index_N239605 < array_N239605.length) {
                                val node : Int = array_N239605(index_N239605)
                                index_N239605 += 1
                                this.state.picks(node).restrict(this.selection)
                            }
                        }
                    }
                }
            }
        }
        if (this.behaviorAction) {
            val action : GDExtensionExpression = this.behaviorExpressions.get(this.`type`).asInstanceOf[GDExtensionExpression]

            {
                var i : Int = 0
                while (i < this.selection.size()) {
                    this.selected = i
                    action.applyTo(this, this.selection.get(i), this.healthDefaults)
                    i += 1
                }
            }
            return true
        }
        if (this.pairSelection) {
            return this.selectPair()
        }
        if ((this.resultNode >= 0) && (this.`type`.equals("Physics2::Collision") || this.`type`.equals("Physics2::CollisionStarted"))) {
            return this.selectPhysicsPairs()
        }
        if ((this.`type`.equals("NoneCollide") || this.`type`.equals("AllCollide")) || (this.`type`.equals("CollisionNP") && (this.resultNode >= 0))) {
            return this.collisionSelection(picked)
        }
        if (this.`type`.equals("CollisionNP")) {
            return this.colliding(picked)
        }
        if (this.`type`.equals("RaycastToPosition") || this.`type`.equals("Raycast")) {
            if (this.resultNode >= 0) {
                this.state.picks(this.resultNode).reset()
            }
            return this.raycast(picked)
        }
        if ((((this.resultNode >= 0) || this.`type`.equals("PickRandomInstance")) || this.`type`.equals("AjoutHasard")) || this.`type`.equals("EstTourne")) {
            val matches : GDInstanceSelection = this.state.picks(this.resultNode)
            matches.reset()
            if (this.`type`.equals("PickRandomInstance") || this.`type`.equals("AjoutHasard")) {
                val chosen : Boolean = matches.choose(this.selection, this.state.instanceRandom)
                if (chosen && !this.inverted) {
                    matches.restrict(this.selection)
                    this.pick(picked, this.selection.get(0))
                }
                return this.inverted != chosen
            }
            if (this.`type`.equals("EstTourne")) {
                val targets : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(1), targets)
                return matches.facing(this.selection, targets, this.n(2), this.inverted)
            }
            var found : Boolean = false

            {
                this.selected = 0
                while (this.selected < this.selection.size()) {
                    val layer : GDGameLayer = this.selection.get(this.selected)
                    matches.consider(layer)
                    if (!layer.isDestroyed() && (this.inverted != this.test(layer))) {
                        matches.include(layer)
                        if (!found) {
                            if ("CollisionPoint".equals(this.`type`)) {
                                this.pick(picked, layer)
                            }
                            this.pick(this.createSource, layer)
                        }
                        found = true
                    }
                    this.selected += 1
                }
            }
            return found
        }
        if (this.`type`.equals("PickNearest")) {
            this.state.nearestByNode.remove(Integer.valueOf(this.nearestNode))
            if (this.selection.isEmpty()) {
                return false
            }
            val x : Double = this.n(1)
            val y : Double = this.n(2)
            var nearest : GDGameLayer = this.selection.get(0)
            var best : Double = Math.hypot(nearest.gdObject.CenterX() - x, nearest.gdObject.CenterY() - y)

            {
                val iterator_N242165 = this.selection.iterator()
                while (iterator_N242165.hasNext()) {
                    val candidate : GDGameLayer = iterator_N242165.next().asInstanceOf[GDGameLayer]
                    val distance : Double = Math.hypot(candidate.gdObject.CenterX() - x, candidate.gdObject.CenterY() - y)
                    if ((if (this.inverted) distance > best else distance < best)) {
                        nearest = candidate
                        best = distance
                    }
                }
            }
            this.pick(picked, nearest)
            if (this.nearestNode >= 0) {
                this.state.nearestByNode.put(Integer.valueOf(this.nearestNode), nearest)
            }
            return true
        }
        if ((this.nearestNode >= 0) && this.selection.contains(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode)))) {
            this.selection.clear()
            this.selection.add(this.state.nearestByNode.get(Integer.valueOf(this.nearestNode)))
        }
        if (this.`type`.equals("PickedInstancesCount")) {
            return this.inverted != this.matches(this.pickedCount(name, this.selection), 1)
        }
        val action : Boolean = ((this.`type`.startsWith("LevelSelector::LevelSelector::") && !this.`type`.endsWith("::IsAnyLevelChosen")) || (this.orbitDefaults ne GDInstruction.NO_ORBIT) || this.`type`.equals("ObjectStack::ObjectStack::AddOnTop") || this.`type`.equals("ObjectStack::ObjectStack::Remove") || this.`type`.equals("ObjectStack::ObjectStack::Clear") || this.`type`.startsWith("Recolorizer::") || this.`type`.equals("PlayingCard::PlayingCard::SetCardId") || this.`type`.equals("GamepadTester::GamepadTester::SetPlayerId") || this.`type`.equals("CancellableDraggable::CancellableDraggable::CancelLastDragging") || this.`type`.equals("CancellableDraggable::CancellableDraggable::CancelLastDraggingS") || this.`type`.equals("Sticker::Sticker::Unstick") || this.`type`.equals("ObjectStack::ObjectStack::MoveInto") || this.`type`.equals("ObjectStack::ObjectStack::Shuffle") || this.`type`.equals("ThreeDFlip::ThreeDFlip::Flip") || this.`type`.equals("Territory::Territory::Initialize") || this.`type`.equals("PathPainter::PathPainter::Abort") || this.`type`.equals("PathPainter::PathPainter::Reset") || this.`type`.equals("PathPainter::PathPainter::DrawPathOnField") || this.`type`.equals("SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") || (this.`type`.startsWith("Turret::Turret::") && !this.`type`.equals("Turret::Turret::IsMoving")) || this.`type`.equals("ThreeDFlip::ThreeDFlip::FlipToSecond") || (this.`type`.startsWith("Flash::Flash") && !this.`type`.endsWith("::IsFlashing")) || this.`type`.equals("ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") || this.`type`.startsWith("VideoAction::") || this.`type`.equals("ObjectSpawner::ObjectSpawner::SetSpawnPeriod") || this.`type`.equals("ObjectSpawner::ObjectSpawner::SpawnObject") || (((this.`type`.startsWith("MarchingSquares::MarchingSquaresBehavior::") && !this.`type`.endsWith("::ContainsPoint")) && !this.`type`.endsWith("::CheckFieldValue")) && !this.`type`.endsWith("::CheckFillOutside")) || this.`type`.startsWith("PrimitiveDrawing::") || (this.`type`.startsWith("Physics2::Add") && this.`type`.contains("Joint")) || this.`type`.equals("Physics2::SetFixedRotation") || this.`type`.equals("Physics2::SetDynamic") || this.`type`.equals("Physics2::ApplyImpulse") || this.`type`.equals("Physics2::ApplyForceTowardPosition") || this.`type`.equals("Physics2::SetStatic") || this.`type`.equals("Physics2::LinearVelocityX") || this.`type`.equals("Physics2::LinearVelocityY") || this.`type`.equals("Physics2::LinearVelocityAngle") || this.`type`.equals("Physics2::LinearDamping") || this.`type`.equals("Physics2::ApplyForce") || this.`type`.equals("Physics2::ApplyImpulseTowardPosition")) || (this.`type`.equals("Physics2::ApplyPolarImpulse") || this.`type`.equals("Physics2::ApplyPolarForce") || this.`type`.equals("Physics2::ApplyTorque") || this.`type`.equals("ModVarObjet") || this.`type`.equals("OpacityCapability::OpacityBehavior::SetValue") || this.`type`.equals("Player::PlayerBehavior::PutBomb") || this.`type`.equals("Player::PlayerBehavior::AllowToWalkOnBomb") || this.`type`.equals("Player::PlayerBehavior::SeparateFromBomb") || this.`type`.equals("PauseObjectTimer") || this.`type`.equals("UnPauseObjectTimer") || this.`type`.equals("RemoveObjectTimer") || this.`type`.equals("Delete") || this.`type`.equals("ResetObjectTimer") || this.`type`.equals("SetNumberObjectVariable") || this.`type`.equals("Tween::TweenBehavior::AddObjectPositionTween2") || this.`type`.equals("Tween::TweenBehavior::AddObjectOpacityTween2") || this.`type`.equals("Tween::AddObjectOpacityTween") || this.`type`.equals("Tween::AddObjectScaleTween") || this.`type`.equals("Tween::AddObjectAngleTween") || this.`type`.equals("Tween::AddObjectPositionTween") || this.`type`.equals("Tween::AddObjectPositionXTween") || this.`type`.equals("Tween::AddObjectPositionYTween") || this.`type`.equals("Tween::TweenBehavior::AddObjectPositionXTween2") || this.`type`.equals("Tween::TweenBehavior::AddObjectPositionYTween2") || this.`type`.equals("Tween::TweenBehavior::AddObjectScaleTween2") || this.`type`.equals("SetCenter") || this.`type`.equals("SetCenterX") || this.`type`.equals("SetCenterY") || this.`type`.equals("FlippableCapability::FlippableBehavior::FlipY") || this.`type`.equals("FlippableCapability::FlippableBehavior::FlipX") || this.`type`.equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") || this.`type`.equals("SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") || this.`type`.equals("ActivateBehavior") || this.`type`.startsWith("TopDownMovementBehavior::Simulate") || this.`type`.equals("AdvancedJump::HorizontalDash::SimulateDashKey") || this.`type`.equals("AdvancedJump::DiveDash::SimulateDiveKey") || this.`type`.startsWith("HedgehogPlatformer::HedgehogCharacter::Simulate") || this.`type`.equals("HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") || this.`type`.equals("PlatformBehavior::SimulateLeftKey") || this.`type`.equals("PlatformBehavior::SimulateRightKey")) || (this.`type`.equals("PlatformBehavior::SimulateJumpKey") || this.`type`.equals("PlatformBehavior::SimulateUpKey") || this.`type`.equals("PlatformBehavior::SimulateDownKey") || this.`type`.equals("PlatformBehavior::SimulateLadderKey") || this.`type`.equals("TextContainerCapability::TextContainerBehavior::SetValue") || this.`type`.equals("TextInput::TextInputObject::SetText") || this.`type`.equals("TextInput::TextInputObject::Focus") || this.`type`.equals("TextObject::String") || this.`type`.equals("EnableEffect") || this.`type`.equals("SetEffectStringParameter") || this.`type`.equals("SetEffectDoubleParameter") || this.`type`.equals("SnapToGrid::SnapObjectToVirtualGrid") || this.`type`.equals("SetStringObjectVariable") || this.`type`.equals("SetBooleanObjectVariable") || this.`type`.equals("SetObjectVariableAsBoolean") || this.`type`.equals("Sticker::Sticker::Stick") || this.`type`.equals("ToggleObjectVariableAsBoolean") || this.`type`.equals("PushStringToObjectVariable") || this.`type`.equals("PushNumberToObjectVariable") || this.`type`.equals("ObjectVariableRemoveAt") || this.`type`.equals("PlatformBehavior::SetCanJump") || this.`type`.equals("PlatformBehavior::JumpSpeed") || this.`type`.equals("PlatformBehavior::SimulateControl") || this.`type`.equals("PlatformBehavior::JumpSustainTime") || this.`type`.equals("PlatformBehavior::Gravity") || this.`type`.equals("PlatformBehavior::MaxFallingSpeed") || this.`type`.equals("PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") || this.`type`.equals("PlatformerTrajectory::PlatformerEvaluator::DrawJump") || this.`type`.equals("SetX") || this.`type`.equals("SetY") || this.`type`.equals("Show") || this.`type`.equals("Hide") || this.`type`.equals("BehaviorRemapper::RemapForPlatformer::SetCustom") || this.`type`.equals("PauseAnimation") || this.`type`.equals("PlayAnimation") || this.`type`.equals("AnimatableCapability::AnimatableBehavior::PauseAnimation") || this.`type`.equals("AnimatableCapability::AnimatableBehavior::PlayAnimation") || this.`type`.equals("BBText::SetWrappingWidth") || this.`type`.equals("BBText::SetColor") || this.`type`.equals("TextObject::Text::SetFontSize")) || (this.`type`.equals("TextObject::Scale") || this.`type`.equals("TextObject::WrappingWidth") || this.`type`.equals("ResourceBar::ResourceBar::SetValue") || this.`type`.equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") || this.`type`.equals("PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") || this.`type`.equals("Tween::StopTween") || this.`type`.equals("Tween::TweenBehavior::AddObjectVariableTween3") || this.`type`.equals("Tween::TweenBehavior::AddObjectOpacityTween3") || (this.`type`.startsWith("AbilityBar::AbilityBar::") && !this.`type`.endsWith("::WasTriggered")) || this.`type`.equals("ScoreCounter::ScoreCounter::SetScore") || this.`type`.equals("PanelSpriteButton::PanelSpriteButton::SetLabelText") || this.`type`.equals("PanelSpriteButton::PanelSpriteButton::SetOpacity") || this.`type`.equals("PanelSpriteButton::PanelSpriteButton::Activate") || this.`type`.equals("TopDownMovementBehavior::MaxSpeed") || this.`type`.equals("TopDownMovementBehavior::Deceleration") || this.`type`.startsWith("TileMap::Set") || this.`type`.equals("TopDownMovementBehavior::IgnoreDefaultControls") || this.`type`.equals("ChangeLayer") || this.`type`.equals("ChangeScaleWidth") || this.`type`.equals("ChangeScaleHeight") || this.`type`.equals("SetXY") || this.`type`.equals("MettreXY") || this.`type`.equals("MettreX") || this.`type`.equals("MettreY") || this.`type`.equals("Health::Health::Hit") || this.`type`.equals("Health::Health::SetHealth") || this.`type`.equals("MagneticEffect::MagneticEffect::Attraction") || this.`type`.equals("MagneticEffect::MagneticEffect::StopAttraction") || (this.`type`.startsWith("RectangleMovement::RectangleMovement::") && !this.`type`.contains("::Is")) || this.`type`.equals("CurvedMovement::SpeedPathMovement::SetPath") || this.`type`.equals("CurvedMovement::SpeedPathMovement::SetPositionOnPath") || this.`type`.equals("CurvedMovement::SpeedPathMovement::AccelarateAt") || this.`type`.equals("AddForceVers") || this.`type`.equals("AddForceTowardObject") || this.`type`.equals("PutAroundPosition") || this.`type`.equals("PutAroundObject") || this.`type`.equals("AddForceAL") || this.`type`.equals("AddForceXY") || this.`type`.equals("ChangeScale") || this.`type`.equals("ChangePlan")) || (this.`type`.equals("SetZOrder") || this.`type`.equals("AnimatableCapability::AnimatableBehavior::SetSpeedScale") || this.`type`.equals("SpineObject::SpineObject::SetAnimation") || this.`type`.equals("ChangeAnimationSpeedScale") || this.`type`.equals("PlatformBehavior::MaxSpeed") || this.`type`.equals("FlipX") || this.`type`.equals("AnimatableCapability::AnimatableBehavior::SetName") || this.`type`.startsWith("Bounce::Bounce::BounceOff") || this.`type`.equals("SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") || this.`type`.equals("DraggablePhysics::DraggablePhysics::SetMaxForce") || this.`type`.equals("DraggablePhysics::DraggablePhysics::SetMouseButton") || this.`type`.equals("DraggablePhysics::DraggablePhysics::SetFrequency") || this.`type`.equals("DraggablePhysics::DraggablePhysics::SetDamping") || this.`type`.equals("DraggablePhysics::DraggablePhysics::ReleaseDrag") || this.`type`.equals("PanelSpriteSlider::PanelSpriteSlider::SetValue") || this.`type`.equals("PanelSpriteSlider::PanelSpriteSlider::Activate") || this.`type`.equals("ScalableCapability::ScalableBehavior::SetX") || this.`type`.equals("ScalableCapability::ScalableBehavior::SetY") || this.`type`.equals("ResizableCapability::ResizableBehavior::SetWidth") || this.`type`.equals("ResizableCapability::ResizableBehavior::SetHeight") || this.`type`.equals("FaceForward::FaceForward::SetRotationSpeed") || this.`type`.equals("Checkbox::Checkbox::SetChecked") || this.`type`.equals("DraggableSliderControl::DraggableSliderControl::SetValue") || this.`type`.equals("DraggableSliderControl::DraggableSliderControl::SetValueMax") || this.`type`.equals("BitmapText::SetTint") || this.`type`.equals("BitmapText::BitmapTextObject::SetText") || this.`type`.equals("BitmapText::BitmapTextObject::SetOpacity") || this.`type`.equals("ScalableCapability::ScalableBehavior::SetValue") || this.`type`.equals("ChangeColor") || this.`type`.equals("Opacity") || this.`type`.equals("Rotate") || this.`type`.equals("RotateTowardPosition") || this.`type`.equals("TourneVersPos") || this.`type`.equals("TourneVers") || this.`type`.equals("MultitouchJoystick::MultitouchJoystick::ActivateJoystick") || this.`type`.equals("RotateTowardAngle") || this.`type`.equals("TiledUnitsBar::TiledUnitsBar::SetValue") || this.`type`.equals("TiledSpriteObject::Width") || this.`type`.equals("TiledSpriteObject::SetOpacity") || this.`type`.equals("TiledSpriteObject::XOffset")) || (this.`type`.equals("TiledSpriteObject::YOffset") || this.`type`.equals("SeparateFromObjects") || this.`type`.equals("AddForceTowardPosition") || this.`type`.equals("PathfindingBehavior::MaxSpeed") || this.`type`.equals("PathfindingBehavior::SetDestination") || this.`type`.equals("NavMeshPathfinding::MoveTo") || this.`type`.equals("CharacterMovement::ChooseAnimationDirection") || this.`type`.equals("DrawPathfinding::DrawPathfinding::DrawPathfinding") || this.`type`.equals("SetAngle") || this.`type`.equals("ChangeDirection") || this.`type`.equals("Arreter") || this.`type`.equals("ClearForces") || this.`type`.equals("ChangeSprite") || this.`type`.equals("ChangeAnimation") || this.`type`.equals("SetAnimationName") || this.`type`.equals("AnimatableCapability::AnimatableBehavior::SetIndex"))
        val end : Int = this.selection.size()

        {
            this.selected = 0
            while (this.selected < end) {
                scala.util.boundary { (continue_N250007 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = this.selection.get(this.selected)
                    if (action) {
                        if (!this.buttonFilter.isEmpty() && (this.buttonInverted == this.buttonMatches(layer, this.buttonFilter))) {
                            scala.util.boundary.break()(using continue_N250007)
                        }
                        if ((this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject)) && this.matchesCaptions(layer)) {
                            this.change(layer)
                        }
                    } else if (this.pointerFilter && !this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                        scala.util.boundary.break()(using continue_N250007)
                    } else if (this.inverted != this.test(layer)) {
                        this.pick(picked, layer)
                        return true
                    }
                }
                this.selected += 1
            }
        }
        return action
    }

    private def test(layer : GDGameLayer) : Boolean = {
        if ("GamepadTester::GamepadTester::PlayerId".equals(this.`type`)) {
            return (layer.gamepadTester.length > 0) && this.matches(layer.gamepadTester(0).player, 1)
        }
        if ("ResizableCapability::ResizableBehavior::Width".equals(this.`type`)) {
            return this.matches((if (layer.strokeSurface eq GDStrokeSurface.EMPTY) layer.gdObject.width else layer.strokeSurface.width()), 2)
        }
        if ("ResizableCapability::ResizableBehavior::Height".equals(this.`type`)) {
            return this.matches((if (layer.strokeSurface eq GDStrokeSurface.EMPTY) layer.gdObject.height else layer.strokeSurface.height()), 2)
        }
        if (this.`type`.startsWith("PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false
            }
            val path : GDFieldPath = this.state.fieldPaths.get(layer)
            val x : Double = this.number("CursorX()")
            val y : Double = this.number("CursorY()")
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y)
            }
            if (this.`type`.endsWith("::HasIntersectionWithBall")) {
                val fields : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), fields)

                {
                    val iterator_N251674 = fields.iterator()
                    while (iterator_N251674.hasNext()) {
                        val field : GDGameLayer = iterator_N251674.next().asInstanceOf[GDGameLayer]
                        if (!field.isDestroyed() && path.intersects(field.field, x, y)) {
                            return true
                        }
                    }
                }
                return false
            }
            return path.condition(this.`type`)
        }
        val anyType : GDObject = layer.gdObject
        if (this.`type`.startsWith("PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, this.`type`, this.p(1), this.p(2))
        }
        if ("ObjectStack::ObjectStack::CheckHeight".equals(this.`type`)) {
            return this.state.stack(layer).size() == this.n(2)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint".equals(this.`type`)) {
            return layer.field.contains(this.n(2), this.n(3))
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue".equals(this.`type`)) {
            return layer.field.valueAt(this.n(2), this.n(3)) > this.n(4)
        }
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside".equals(this.`type`)) {
            return layer.field.fillOutside() == this.copySetting(2)
        }
        if ("ToggleSwitch::ToggleSwitch::IsChecked".equals(this.`type`)) {
            return layer.control().checked()
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled".equals(this.`type`)) {
            return this.state.justSwitched(layer, this.state.checked(layer))
        }
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated".equals(this.`type`)) {
            return this.state.enabled(layer, "ButtonFSM")
        }
        if ((this.`type`.startsWith("ButtonStates::ButtonFSM::") || this.`type`.startsWith("PanelSpriteButton::PanelSpriteButton::")) && ((((this.`type`.endsWith("::IsIdle") || this.`type`.endsWith("::IsClicked")) || this.`type`.endsWith("::IsPressed")) || this.`type`.endsWith("::IsPressedOutside")) || this.`type`.endsWith("::IsHovered"))) {
            val buttonBehavior : String = (if (this.`type`.startsWith("PanelSpriteButton::")) "ButtonFSM" else this.p(1))
            return this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, this.`type`)
        }
        if (this.`type`.equals("ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked".equals(this.`type`)) {
            return this.state.checked(layer)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked".equals(this.`type`)) {
            return this.state.justSwitched(layer, true)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked".equals(this.`type`)) {
            return this.state.justSwitched(layer, false)
        }
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered".equals(this.`type`)) {
            return layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
        }
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged".equals(this.`type`)) {
            return this.state.physics().dragging(layer)
        }
        if ("MultitouchJoystick::MultitouchJoystick::IsPressed".equals(this.`type`) || "MultitouchJoystick::MultitouchButton::IsPressed".equals(this.`type`)) {
            return this.state.pressing(layer)
        }
        if ("MultitouchJoystick::MultitouchButton::IsReleased".equals(this.`type`)) {
            return this.state.clicked(layer)
        }
        if ("ObjectStack::ObjectStack::Height".equals(this.`type`)) {
            return this.matches(this.state.stack(layer).size(), 2)
        }
        if ("ObjectStack::ObjectStack::IsEmpty".equals(this.`type`)) {
            return this.state.stack(layer).isEmpty()
        }
        if ((("ObjectStack::Contains".equals(this.`type`) || "ObjectStack::ContainsAt".equals(this.`type`)) || "ObjectStack::HasOnTop".equals(this.`type`)) || "ObjectStack::ContainsBetween".equals(this.`type`)) {
            val owners : ArrayList[GDGameLayer] = new ArrayList()
            this.collect(this.p(1), owners)
            // An outer ForEach can select one member of a group of stacks.

            {
                val array_N254174 = this.context
                var index_N254174 : Int = 0
                scala.util.boundary { (break_N254174 : scala.util.boundary.Label[Unit]) ?=>
                    while (index_N254174 < array_N254174.length) {
                        val candidate : GDGameLayer = array_N254174(index_N254174)
                        index_N254174 += 1
                        if ((candidate != null) && owners.contains(candidate)) {
                            owners.clear()
                            owners.add(candidate)
                            scala.util.boundary.break()(using break_N254174)
                        }
                    }
                }
            }
            val interval : Boolean = this.`type`.equals("ObjectStack::ContainsBetween")
            val at : Boolean = this.`type`.equals("ObjectStack::ContainsAt")
            val low : Int = (if (interval || at) this.n(4).toInt else 0)
            val high : Int = (if (interval) this.n(5).toInt else (if (at) low else Integer.MAX_VALUE))

            {
                val iterator_N254644 = owners.iterator()
                while (iterator_N254644.hasNext()) {
                    val owner : GDGameLayer = iterator_N254644.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N254644 : scala.util.boundary.Label[Unit]) ?=>
                        val stack : ArrayList[GDGameLayer] = this.state.stack(owner)
                        val position : Int = stack.indexOf(layer)
                        if (position < 0) {
                            scala.util.boundary.break()(using continue_N254644)
                        }
                        if (this.`type`.equals("ObjectStack::HasOnTop")) {
                            if (position == (stack.size() - 1)) {
                                return true
                            }
                        } else if ((position >= low) && (position <= high)) {
                            return true
                        }
                    }
                }
            }
            return false
        }
        if ("ThreeDFlip::ThreeDFlip::IsFlipped".equals(this.`type`)) {
            return this.state.flipped(layer)
        }
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump".equals(this.`type`)) {
            return this.state.platforms.canCoyoteJump(layer)
        }
        if ("AbilityBar::AbilityBar::WasTriggered".equals(this.`type`)) {
            return layer.abilities.triggered(this.s(1))
        }
        if ("ScoreCounter::ScoreCounter::Score".equals(this.`type`)) {
            return this.matches(layer.score(), 1)
        }
        if (this.`type`.equals("Swipe::Swipe::IsDone")) {
            val gesture : GDInstructionState.Swipe = this.state.objectSwipe
            gesture.enabled = true
            return ((gesture.endFrame == this.state.frameIndex()) && ((gesture.end - gesture.start) <= (this.swipeSeconds * 1000))) && (gesture.measure("Length") >= this.swipeDistance)
        }
        if ("DraggableSliderControl::DraggableSliderControl::IsBeingDragged".equals(this.`type`) && this.state.hasViewControl(layer)) {
            return this.state.draggingControl(layer)
        }
        if (this.`type`.startsWith("RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(this.`type`.substring(this.`type`.lastIndexOf(':') + 1))
        }
        if (this.`type`.startsWith("Flash::Flash") && this.`type`.endsWith("::IsFlashing")) {
            val kind : String = this.`type`.substring(7, this.`type`.lastIndexOf("::"))
            return this.state.flash(layer, this.p(1), kind, 0.1).running()
        }
        if (this.`type`.equals("CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2)
        }
        if (this.`type`.equals("Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer)
        }
        if (this.behaviorExpressions.containsKey(this.`type`)) {
            val node : GDNode = this.behaviorExpressions.get(this.`type`)
            val args : Array[Object] = new Array[Object](this.parameters.length + 1)
            args(1) = layer
            args(2) = this.p(1)
            val others : ArrayList[GDGameLayer] = new ArrayList()

            {
                var p : Int = 2
                while (p < this.parameters.length) {
                    this.collect(this.p(p), others)
                    args(p + 1) = (if (others.isEmpty()) this.s(p) else others.get(0))
                    p += 1
                }
            }
            node.processExtensionParams(args, new Array[Int](args.length), new Array[Long](args.length), new Array[Float](args.length))
            val result : Object = node.getReturnValue()
            if (result.isInstanceOf[String] && (this.parameters.length >= 4)) {
                return GDInstructionOperands.compare((result.asInstanceOf[String]).compareTo(this.s(3)), this.p(2), 0)
            }
            if ((result.isInstanceOf[Number] && (this.parameters.length >= 4)) && ((("=".equals(this.p(2)) || "!=".equals(this.p(2))) || this.p(2).startsWith("<")) || this.p(2).startsWith(">"))) {
                return this.matches((result.asInstanceOf[Number]).doubleValue(), 2)
            }
            return _root_.java.lang.Boolean.TRUE.equals(result)
        }
        this.`type` match {
            case "Tween::Exists" | "Tween::HasFinished" => {
                return this.state.tweens.finished(layer, this.s(2))
            }
            case "Tween::IsPlaying" => {
                return this.state.tweens.playing(layer, this.s(2))
            }
            case "CompareObjectTimer" => {
                return this.matches(this.state.objectSeconds(layer, this.s(1)), 2)
            }
            case "AnimatableCapability::AnimatableBehavior::Index" => {
                return this.matches(anyType.animation, 2)
            }
            case "OpacityCapability::OpacityBehavior::Value" => {
                return this.matches(anyType.opacity, 2)
            }
            case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" | "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" => {
                if (!(anyType.isInstanceOf[SoftJoystickInterface]) || !this.state.pointerDown()) {
                    return false
                }
                val stick : SoftJoystickInterface = anyType.asInstanceOf[SoftJoystickInterface]
                if (!this.state.hasPointer(stick.getId())) {
                    return false
                }
                val stickX : Double = stick.StickForceX()
                val stickY : Double = stick.StickForceY()
                if (Math.max(Math.abs(stickX), Math.abs(stickY)) < 0.1) {
                    return false
                }
                if (this.`type`.endsWith("8Way")) {
                    //Each direction is 45 degrees wide: tan(22.5) is 0.4142
                    val vertical : String = (if (Math.abs(stickY) > (0.4142 * Math.abs(stickX))) ((if (stickY < 0) "Down" else "Up")) else "")
                    val horizontal : String = (if (Math.abs(stickX) > (0.4142 * Math.abs(stickY))) ((if (stickX < 0) "Left" else "Right")) else "")
                    return (vertical + horizontal).equalsIgnoreCase(this.s(1))
                }
                val pushed : String = (if (Math.abs(stickX) > Math.abs(stickY)) ((if (stickX < 0) "Left" else "Right")) else ((if (stickY < 0) "Down" else "Up")))
                return pushed.equalsIgnoreCase(this.s(1))
            }
            case "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" => {
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3))
            }
            case "TopDownMovementBehavior::IsMoving" => {
                return (this.state.topDown.moving(layer) || (layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0)) || (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0)
            }
            case "Distance" => {
                val distanceTargets : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(1), distanceTargets)
                val limit : Double = this.n(2)

                {
                    val iterator_N259242 = distanceTargets.iterator()
                    while (iterator_N259242.hasNext()) {
                        val otherLayer : GDGameLayer = iterator_N259242.next().asInstanceOf[GDGameLayer]
                        if (((layer ne otherLayer) && !otherLayer.isDestroyed()) && (Math.hypot(otherLayer.gdObject.CenterX() - anyType.CenterX(), otherLayer.gdObject.CenterY() - anyType.CenterY()) < limit)) {
                            return true
                        }
                    }
                }
                return false
            }
            case "ZOrder" | "Plan" => {
                return this.matches(anyType.zOrder - anyType.placementDepthBase, 1)
            }
            case "TileMap::TilemapJsonFile" => {
                return layer.tiledScene.file.equals(this.p(1))
            }
            case "TileMap::DisplayMode" => {
                return layer.tiledScene.mode.equals(this.s(1))
            }
            case "TileMap::LayerIndex" => {
                return this.matches(layer.tiledScene.index, 1)
            }
            case "Sprite" => {
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1)
            }
            case "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" => {
                return this.state.paths.movingAround(layer, this.n(2), this.n(3))
            }
            case "PathfindingBehavior::Speed" => {
                return this.matches(this.state.paths.speed(layer), 2)
            }
            case "BehaviorActivated" => {
                return this.state.enabled(layer, this.p(1))
            }
            case "CharacterMovement::IsMoving" => {
                return this.state.topDown.moving(layer) || (this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9))
            }
            case "NavMeshPathfinding::DestinationReached" => {
                return this.state.navigation.reached(layer)
            }
            case "NavMeshPathfinding::PathFound" => {
                return this.state.navigation.found(layer)
            }
            case "Physics2::IsSleeping" => {
                return this.state.physics().sleeping(layer)
            }
            case "Physics2::JointFirstObject" => {
                return this.state.physics().firstJointBody(layer, this.n(2).toInt)
            }
            case "PathfindingBehavior::PathFound" => {
                return this.state.paths.found(layer)
            }
            case "ScalableCapability::ScalableBehavior::X" => {
                return this.matches(anyType.scaleX, 2)
            }
            case "ScalableCapability::ScalableBehavior::Y" => {
                return this.matches(anyType.scaleY, 2)
            }
            case "ResizableCapability::ResizableBehavior::Width" => {
                return this.matches(anyType.width, 2)
            }
            case "ResizableCapability::ResizableBehavior::Height" => {
                return this.matches(anyType.height, 2)
            }
            case "ScaleWidth" => {
                return this.matches(anyType.scaleX, 1)
            }
            case "BBText::IsWrappingWidth" => {
                return this.matches(layer.textStyle().wrap, 1)
            }
            case "Video::ToggleRequested" => {

                {
                    if (!this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                        return anyType.video.toggleRequested(false)
                    }
                    if (this.state.held("Space")) {
                        return anyType.video.toggleRequested(true)
                    }
                    if (!this.state.pointerReleased("Left")) {
                        return anyType.video.toggleRequested(false)
                    }
                    val videoControls : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(1), videoControls)

                    {
                        val iterator_N261291 = videoControls.iterator()
                        while (iterator_N261291.hasNext()) {
                            val button : GDGameLayer = iterator_N261291.next().asInstanceOf[GDGameLayer]
                            if (this.state.clicked(button)) {
                                return anyType.video.toggleRequested(true)
                            }
                        }
                    }
                    this.collect(this.p(2), videoControls)

                    {
                        val iterator_N261460 = videoControls.iterator()
                        while (iterator_N261460.hasNext()) {
                            val control : GDGameLayer = iterator_N261460.next().asInstanceOf[GDGameLayer]
                            if (this.state.clicked(control)) {
                                return anyType.video.toggleRequested(false)
                            }
                        }
                    }
                    return anyType.video.toggleRequested(this.state.clicked(layer))
                }
                return anyType.video.wasPlaying()
            }
            case "Video::WasPlaying" => {
                return anyType.video.wasPlaying()
            }
            case "Video::WasPaused" => {
                return !anyType.video.wasPlaying()
            }
            case "Video::Play" => {
                return anyType.video.playing()
            }
            case "Video::Pause" => {
                return !anyType.video.playing()
            }
            case "Video::Mute" => {
                return anyType.video.muted()
            }
            case "Video::Loop" => {
                return anyType.video.looping()
            }
            case "Video::Volume" => {
                return this.matches(anyType.video.volume(), 1)
            }
            case "Video::CurrentTime" => {
                return this.matches(anyType.video.time(), 1)
            }
            case "Opacity" | "CompareOpacity" | "TextObject::Opacity" => {
                return this.matches(anyType.opacity, 1)
            }
            case "PosX" => {
                return this.matches(anyType.X(), 1)
            }
            case "PosY" => {
                return this.matches(anyType.Y(), 1)
            }
            case "ObjectVariableChildCount" => {
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2)
            }
            case "BooleanObjectVariable" => {
                val booleanPath : String = (if (this.p(1).contains("[")) this.structurePath(this.p(1)) else this.p(1))
                return (this.variables.has(anyType, booleanPath) && _root_.java.lang.Boolean.TRUE.equals(this.variables.get(anyType, booleanPath))) == _root_.java.lang.Boolean.parseBoolean(this.p(2))
            }
            case "ObjectVariableAsBoolean" => {
                return _root_.java.lang.Boolean.TRUE.equals(this.variables.get(anyType, this.p(1))) == _root_.java.lang.Boolean.parseBoolean(this.p(2))
            }
            case "TextInput::TextInputObject::IsInputSubmitted" => {
                return this.isSubmitted(layer)
            }
            case "TextInput::TextInputObject::Focused" => {
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus()
            }
            case "CompareObjectText" | "TextInput::TextInputObject::Text" => {
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(2)), this.p(1), 0)
            }
            case "TextContainerCapability::TextContainerBehavior::Value" => {
                return GDInstructionOperands.compare(layer.Text().compareTo(this.s(3)), this.p(2), 0)
            }
            case "VarObjet" => {
                if (this.p(3).contains(".Variable(") || this.variables.get(anyType, this.p(1)).isInstanceOf[String]) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2)
                }
                val objectNumber : Object = this.variables.get(anyType, this.p(1))
                return this.matches((if (objectNumber.isInstanceOf[Number]) (objectNumber.asInstanceOf[Number]).doubleValue() else 0), 2)
            }
            case "NumberObjectVariable" => {
                val objectNumber : Object = this.variables.get(anyType, this.p(1))
                return this.matches((if (objectNumber.isInstanceOf[Number]) (objectNumber.asInstanceOf[Number]).doubleValue() else 0), 2)
            }
            case "StringObjectVariable" => {
                val value : String = (if (this.variables.has(anyType, this.p(1))) this.variables.get(anyType, this.p(1)).toString() else "")
                return GDInstructionOperands.compare(value.compareTo(this.s(3)), this.p(2), 0)
            }
            case "IsEffectEnabled" => {
                val effect : String = this.s(1)
                return anyType.hasEffect(effect) && !"false".equals(this.state.effects(layer).get(effect))
            }
            case "Checkbox::Checkbox::IsChecked" => {
                return layer.control().checked()
            }
            case "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" => {
                return this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer)
            }
            case "LevelSelector::LevelSelector::IsAnyLevelChosen" => {
                return layer.selector.chosen > 0
            }
            case "TopDownMovementBehavior::XVelocity" => {
                return this.matches(this.state.topDown.velocity(layer, true), 2)
            }
            case "TopDownMovementBehavior::YVelocity" => {
                return this.matches(this.state.topDown.velocity(layer, false), 2)
            }
            case "Visible" => {
                return layer.isVisible()
            }
            case "Invisible" => {
                return !layer.isVisible()
            }
            case "Arret" => {
                return ((layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0) && (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0)) && (layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0)
            }
            case "Animation" => {
                return this.matches(anyType.animation, 1)
            }
            case "PlatformBehavior::CanJump" => {
                return this.state.platforms.canJump(layer)
            }
            case "PlatformBehavior::IsJumping" => {
                return this.state.platforms.jumping(layer)
            }
            case "Turret::Turret::IsMoving" => {
                return layer.gdObject.turret(this.p(1)).moving()
            }
            case "PlatformBehavior::IsMoving" => {
                return this.state.platforms.moving(layer)
            }
            case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" => {
                return this.state.platforms.movingEvenALittle(layer)
            }
            case "PlatformBehavior::IsFalling" => {
                return this.state.platforms.falling(layer)
            }
            case "PlatformBehavior::IsOnLadder" => {
                return this.state.platforms.onLadder(layer)
            }
            case "PlatformBehavior::IsOnFloor" => {
                return this.state.platforms.grounded(layer)
            }
            case "PanelSpriteButton::PanelSpriteButton::IsClicked" | "ButtonStates::ButtonFSM::IsClicked" => {
                return this.state.clicked(layer)
            }
            case "ObjectTimerPaused" => {
                return this.state.objectTimerPaused(layer, this.s(1))
            }
            case "ObjectTimer" => {
                return this.state.objectTimerReached(layer, this.s(1), this.n(2))
            }
            case "ButtonStates::ButtonFSM::IsHovered" => {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
            }
            case "PanelSpriteButton::PanelSpriteButton::IsPressed" | "ButtonStates::ButtonFSM::IsPressed" => {
                return this.state.pressing(layer)
            }
            case "FlippableCapability::FlippableBehavior::FlippedX" => {
                return anyType.scaleX < 0
            }
            case "FlippableCapability::FlippableBehavior::FlippedY" => {
                return anyType.scaleY < 0
            }
            case "HasNoForces" => {
                return ((this.state.eventForces.speed(layer) == 0) && (layer.isMovingX() == 0)) && (layer.isMovingY() == 0)
            }
            case "DraggableBehavior::Dragged" => {
                return this.state.dragging(layer, this.p(1))
            }
            case "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" => {
                return this.state.dragCancelled(layer)
            }
            case "DraggableBehavior::Dropped" => {
                return this.state.dropped(layer)
            }
            case "Physics2::IsStatic" => {
                return this.state.physics().stationary(layer)
            }
            case "Physics2::LinearVelocityLength" => {
                return this.matches(Math.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2)
            }
            case "Physics2::CollisionStarted" | "Physics2::Collision" => {
                val colliders : ArrayList[GDGameLayer] = new ArrayList()
                this.collect(this.p(2), colliders)
                return this.state.physics().touching(layer, colliders, "Physics2::CollisionStarted".equals(this.`type`))
            }
            case "CollisionPoint" => {
                return this.state.platforms.contains(layer, Math.round(this.n(1) + (this.originX * Math.abs(anyType.scaleX))).toInt, Math.round(this.n(2) + (this.originY * Math.abs(anyType.scaleY))).toInt)
            }
            case "SpineObject::SpineObject::Animation" => {
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), this.n(2).toFloat)
            }
            case "AnimatableCapability::AnimatableBehavior::Name" => {
                return GDInstructionOperands.compare(anyType.getAnimationFromIndex(anyType.animation).compareTo(this.s(3)), this.p(2), 0)
            }
            case "AnimationName" => {
                return this.s(1).equals(anyType.getAnimationFromIndex(anyType.animation))
            }
            case "SourisSurObjet" | "IsCursorOnObject" => {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
            }
            case "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" => {
                return layer.singleFrameEnded() || layer.hasAnimationEnded()
            }
            case "AnimationEnded" | "AnimationEnded2" => {
                return layer.hasAnimationEnded()
            }
            case "AngleOfDisplacement" | "IsTotalForceAngleAround" => {
                val vx : Double = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                val vy : Double = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                val angle : Double = (if (this.state.eventForces.speed(layer) > 0) this.state.eventForces.angle(layer) else Math.toDegrees(Math.atan2(vy, vx)))
                if ("AngleOfDisplacement".equals(this.`type`)) {
                    // The legacy condition measures a full cone, with no wrap at zero.
                    return Math.abs(this.n(1) - ((if (angle < 0) angle + 360 else angle))) < (this.n(2) / 2)
                }
                return GDInstruction.around(angle, this.n(1), this.n(2))
            }
            case _ => {
                return this.matches(GDInstructionOperands.property(anyType, this.`type`), 1)
            }
        }
        throw new IllegalStateException()
    }

    private def centerPosition(position : Int, size : Int, op : Int) : Int = {
        val center : Double = position + (size * 0.5)
        val value : Double = this.n(op + 1)
        this.p(op) match {
            case "+" => {
                return position + value.toInt
            }
            case "-" => {
                return position - value.toInt
            }
            case "*" => {
                return ((center * value) - (size * 0.5)).toInt
            }
            case "/" => {
                return (if (value == 0) position else ((center / value) - (size * 0.5)).toInt)
            }
            case _ => {
                return (value - (size * 0.5)).toInt
            }
        }
        throw new IllegalStateException()
    }

    def reflect(factory : GDExtensionObjectList) : Boolean = {
        this.collect(this.p(5), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        val surface : Int = this.selection.get(0).getYP()
        this.collect(this.p(2), this.selection)

        {
            this.selected = 0
            while (this.selected < this.selection.size()) {
                scala.util.boundary { (continue_N268563 : scala.util.boundary.Label[Unit]) ?=>
                    val source : GDGameLayer = this.selection.get(this.selected)
                    if (source.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N268563)
                    }
                    if (!this.state.reflections.containsKey(source)) {
                        this.state.reflections.put(source, new HashMap())
                    }
                    val copies : HashMap[String, GDGameLayer] = this.state.reflections.get(source)
                    val target : String = this.p(1)
                    val x : Int = source.getXP()
                    val y : Int = (((2 * surface) - source.getYP()) - source.gdObject.height) + this.n(3).toInt
                    if (!copies.containsKey(target) || copies.get(target).isDestroyed()) {
                        copies.put(target, factory.create(this.state, x, y, this.s(7)))
                    }
                    val mirror : GDGameLayer = copies.get(target)
                    if ("yes".equals(this.p(8)) || "true".equals(this.p(8))) {
                        mirror.setDestroyed(true)
                        copies.remove(target)
                        scala.util.boundary.break()(using continue_N268563)
                    }
                    mirror.setVisible(source.isVisible() && (y >= (source.getYP() + this.n(9))))
                    mirror.reflect(source, x, y, this.n(4).toInt)
                }
                this.selected += 1
            }
        }
        return true
    }

    private def bounce(layer : GDGameLayer) : Unit = {
        val obstacles : ArrayList[GDGameLayer] = new ArrayList()
        this.collect(this.p(2), obstacles)

        {
            val iterator_N269901 = obstacles.iterator()
            scala.util.boundary { (break_N269901 : scala.util.boundary.Label[Unit]) ?=>
                while (iterator_N269901.hasNext()) {
                    val obstacle : GDGameLayer = iterator_N269901.next().asInstanceOf[GDGameLayer]
                    scala.util.boundary { (continue_N269901 : scala.util.boundary.Label[Unit]) ?=>
                        if ((obstacle eq layer) || obstacle.isDestroyed()) {
                            scala.util.boundary.break()(using continue_N269901)
                        }
                        if (obstacle.field ne GDMarchingField.EMPTY) {
                            val shift : Array[Double] = new Array[Double](2)
                            if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                                scala.util.boundary.break()(using continue_N269901)
                            }
                            val horizontal : Boolean = shift(0) != 0
                            val sign : Int = (if (((if (horizontal) shift(0) else shift(1))) < 0) -1 else 1)
                            if (horizontal) {
                                val value : Long = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * Math.abs(value).toInt)
                            } else {
                                val value : Long = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * Math.abs(value).toInt)
                            }
                            this.state.eventForces.reflect(layer, horizontal, sign)
                            layer.setPosition(layer.getXP() + shift(0).toInt, layer.getYP() + shift(1).toInt, layer.getZP())
                            layer.gdObject.forceAngle = layer.linearVelocityAngle()
                            layer.updateGDObject(0)
                            scala.util.boundary.break()(using break_N269901)
                        }
                        if (((obstacle.gdObject.orbitSurface && (layer.gdObject.Angle() == 0)) && (this.state.eventForces.speed(layer) > 0)) && this.`type`.equals("Bounce::Bounce::BounceOff")) {
                            val contact : Array[Double] = new Array[Double](3)
                            if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                                scala.util.boundary.break()(using continue_N269901)
                            }
                            this.state.eventForces.reflectNormal(layer, contact(0), contact(1))
                            layer.setPosition(layer.getXP() + Math.round(contact(0) * contact(2)).toInt, layer.getYP() + Math.round(contact(1) * contact(2)).toInt, layer.getZP())
                            layer.updateGDObject(0)
                            scala.util.boundary.break()(using break_N269901)
                        }
                        val dx : Int = Math.min(layer.getX2(), obstacle.getX2()) - Math.max(layer.getXP(), obstacle.getXP())
                        val dy : Int = Math.min(layer.getY2(), obstacle.getY2()) - Math.max(layer.getYP(), obstacle.getYP())
                        if ((dx < 0) || (dy < 0)) {
                            scala.util.boundary.break()(using continue_N269901)
                        }
                        val horizontal : Boolean = this.`type`.endsWith("Horizontally") || (!this.`type`.endsWith("Vertically") && (dx < dy))
                        val x : Int = layer.getXP()
                        val y : Int = layer.getYP()
                        if (horizontal) {
                            val sign : Int = (if ((x + layer.getX2()) < (obstacle.getXP() + obstacle.getX2())) -1 else 1)
                            val value : Long = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                            layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(sign * Math.abs(value).toInt)
                            this.state.eventForces.reflect(layer, true, sign)
                            layer.setPosition(x + (sign * (dx + 1)), y, layer.getZP())
                        } else {
                            val sign : Int = (if ((y + layer.getY2()) < (obstacle.getYP() + obstacle.getY2())) -1 else 1)
                            val value : Long = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                            layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(sign * Math.abs(value).toInt)
                            this.state.eventForces.reflect(layer, false, sign)
                            layer.setPosition(x, y + (sign * (dy + 1)), layer.getZP())
                        }
                        layer.gdObject.forceAngle = layer.linearVelocityAngle()
                        layer.updateGDObject(0)
                        scala.util.boundary.break()(using break_N269901)
                    }
                }
            }
        }
    }

    def speedValue(current : Double, operator : Int) : Double = {
        val operand : Double = this.n(operator + 1)
        this.p(operator) match {
            case "+" => {
                return current + operand
            }
            case "-" => {
                return current - operand
            }
            case "*" => {
                return current * operand
            }
            case "/" => {
                return (if (operand == 0) current else current / operand)
            }
            case _ => {
                return operand
            }
        }
        throw new IllegalStateException()
    }

    def spawn(index : Int, picked : Array[GDGameLayer], target : GDExtensionObjectList) : Boolean = {
        this.spawnTarget(0) = target
        return this.execute(index, picked)
    }

    private def change(layer : GDGameLayer) : Unit = {
        if ((layer.strokeSurface ne GDStrokeSurface.EMPTY) && this.`type`.startsWith("PrimitiveDrawing::")) {
            val surface : GDStrokeSurface = layer.strokeSurface
            this.`type` match {
                case "PrimitiveDrawing::Drawer::ClearShapes" => {
                    surface.clear()
                    return
                }
                case "PrimitiveDrawing::OutlineColor" | "PrimitiveDrawing::FillColor" => {
                    surface.setColor(GDRichText.rgb(this.s(1)))
                    return
                }
                case "PrimitiveDrawing::LineV2" => {

                    {
                        val x : Double = this.n(3)
                        val y : Double = this.n(4)
                        // A clear between strokes leaves the previous gesture's coordinates in scene variables.
                        val start : Boolean = (surface.width() == 0) && (this.state.pressNumber() > 0)
                        val priorX : Double = (if (start) x else this.n(1))
                        val priorY : Double = (if (start) y else this.n(2))
                        surface.stroke(priorX - layer.getXP(), priorY - layer.getYP(), x - layer.getXP(), y - layer.getYP(), this.n(5))
                        return
                    }
                    val centerX : Double = this.n(1) - layer.getXP()
                    val centerY : Double = this.n(2) - layer.getYP()
                    surface.stroke(centerX, centerY, centerX, centerY, 2 * this.n(3))
                    return
                }
                case "PrimitiveDrawing::Circle" => {
                    val centerX : Double = this.n(1) - layer.getXP()
                    val centerY : Double = this.n(2) - layer.getYP()
                    surface.stroke(centerX, centerY, centerX, centerY, 2 * this.n(3))
                    return
                }
                case _ => {

                }
            }
        }
        if ((this.fieldCellWidth > 0) && (layer.field eq GDMarchingField.EMPTY)) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.fieldCellWidth, this.fieldCellHeight)
            layer.field.setInterpolated(true)
            layer.field.setFill(255, 255, 255, 255)
        }
        if (this.`type`.startsWith("Flash::Flash")) {
            val kind : String = this.`type`.substring(7, this.`type`.lastIndexOf("::"))
            val flash : GDFlash = this.state.flash(layer, this.p(1), kind, 0.1)
            if (this.`type`.endsWith("::Stop")) {
                flash.stop(layer, this.state)
            } else if (this.`type`.endsWith("::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2))
            } else if (this.`type`.endsWith("::Flash")) {
                val opacity : Boolean = kind.equals("FlashOpacity")
                flash.start(layer, this.state, this.n((if (opacity) 3 else 2)), (if (kind.equals("FlashColor")) this.util.createTint(GDInstruction.tintColor(this.s(3))) else layer.gdObject.basicColor), (if (opacity) this.n(4) else 0), (if (kind.equals("FlashEffect")) this.s(3) else ""))
            }
            return
        }
        scala.util.boundary { (break_N276433 : scala.util.boundary.Label[Unit]) ?=>
            this.`type` match {
                case "PlayingCard::PlayingCard::SetCardId" => {
                    this.setCardId(layer, this.p(1), this.n(2))

                }
                case "GamepadTester::GamepadTester::SetPlayerId" => {
                    val priorId : Int = (if (layer.gamepadTester.length == 0) 1 else layer.gamepadTester(0).player)
                    val playerId : Int = this.adjusted(priorId, 1).toInt
                    layer.gamepadTester = Array[GDGamepadTester](new GDGamepadTester(this.state, playerId, this.testerControls, this.testerWidth, this.testerHeight, this.testerSceneWidth, this.testerSceneHeight))
                    layer.setTextGeometry(this.testerWidth, this.testerHeight)

                }
                case "Player::PlayerBehavior::PutBomb" => {
                    this.putBomb(layer)

                }
                case "Player::PlayerBehavior::AllowToWalkOnBomb" => {
                    this.bombContact(layer, true)

                }
                case "Player::PlayerBehavior::SeparateFromBomb" => {
                    this.bombContact(layer, false)

                }
                case "ObjectStack::ObjectStack::MoveInto" => {

                    {
                        val sources : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p(3), sources)
                        val height : Int = this.n(2).toInt
                        val lower : Int = this.n(5).toInt
                        val upper : Int = this.n(6).toInt

                        {
                            val iterator_N277333 = sources.iterator()
                            while (iterator_N277333.hasNext()) {
                                val source : GDGameLayer = iterator_N277333.next().asInstanceOf[GDGameLayer]
                                GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper)
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val additions : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), additions)
                    if (this.newestStackMember && (additions.size() > 1)) {
                        additions.subList(0, additions.size() - 1).clear()
                    }
                    val stack : ArrayList[GDGameLayer] = this.state.stack(layer)

                    {
                        val iterator_N277800 = additions.iterator()
                        while (iterator_N277800.hasNext()) {
                            val addition : GDGameLayer = iterator_N277800.next().asInstanceOf[GDGameLayer]
                            if (!stack.contains(addition)) {
                                stack.add(addition)
                            }
                        }
                    }

                }
                case "ObjectStack::ObjectStack::AddOnTop" => {
                    val additions : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), additions)
                    if (this.newestStackMember && (additions.size() > 1)) {
                        additions.subList(0, additions.size() - 1).clear()
                    }
                    val stack : ArrayList[GDGameLayer] = this.state.stack(layer)

                    {
                        val iterator_N277800 = additions.iterator()
                        while (iterator_N277800.hasNext()) {
                            val addition : GDGameLayer = iterator_N277800.next().asInstanceOf[GDGameLayer]
                            if (!stack.contains(addition)) {
                                stack.add(addition)
                            }
                        }
                    }

                }
                case "ObjectStack::ObjectStack::Remove" => {
                    val removals : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), removals)
                    this.state.stack(layer).removeAll(removals)

                }
                case "ObjectStack::ObjectStack::Clear" => {
                    this.state.stack(layer).clear()

                }
                case "ObjectStack::ObjectStack::Shuffle" => {

                    {
                        val cards : ArrayList[GDGameLayer] = this.state.stack(layer)

                        {
                            var i : Int = cards.size() - 1
                            while (i > 0) {
                                val otherIndex : Int = (Math.random() * (i + 1)).toInt
                                val card : GDGameLayer = cards.get(i)
                                cards.set(i, cards.get(otherIndex))
                                cards.set(otherIndex, card)
                                i -= 1
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    layer.gdObject.scaleX = -layer.gdObject.scaleX

                }
                case "ThreeDFlip::ThreeDFlip::Flip" => {
                    layer.gdObject.scaleX = -layer.gdObject.scaleX

                }
                case "ThreeDFlip::ThreeDFlip::FlipToSecond" => {
                    this.state.flip(layer, "yes".equals(this.p(2)) || "true".equals(this.p(2)))

                }
                case "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" => {
                    val owner : GDObjectSpawner = this.state.spawner(layer)
                    owner.capacity_GDObjectSpawner = this.adjusted(owner.capacity_GDObjectSpawner, 2).toInt

                }
                case "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" => {
                    this.state.spawner(layer).period_GDObjectSpawner = Math.max(0, this.n(2))

                }
                case "ObjectSpawner::ObjectSpawner::SpawnObject" => {
                    this.state.spawner(layer).spawn(this.state, layer, this.spawnTarget(0))

                }
                case "FlipX" => {
                    val legacyFlip : Boolean = ("yes".equals(this.p(1)) || "oui".equals(this.p(1))) || _root_.java.lang.Boolean.parseBoolean(this.p(1))
                    layer.gdObject.scaleX = Math.abs(layer.gdObject.scaleX) * ((if (legacyFlip) -1 else 1))

                }
                case "FlippableCapability::FlippableBehavior::FlipX" | "FlippableCapability::FlippableBehavior::FlipY" => {
                    val flip : Boolean = ("yes".equals(this.p(2)) || "oui".equals(this.p(2))) || _root_.java.lang.Boolean.parseBoolean(this.p(2))
                    if (this.`type`.endsWith("FlipY")) {
                        layer.gdObject.scaleY = Math.abs(layer.gdObject.scaleY) * ((if (flip) -1 else 1))
                    } else {
                        layer.gdObject.scaleX = Math.abs(layer.gdObject.scaleX) * ((if (flip) -1 else 1))
                    }

                }
                case "MarchingSquares::MarchingSquaresBehavior::ClearField" => {
                    layer.field.clear()

                }
                case "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" => {
                    layer.field.setCellSize(this.n(2), layer.field.cellHeight())

                }
                case "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" => {
                    layer.field.setCellSize(layer.field.cellWidth(), this.n(2))

                }
                case "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" => {
                    layer.field.setFillOutside(this.copySetting(2))

                }
                case "MarchingSquares::MarchingSquaresBehavior::SetThreshold" => {
                    layer.field.setThreshold(this.n(2))

                }
                case "MarchingSquares::MarchingSquaresBehavior::MergeField" => {

                    {
                        val fields : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p(2), fields)
                        val operation : String = this.s(4)

                        {
                            val iterator_N280414 = fields.iterator()
                            while (iterator_N280414.hasNext()) {
                                val field : GDGameLayer = iterator_N280414.next().asInstanceOf[GDGameLayer]
                                if (!field.isDestroyed()) {
                                    layer.field.merge(field.field, operation)
                                }
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    layer.field.transform(this.n(2), this.n(3))

                }
                case "MarchingSquares::MarchingSquaresBehavior::TransformField" => {
                    layer.field.transform(this.n(2), this.n(3))

                }
                case "MarchingSquares::MarchingSquaresBehavior::FloodFrom" | "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" => {
                    layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (if (this.p(6).isEmpty()) 0 else this.n(6)), this.`type`.endsWith("::UpsidedownFloodFrom"))

                }
                case "Territory::Territory::Initialize" => {
                    layer.field.initializeTerritory(19)

                }
                case "PathPainter::PathPainter::DrawPathOnField" => {

                    {
                        if (!this.state.fieldPaths.containsKey(layer)) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val fields : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p(2), fields)

                        {
                            val iterator_N281089 = fields.iterator()
                            while (iterator_N281089.hasNext()) {
                                val field : GDGameLayer = iterator_N281089.next().asInstanceOf[GDGameLayer]
                                if (!field.isDestroyed()) {
                                    this.state.fieldPaths.get(layer).deposit(field.field)
                                }
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }

                    {
                        if (!this.state.fieldPaths.containsKey(layer)) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val path : GDFieldPath = this.state.fieldPaths.get(layer)
                        val cursorX : Double = this.number("CursorX()")
                        val cursorY : Double = this.number("CursorY()")
                        path.reset(this.`type`.endsWith("::Reset") && this.state.pointerDown("Left"), cursorX, cursorY)
                        path.display(layer, cursorX, cursorY)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    this.state.setSwitch(layer, !this.state.checked(layer))

                }
                case "PathPainter::PathPainter::Abort" | "PathPainter::PathPainter::Reset" => {

                    {
                        if (!this.state.fieldPaths.containsKey(layer)) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val path : GDFieldPath = this.state.fieldPaths.get(layer)
                        val cursorX : Double = this.number("CursorX()")
                        val cursorY : Double = this.number("CursorY()")
                        path.reset(this.`type`.endsWith("::Reset") && this.state.pointerDown("Left"), cursorX, cursorY)
                        path.display(layer, cursorX, cursorY)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    this.state.setSwitch(layer, !this.state.checked(layer))

                }
                case "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" => {
                    this.state.setSwitch(layer, !this.state.checked(layer))

                }
                case "MarchingSquares::MarchingSquaresBehavior::ClampField" => {
                    layer.field.clamp(this.n(2), this.n(3))

                }
                case "MarchingSquares::MarchingSquaresBehavior::SetGridValue" => {
                    layer.field.setGridValue(this.n(2).toInt, this.n(3).toInt, this.n(4))

                }
                case "MarchingSquares::MarchingSquaresBehavior::AddHill" => {
                    layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8))

                }
                case "MarchingSquares::MarchingSquaresBehavior::AddLine" => {
                    layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false)

                }
                case "MarchingSquares::MarchingSquaresBehavior::AddDisk" | "MarchingSquares::MarchingSquaresBehavior::MaskDisk" => {
                    val diskX : Double = this.n(2)
                    val diskY : Double = this.n(3)
                    layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), this.`type`.endsWith("MaskDisk"), this.`type`.endsWith("AddDisk") && "Addition".equals(this.s(6)))

                }
                case "MarchingSquares::MarchingSquaresBehavior::DrawField" => {
                    layer.field.draw()

                }
                case "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" => {
                    layer.field.updateHitboxes()

                }
                case "SnapToGrid::SnapObjectToVirtualGrid" => {

                    {
                        val cellWidth : Double = this.n(2)
                        val cellHeight : Double = this.n(3)
                        if ((cellWidth <= 0) || (cellHeight <= 0)) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val offsetX : Double = this.n(4)
                        val offsetY : Double = this.n(5)
                        val x : Int = Math.round((cellWidth * Math.floor(((layer.gdObject.X() - offsetX) / cellWidth) + 0.5)) + offsetX).toInt
                        val y : Int = Math.round((cellHeight * Math.floor(((layer.gdObject.Y() - offsetY) / cellHeight) + 0.5)) + offsetY).toInt
                        layer.setPosition(x, y, layer.getZP())
                        layer.updateGDObject(0)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val outline : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        outline.outlineOpacity = Math.max(0, Math.min(255, this.adjusted(outline.outlineOpacity, 1).toInt))
                    }

                }
                case "PrimitiveDrawing::OutlineOpacity" => {
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val outline : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        outline.outlineOpacity = Math.max(0, Math.min(255, this.adjusted(outline.outlineOpacity, 1).toInt))
                    }

                }
                case "PrimitiveDrawing::OutlineSize" => {
                    if (this.drawingStyle && layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val outlines : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        outlines.outlineSize = Math.max(0, this.adjusted(outlines.outlineSize, 1).toInt)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    layer.control().thickness = Math.max(0, Math.round(this.adjusted(layer.control().thickness, 1)).toInt)

                }
                case "PrimitiveDrawing::Rectangle" => {
                    if (this.drawingStyle && layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val rectangles : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        val ox : Int = (if (rectangles.absolute) layer.getXP() else 0)
                        val oy : Int = (if (rectangles.absolute) layer.getYP() else 0)
                        rectangles.rectangle(this.n(1).toInt - ox, this.n(2).toInt - oy, this.n(3).toInt - ox, this.n(4).toInt - oy)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    this.state.addViewControl(layer)
                    val absolute : Boolean = layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing] && (layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]).absolute
                    val shiftX : Int = (if (absolute) layer.getXP() else 0)
                    val shiftY : Int = (if (absolute) layer.getYP() else 0)
                    layer.control().rectangle(this.n(1).toInt - shiftX, this.n(2).toInt - shiftY, this.n(3).toInt - shiftX, this.n(4).toInt - shiftY, layer.control().outline)

                }
                case "PrimitiveDrawing::FillOpacity" => {
                    if (layer.field ne GDMarchingField.EMPTY) {
                        layer.field.setFillOpacity(this.adjusted(layer.field.fillOpacity(), 1).toInt)
                    }
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val painter : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        painter.fillOpacity = Math.max(0, Math.min(255, this.adjusted(painter.fillOpacity, 1).toInt))
                    }

                }
                case "PrimitiveDrawing::OutlineColor" | "PrimitiveDrawing::FillColor" | "PrimitiveDrawing::LineV2" | "PrimitiveDrawing::Line" | "PrimitiveDrawing::Circle" => {
                    if ((layer.field ne GDMarchingField.EMPTY) && this.`type`.equals("PrimitiveDrawing::FillColor")) {
                        layer.field.setFillColor(GDRichText.rgb(this.s(1)))
                        scala.util.boundary.break()(using break_N276433)
                    }
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        val drawing : GDPrimitiveDrawing = layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]
                        if (this.`type`.endsWith("Color")) {
                            val rgb : String = this.s(1)
                            drawing.color(this.`type`.endsWith("FillColor"), (if (";;".equals(rgb)) 0 else GDRichText.rgb(rgb)))
                        } else {
                            val originX : Int = (if (drawing.absolute) layer.getXP() else 0)
                            val originY : Int = (if (drawing.absolute) layer.getYP() else 0)
                            val circle : Boolean = this.`type`.endsWith("Circle")
                            drawing.draw(circle, Math.round(this.n(1)).toInt - originX, Math.round(this.n(2)).toInt - originY, (if (circle) 0 else Math.round(this.n(3)).toInt - originX), (if (circle) 0 else Math.round(this.n(4)).toInt - originY), Math.round(this.n((if (circle) 3 else 5))).toInt)
                        }
                    }

                }
                case "Physics2::AddDistanceJoint" | "Physics2::AddRevoluteJointBetweenTwoBodies" | "Physics2::AddPrismaticJoint" | "Physics2::AddPulleyJoint" | "Physics2::AddGearJoint" | "Physics2::AddWheelJoint" | "Physics2::AddWeldJoint" | "Physics2::AddRopeJoint" | "Physics2::AddFrictionJoint" | "Physics2::AddMotorJoint" => {
                    var jointId : Int = 0
                    if ("Physics2::AddGearJoint".equals(this.`type`)) {
                        jointId = this.state.physics().gear(this)
                    } else {
                        val partners : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p((if ("Physics2::AddMotorJoint".equals(this.`type`)) 2 else 4)), partners)
                        if (partners.isEmpty()) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        jointId = this.state.physics().connect(this.`type`, layer, this.sourceLayer(partners), this)
                    }
                    val output : String = this.p(this.parameters.length - 1)
                    if ((jointId > 0) && !output.isEmpty()) {
                        this.variables.set(this.scene, output, Integer.valueOf(jointId))
                    }

                }
                case "Physics2::AddMouseJoint" => {
                    val handle : Int = this.state.physics().mouse(layer, this.n(2), this.n(3), (if (this.p(4).isEmpty()) 500 else this.n(4)), (if (this.p(5).isEmpty()) 10 else this.n(5)), (if (this.p(6).isEmpty()) 1 else this.n(6)))
                    if (!this.p(7).isEmpty()) {
                        this.variables.set(this.scene, this.p(7), Integer.valueOf(handle))
                    }

                }
                case "Physics2::AddRevoluteJoint" => {
                    if (!this.state.physics().ready()) {
                        this.state.afterSeconds(0, new Runnable {
                    override def run() : Unit = {
                        try {
                            GDInstruction.this.execute()
                        } catch {
                            case error : Exception => {
                                throw new IllegalStateException(error)
                            }
                        }
                    }

                })
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val joint : Int = this.state.physics().pivot(layer, this.n(2), this.n(3), "yes".equals(this.p(4)), this.n(5), this.n(6), this.n(7), "yes".equals(this.p(8)), this.n(9), this.n(10))
                    if (!this.p(11).isEmpty()) {
                        this.variables.set(this.scene, this.p(11), Integer.valueOf(joint))
                    }

                }
                case "Physics2::SetFixedRotation" => {
                    this.state.physics().fixedRotation(layer, "yes".equals(this.p(2)) || _root_.java.lang.Boolean.parseBoolean(this.p(2)))

                }
                case "Physics2::SetDynamic" => {
                    this.state.physics().dynamic(layer)

                }
                case "Physics2::SetStatic" => {
                    this.state.physics().stationaryMode(layer)

                }
                case "Physics2::LinearVelocityX" | "Physics2::LinearVelocityY" => {
                    val physics : GDPhysicsWorld = this.state.physics()
                    val velocityX : Boolean = this.`type`.endsWith("X")
                    val v : Double = this.speedValue(physics.velocity(layer, velocityX), 2)
                    physics.velocity(layer, (if (velocityX) v else physics.velocity(layer, true)), (if (velocityX) physics.velocity(layer, false) else v))

                }
                case "Physics2::LinearVelocityAngle" => {
                    val radians : Double = Math.toRadians(this.n(2))
                    val velocity : Double = this.n(3)
                    this.state.physics().velocity(layer, velocity * Math.cos(radians), velocity * Math.sin(radians))

                }
                case "Physics2::LinearDamping" => {
                    this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2))

                }
                case "Physics2::ApplyForce" => {
                    this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))

                }
                case "Physics2::ApplyPolarImpulse" | "Physics2::ApplyPolarForce" => {
                    val forceAngleRadians : Double = Math.toRadians(this.n(2))
                    val magnitude : Double = this.n(3)
                    if (this.`type`.equals("Physics2::ApplyPolarImpulse")) {
                        this.state.physics().impulseAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5))
                    } else {
                        this.state.physics().forceAt(layer, Math.cos(forceAngleRadians) * magnitude, Math.sin(forceAngleRadians) * magnitude, this.n(4), this.n(5))
                    }

                }
                case "Physics2::ApplyTorque" => {
                    this.state.physics().torque(layer, this.n(2))

                }
                case "Physics2::ApplyImpulse" => {
                    this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))

                }
                case "Physics2::ApplyImpulseTowardPosition" => {
                    this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))

                }
                case "Physics2::ApplyForceTowardPosition" => {
                    this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))

                }
                case "ActivateBehavior" => {
                    val enabled : Boolean = ("yes".equals(this.p(2)) || "oui".equals(this.p(2))) || _root_.java.lang.Boolean.parseBoolean(this.p(2))
                    if ("PlatformerObject".equals(this.p(1))) {
                        this.state.platforms.active(layer, enabled)
                    } else {
                        this.state.enableBehavior(layer, this.p(1), enabled)
                    }

                }
                case "PanelSpriteButton::PanelSpriteButton::Activate" => {
                    this.state.enableBehavior(layer, "ButtonFSM", ("yes".equals(this.p(1)) || "oui".equals(this.p(1))) || _root_.java.lang.Boolean.parseBoolean(this.p(1)))

                }
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" => {
                    this.state.enableBehavior(layer, "Joystick", "yes".equals(this.p(1)) || _root_.java.lang.Boolean.parseBoolean(this.p(1)))

                }
                case "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" => {
                    if (layer.gdObject.isInstanceOf[SoftJoystickInterface] && (this.state.startedTouches() > 0)) {
                        val id : Int = this.state.startedId(0)
                        (layer.gdObject.asInstanceOf[SoftJoystickInterface]).setId(id)
                        layer.setPosition(this.state.touchCoordinate(id, true) - (layer.gdObject.width / 2), this.state.touchCoordinate(id, false) - (layer.gdObject.height / 2), layer.getZP())
                        layer.updateGDObject(0)
                        this.state.enableBehavior(layer, "Joystick", true)
                    }

                }
                case "TileMap::SetAnimationSpeedScale" => {
                    layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1)

                }
                case "TileMap::SetDisplayMode" => {
                    layer.tiledScene.mode = this.s(1)

                }
                case "TileMap::SetLayerIndex" => {
                    layer.tiledScene.index = this.adjusted(layer.tiledScene.index, 1).toInt

                }
                case "TileMap::SetTilemapJsonFile" => {
                    layer.tiledScene.file = this.p(1)

                }
                case "TopDownMovementBehavior::IgnoreDefaultControls" => {
                    this.state.topDown.ignoreDefaultControls(layer, "yes".equals(this.p(2)) || "true".equalsIgnoreCase(this.p(2)))

                }
                case "TopDownMovementBehavior::MaxSpeed" | "TopDownMovementBehavior::Deceleration" => {
                    val speedSetting : Boolean = this.`type`.endsWith("::MaxSpeed")
                    val motionSetting : Double = this.state.topDown.setting(layer, speedSetting, this.initialMotionSetting)
                    this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2))

                }
                case "TopDownMovementBehavior::SimulateLeftKey" => {
                    this.state.topDown.control(layer, "Left")

                }
                case "TopDownMovementBehavior::SimulateRightKey" => {
                    this.state.topDown.control(layer, "Right")

                }
                case "TopDownMovementBehavior::SimulateUpKey" => {
                    this.state.topDown.control(layer, "Up")

                }
                case "TopDownMovementBehavior::SimulateDownKey" => {
                    this.state.topDown.control(layer, "Down")

                }
                case "TopDownMovementBehavior::SimulateControl" => {
                    this.state.topDown.control(layer, this.s(2))

                }
                case "AdvancedJump::HorizontalDash::SimulateDashKey" => {
                    if (this.state.enabled(layer, this.p(1))) {
                        this.state.platforms.dash(layer)
                    }

                }
                case "AdvancedJump::DiveDash::SimulateDiveKey" => {
                    if (this.state.enabled(layer, this.p(1))) {
                        this.state.platforms.dive(layer)
                    }

                }
                case "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" => {
                    this.state.hedgehog.control(layer, "Left")

                }
                case "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" => {
                    this.state.hedgehog.control(layer, "Right")

                }
                case "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" | "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" => {
                    this.state.hedgehog.control(layer, "Jump")

                }
                case "PlatformBehavior::SimulateLeftKey" => {
                    this.state.platforms.control(layer, "Left")

                }
                case "PlatformBehavior::SimulateRightKey" => {
                    this.state.platforms.control(layer, "Right")

                }
                case "PlatformBehavior::SimulateUpKey" => {
                    this.state.platforms.control(layer, "Up")

                }
                case "PlatformBehavior::SimulateDownKey" => {
                    this.state.platforms.control(layer, "Down")

                }
                case "PlatformBehavior::SimulateLadderKey" => {
                    this.state.platforms.control(layer, "Ladder")

                }
                case "PlatformBehavior::SimulateJumpKey" => {
                    this.state.platforms.control(layer, "Jump")

                }
                case "Tween::StopTween" => {
                    this.state.tweens.stop(layer, this.s(2), "yes".equals(this.p(3)) || _root_.java.lang.Boolean.parseBoolean(this.p(3)))

                }
                case "Tween::TweenBehavior::AddObjectVariableTween3" => {
                    this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), (1000 * this.n(6)).toLong, "yes".equals(this.p(7)) || _root_.java.lang.Boolean.parseBoolean(this.p(7)))

                }
                case "Tween::TweenBehavior::AddObjectOpacityTween3" => {
                    this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), (1000 * this.n(6)).toLong, "yes".equals(this.p(7)) || _root_.java.lang.Boolean.parseBoolean(this.p(7)))

                }
                case "Tween::TweenBehavior::AddObjectOpacityTween2" | "Tween::AddObjectOpacityTween" => {
                    this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), (this.n(5) * ((if (this.`type`.endsWith("Tween2")) 1000 else 1))).toLong, ("yes".equals(this.p(6)) || "oui".equals(this.p(6))) || _root_.java.lang.Boolean.parseBoolean(this.p(6)))

                }
                case "Tween::TweenBehavior::AddObjectScaleTween2" | "Tween::AddObjectScaleTween" => {
                    this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), Math.round(this.n(6) * ((if (this.`type`.endsWith("Tween2")) 1000 else 1))), ("yes".equals(this.p(7)) || "oui".equals(this.p(7))) || _root_.java.lang.Boolean.parseBoolean(this.p(7)))

                }
                case "Tween::AddObjectAngleTween" => {
                    this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), this.n(5).toLong, "yes".equals(this.p(6)) || "oui".equals(this.p(6)))

                }
                case "Tween::TweenBehavior::AddObjectPositionTween2" | "Tween::AddObjectPositionTween" => {
                    this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), (this.n(6) * ((if (this.`type`.endsWith("Tween2")) 1000 else 1))).toLong, "yes".equals(this.p(7)) || "oui".equals(this.p(7)))

                }
                case "Tween::TweenBehavior::AddObjectPositionXTween2" | "Tween::TweenBehavior::AddObjectPositionYTween2" => {
                    this.state.tweens.start(layer, this.s(2), this.`type`.endsWith("XTween2"), this.n(3), this.s(4), this.state.sceneTime(), (this.n(5) * 1000).toLong, ("yes".equals(this.p(6)) || "oui".equals(this.p(6))) || _root_.java.lang.Boolean.parseBoolean(this.p(6)))

                }
                case "Tween::AddObjectPositionXTween" | "Tween::AddObjectPositionYTween" => {
                    this.state.tweens.start(layer, this.s(2), this.`type`.endsWith("XTween"), this.n(3), this.s(4), this.state.sceneTime(), this.n(5).toLong, "yes".equals(this.p(6)) || "oui".equals(this.p(6)))

                }
                case "SetCenter" | "SetCenterX" | "SetCenterY" => {
                    val x : Int = (if (this.`type`.equals("SetCenterY")) layer.getXP() else this.centerPosition(layer.getXP(), layer.gdObject.width, 1))
                    val y : Int = (if (this.`type`.equals("SetCenterX")) layer.getYP() else this.centerPosition(layer.getYP(), layer.gdObject.height, (if (this.`type`.equals("SetCenter")) 3 else 1)))
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(0)

                }
                case "PlatformBehavior::MaxSpeed" => {
                    this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2))

                }
                case "SpineObject::SpineObject::SetAnimation" => {
                    // GDevelop's numeric Spine Animation action sets the transition length in seconds.
                    val duration : Float = this.adjusted(layer.gdObject.animationMixingDuration, 1).toFloat
                    if (_root_.java.lang.Float.isFinite(duration)) {
                        layer.gdObject.animationMixingDuration = Math.max(0f, duration)
                    }

                }
                case "ChangeAnimationSpeedScale" | "AnimatableCapability::AnimatableBehavior::SetSpeedScale" => {
                    layer.gdObject.timeScale = this.speedValue(layer.gdObject.timeScale, (if ("ChangeAnimationSpeedScale".equals(this.`type`)) 1 else 2)).toFloat

                }
                case "Show" | "Hide" => {
                    layer.setVisible(this.`type`.equals("Show"))

                }
                case "PauseAnimation" | "AnimatableCapability::AnimatableBehavior::PauseAnimation" => {
                    layer.pauseAnimation()

                }
                case "PlayAnimation" | "AnimatableCapability::AnimatableBehavior::PlayAnimation" => {
                    layer.animationPaused = false

                }
                case "ChangeSprite" => {
                    layer.changeFrame(this.n(2).toInt)

                }
                case "ChangeAnimation" | "AnimatableCapability::AnimatableBehavior::SetIndex" => {
                    val animationOperand : Int = (if ("ChangeAnimation".equals(this.`type`)) 2 else 3)
                    if ("=".equals(this.p(animationOperand - 1)) && this.p(animationOperand).startsWith("\"")) {
                        if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                            layer.resetAnimation()
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val oldAnimation : Int = layer.gdObject.animation
                    val change : Int = this.n(animationOperand).toInt
                    var nextAnimation : Int = 0
                    this.p(animationOperand - 1) match {
                        case "+" => {
                            nextAnimation = oldAnimation + change

                        }
                        case "-" => {
                            nextAnimation = oldAnimation - change

                        }
                        case "*" => {
                            nextAnimation = oldAnimation * change

                        }
                        case "/" => {
                            if (change == 0) {
                                return
                            }
                            nextAnimation = oldAnimation / change

                        }
                        case _ => {
                            nextAnimation = change
                        }
                    }
                    if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                        layer.resetAnimation()
                    }

                }
                case "AnimatableCapability::AnimatableBehavior::SetName" | "SetAnimationName" => {
                    val nameIndex : Int = (if (this.`type`.equals("SetAnimationName")) 1 else 3)
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                        layer.resetAnimation()
                    }

                }
                case "TextContainerCapability::TextContainerBehavior::SetValue" => {
                    layer.setText(this.s(3))

                }
                case "TextInput::TextInputObject::Focus" => {
                    GDTextInputFocus.getInstance().focus(layer)

                }
                case "TextInput::TextInputObject::SetText" | "TextObject::String" => {
                    layer.setText((if ("+".equals(this.p(1))) layer.Text() + this.s(2) else this.s(2)))

                }
                case "PlatformBehavior::JumpSpeed" => {
                    this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2))

                }
                case "PlatformBehavior::Gravity" => {
                    this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2))

                }
                case "PlatformBehavior::MaxFallingSpeed" => {
                    this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2))

                }
                case "PlatformBehavior::JumpSustainTime" => {
                    this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2))

                }
                case "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" => {
                    this.state.platforms.jumpHeight(layer, this.n(2))

                }
                case "PlatformerTrajectory::PlatformerEvaluator::DrawJump" => {

                    {
                        val jumpPainters : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p(2), jumpPainters)

                        {
                            val iterator_N298830 = jumpPainters.iterator()
                            while (iterator_N298830.hasNext()) {
                                val jumpPainter : GDGameLayer = iterator_N298830.next().asInstanceOf[GDGameLayer]
                                if (jumpPainter.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                                    this.state.platforms.drawJump(layer, jumpPainter.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing])
                                }
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        (layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]).clearShapes()
                    }

                }
                case "PrimitiveDrawing::Drawer::ClearShapes" => {
                    if (layer.primitiveDrawing.isInstanceOf[GDPrimitiveDrawing]) {
                        (layer.primitiveDrawing.asInstanceOf[GDPrimitiveDrawing]).clearShapes()
                    }

                }
                case "PlatformBehavior::SetCanJump" => {
                    this.state.platforms.allowJump(layer)

                }
                case "PlatformBehavior::SimulateControl" => {
                    this.state.platforms.control(layer, this.s(2))

                }
                case "ChangeLayer" => {

                    {
                        val destination : String = this.s(1)
                        val anyType : GDObject = layer.gdObject
                        if (destination.equals(anyType.gdLayerName)) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val offset : Int = this.state.layerDepthOffset(destination)
                        anyType.gdLayerName = destination
                        // Keep the event-visible Z when crossing an upper layer boundary.
                        if ((offset > 200) || (anyType.placementDepthBase > 200)) {
                            val logical : Int = anyType.zOrder - anyType.placementDepthBase
                            anyType.placementDepthBase = offset
                            anyType.zOrder = logical + offset
                            if (layer.getZP() != anyType.zOrder) {
                                layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder)
                                this.state.updateDepth(layer)
                            }
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    if ("+".equals(this.p(1)) && "+".equals(this.p(3))) {
                        this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val nextX : Int = (this.n(2) * ((if ("*".equals(this.p(1))) layer.gdObject.X() else 1))).toInt
                    val nextY : Int = (this.n(4) * ((if ("*".equals(this.p(3))) layer.gdObject.Y() else 1))).toInt
                    layer.gdObject.setX(nextX)
                    layer.gdObject.setY(nextY)
                    layer.updatePosition()

                }
                case "SetXY" | "MettreXY" => {
                    if ("+".equals(this.p(1)) && "+".equals(this.p(3))) {
                        this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val nextX : Int = (this.n(2) * ((if ("*".equals(this.p(1))) layer.gdObject.X() else 1))).toInt
                    val nextY : Int = (this.n(4) * ((if ("*".equals(this.p(3))) layer.gdObject.Y() else 1))).toInt
                    layer.gdObject.setX(nextX)
                    layer.gdObject.setY(nextY)
                    layer.updatePosition()

                }
                case "SetX" | "SetY" | "MettreX" | "MettreY" => {
                    val horizontal : Boolean = this.`type`.equals("MettreX") || this.`type`.equals("SetX")
                    val current : Int = (if (horizontal) layer.gdObject.X() else layer.gdObject.Y())
                    val operand : Double = this.n(2)
                    var result : Int = 0
                    this.p(1) match {
                        case "=" | "" => {
                            result = operand.toInt

                        }
                        case "+" => {
                            result = (current + operand).toInt

                        }
                        case "-" => {
                            result = (current - operand).toInt

                        }
                        case "*" => {
                            result = (current * operand).toInt

                        }
                        case "/" => {
                            if (operand == 0) {
                                return
                            }
                            result = (current / operand).toInt

                        }
                        case _ => {
                            throw new IllegalArgumentException(this.p(1))
                        }
                    }
                    if (horizontal) {
                        layer.gdObject.setX(result)
                    } else {
                        layer.gdObject.setY(result)
                    }
                    layer.updatePosition()

                }
                case "VideoAction::Play" => {
                    layer.gdObject.video.play()

                }
                case "VideoAction::Pause" => {
                    layer.gdObject.video.pause()

                }
                case "VideoAction::Mute" => {
                    layer.gdObject.video.mute("yes".equalsIgnoreCase(this.p(1)) || "true".equalsIgnoreCase(this.p(1)))

                }
                case "VideoAction::Loop" => {
                    layer.gdObject.video.loop("yes".equalsIgnoreCase(this.p(1)) || "true".equalsIgnoreCase(this.p(1)))

                }
                case "VideoAction::SetVolume" => {
                    layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1))

                }
                case "VideoAction::SetTime" => {
                    layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1))

                }
                case "ModVarObjet" | "SetNumberObjectVariable" => {
                    val field : String = (if (this.p(1).contains("[")) this.structurePath(this.p(1)) else this.p(1))
                    val number : Double = this.n(3)
                    val priorNumber : Double = (if ("=".equals(this.p(2)) || !this.variables.has(layer.gdObject, field)) 0 else (this.variables.get(layer.gdObject, field).asInstanceOf[Number]).doubleValue())
                    var updated : Double = 0.0
                    this.p(2) match {
                        case "+" => {
                            updated = priorNumber + number

                        }
                        case "-" => {
                            updated = priorNumber - number

                        }
                        case "*" => {
                            updated = priorNumber * number

                        }
                        case "/" => {
                            if (number == 0) {
                                return
                            }
                            updated = priorNumber / number

                        }
                        case _ => {
                            updated = number
                        }
                    }
                    this.variables.set(layer.gdObject, field, _root_.java.lang.Double.valueOf(updated))

                }
                case "Bounce::Bounce::BounceOff" | "Bounce::Bounce::BounceOffHorizontally" | "Bounce::Bounce::BounceOffVertically" => {
                    this.bounce(layer)

                }
                case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" => {
                    layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1))

                }
                case "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" => {
                    if (layer.viewControl.isMeter()) {
                        layer.control().setValue(this.adjusted(layer.control().value(), 1))
                        scala.util.boundary.break()(using break_N276433)
                    }
                    layer.setBarValue(this.adjusted(layer.barValue(), 1))

                }
                case "ResourceBar::ResourceBar::SetValue" => {
                    layer.setBarValue(this.adjusted(layer.barValue(), 1))

                }
                case "AbilityBar::AbilityBar::AddAbility" => {
                    layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), this.n(6).toInt)

                }
                case "AbilityBar::AbilityBar::SetLocked" => {
                    layer.abilities.lock(this.s(1), ("yes".equals(this.p(2)) || "oui".equals(this.p(2))) || _root_.java.lang.Boolean.parseBoolean(this.p(2)))

                }
                case "AbilityBar::AbilityBar::SetHighlighted" => {
                    layer.abilities.highlight(this.s(1), ("yes".equals(this.p(2)) || "oui".equals(this.p(2))) || _root_.java.lang.Boolean.parseBoolean(this.p(2)))

                }
                case "AbilityBar::AbilityBar::ResetAllCooldowns" => {
                    layer.abilities.reset()

                }
                case "ScoreCounter::ScoreCounter::SetScore" => {
                    layer.setScore(this.adjusted(layer.score(), 1))

                }
                case "PanelSpriteButton::PanelSpriteButton::SetLabelText" => {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1)))) {
                        layer.resetAnimation()
                    }

                }
                case "TextObject::Text::SetFontSize" => {
                    layer.textStyle().fontPixels = this.adjusted(layer.textStyle().fontPixels, 1)
                    layer.textStyle().refreshDimensions()

                }
                case "TextObject::Scale" => {
                    layer.textStyle().fontScale = Math.abs(this.adjusted(layer.textStyle().fontScale, 1))
                    layer.textStyle().refreshDimensions()

                }
                case "TextObject::WrappingWidth" => {
                    layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1)
                    layer.textStyle().refreshDimensions()

                }
                case "BBText::SetWrappingWidth" => {
                    layer.textStyle().wrap = Math.max(0, this.adjusted(layer.textStyle().wrap, 1).toInt)

                }
                case "BBText::SetColor" => {
                    layer.textStyle().color = GDRichText.rgb(this.s(1))

                }
                case "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" | "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" | "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" | "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" | "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" | "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" => {
                    this.orbit(layer)

                }
                case "ScalableCapability::ScalableBehavior::SetY" | "ChangeScaleHeight" => {
                    layer.gdObject.scaleY = Math.max(0, this.adjusted(layer.gdObject.scaleY, (if (this.`type`.equals("ChangeScaleHeight")) 1 else 2))).toFloat
                    layer.setScalable()
                    layer.updateGDObject(0)
                    layer.updateSize()

                }
                case "ScalableCapability::ScalableBehavior::SetX" | "ChangeScaleWidth" => {
                    layer.setScaleWidth(Math.max(0, this.adjusted(layer.gdObject.scaleX, (if (this.`type`.equals("ChangeScaleWidth")) 1 else 2))).toFloat)

                }
                case "ChangeScale" => {
                    val scaleValue : Float = this.n(2).toFloat
                    layer.gdObject.scaleX = scaleValue
                    layer.gdObject.scaleY = scaleValue
                    layer.updateSize()

                }
                case "LevelSelector::LevelSelector::SetUnlockedLevelCount" => {
                    layer.selector.unlocked = this.adjusted(layer.selector.unlocked, 1).toInt

                }
                case "LevelSelector::LevelSelector::SetStarsFromArray" => {
                    val starPath : String = this.structurePath(this.p(1))
                    val stars : Object = this.variables.get(this.owner(starPath), starPath)
                    if (stars.isInstanceOf[Array[Object]]) {
                        layer.selector.setStars(stars.asInstanceOf[Array[Object]])
                    }

                }
                case "LevelSelector::LevelSelector::GoToPageOfLevel" => {
                    layer.selector.goToLevel(this.n(1).toInt)

                }
                case "SetZOrder" | "ChangePlan" => {
                    val operandZ : Double = this.n(2)
                    layer.gdObject.zOrder = ((if ("+".equals(this.p(1))) layer.gdObject.zOrder + operandZ else (if ("-".equals(this.p(1))) layer.gdObject.zOrder - operandZ else operandZ))).toInt
                    if ("=".equals(this.p(1))) {
                        layer.gdObject.zOrder += layer.gdObject.placementDepthBase
                    }
                    if (layer.getZP() != layer.gdObject.zOrder) {
                        layer.moveDXYZ(0, 0, layer.gdObject.zOrder - layer.getZP())
                        this.state.updateDepth(layer)
                    }

                }
                case "Health::Health::Hit" => {
                    val hitArgs : Array[Object] = Array[Object](this.healthDefaults, layer, this.p(1), _root_.java.lang.Double.valueOf(this.n(2)), this.p(3), this.p(4))
                    this.behaviorExpressions.get(this.`type`).processExtensionParams(hitArgs, new Array[Int](6), new Array[Long](6), new Array[Float](6))

                }
                case "Health::Health::SetHealth" => {
                    val healthArgs : Array[Object] = Array[Object]("", layer, this.p(1), _root_.java.lang.Double.valueOf(this.n(2)))
                    this.behaviorExpressions.get(this.`type`).processExtensionParams(healthArgs, new Array[Int](4), new Array[Long](4), new Array[Float](4))

                }
                case "Turret::Turret::MoveClockwise" => {
                    layer.gdObject.turret(this.p(1)).moveClockwise()

                }
                case "Turret::Turret::MoveCounterClockwise" => {
                    layer.gdObject.turret(this.p(1)).moveCounterClockwise()

                }
                case "Turret::Turret::MoveToward" => {
                    layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4))

                }
                case "Turret::Turret::SetAimingAngleToward" => {
                    layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3))

                }
                case "Turret::Turret::SetAimingAngle" => {
                    layer.gdObject.turret(this.p(1)).aim(layer, this.n(2))

                }
                case "PutAroundObject" => {

                    {
                        val centers : ArrayList[GDGameLayer] = new ArrayList()
                        this.collect(this.p(1), centers)
                        if (centers.isEmpty()) {
                            scala.util.boundary.break()(using break_N276433)
                        }
                        val pivot : GDObject = this.sourceLayer(centers).gdObject
                        val radius : Double = this.n(2)
                        val bearing : Double = Math.toRadians(this.n(3))
                        layer.setPosition(Math.round(pivot.CenterX() + (radius * Math.cos(bearing))).toInt - (layer.gdObject.width / 2), Math.round(pivot.CenterY() + (radius * Math.sin(bearing))).toInt - (layer.gdObject.height / 2), layer.getZP())
                        layer.updateGDObject(0)
                        scala.util.boundary.break()(using break_N276433)
                    }

                    {
                        val radius : Double = this.n(3)
                        val bearing : Double = Math.toRadians(this.n(4))
                        layer.setPosition(Math.round(this.n(1) + (radius * Math.cos(bearing))).toInt - (layer.gdObject.width / 2), Math.round(this.n(2) + (radius * Math.sin(bearing))).toInt - (layer.gdObject.height / 2), layer.getZP())
                        layer.updateGDObject(0)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    this.state.attracted.remove(layer)

                }
                case "PutAroundPosition" => {

                    {
                        val radius : Double = this.n(3)
                        val bearing : Double = Math.toRadians(this.n(4))
                        layer.setPosition(Math.round(this.n(1) + (radius * Math.cos(bearing))).toInt - (layer.gdObject.width / 2), Math.round(this.n(2) + (radius * Math.sin(bearing))).toInt - (layer.gdObject.height / 2), layer.getZP())
                        layer.updateGDObject(0)
                        scala.util.boundary.break()(using break_N276433)
                    }
                    this.state.attracted.remove(layer)

                }
                case "MagneticEffect::MagneticEffect::StopAttraction" => {
                    this.state.attracted.remove(layer)

                }
                case "MagneticEffect::MagneticEffect::Attraction" => {
                    val magnets : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), magnets)
                    if (magnets.isEmpty()) {
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val magnet : GDGameLayer = this.sourceLayer(magnets)
                    val magneticX : Double = magnet.gdObject.CenterX() - layer.gdObject.CenterX()
                    val magneticY : Double = magnet.gdObject.CenterY() - layer.gdObject.CenterY()
                    val separation : Double = Math.hypot(magneticX, magneticY)
                    if (separation < this.n(3)) {
                        this.state.attracted.put(layer, _root_.java.lang.Boolean.TRUE)
                    }
                    if (this.state.attracted.containsKey(layer)) {
                        if ((separation == 0) || GDInstruction.intersects(layer, magnet)) {
                            this.state.eventForces.stop(layer)
                        } else {
                            val speed : Double = this.n(4)
                            if (_root_.java.lang.Double.isFinite(speed)) {
                                this.state.eventForces.impulse(layer, Math.toDegrees(Math.atan2(magneticY, magneticX)), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                            }
                        }
                        if ((!"yes".equals(this.p(5)) && !_root_.java.lang.Boolean.parseBoolean(this.p(5))) && (separation >= this.n(3))) {
                            this.state.attracted.remove(layer)
                        }
                    }

                }
                case "RectangleMovement::RectangleMovement::ToogleClockwise" => {
                    layer.rectanglePath.toggle()

                }
                case "RectangleMovement::RectangleMovement::TeleportToCorner" => {
                    layer.rectanglePath.corner(this.s(2))

                }
                case "RectangleMovement::RectangleMovement::SetLeft" | "RectangleMovement::RectangleMovement::SetRight" | "RectangleMovement::RectangleMovement::SetTop" | "RectangleMovement::RectangleMovement::SetBottom" | "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" | "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" => {
                    layer.rectanglePath.set(this.`type`.substring(this.`type`.lastIndexOf(':') + 1), this.n(2))

                }
                case "CurvedMovement::SpeedPathMovement::SetPath" => {
                    this.state.curves.assign(layer, this.s(2), "yes".equals(this.p(4)) || "true".equals(this.p(4)))

                }
                case "CurvedMovement::SpeedPathMovement::SetPositionOnPath" => {
                    this.state.curves.position(layer, this.n(3))

                }
                case "CurvedMovement::SpeedPathMovement::AccelarateAt" => {
                    this.state.curves.accelerate(layer, this.n(2), this.n(3))

                }
                case "TourneVers" | "AddForceTowardObject" | "AddForceVers" => {
                    val destinations : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(1), destinations)
                    if (destinations.isEmpty()) {
                        scala.util.boundary.break()(using break_N276433)
                    }
                    val target : GDObject = destinations.get(0).gdObject
                    val heading : Double = Math.toDegrees(Math.atan2(target.CenterY() - layer.gdObject.CenterY(), target.CenterX() - layer.gdObject.CenterX()))
                    if ("TourneVers".equals(this.`type`)) {
                        if ((target.CenterX() != layer.gdObject.CenterX()) || (target.CenterY() != layer.gdObject.CenterY())) {
                            layer.gdObject.setAngle(Math.round(heading).toShort, layer)
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    if (this.n(3) == 0) {
                        this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    } else if (this.`type`.equals("AddForceTowardObject") && "1".equals(this.p(3))) {
                        this.state.eventForces.add(layer, heading, this.n(2))
                    } else {
                        layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3))
                    }

                }
                case "AddForceAL" => {
                    if (((this.accumulatedForce || this.createdOrbitTarget) || this.p(2).contains(".Value(")) && (this.n(3) != 0)) {
                        this.state.eventForces.add(layer, this.n(1), this.n(2))
                    } else if ((this.n(3) == 0) && !this.p(1).contains("LinearVelocityAngle(")) {
                        this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    } else {
                        layer.AddForceUsingPolarCoordinates((if (this.p(1).contains("LinearVelocityAngle(")) layer.linearVelocityAngle().toDouble else this.n(1)), this.n(2), this.n(3))
                    }

                }
                case "AddForceXY" => {
                    val forceX : Double = this.n(1)
                    val forceY : Double = this.n(2)
                    if ("1".equals(this.p(3))) {
                        this.state.eventForces.setVelocity(layer, forceX, forceY)
                    } else {
                        this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex())
                    }

                }
                case "Delete" => {
                    if (this.unlinkOnDelete) {
                        GDInstruction.unlinkAll(layer)
                    }
                    this.state.forgetStroke(layer)
                    this.state.flock.remove(layer)
                    layer.setDestroyed(true)

                }
                case "PauseObjectTimer" | "UnPauseObjectTimer" => {
                    this.state.pauseObjectTimer(layer, this.s(1), "PauseObjectTimer".equals(this.`type`))

                }
                case "RemoveObjectTimer" => {
                    this.state.removeObjectTimer(layer, this.s(1))

                }
                case "ResetObjectTimer" => {
                    this.state.resetObjectTimer(layer, this.s(1))

                }
                case "DrawPathfinding::DrawPathfinding::DrawPathfinding" => {
                    layer.pathOverlay = this.state.paths

                }
                case "PathfindingBehavior::MaxSpeed" => {
                    this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2))

                }
                case "CharacterMovement::ChooseAnimationDirection" => {
                    val walking : Boolean = this.state.topDown.moving(layer)
                    val navigating : Boolean = this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9)
                    this.state.enableBehavior(layer, this.p(4), walking)
                    this.state.enableBehavior(layer, this.p(5), navigating)
                    if ((!walking && !navigating) && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle"))) {
                        layer.resetAnimation()
                    }

                }
                case "NavMeshPathfinding::MoveTo" => {
                    if (this.state.enabled(layer, this.p(1))) {
                        this.state.navigation.destination(layer, Math.round(this.n(2)).toInt, Math.round(this.n(3)).toInt)
                    }

                }
                case "PathfindingBehavior::SetDestination" => {
                    this.state.paths.destination(layer, this.n(3).toInt, this.n(4).toInt)

                }
                case "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" => {
                    if (!this.creationBindings.isEmpty()) {
                        this.state.activateJoystick(layer, this.creationBindings.get(0))
                    }

                }
                case "RotateTowardAngle" => {
                    val fromAngle : Double = layer.gdObject.Angle()
                    val angleDistance : Double = Math.IEEEremainder(this.n(1) - fromAngle, 360)
                    val turnLimit : Double = (if (this.n(2) == 0) 180 else Math.abs(this.n(2)) * this.util.TimeDelta())
                    layer.gdObject.setAngle(Math.round(fromAngle + Math.max(-turnLimit, Math.min(turnLimit, angleDistance))).toShort, layer)

                }
                case "TiledUnitsBar::TiledUnitsBar::SetValue" => {
                    layer.setUnits(this.n(2))

                }
                case "TiledSpriteObject::XOffset" => {
                    layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1)

                }
                case "TiledSpriteObject::YOffset" => {
                    layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1)

                }
                case "SeparateFromObjects" => {
                    val barriers : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(1), barriers)

                    {
                        val iterator_N314229 = barriers.iterator()
                        while (iterator_N314229.hasNext()) {
                            val barrier : GDGameLayer = iterator_N314229.next().asInstanceOf[GDGameLayer]
                            if ((barrier ne layer) && !barrier.isDestroyed()) {
                                if (this.state.navigation.containsObstacle(barrier)) {
                                    this.state.topDown.useNavigationCollision(layer)
                                } else {
                                    this.state.topDown.separate(layer, barrier)
                                }
                            }
                        }
                    }

                }
                case "AddForceTowardPosition" => {
                    val aimX : Double = this.n(1) - layer.gdObject.CenterX()
                    val aimY : Double = this.n(2) - layer.gdObject.CenterY()
                    if ((aimX != 0) || (aimY != 0)) {
                        val targetHeading : Double = Math.toDegrees(Math.atan2(aimY, aimX))
                        if ("1".equals(this.p(4))) {
                            this.state.eventForces.add(layer, targetHeading, this.n(3))
                        } else {
                            this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        }
                    }

                }
                case "TourneVersPos" | "RotateTowardPosition" => {
                    val dx : Double = (this.n(1) - layer.gdObject.X()) - (layer.gdObject.width * 0.5)
                    val dy : Double = (this.n(2) - layer.gdObject.Y()) - (layer.gdObject.height * 0.5)
                    if ((dx != 0) || (dy != 0)) {
                        val destination : Double = Math.toDegrees(Math.atan2(dy, dx))
                        val speed : Double = Math.abs(this.n(3))
                        val limit : Double = (if (speed == 0) 180 else speed * this.util.TimeDelta())
                        val rotation : Double = Math.IEEEremainder(destination - layer.gdObject.Angle(), 360)
                        val angle : Double = layer.gdObject.Angle() + Math.max(-limit, Math.min(limit, rotation))
                        layer.gdObject.setAngle(Math.round(angle).toShort, layer)
                    }

                }
                case "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" => {
                    val setting : String = (if ((this.parameters.length > 2) && !this.p(2).isEmpty()) this.p(2) else this.p(1))
                    this.state.setSwitch(layer, "yes".equalsIgnoreCase(setting) || _root_.java.lang.Boolean.parseBoolean(setting))

                }
                case "DraggablePhysics::DraggablePhysics::SetMouseButton" => {
                    this.state.physics().dragButton(layer, this.s(3))

                }
                case "DraggablePhysics::DraggablePhysics::ReleaseDrag" => {
                    this.state.physics().release(layer)

                }
                case "DraggablePhysics::DraggablePhysics::SetMaxForce" | "DraggablePhysics::DraggablePhysics::SetFrequency" | "DraggablePhysics::DraggablePhysics::SetDamping" => {
                    this.state.physics().dragSetting(layer, this.`type`.substring(this.`type`.lastIndexOf("::") + 2), this.n(3))

                }
                case "FaceForward::FaceForward::SetRotationSpeed" => {
                    this.variables.set(layer.gdObject, ("__behavior." + this.p(1)) + ".RotationSpeed", _root_.java.lang.Double.valueOf(this.n(2)))

                }
                case "PanelSpriteSlider::PanelSpriteSlider::SetValue" => {
                    this.state.panelControls.set(layer, this.n(2))

                }
                case "PanelSpriteSlider::PanelSpriteSlider::Activate" => {
                    this.state.enableBehavior(layer, "PanelSpriteSlider", ("yes".equals(this.p(1)) || "oui".equals(this.p(1))) || _root_.java.lang.Boolean.parseBoolean(this.p(1)))

                }
                case "Checkbox::Checkbox::SetChecked" => {
                    layer.control().setChecked(this.copySetting(2))

                }
                case "DraggableSliderControl::DraggableSliderControl::SetValue" => {
                    val inputValue : Double = Math.min(this.n(2), this.state.sliderMaximum.getOrDefault(layer, _root_.java.lang.Double.MAX_VALUE))
                    this.state.sliderValues.put(layer, inputValue)
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setValue(inputValue)
                    }

                }
                case "DraggableSliderControl::DraggableSliderControl::SetValueMax" => {

                    {
                        val maximum : Double = this.n(2)
                        this.state.sliderMaximum.put(layer, maximum)
                        this.state.sliderValues.put(layer, Math.min(maximum, this.state.sliderValues.getOrDefault(layer, 0.0)))
                        if (this.state.hasViewControl(layer)) {
                            layer.control().setMaximum(maximum)
                        }
                        scala.util.boundary.break()(using break_N276433)
                    }
                    layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)))

                }
                case "BitmapText::SetTint" => {
                    layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)))

                }
                case "BitmapText::BitmapTextObject::SetText" => {
                    layer.bitmapText.setText(((if ("+".equals(this.p(1))) layer.bitmapText.text() else "")) + this.s(2))

                }
                case "BehaviorRemapper::RemapForPlatformer::SetCustom" => {
                    this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6))

                }
                case "Recolorizer::SpriteRecolorizer::Recolorize" | "Recolorizer::PanelSpriteRecolorizer::Recolorize" | "Recolorizer::TiledSpriteRecolorizer::Recolorize" => {
                    this.recolor(layer)

                }
                case "Recolorizer::SpriteRecolorizer::ResetColor" | "Recolorizer::PanelSpriteRecolorizer::ResetColor" | "Recolorizer::TiledSpriteRecolorizer::ResetColor" => {
                    layer.recolorizer = GDRecolorizer.EMPTY

                }
                case "ChangeColor" => {
                    val tint : Int = (if (this.p(1).contains("RandomColor::")) (0xff000000 | this.util.Random(0xffffff)) else GDInstruction.tintColor(this.s(1)))
                    layer.gdObject.basicColor = this.util.createTint(tint)
                    layer.setBasicColor(layer.gdObject.basicColor)

                }
                case "ResizableCapability::ResizableBehavior::SetWidth" | "ResizableCapability::ResizableBehavior::SetHeight" => {
                    val changeWidth : Boolean = this.`type`.endsWith("::SetWidth")
                    val dimension : Int = Math.max(0, Math.round(this.adjusted((if (changeWidth) layer.gdObject.width else layer.gdObject.height), 2)).toInt)
                    layer.gdObject.updateSize((if (changeWidth) dimension else layer.gdObject.width), (if (changeWidth) layer.gdObject.height else dimension))
                    layer.updateSize()

                }
                case "TiledSpriteObject::Width" => {
                    layer.gdObject.updateSize(Math.max(0, Math.round(this.adjusted(layer.gdObject.width, 1)).toInt), layer.gdObject.height)
                    layer.updateSize()

                }
                case "OpacityCapability::OpacityBehavior::SetValue" | "TiledSpriteObject::SetOpacity" | "PanelSpriteButton::PanelSpriteButton::SetOpacity" | "BitmapText::BitmapTextObject::SetOpacity" | "Opacity" => {
                    val operatorIndex : Int = (if (this.`type`.equals("OpacityCapability::OpacityBehavior::SetValue")) 2 else 1)
                    val value : Double = this.n(operatorIndex + 1)
                    var opacity : Double = 0.0
                    this.p(operatorIndex) match {
                        case "+" => {
                            opacity = layer.gdObject.opacity + value

                        }
                        case "-" => {
                            opacity = layer.gdObject.opacity - value

                        }
                        case "*" => {
                            opacity = layer.gdObject.opacity * value

                        }
                        case "/" => {
                            opacity = (if (value == 0) layer.gdObject.opacity.toDouble else layer.gdObject.opacity / value)

                        }
                        case _ => {
                            opacity = value
                        }
                    }
                    layer.gdObject.opacity = Math.max(0, Math.min(255, opacity)).toFloat
                    layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)

                }
                case "ScalableCapability::ScalableBehavior::SetValue" => {
                    val scale : Float = this.adjusted(layer.gdObject.scaleX, 2).toFloat
                    layer.gdObject.scaleX = scale
                    layer.gdObject.scaleY = scale
                    layer.setScalable()
                    layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)

                }
                case "Rotate" => {
                    this.state.eventForces.rotate(layer, this.n(1) * this.util.TimeDelta())

                }
                case "ChangeDirection" | "SetAngle" => {
                    val delta : Double = this.n(2)
                    val previous : Short = layer.gdObject.Angle()
                    layer.gdObject.setAngle(((if ("+".equals(this.p(1))) previous + delta else (if ("-".equals(this.p(1))) previous - delta else delta))).toShort, layer)

                }
                case "Arreter" | "ClearForces" => {
                    this.state.eventForces.stop(layer)

                }
                case "SetStringObjectVariable" => {
                    val prefix : String = (if ("+".equals(this.p(2)) && this.variables.has(layer.gdObject, this.p(1))) this.variables.get(layer.gdObject, this.p(1)).toString() else "")
                    this.variables.set(layer.gdObject, this.p(1), prefix + this.s(3))

                }
                case "CancellableDraggable::CancellableDraggable::CancelLastDragging" | "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" => {
                    if ((this.selection.size() == 1) || this.state.dropped(layer)) {
                        val milliseconds : Double = this.n(2) * ((if (this.`type`.endsWith("DraggingS")) 1000 else 1))
                        this.state.cancelDrag(layer, Math.round(milliseconds), this.s(3))
                    }

                }
                case "Sticker::Sticker::Unstick" => {
                    this.state.unstick(layer)

                }
                case "Sticker::Sticker::Stick" => {
                    val bases : ArrayList[GDGameLayer] = new ArrayList()
                    this.collect(this.p(2), bases)
                    if (!bases.isEmpty()) {
                        var base : GDGameLayer = this.sourceLayer(bases)
                        if ((this.instanceFilters.length > 0) && (bases.size() > 1)) {

                            {
                                val iterator_N321211 = bases.iterator()
                                scala.util.boundary { (break_N321211 : scala.util.boundary.Label[Unit]) ?=>
                                    while (iterator_N321211.hasNext()) {
                                        val candidate : GDGameLayer = iterator_N321211.next().asInstanceOf[GDGameLayer]
                                        if (GDInstruction.intersects(layer, candidate)) {
                                            base = candidate
                                            scala.util.boundary.break()(using break_N321211)
                                        }
                                    }
                                }
                            }
                        }
                        this.state.stick(layer, base)
                    }

                }
                case "SetObjectVariableAsBoolean" | "SetBooleanObjectVariable" => {
                    if ("Toggle".equalsIgnoreCase(this.p(2))) {
                        this.toggle(layer.gdObject, this.p(1))
                    } else {
                        this.variables.set(layer.gdObject, this.p(1), _root_.java.lang.Boolean.valueOf(_root_.java.lang.Boolean.parseBoolean(this.p(2)) || "yes".equals(this.p(2))))
                    }

                }
                case "ToggleObjectVariableAsBoolean" => {
                    this.toggle(layer.gdObject, this.p(1))

                }
                case "PushStringToObjectVariable" => {
                    this.variables.pushString(layer.gdObject, this.p(1), this.s(2))

                }
                case "ObjectVariableRemoveAt" => {
                    this.variables.resize(layer.gdObject, this.p(1), this.n(2).toInt, 0, false)

                }
                case "PushNumberToObjectVariable" => {
                    this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true)

                }
                case _ => {
                    val effect : String = this.s(1)
                    if (!layer.gdObject.hasEffect(effect)) {
                        return
                    }
                    val effects : HashMap[String, String] = this.state.effects(layer)
                    if (this.`type`.equals("EnableEffect")) {
                        effects.put(effect, _root_.java.lang.Boolean.toString("yes".equals(this.p(2)) || "oui".equals(this.p(2))))
                    } else {
                        effects.put((effect + "/") + this.s(2), (if (this.`type`.equals("SetEffectDoubleParameter")) _root_.java.lang.Double.toString(this.n(3)) else this.s(3)))
                    }
                    this.applyEffectColor(layer, effect, effects)
                }
            }
        }
    }

    private def applyEffectColor(layer : GDGameLayer, effect : String, effects : HashMap[String, String]) : Unit = {
        val color : String = effects.getOrDefault(effect + "/color", "")
        if ("false".equals(effects.get(effect))) {
            if (effect.equals(effects.get("/activeColor")) && this.state.originalColors.containsKey(layer)) {
                layer.gdObject.basicColor = this.state.originalColors.remove(layer)
                layer.setBasicColor(layer.gdObject.basicColor)
                effects.remove("/activeColor")
            }
            return
        }
        if (color.isEmpty()) {
            return
        }
        var argb : Int = 0
        try {
            argb = GDInstruction.tintColor(color)
        } catch {
            case invalidColor : NumberFormatException => {
                return
            }
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor)
        }
        effects.put("/activeColor", effect)
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb)
        layer.setBasicColor(layer.gdObject.basicColor)
    }

    override def expressionProperty(anyType : GDObject, name : String) : Double = {
        // Legacy camera movement translates layers. A projected layer already stores world coordinates.
        if (("ClampCamera".equals(this.`type`) || "SetCameraCenterX".equals(this.`type`)) || "SetCameraCenterY".equals(this.`type`)) {
            if ("X".equals(name)) {
                return (anyType.X() + this.state.cameraLeft(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, true)
            }
            if ("Y".equals(name)) {
                return (anyType.Y() + this.state.cameraTop(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, false)
            }
        }
        return super.expressionProperty(anyType, name)
    }

    private def pickedViewLayer() : GDGameLayer = {

        {
            val array_N324974 = this.context
            var index_N324974 : Int = 0
            while (index_N324974 < array_N324974.length) {
                val layer : GDGameLayer = array_N324974(index_N324974)
                index_N324974 += 1
                if ((layer != null) && this.selection.contains(layer)) {
                    return layer
                }
            }
        }
        return this.selection.get(0)
    }

    private def clampCamera() : Unit = {
        val name : String = this.s(5)
        val width : Int = this.util.SceneWindowWidth()
        val height : Int = this.util.SceneWindowHeight()
        val zoom : Double = this.state.cameraZoom(name)
        val visibleWidth : Int = Math.max(1, Math.round(width / zoom).toInt)
        val visibleHeight : Int = Math.max(1, Math.round(height / zoom).toInt)
        // Zoom is centered on the viewport. Store limits in unzoomed origin coordinates.
        val dx : Int = (width - visibleWidth) / 2
        val dy : Int = (height - visibleHeight) / 2
        val left : Int = this.n(1).toInt - dx
        val top : Int = this.n(2).toInt - dy
        val right : Int = this.n(3).toInt - dx
        val bottom : Int = this.n(4).toInt - dy
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight))
    }

    // CameraX/Y modify the center. ClampCamera and cursor coordinates use the top-left corner.
    def moveCamera(horizontal : Boolean) : Boolean = {
        val name : String = this.s(3)
        val left : Int = this.state.cameraLeft(name)
        val top : Int = this.state.cameraTop(name)
        val halfSize : Int = ((if (horizontal) this.util.SceneWindowWidth() else this.util.SceneWindowHeight())) / 2
        val center : Int = ((if (horizontal) left else top)) + halfSize
        val operand : Double = this.n(2)
        var next : Int = 0
        this.p(1) match {
            case "+" => {
                next = (center + operand).toInt

            }
            case "-" => {
                next = (center - operand).toInt

            }
            case "*" => {
                next = (center * operand).toInt

            }
            case "/" => {
                if (operand == 0) {
                    return false
                }
                next = (center / operand).toInt

            }
            case "=" | "" => {
                next = operand.toInt

            }
            case _ => {
                throw new IllegalArgumentException("Camera operator " + this.p(1))
            }
        }
        if (this.roomView) {
            this.state.centerWorldView(name, (if (horizontal) next - halfSize else left), (if (horizontal) top else next - halfSize))
        } else {
            this.setCameraOrigin(name, (if (horizontal) next - halfSize else left), (if (horizontal) top else next - halfSize))
        }
        return true
    }

    private def setCameraOrigin(name : String, nextX : Int, nextY : Int) : Unit = {
        if (this.state.hasPhysics() || this.state.platforms.hasBodies()) {
            // Keep platform and physics objects in world coordinates as the camera moves.
            this.state.centerWorldView(name, nextX, nextY)
            return
        }
        val deltaX : Int = this.state.cameraLeft(name) - nextX
        val deltaY : Int = this.state.cameraTop(name) - nextY
        if ((deltaX == 0) && (deltaY == 0)) {
            return
        }
        val manager : AllBinaryGameLayerManager = this.state.layerManager
        if (manager != null) {

            {
                var i : Int = 0
                while (i < manager.getSize()) {
                    if (manager.getLayerAt(i).isInstanceOf[GDGameLayer]) {
                        val layer : GDGameLayer = manager.getLayerAt(i).asInstanceOf[GDGameLayer]
                        if (name.equals(layer.gdObject.gdLayerName)) {
                            layer.setPosition(layer.getXP() + deltaX, layer.getYP() + deltaY, layer.getZP())
                            layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        }
                    }
                    i += 1
                }
            }
        }
        this.state.cameraX.put(name, Integer.valueOf(nextX))
        this.state.cameraY.put(name, Integer.valueOf(nextY))
    }

    private def castViewRay(picked : Array[GDGameLayer]) : Boolean = {
        if (!this.state.hasViewRay) {
            throw new IllegalStateException("Camera view ray unavailable")
        }
        val range : Double = this.n(2)
        if (!(range > 0)) {
            return false
        }
        this.collect(this.p(1), this.selection)
        var best : Int = -1
        var nearest : Double = _root_.java.lang.Double.POSITIVE_INFINITY

        {
            var index : Int = 0
            while (index < this.selection.size()) {
                scala.util.boundary { (continue_N330874 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = this.selection.get(index)
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N330874)
                    }
                    val anyType : GDObject = layer.gdObject
                    if (!this.variables.has(anyType, "ProjectionDepth")) {
                        scala.util.boundary.break()(using continue_N330874)
                    }
                    val z : Double = (this.variables.get(anyType, "ProjectionZ").asInstanceOf[Number]).doubleValue()
                    val depth : Double = (this.variables.get(anyType, "ProjectionDepth").asInstanceOf[Number]).doubleValue()
                    val hit : Double = GDInstruction.boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth)
                    if (hit < nearest) {
                        nearest = hit
                        best = index
                    }
                }
                index += 1
            }
        }
        if (best < 0) {
            return false
        }
        this.state.intersectionX = this.state.rayX + (nearest * this.state.rayDX)
        this.state.intersectionY = this.state.rayY + (nearest * this.state.rayDY)
        this.pick(picked, this.selection.get(best))
        return true
    }

    def withRayMask(name : String, animation : Int, polygons : Array[Array[Double]]) : GDInstruction = {
        val masks : Array[RayMask] = new Array[RayMask](this.rayMasks.length + 1)
        System.arraycopy(this.rayMasks, 0, masks, 0, this.rayMasks.length)
        masks(this.rayMasks.length) = new RayMask(name, animation, polygons)
        this.rayMasks = masks
        return this
    }

    private def spriteHit(anyType : GDObject, x : Double, y : Double, dx : Double, dy : Double, far : Boolean) : Double = {

        {
            val array_N333895 = this.rayMasks
            var index_N333895 : Int = 0
            while (index_N333895 < array_N333895.length) {
                val mask : RayMask = array_N333895(index_N333895)
                index_N333895 += 1
                scala.util.boundary { (continue_N333895 : scala.util.boundary.Label[Unit]) ?=>
                    if (!mask.name.equals(anyType.name) || (mask.animation != anyType.animation)) {
                        scala.util.boundary.break()(using continue_N333895)
                    }
                    if ((anyType.scaleX == 0) || (anyType.scaleY == 0)) {
                        return _root_.java.lang.Double.NaN
                    }
                    val originX : Double = (if (anyType.scaleX < 0) anyType.X2() else anyType.X())
                    val originY : Double = (if (anyType.scaleY < 0) anyType.Y2() else anyType.Y())
                    var best : Double = _root_.java.lang.Double.NaN

                    {
                        val array_N334314 = mask.polygons
                        var index_N334314 : Int = 0
                        while (index_N334314 < array_N334314.length) {
                            val polygon : Array[Double] = array_N334314(index_N334314)
                            index_N334314 += 1
                            val t : Double = GDInstruction.hitPolygon(polygon, (x - originX) / anyType.scaleX, (y - originY) / anyType.scaleY, dx / anyType.scaleX, dy / anyType.scaleY, far)
                            if (_root_.java.lang.Double.isNaN(best) || ((if (far) t > best else t < best))) {
                                best = t
                            }
                        }
                    }
                    return best
                }
            }
        }
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far)
    }

    private def raycast(picked : Array[GDGameLayer]) : Boolean = {
        val x : Double = this.n(1)
        val y : Double = this.n(2)
        val polar : Boolean = this.`type`.equals("Raycast")
        val first : Double = this.n(3)
        val second : Double = this.n(4)
        val dx : Double = (if (polar) Math.cos(Math.toRadians(first)) * second else first - x)
        val dy : Double = (if (polar) Math.sin(Math.toRadians(first)) * second else second - y)
        // Inverting a raycast selects the farthest hit.
        val far : Boolean = this.inverted
        var best : Double = (if (far) -1 else 2)
        var found : Int = -1

        {
            var i : Int = 0
            while (i < this.selection.size()) {
                val anyType : GDObject = this.selection.get(i).gdObject
                // Work in the target's local coordinates, preserving the ray fraction.
                val radians : Double = Math.toRadians((if (polar) anyType.Angle() else 0))
                val cos : Double = Math.cos(radians)
                val sin : Double = Math.sin(radians)
                val ox : Double = (x + (this.originX * Math.abs(anyType.scaleX))) - anyType.CenterX()
                val oy : Double = (y + (this.originY * Math.abs(anyType.scaleY))) - anyType.CenterY()
                val fraction : Double = this.spriteHit(anyType, (anyType.CenterX() + (ox * cos)) + (oy * sin), (anyType.CenterY() + (oy * cos)) - (ox * sin), (dx * cos) + (dy * sin), (dy * cos) - (dx * sin), far)
                if ((if (far) fraction >= best else fraction <= best)) {
                    best = fraction
                    found = i
                }
                i += 1
            }
        }
        if (found < 0) {
            return false
        }
        this.variables.set(this.scene, this.p(5), _root_.java.lang.Double.valueOf(x + (best * dx)))
        this.variables.set(this.scene, this.p(6), _root_.java.lang.Double.valueOf(y + (best * dy)))
        if (this.resultNode >= 0) {
            val hits : GDInstanceSelection = this.state.picks(this.resultNode)

            {
                val iterator_N336966 = this.selection.iterator()
                while (iterator_N336966.hasNext()) {
                    val target : GDGameLayer = iterator_N336966.next().asInstanceOf[GDGameLayer]
                    hits.consider(target)
                }
            }
            hits.include(this.selection.get(found))
        }
        this.pick(picked, this.selection.get(found))
        return true
    }

}

object GDInstruction {
    export GDInstructionOperands.{*}
    private val NO_PICK : Array[GDGameLayer] = new Array[GDGameLayer](0)

    private val NO_ORBIT : GDInstructionState.Orbit = new GDInstructionState.Orbit()

    private val NO_RECOLOR_IMAGES : Array[Array[GDWorldImage]] = Array.ofDim[GDWorldImage](0, 0)

    private val NO_RECOLOR_NAMES : Array[Array[String]] = Array.ofDim[String](0, 0)

    private val NO_SAVE_BINDINGS : GDSceneSave.Definition = new GDSceneSave.Definition()

    private def copyValue(source : Object) : Object = {
        if (source.isInstanceOf[Map[Object, Object]]) {
            val result : HashMap[String, Object] = new HashMap()
            val values : Map[? <: Object, ? <: Object] = source.asInstanceOf[Map[? <: Object, ? <: Object]]

            {
                val iterator_N130523 = values.keySet().iterator()
                while (iterator_N130523.hasNext()) {
                    val key : Object = iterator_N130523.next().asInstanceOf[Object]
                    result.put(key.toString(), GDInstruction.copyValue(values.get(key)))
                }
            }
            return result
        }
        if (source.isInstanceOf[ArrayList[Object]]) {
            val copy : ArrayList[Object] = new ArrayList()

            {
                val iterator_N130767 = (source.asInstanceOf[ArrayList[? <: Object]]).iterator()
                while (iterator_N130767.hasNext()) {
                    val child : Object = iterator_N130767.next().asInstanceOf[Object]
                    copy.add(GDInstruction.copyValue(child))
                }
            }
            return copy
        }
        if (source.getClass().isArray()) {
            val length : Int = _root_.java.lang.reflect.Array.getLength(source)
            val component : Class[?] = source.getClass().getComponentType()
            val copy : Object = _root_.java.lang.reflect.Array.newInstance(component, length)
            if (component.isPrimitive()) {
                System.arraycopy(source, 0, copy, 0, length)
            } else {

                {
                    var i : Int = 0
                    while (i < length) {
                        val child : Object = _root_.java.lang.reflect.Array.get(source, i)
                        if (child != null) {
                            _root_.java.lang.reflect.Array.set(copy, i, GDInstruction.copyValue(child))
                        }
                        i += 1
                    }
                }
            }
            return copy
        }
        return source
    }

    private val NO_TESTER_CONTROLS : Array[Array[String]] = Array.ofDim[String](0, 0)

    private val NO_DEFAULTS : Array[String] = new Array[String](0)

    private val NO_HEALTH_DEFAULTS : Array[Array[String]] = Array.ofDim[String](0, 0)

    private def tileOverlap(map : GDGameLayer, left : Double, top : Double, right : Double, bottom : Double) : Boolean = {
        val surfaces : Array[Int] = map.tileSurfaces

        {
            var i : Int = 0
            while (i < surfaces.length) {
                if ((((right > (map.getXP() + surfaces(i))) && (bottom > (map.getYP() + surfaces(i + 1)))) && (left < (map.getXP() + surfaces(i + 2)))) && (top < (map.getYP() + surfaces(i + 3)))) {
                    return true
                }
                i += 4
            }
        }
        return false
    }

    private def intersectsTiles(map : GDGameLayer, other : GDGameLayer) : Boolean = {
        val surfaces : Array[Int] = other.tileSurfaces
        if (surfaces eq GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
        }

        {
            var i : Int = 0
            while (i < surfaces.length) {
                if (GDInstruction.tileOverlap(map, other.getXP() + surfaces(i), other.getYP() + surfaces(i + 1), other.getXP() + surfaces(i + 2), other.getYP() + surfaces(i + 3))) {
                    return true
                }
                i += 4
            }
        }
        return false
    }

    private val NO_CONTACT : Array[Double] = new Array[Double](0)

    // Project both rectangles onto the world axes and the orbiting surface's local axes.
    private def orbitContact(surface : GDObject, moving : GDObject, contact : Array[Double]) : Boolean = {
        val angle : Double = Math.toRadians(surface.Angle())
        val cos : Double = Math.cos(angle)
        val sin : Double = Math.sin(angle)
        val dx : Double = moving.CenterX() - surface.CenterX()
        val dy : Double = moving.CenterY() - surface.CenterY()
        val c : Double = Math.abs(cos)
        val s : Double = Math.abs(sin)
        if (((2 * Math.abs(dx)) > ((moving.width + (c * surface.width)) + (s * surface.height))) || ((2 * Math.abs(dy)) > ((moving.height + (s * surface.width)) + (c * surface.height)))) {
            return false
        }
        val u : Double = (dx * cos) + (dy * sin)
        val v : Double = (dy * cos) - (dx * sin)
        val along : Double = (((surface.width + (c * moving.width)) + (s * moving.height)) * 0.5) - Math.abs(u)
        val across : Double = (((surface.height + (s * moving.width)) + (c * moving.height)) * 0.5) - Math.abs(v)
        if ((along < 0) || (across < 0)) {
            return false
        }
        if (contact.length == 3) {
            val sign : Double = Math.copySign(1.0, (if (along < across) u else v))
            contact(0) = sign * ((if (along < across) cos else -sin))
            contact(1) = sign * ((if (along < across) sin else cos))
            contact(2) = Math.min(along, across) + 1
        }
        return true
    }

    // A field drawer's editor rectangle covers the entire board. Collision is with its filled strips.
    private def fieldContact(field : GDMarchingField, body : GDGameLayer, displacement : Array[Double]) : Boolean = {
        val left : Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        val right : Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        val top : Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        val bottom : Double = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        var west : Double = 0
        var east : Double = 0
        var north : Double = 0
        var south : Double = 0
        val bounds : Array[Int] = field.hitboxes()

        {
            var i : Int = 0
            while (i < bounds.length) {
                scala.util.boundary { (continue_N214534 : scala.util.boundary.Label[Unit]) ?=>
                    val x : Int = bounds(i)
                    val y : Int = bounds(i + 1)
                    val endX : Int = x + bounds(i + 2)
                    val endY : Int = y + bounds(i + 3)
                    if ((((right <= x) || (left >= endX)) || (top >= endY)) || (bottom <= y)) {
                        scala.util.boundary.break()(using continue_N214534)
                    }
                    if (displacement.length == 0) {
                        return true
                    }
                    west = Math.max(west, right - x)
                    east = Math.max(east, endX - left)
                    north = Math.max(north, bottom - y)
                    south = Math.max(south, endY - top)
                }
                i += 4
            }
        }
        if (west == 0) {
            return false
        }
        val dx : Double = (if (west < east) -Math.ceil(west) else Math.ceil(east))
        val dy : Double = (if (north < south) -Math.ceil(north) else Math.ceil(south))
        displacement(0) = (if (Math.abs(dx) < Math.abs(dy)) dx else 0)
        displacement(1) = (if (Math.abs(dx) < Math.abs(dy)) 0 else dy)
        return true
    }

    def intersects(first : GDGameLayer, second : GDGameLayer) : Boolean = {
        if (((first eq second) || first.isDestroyed()) || second.isDestroyed()) {
            return false
        }
        if (first.field ne GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT)
        }
        if (second.field ne GDMarchingField.EMPTY) {
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT)
        }
        if (first.hasPathBox() && second.hasPathBox()) {
            return first.pathContact(second)
        }
        val a : GDObject = first.gdObject
        val b : GDObject = second.gdObject
        if (b.orbitSurface && (a.Angle() == 0)) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
        }
        if (a.orbitSurface && (b.Angle() == 0)) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
        }
        if ((((((a.Angle() == 0) && (b.Angle() == 0)) && (a.width > 0)) && (a.height > 0)) && (b.width > 0)) && (b.height > 0)) {
            if ((a.collisionParts().length > 0) && (b.collisionParts().length == 0)) {
                return a.intersectsCenteredParts(b)
            }
            if ((b.collisionParts().length > 0) && (a.collisionParts().length == 0)) {
                return b.intersectsCenteredParts(a)
            }
        }
        if (((((a.width > 0) && (b.width > 0)) && (a.height > 0)) && (b.height > 0)) && ((((GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft")) || (GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft"))) || (GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop"))) || (GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop")))) {
            return false
        }
        if (first.tileSurfaces ne GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(first, second)
        }
        if (second.tileSurfaces ne GDGameLayer.NO_TILE_SURFACES) {
            return GDInstruction.intersectsTiles(second, first)
        }
        // A point-sized particle emitter has no rectangle to test as the second operand.
        if ((((b.width == 0) && (b.height == 0)) && (a.width > 0)) && (a.height > 0)) {
            return second.getCollidableInferface().isCollision(second, first)
        }
        return first.getCollidableInferface().isCollision(first, second)
    }

    private def restrictLinkSource(layers : ArrayList[GDGameLayer], source : GDGameLayer) : Unit = {
        if (layers.contains(source)) {
            layers.clear()
            layers.add(source)
        }
    }

    private def unlinkAll(owner : GDGameLayer) : Unit = {
        val links : BasicArrayList = owner.linkedGDGameLayerList

        {
            var n : Int = links.size() - 1
            while (n >= 0) {
                val partner : GDGameLayer = links.get(n).asInstanceOf[GDGameLayer]
                partner.linkedGDGameLayerList.remove(owner)
                n -= 1
            }
        }
        links.clear()
    }

    def link(first : GDGameLayer, second : GDGameLayer) : Unit = {
        if (((first eq second) || first.isDestroyed()) || second.isDestroyed()) {
            return
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second)
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first)
        }
    }

    // The PlayerBehavior extension places a bomb at the nearest 48-pixel grid point.
    private val BOMB_CELL : Int = 48

    private val BOMB_CLEARANCE : Int = 59

    private val BOMB_DEPTH : Int = 10

    private def bombCoordinate(position : Int) : Int = {
        return Math.round(position / GDInstruction.BOMB_CELL.toDouble).toInt * GDInstruction.BOMB_CELL
    }

    def around(angle : Double, target : Double, tolerance : Double) : Boolean = {
        return Math.abs(Math.IEEEremainder(angle - target, 360)) <= tolerance
    }

    def moveStackRange(destination : ArrayList[GDGameLayer], height : Int, source : ArrayList[GDGameLayer], lower : Int, upper : Int) : Unit = {
        val first : Int = Math.max(0, lower)
        val last : Int = Math.min(upper, source.size() - 1)
        if (first > last) {
            return
        }
        val position : Int = (if (height < 0) Math.max(0, destination.size() + height) else Math.min(height, destination.size()))
        val moved : ArrayList[GDGameLayer] = new ArrayList(source.subList(first, last + 1))
        source.subList(first, last + 1).clear()
        destination.addAll(Math.min(position, destination.size()), moved)
    }

    // associated with the named effect for renderers that consume them.
    def tintColor(color : String) : Int = {
        if ((color.length() == 7) && color.startsWith("#")) {
            return 0xff000000 | Integer.parseInt(color.substring(1), 16)
        }
        val first : Int = color.indexOf(';')
        val last : Int = color.lastIndexOf(';')
        if ((first < 1) || (last <= first)) {
            throw new NumberFormatException(color)
        }
        return BasicColorUtil.getInstance().getARGB(255, Integer.parseInt(color.substring(0, first).trim()), Integer.parseInt(color.substring(first + 1, last).trim()), Integer.parseInt(color.substring(last + 1).trim()))
    }

    def clamp(offset : Int, min : Int, max : Int, size : Int) : Int = {
        if ((max - min) < size) {
            return min + (((max - min) - size) / 2)
        }
        return Math.max(min, Math.min(offset, max - size))
    }

    // Clip a segment to an axis-aligned sprite rectangle. The result is the fraction along the ray.
    def hit(x : Double, y : Double, dx : Double, dy : Double, left : Double, top : Double, right : Double, bottom : Double, far : Boolean) : Double = {
        var enter : Double = 0
        var exit : Double = 1
        if (dx == 0) {
            if ((x < left) || (x > right)) {
                return _root_.java.lang.Double.NaN
            }
        } else {
            enter = Math.max(enter, (((if (dx > 0) left else right)) - x) / dx)
            exit = Math.min(exit, (((if (dx > 0) right else left)) - x) / dx)
        }
        if (dy == 0) {
            if ((y < top) || (y > bottom)) {
                return _root_.java.lang.Double.NaN
            }
        } else {
            enter = Math.max(enter, (((if (dy > 0) top else bottom)) - y) / dy)
            exit = Math.min(exit, (((if (dy > 0) bottom else top)) - y) / dy)
        }
        return (if (enter > exit) _root_.java.lang.Double.NaN else (if (far) exit else enter))
    }

    def boxHit(state : GDInstructionState, distance : Double, left : Double, top : Double, right : Double, bottom : Double, z : Double, depth : Double) : Double = {
        val dx : Double = state.rayDX * distance
        val dy : Double = state.rayDY * distance
        var entry : Double = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        var exit : Double = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        val dz : Double = state.rayDZ * distance
        if (dz == 0) {
            if ((state.rayZ < z) || (state.rayZ > (z + depth))) {
                return _root_.java.lang.Double.NaN
            }
        } else {
            entry = Math.max(entry, (((if (dz > 0) z else z + depth)) - state.rayZ) / dz)
            exit = Math.min(exit, (((if (dz > 0) z + depth else z)) - state.rayZ) / dz)
        }
        return (if (entry <= exit) entry * distance else _root_.java.lang.Double.NaN)
    }

    final class RayMask(param_name : String, param_animation : Int, param_polygons : Array[Array[Double]]) {

        var name : String = scala.compiletime.uninitialized

        var animation : Int = scala.compiletime.uninitialized

        var polygons : Array[Array[Double]] = scala.compiletime.uninitialized

        //Constructor
        {
            val name : String = param_name
            val animation : Int = param_animation
            val polygons : Array[Array[Double]] = param_polygons
            this.name = name
            this.animation = animation
            this.polygons = polygons
        }

    }

    private val NO_MASKS : Array[RayMask] = new Array[RayMask](0)

    // Intersect a finite ray with each edge in the sprite's unrotated local space.
    def hitPolygon(points : Array[Double], x : Double, y : Double, dx : Double, dy : Double, far : Boolean) : Double = {
        var best : Double = _root_.java.lang.Double.NaN

        {
            var i : Int = 0
            while (i < points.length) {
                scala.util.boundary { (continue_N332726 : scala.util.boundary.Label[Unit]) ?=>
                    val next : Int = (i + 2) % points.length
                    val edgeX : Double = points(next) - points(i)
                    val edgeY : Double = points(next + 1) - points(i + 1)
                    val cross : Double = (dx * edgeY) - (dy * edgeX)
                    if (Math.abs(cross) < 1e-10) {
                        scala.util.boundary.break()(using continue_N332726)
                    }
                    val px : Double = points(i) - x
                    val py : Double = points(i + 1) - y
                    val t : Double = ((px * edgeY) - (py * edgeX)) / cross
                    val u : Double = ((px * dy) - (py * dx)) / cross
                    if ((((u < 0) || (u > 1)) || (t < 0)) || (t > 1)) {
                        scala.util.boundary.break()(using continue_N332726)
                    }
                    if (_root_.java.lang.Double.isNaN(best) || ((if (far) t > best else t < best))) {
                        best = t
                    }
                }
                i += 2
            }
        }
        return best
    }

}


