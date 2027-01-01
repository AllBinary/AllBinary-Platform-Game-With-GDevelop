// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, IllegalStateException, NumberFormatException
import "./GDInstructionOperands" for GDInstructionOperands

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
class GDInstruction is GDInstructionOperands {
  javaClassName { "org.allbinary.game.canvas.GDInstruction" }
  static GDInstruction_Anon_change_1 { GDInstruction_GDInstruction_Anon_change_1 }

    static NO_PICK {
    if (__NO_PICK_set == null) {
      __NO_PICK_set = true
      __NO_PICK = List.filled(0, null)
    }
    return __NO_PICK
  }
  static NO_PICK=(value) {
    __NO_PICK_set = true
    __NO_PICK = value
  }
    static NO_ORBIT {
    if (__NO_ORBIT_set == null) {
      __NO_ORBIT_set = true
      __NO_ORBIT = GDInstructionState_Orbit.new()
    }
    return __NO_ORBIT
  }
  static NO_ORBIT=(value) {
    __NO_ORBIT_set = true
    __NO_ORBIT = value
  }
    static NO_RECOLOR_IMAGES {
    if (__NO_RECOLOR_IMAGES_set == null) {
      __NO_RECOLOR_IMAGES_set = true
      __NO_RECOLOR_IMAGES = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    return __NO_RECOLOR_IMAGES
  }
  static NO_RECOLOR_IMAGES=(value) {
    __NO_RECOLOR_IMAGES_set = true
    __NO_RECOLOR_IMAGES = value
  }
    static NO_RECOLOR_NAMES {
    if (__NO_RECOLOR_NAMES_set == null) {
      __NO_RECOLOR_NAMES_set = true
      __NO_RECOLOR_NAMES = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    return __NO_RECOLOR_NAMES
  }
  static NO_RECOLOR_NAMES=(value) {
    __NO_RECOLOR_NAMES_set = true
    __NO_RECOLOR_NAMES = value
  }
    static NO_SAVE_BINDINGS {
    if (__NO_SAVE_BINDINGS_set == null) {
      __NO_SAVE_BINDINGS_set = true
      __NO_SAVE_BINDINGS = GDSceneSave_Definition.new()
    }
    return __NO_SAVE_BINDINGS
  }
  static NO_SAVE_BINDINGS=(value) {
    __NO_SAVE_BINDINGS_set = true
    __NO_SAVE_BINDINGS = value
  }
    static NO_TESTER_CONTROLS {
    if (__NO_TESTER_CONTROLS_set == null) {
      __NO_TESTER_CONTROLS_set = true
      __NO_TESTER_CONTROLS = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    return __NO_TESTER_CONTROLS
  }
  static NO_TESTER_CONTROLS=(value) {
    __NO_TESTER_CONTROLS_set = true
    __NO_TESTER_CONTROLS = value
  }
    static NO_DEFAULTS {
    if (__NO_DEFAULTS_set == null) {
      __NO_DEFAULTS_set = true
      __NO_DEFAULTS = List.filled(0, null)
    }
    return __NO_DEFAULTS
  }
  static NO_DEFAULTS=(value) {
    __NO_DEFAULTS_set = true
    __NO_DEFAULTS = value
  }
    static NO_HEALTH_DEFAULTS {
    if (__NO_HEALTH_DEFAULTS_set == null) {
      __NO_HEALTH_DEFAULTS_set = true
      __NO_HEALTH_DEFAULTS = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    return __NO_HEALTH_DEFAULTS
  }
  static NO_HEALTH_DEFAULTS=(value) {
    __NO_HEALTH_DEFAULTS_set = true
    __NO_HEALTH_DEFAULTS = value
  }
    static NO_CONTACT {
    if (__NO_CONTACT_set == null) {
      __NO_CONTACT_set = true
      __NO_CONTACT = List.filled(0, 0.0)
    }
    return __NO_CONTACT
  }
  static NO_CONTACT=(value) {
    __NO_CONTACT_set = true
    __NO_CONTACT = value
  }
    static BOMB_CELL { 48 }
    static BOMB_CLEARANCE { 59 }
    static BOMB_DEPTH { 10 }
    static NO_MASKS {
    if (__NO_MASKS_set == null) {
      __NO_MASKS_set = true
      __NO_MASKS = List.filled(0, null)
    }
    return __NO_MASKS
  }
  static NO_MASKS=(value) {
    __NO_MASKS_set = true
    __NO_MASKS = value
  }
  static RANKS_PER_SUIT { GDInstructionOperands.RANKS_PER_SUIT }
  static RANKS_PER_SUIT=(v) { GDInstructionOperands.RANKS_PER_SUIT = v }
  static SUITS { GDInstructionOperands.SUITS }
  static SUITS=(v) { GDInstructionOperands.SUITS = v }
  static GRID_NEIGHBORS { GDInstructionOperands.GRID_NEIGHBORS }
  static GRID_NEIGHBORS=(v) { GDInstructionOperands.GRID_NEIGHBORS = v }
  static NO_FILTERS { GDInstructionOperands.NO_FILTERS }
  static NO_FILTERS=(v) { GDInstructionOperands.NO_FILTERS = v }
  type { _type }
  type=(value) { _type = value }
  parameters { _parameters }
  parameters=(value) { _parameters = value }
  inverted { _inverted }
  inverted=(value) { _inverted = value }
  channels { _channels }
  channels=(value) { _channels = value }
  seenSubmissions { _seenSubmissions }
  seenSubmissions=(value) { _seenSubmissions = value }
  creationBindings { _creationBindings }
  creationBindings=(value) { _creationBindings = value }
  orbitDefaults { _orbitDefaults }
  orbitDefaults=(value) { _orbitDefaults = value }
  namedObjects { _namedObjects }
  namedObjects=(value) { _namedObjects = value }
  dungeonImages { _dungeonImages }
  dungeonImages=(value) { _dungeonImages = value }
  sliceImages { _sliceImages }
  sliceImages=(value) { _sliceImages = value }
  recolorImages { _recolorImages }
  recolorImages=(value) { _recolorImages = value }
  recolorNames { _recolorNames }
  recolorNames=(value) { _recolorNames = value }
  targetCollision { _targetCollision }
  targetCollision=(value) { _targetCollision = value }
  maskAnchorX { _maskAnchorX }
  maskAnchorX=(value) { _maskAnchorX = value }
  maskAnchorY { _maskAnchorY }
  maskAnchorY=(value) { _maskAnchorY = value }
  collisionContext { _collisionContext }
  collisionContext=(value) { _collisionContext = value }
  createSource { _createSource }
  createSource=(value) { _createSource = value }
  collisionActionOffset { _collisionActionOffset }
  collisionActionOffset=(value) { _collisionActionOffset = value }
  choiceBounds { _choiceBounds }
  choiceBounds=(value) { _choiceBounds = value }
  choiceName { _choiceName }
  choiceName=(value) { _choiceName = value }
  selectionBoxes { _selectionBoxes }
  selectionBoxes=(value) { _selectionBoxes = value }
  boxColor { _boxColor }
  boxColor=(value) { _boxColor = value }
  drawingStyle { _drawingStyle }
  drawingStyle=(value) { _drawingStyle = value }
  roomView { _roomView }
  roomView=(value) { _roomView = value }
  initialMotionSetting { _initialMotionSetting }
  initialMotionSetting=(value) { _initialMotionSetting = value }
  floodTiles { _floodTiles }
  floodTiles=(value) { _floodTiles = value }
  bubble { _bubble }
  bubble=(value) { _bubble = value }
  bubbleText { _bubbleText }
  bubbleText=(value) { _bubbleText = value }
  bubbleInitial { _bubbleInitial }
  bubbleInitial=(value) { _bubbleInitial = value }
  resultNode { _resultNode }
  resultNode=(value) { _resultNode = value }
  saveBindings { _saveBindings }
  saveBindings=(value) { _saveBindings = value }
  sceneConditionArguments { _sceneConditionArguments }
  sceneConditionArguments=(value) { _sceneConditionArguments = value }
  noticeDistance { _noticeDistance }
  noticeDistance=(value) { _noticeDistance = value }
  noticeSeconds { _noticeSeconds }
  noticeSeconds=(value) { _noticeSeconds = value }
  directoryResult { _directoryResult }
  directoryResult=(value) { _directoryResult = value }
  testerControls { _testerControls }
  testerControls=(value) { _testerControls = value }
  testerWidth { _testerWidth }
  testerWidth=(value) { _testerWidth = value }
  testerHeight { _testerHeight }
  testerHeight=(value) { _testerHeight = value }
  testerSceneWidth { _testerSceneWidth }
  testerSceneWidth=(value) { _testerSceneWidth = value }
  testerSceneHeight { _testerSceneHeight }
  testerSceneHeight=(value) { _testerSceneHeight = value }
  absorptionSource { _absorptionSource }
  absorptionSource=(value) { _absorptionSource = value }
  absorptionTarget { _absorptionTarget }
  absorptionTarget=(value) { _absorptionTarget = value }
  numberFilters { _numberFilters }
  numberFilters=(value) { _numberFilters = value }
  stringFilters { _stringFilters }
  stringFilters=(value) { _stringFilters = value }
  captionFilters { _captionFilters }
  captionFilters=(value) { _captionFilters = value }
  behaviorExpressions { _behaviorExpressions }
  behaviorExpressions=(value) { _behaviorExpressions = value }
  behaviorAction { _behaviorAction }
  behaviorAction=(value) { _behaviorAction = value }
  behaviorDefaults { _behaviorDefaults }
  behaviorDefaults=(value) { _behaviorDefaults = value }
  accumulatedForce { _accumulatedForce }
  accumulatedForce=(value) { _accumulatedForce = value }
  healthDefaults { _healthDefaults }
  healthDefaults=(value) { _healthDefaults = value }
  swipeSeconds { _swipeSeconds }
  swipeSeconds=(value) { _swipeSeconds = value }
  swipeDistance { _swipeDistance }
  swipeDistance=(value) { _swipeDistance = value }
  pointerFilter { _pointerFilter }
  pointerFilter=(value) { _pointerFilter = value }
  buttonFilter { _buttonFilter }
  buttonFilter=(value) { _buttonFilter = value }
  buttonInverted { _buttonInverted }
  buttonInverted=(value) { _buttonInverted = value }
  originX { _originX }
  originX=(value) { _originX = value }
  originY { _originY }
  originY=(value) { _originY = value }
  objectSlot { _objectSlot }
  objectSlot=(value) { _objectSlot = value }
  createdOrbitTarget { _createdOrbitTarget }
  createdOrbitTarget=(value) { _createdOrbitTarget = value }
  fieldCellWidth { _fieldCellWidth }
  fieldCellWidth=(value) { _fieldCellWidth = value }
  fieldCellHeight { _fieldCellHeight }
  fieldCellHeight=(value) { _fieldCellHeight = value }
  newestStackMember { _newestStackMember }
  newestStackMember=(value) { _newestStackMember = value }
  platformCollisionSelection { _platformCollisionSelection }
  platformCollisionSelection=(value) { _platformCollisionSelection = value }
  collisionSlot { _collisionSlot }
  collisionSlot=(value) { _collisionSlot = value }
  iteratedCollisionTarget { _iteratedCollisionTarget }
  iteratedCollisionTarget=(value) { _iteratedCollisionTarget = value }
  pairSelection { _pairSelection }
  pairSelection=(value) { _pairSelection = value }
  movingPair { _movingPair }
  movingPair=(value) { _movingPair = value }
  pairFrame { _pairFrame }
  pairFrame=(value) { _pairFrame = value }
  previousPairX { _previousPairX }
  previousPairX=(value) { _previousPairX = value }
  previousPairY { _previousPairY }
  previousPairY=(value) { _previousPairY = value }
  unlinkOnDelete { _unlinkOnDelete }
  unlinkOnDelete=(value) { _unlinkOnDelete = value }
  cameraPointer { _cameraPointer }
  cameraPointer=(value) { _cameraPointer = value }
  previousPointerX { _previousPointerX }
  previousPointerX=(value) { _previousPointerX = value }
  previousPointerY { _previousPointerY }
  previousPointerY=(value) { _previousPointerY = value }
  distanceTargets { _distanceTargets }
  distanceTargets=(value) { _distanceTargets = value }
  spawnTarget { _spawnTarget }
  spawnTarget=(value) { _spawnTarget = value }
  rayMasks { _rayMasks }
  rayMasks=(value) { _rayMasks = value }

  initZeroes_GDInstruction() {
    _type = null
    _parameters = null
    _inverted = false
    _channels = null
    _seenSubmissions = 0
    _creationBindings = null
    _orbitDefaults = null
    _namedObjects = null
    _dungeonImages = null
    _sliceImages = null
    _recolorImages = null
    _recolorNames = null
    _targetCollision = 0
    _maskAnchorX = 0.0
    _maskAnchorY = 0.0
    _collisionContext = null
    _createSource = null
    _collisionActionOffset = 0
    _choiceBounds = null
    _choiceName = null
    _selectionBoxes = null
    _boxColor = 0
    _drawingStyle = false
    _roomView = false
    _initialMotionSetting = 0.0
    _floodTiles = null
    _bubble = null
    _bubbleText = null
    _bubbleInitial = null
    _resultNode = 0
    _saveBindings = null
    _sceneConditionArguments = 0
    _noticeDistance = 0.0
    _noticeSeconds = 0.0
    _directoryResult = null
    _testerControls = null
    _testerWidth = 0
    _testerHeight = 0
    _testerSceneWidth = 0
    _testerSceneHeight = 0
    _absorptionSource = 0
    _absorptionTarget = 0
    _numberFilters = null
    _stringFilters = null
    _captionFilters = null
    _behaviorExpressions = null
    _behaviorAction = false
    _behaviorDefaults = null
    _accumulatedForce = false
    _healthDefaults = null
    _swipeSeconds = 0.0
    _swipeDistance = 0.0
    _pointerFilter = false
    _buttonFilter = null
    _buttonInverted = false
    _originX = 0.0
    _originY = 0.0
    _objectSlot = 0
    _createdOrbitTarget = false
    _fieldCellWidth = 0
    _fieldCellHeight = 0
    _newestStackMember = false
    _platformCollisionSelection = false
    _collisionSlot = 0
    _iteratedCollisionTarget = false
    _pairSelection = false
    _movingPair = false
    _pairFrame = 0
    _previousPairX = 0
    _previousPairY = 0
    _unlinkOnDelete = false
    _cameraPointer = 0
    _previousPointerX = 0
    _previousPointerY = 0
    _distanceTargets = false
    _spawnTarget = null
    _rayMasks = null
  }
  initFields_GDInstruction() {
        
        
        
        
        
        _creationBindings = ArrayList.new()
        _orbitDefaults = GDInstruction.NO_ORBIT
        _namedObjects = HashMap.new()
        _dungeonImages = HashMap.new()
        _sliceImages = HashMap.new()
        _recolorImages = GDInstruction.NO_RECOLOR_IMAGES
        _recolorNames = GDInstruction.NO_RECOLOR_NAMES
        _targetCollision = -1
        
        
        _collisionContext = GDInstruction.NO_PICK
        _createSource = GDInstruction.NO_PICK
        _collisionActionOffset = -1
        _choiceBounds = List.filled(0, 0)
        _choiceName = ""
        _selectionBoxes = List.filled(0, null)
        
        
        
        
        _floodTiles = List.filled(0, null)
        _bubble = GDChatBubble.NONE
        _bubbleText = List.filled(0, null)
        _bubbleInitial = List.filled(0, null)
        _resultNode = -1
        _saveBindings = GDInstruction.NO_SAVE_BINDINGS
        _sceneConditionArguments = -1
        
        
        _directoryResult = ""
        _testerControls = GDInstruction.NO_TESTER_CONTROLS
        
        
        
        
        _absorptionSource = -1
        _absorptionTarget = -1
        _numberFilters = ArrayList.new()
        _stringFilters = ArrayList.new()
        _captionFilters = ArrayList.new()
        _behaviorExpressions = HashMap.new()
        
        _behaviorDefaults = GDInstruction.NO_DEFAULTS
        
        _healthDefaults = GDInstruction.NO_HEALTH_DEFAULTS
        
        
        
        _buttonFilter = ""
        
        
        
        _objectSlot = -1
        
        
        
        
        
        _collisionSlot = -1
        
        
        
        _pairFrame = -1
        
        
        
        _cameraPointer = -1
        
        
        
        _spawnTarget = List.filled(1, null)
        _rayMasks = GDInstruction.NO_MASKS
  }
    
    construct new(scene, game, channels, type, inverted, parameters) {
    initZeroes_GDInstruction()
        super(scene, game)
        initFields_GDInstruction()
        _type = type
        if ((((((JR.objectEquals("DialogueTree::KeyPressed", type) || JR.objectEquals("DialogueTree::KeyReleased", type)) || JR.objectEquals("KeyFromTextPressed", type)) || JR.objectEquals("KeyFromTextReleased", type)) || JR.objectEquals("AnyKeyPressed", type)) || JR.objectEquals("AnyKeyReleased", type))) {
            GDGameInputProcessor.registerLetterInput(scene)
        }
        _inverted = inverted
        _channels = channels
        _parameters = parameters
    }
    

    isSubmitted(layer) {
        var submissions = GDTextInputFocus.getInstance().submissions(layer)
        var submitted = (submissions > _seenSubmissions)
        _seenSubmissions = submissions
        return submitted
    }
    

    withDungeonObject(name, image, binding) {
        _dungeonImages.put(name, image)
        return this.withNamedObject(name, binding)
    }
    

    withRecolorFrames(names) {
        _recolorNames = names
        return this
    }
    

    recolor(layer) {
        if ((_recolorImages.count == 0)) {
            if ((_recolorNames.count == 0)) {
                Fiber.abort(JR.exception("IllegalStateException", "Missing Recolorizer frames " + JR.str(layer.gdObject.name)))
            }
            var images = List.filled(_recolorNames.count, null)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _recolorNames.count))) break
                var names = _recolorNames[i]
                if ((names.count == 0)) {
                    Fiber.abort(JR.exception("IllegalStateException", "Empty Recolorizer animation " + JR.str(i)))
                }
                images[i] = List.filled(names.count, null)
                if (true) {
                    var j = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            j = JR.i32(j + 1)
                        }
                        jfirst = false
                        if (!((j < names.count))) break
                    images[i][j] = this.state.worldImage(names[j])[0]
                    }
                }
                }
            }
            _recolorImages = images
        }
        var from = GDInstruction.tintColor(this.s(2))
        var to = (this.p(3).contains("RandomColor::") ? this.util.Random(0xffffff) : GDInstruction.tintColor(this.s(3)))
        layer.recolorizer = GDRecolorizer.new(layer.recolorizer, _recolorImages, GDRecolorizer_Rule.new(from, to, this.n(4), this.n(5), this.n(6)))
    }
    

    withSliceSource(name, resource) {
        _sliceImages.put(name, resource)
        return this
    }
    

    sliceObjects(picked) {
        var factory = _namedObjects.get(this.p(2))
        if ((factory == null)) {
            return false
        }
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        var source = this.sourceLayer(this.selection)
        if (((source == null) || !source.isVisible())) {
            return false
        }
        var path = _sliceImages.get(source.gdObject.name)
        if (((path == null) || path.isEmpty)) {
            return false
        }
        var image = GDWorldImage.load(path)
        var width = source.gdObject.width
        var height = source.gdObject.height
        var columns = (1).max(JR.d2i(this.n(3)))
        var rows = (1).max(JR.d2i(this.n((this.p(6).isEmpty ? 4 : 6))))
        var dx = (1).max(JR.roundf((width / columns)))
        var dy = (1).max(JR.roundf((height / rows)))
        var pixels = List.filled(JR.imul(image.getWidth(), image.getHeight()), 0)
        image.getRGB(pixels, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
        var surface = [GDWorldImage.new(Image.createRGBImage([0xffffffff], 1, 1, true))]
        var created = false
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + dy)
                }
                jfirst = false
                if (!((y < height))) break
            var h = (JR.i32(height - y)).min(dy)
            var scan = JR.imul(JR.idiv(JR.imul((JR.i32(y + JR.idiv(h, 2))), image.getHeight()), height), image.getWidth())
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + dx)
                    }
                    jfirst = false
                    if (!((x < width))) break
                var w = (JR.i32(width - x)).min(dx)
                var pixel = pixels[JR.i32(scan + JR.idiv(JR.imul((JR.i32(x + JR.idiv(w, 2))), image.getWidth()), width))]
                if (((JR.ushr(pixel, 24)) == 0)) {
                    continue
                }
                var part = factory.create(this.state, JR.i32(source.gdObject.X() + x), JR.i32(source.gdObject.Y() + y), source.gdObject.gdLayerName)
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
            }
            }
        }
        return created
    }
    

    withNamedObject(name, binding) {
        _namedObjects.put(name, binding)
        return this
    }
    

    withMaskAnchor(x, y) {
        _maskAnchorX = x
        _maskAnchorY = y
        return this
    }
    

    withCreateSource(context) {
        _createSource = context
        return this
    }
    

    withCollisionActionContext(context, secondOffset) {
        _collisionContext = context
        _collisionActionOffset = secondOffset
        return this
    }
    

    withCollisionTargets(node, context) {
        _targetCollision = node
        _collisionContext = context
        return this
    }
    

    withChoices(name, bounds) {
        _choiceName = name
        _choiceBounds = bounds
        return this
    }
    

    withDrawingStyle() {
        _drawingStyle = true
        return this
    }
    

    withSelectionBox(binding, color) {
        _selectionBoxes = [binding]
        _boxColor = color
        return this
    }
    

    gridCell() {
        var snap = JR.objectEquals(_type, "TileMapTools::SnapOnTile")
        var remove = JR.objectEquals(_type, "TileMapTools::RemoveTileAtObject")
        var cursorIndex = ((snap || remove) ? 1 : 3)
        this.collect(this.p(cursorIndex), this.selection)
        var maps = ArrayList.new()
        this.collect(this.p(JR.i32(cursorIndex + 1)), maps)
        if ((maps.isEmpty() || this.selection.isEmpty())) {
            return false
        }
        var map = maps.get(0)
        var cursor = this.sourceLayer(this.selection)
        var cell = map.grid.at(map, cursor)
        if (snap) {
            map.grid.snap(map, cursor, cell)
        } else if (remove) {
            map.grid.set(map, cell, -1)
        } else if (JR.objectEquals(_type, "TileMapTools::TileIdAtObject")) {
            return (_inverted != (((cell >= 0) && this.matches(map.grid.id(cell), 1))))
        } else {
            map.grid.set(map, cell, JR.d2i(this.adjusted(map.grid.id(cell), 1)))
        }
        return true
    }
    

    withMotionSetting(initial) {
        _initialMotionSetting = initial
        return this
    }
    

    withRoomView() {
        _roomView = true
        return this
    }
    

    withFloodTiles(tiles) {
        _floodTiles = [tiles]
        return this
    }
    

    withBubbleText(binding, initial) {
        var count = _bubbleText.count
        var labels = List.filled(JR.i32(count + 1), null)
        var initialValues = List.filled(JR.i32(count + 1), null)
        JR.arraycopy(_bubbleText, 0, labels, 0, count)
        JR.arraycopy(_bubbleInitial, 0, initialValues, 0, count)
        labels[count] = binding
        initialValues[count] = initial
        _bubbleText = labels
        _bubbleInitial = initialValues
        return this
    }
    

    withBubbleColor(background, tag) {
        _bubble = GDChatBubble.new(background, tag)
        return this
    }
    

    bubbleString(index) {
        if ((index >= _bubbleText.count)) {
            return ""
        }
        var label = _bubbleText[index]
        if ((label.instances.size() == 0)) {
            var layer = label.create(this.state, 0, 0, this.s(5))
            layer.setText(_bubbleInitial[index])
        }
        var layer = label.instances.get(0)
        if ((index == 0)) {
            layer.chatBubble = _bubble
        } else {
            _bubble.nameLayer(layer)
            layer.gdObject.setX(JR.i32(JR.i32(-layer.gdObject.width) - 32))
            layer.updatePosition()
        }
        return layer.Text()
    }
    

    withSatellite(binding) {
        _creationBindings.add(binding)
        return this
    }
    

    withOrbit(quantity, speed, radiusX, radiusY, spin, offset, depth, fillGap) {
        var defaults = GDInstructionState_Orbit.new()
        defaults.quantity = quantity
        defaults.speed = speed
        defaults.radiusX = radiusX
        defaults.radiusY = radiusY
        defaults.spin = spin
        defaults.angle = offset
        defaults.depth = JR.d2i(depth)
        defaults.fillGap = fillGap
        _orbitDefaults = defaults
        return this
    }
    

    orbit(layer) {
        if (!this.state.orbits.containsKey(layer)) {
            this.state.orbits.put(layer, HashMap.new())
        }
        var behaviors = this.state.orbits.get(layer)
        var name = this.p(1)
        if (!behaviors.containsKey(name)) {
            var defaults = _orbitDefaults
            var initial = GDInstructionState_Orbit.new()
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
        var orbit = behaviors.get(name)
        var jswitch0 = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        if (jswitch0 == "SetRadiusX") {
                orbit.radiusX = this.adjusted(orbit.radiusX, 2)
                
        } else if (jswitch0 == "SetRadiusY") {
                orbit.radiusY = this.adjusted(orbit.radiusY, 2)
                
        } else if (jswitch0 == "SetQuantity") {
                orbit.quantity = this.adjusted(orbit.quantity, 2)
                
        } else if (jswitch0 == "SetOrbitAngularSpeed") {
                orbit.speed = this.adjusted(orbit.speed, 2)
                
        } else if (jswitch0 == "SetSpiningSpeed") {
                orbit.spin = this.adjusted(orbit.spin, 2)
                
        } else if (jswitch0 == "AnimateOrbitingObjects") {
                if (!_creationBindings.isEmpty()) {
                    orbit.animate(this.state, layer, _creationBindings.get(0), this.util.TimeDelta())
                }
                
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", _type))
        }
    }
    

    withJoystick(binding) {
        _creationBindings.add(binding)
        return this
    }
    

    withPoint(x, y) {
        this.pointOffsetX = x
        this.pointOffsetY = y
        return this
    }
    

    withInstanceFilters(outputNode, inputs) {
        if ((outputNode >= 0)) {
            _resultNode = outputNode
        }
        if ((this.instanceFilters.count == 0)) {
            this.instanceFilters = inputs
        } else if ((inputs.count > 0)) {
            var combined = List.filled(JR.i32(this.instanceFilters.count + inputs.count), 0)
            JR.arraycopy(this.instanceFilters, 0, combined, 0, this.instanceFilters.count)
            JR.arraycopy(inputs, 0, combined, this.instanceFilters.count, inputs.count)
            this.instanceFilters = combined
        }
        return this
    }
    

    withPositionFilter(target, horizontal, op, threshold, inverted) {
        this.addPositionFilter(target, horizontal, op, threshold, inverted)
        return this
    }
    

    parameterCount() {
        return _parameters.count
    }
    

    p(index) {
        var value = ((index < _parameters.count) ? _parameters[index] : "")
        if ((value.isEmpty && (index < _behaviorDefaults.count))) {
            return _behaviorDefaults[index]
        }
        return value
    }
    

    n(index) {
        return this.number(this.p(index))
    }
    

    s(index) {
        var expression = this.p(index)
        if ((((expression.startsWith("ObjectVarToJSON(") || expression.startsWith("this.gdUtil.ObjectVarToJSON("))) && expression.endsWith(")"))) {
            var comma = JR.indexOf(expression, ",".bytes[0])
            if ((comma > 0)) {
                var source = this.structurePath(JR.substring(expression, JR.i32(JR.indexOf(expression, "(".bytes[0]) + 1), comma))
                var path = this.structurePath(JR.substring(expression, JR.i32(comma + 1), JR.i32(JR.length(expression) - 1)))
                var layers = ArrayList.new()
                this.collect(source, layers)
                if (layers.isEmpty()) {
                    return ""
                }
                var anyType = this.sourceLayer(layers).gdObject
                if (!this.variables.has(anyType, path)) {
                    return ""
                }
                var wrapper = JSONArray.new()
                wrapper.put(this.storageJson(this.variables.get(anyType, path)))
                var encoded = JR.objectString(wrapper)
                return JR.substring(encoded, 1, JR.i32(JR.length(encoded) - 1))
            }
        }
        if ((((expression.startsWith("GlobalVarToJSON(") || expression.startsWith("this.gdUtil.GlobalVarToJSON("))) && expression.endsWith(")"))) {
            var path = this.structurePath(JR.substring(expression, JR.i32(JR.indexOf(expression, "(".bytes[0]) + 1), JR.i32(JR.length(expression) - 1)))
            return (this.variables.has(this.game, path) ? GDInstructionOperands.stringValue(this.storageJson(this.variables.get(this.game, path))) : "")
        }
        return this.text(expression)
    }
    

    executeAwaited(continuation) {
        this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), continuation)
        return true
    }
    

    execute() {
        return this.execute(-1, GDInstruction.NO_PICK)
    }
    

    executeIndex(index) {
        return this.execute(index, GDInstruction.NO_PICK)
    }
    

    executePicked(picked) {
        return this.execute(-1, picked)
    }
    

    executeLinkSource(picked, slot) {
        if (((((slot < 0) || (slot >= picked.count)) || (picked[slot] == null)) || picked[slot].isDestroyed())) {
            return false
        }
        return this.execute(-1, [picked[slot]])
    }
    

    linkCreated(created, source) {
        if (((((created == null) || (source == null)) || created.isDestroyed()) || source.isDestroyed())) {
            return false
        }
        GDInstruction.link(created, source)
        return true
    }
    

    scaleCreatedText(created) {
        this.context = GDInstruction.NO_PICK
        this.selection.clear()
        for (layer in JR.iterable(created)) {
            if (((layer != null) && !layer.isDestroyed())) {
                this.selection.add(layer)
            }
        }
        if (true) {
            this.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    this.selected = JR.i32(this.selected + 1)
                }
                jfirst = false
                if (!((this.selected < this.selection.size()))) break
            this.change(this.selection.get(this.selected))
            }
        }
        return !this.selection.isEmpty()
    }
    

    executeExtension(names, objects, ints, longs, floats) {
        this.arguments.clear()
        var first = (((names.count > 0) && names[0].isEmpty) ? 1 : 0)
        if (JR.objectEquals(_type, "BuiltinAsync::ResolveAsyncEventsFunction")) {
            if (((((first == 1) && (objects != null)) && (objects.count > 0)) && (objects[0] is Runnable))) {
                (objects[0]).run()
            }
            return true
        }
        if (true) {
            var i = first
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < names.count))) break
            if ((((objects != null) && (i < objects.count)) && (objects[i] != null))) {
                var argument = objects[i]
                if ((JR.objectEquals(_type, "CopyArgumentToVariable2") && JR.className(argument).isArray())) {
                    var length = Array.getLength(argument)
                    var copy = Array.newInstance(JR.className(argument).getComponentType(), length)
                    JR.arraycopy(argument, 0, copy, 0, length)
                    this.arguments.put(names[i], copy)
                } else {
                    this.arguments.put(names[i], argument)
                }
            } else if (((ints != null) && (i < ints.count))) {
                this.arguments.put(names[i], ints[i])
            } else if (((floats != null) && (i < floats.count))) {
                this.arguments.put(names[i], floats[i])
            } else if (((longs != null) && (i < longs.count))) {
                this.arguments.put(names[i], longs[i])
            }
            }
        }
        return this.execute()
    }
    

    storagePicked(client, layers) {
        this.context = layers
        var jerror0 = Fiber.new {
            return JR.methodReturn(this.storage(client))
        }.try()
        if (true) {
            this.context = GDInstruction.NO_PICK
        }
        if (jerror0 != null && !JR.isMethodReturn(jerror0)) Fiber.abort(jerror0)
        if (JR.isMethodReturn(jerror0)) return jerror0.value
    }
    

    storageExists(client) {
        return this.storagePicked(client, GDInstruction.NO_PICK)
    }
    

    withSavedVariable(name, global) {
        if ((_saveBindings == GDInstruction.NO_SAVE_BINDINGS)) {
            _saveBindings = GDSceneSave_Definition.new()
        }
        _saveBindings.variable(name, global)
        return this
    }
    

    withSavedSprite(name, factory, standard, profiles) {
        if ((_saveBindings == GDInstruction.NO_SAVE_BINDINGS)) {
            _saveBindings = GDSceneSave_Definition.new()
        }
        _saveBindings.anyType(name, factory, standard, profiles)
        return this
    }
    

    storage(client) {
        if ((JR.objectEquals("SaveState::CreateGameSaveStateInStorage", _type) || JR.objectEquals("SaveState::RestoreGameSaveStateFromStorage", _type))) {
            this.state.saves.run(this.state, this.scene, this.game, _saveBindings, this.s(1), this.s(2), JR.objectEquals("SaveState::CreateGameSaveStateInStorage", _type), client)
            return true
        }
        if (JR.objectEquals("DeleteFichier", _type)) {
            this.state.deleteStorage(this.s(0), client)
            return true
        }
        var cache = JR.objectEquals(_type, "LoadFile")
        var record = this.state.load(this.s(0), client, cache)
        if (JR.objectEquals("GroupExists", _type)) {
            var current = record
            var key = this.s(1)
            while (!current.has(key)) {
                var split = JR.indexOf(key, "/".bytes[0])
                if ((split < 0)) {
                    return false
                }
                var group = JR.substring(key, 0, split)
                if ((!current.has(group) || !((current.get(group) is JSONObject)))) {
                    return false
                }
                current = current.getJSONObject(group)
                key = JR.substring(key, JR.i32(split + 1))
            }
            return true
        }
        if (JR.objectEquals("EcrireFichierExp", _type)) {
            this.state.storeValue(this.s(0), record, this.s(1), this.n(2), client)
            return true
        }
        if (JR.objectEquals("EcrireFichierTxt", _type)) {
            var text = this.p(2)
            var serialized = null
            if ((((text.startsWith("ToJSON(") || text.startsWith("this.gdUtil.ToJSON("))) && text.endsWith(")"))) {
                var path = this.structurePath(JR.substring(text, JR.i32(JR.indexOf(text, "(".bytes[0]) + 1), JR.i32(JR.length(text) - 1)))
                serialized = JR.objectString(this.storageJson(this.variables.get(this.owner(path), path)))
            } else {
                serialized = this.s(2)
            }
            this.state.storeValue(this.s(0), record, this.s(1), serialized, client)
            return true
        }
        return (cache || this.readNumber(record, this.s(1)))
    }
    

    storageJson(value) {
        if ((value == null)) {
            return 0
        }
        if ((value is JObject && JR.isA(value, "Hashtable"))) {
            var fields = JSONObject.new()
            for (entry in JR.iterable((value).entrySet())) {
                fields.put(JR.objectString(entry.getKey()), this.storageJson(entry.getValue()))
            }
            return fields
        }
        if (JR.className(value).isArray()) {
            var items = JSONArray.new()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < Array.getLength(value)))) break
                items.put(this.storageJson(Array.get(value, index)))
                }
            }
            return items
        }
        if ((value is GDStructure)) {
            var fields = JSONObject.new()
            for (field in JR.iterable(JR.className(value).getDeclaredFields())) {
                var key = field.getName()
                if ((((!Modifier.isPublic(field.getModifiers()) || Modifier.isStatic(field.getModifiers())) || field.isSynthetic()) || ((key.endsWith("Index") && this.variables.has(value, JR.substring(key, 0, JR.i32(JR.length(key) - 5))))))) {
                    continue
                }
                if ((!key.endsWith("JSONObject") && !key.endsWith("JSONArray"))) {
                    fields.put(key, this.storageJson(field.get(value)))
                }
            }
            for (member in JR.iterable(this.variables.structureKeys(value, List.filled(0, null)))) {
                if (!fields.has(member)) {
                    fields.put(member, this.storageJson(this.variables.get(value, member)))
                }
            }
            return fields
        }
        return value
    }
    

    readNumber(record, path) {
        var current = record
        var key = path
        while (!current.has(key)) {
            var slash = JR.indexOf(key, "/".bytes[0])
            if ((slash < 0)) {
                return false
            }
            var segment = JR.substring(key, 0, slash)
            if ((!current.has(segment) || !((current.get(segment) is JSONObject)))) {
                return false
            }
            current = current.getJSONObject(segment)
            key = JR.substring(key, JR.i32(slash + 1))
        }
        if ((current.get(key) is JSONObject)) {
            current = current.getJSONObject(key)
            key = "value"
            if (!current.has(key)) {
                return false
            }
        }
        var value = current.get(key)
        if ((JR.objectEquals("ReadStringFromStorage", _type) || JR.objectEquals("LireFichierTxt", _type))) {
            this.variables.set(this.owner(this.p(3)), this.p(3), JR.objectString(value))
            return true
        }
        if ((!((value is Num)) && !((value is String)))) {
            return false
        }
        var number = 0.0
        var jerror1 = Fiber.new {
            number = JR.parseDouble(JR.objectString(value))
        }.try()
        if (jerror1 != null) {
            var jcaught1 = JR.caught(jerror1)
            if (JR.isA(jcaught1, "NumberFormatException")) {
                var invalid = jcaught1
            return false
            } else {
                Fiber.abort(jcaught1)
            }
        }
        if ((Double.isNaN(number) || Double.isInfinite(number))) {
            return false
        }
        this.variables.set(this.scene, this.p(3), number)
        return true
    }
    

    static copyValue(source) {
        if ((source is JObject && JR.isA(source, "Hashtable"))) {
            var result = HashMap.new()
            var values = source
            for (key in JR.iterable(values.keySet())) {
                result.put(JR.objectString(key), GDInstruction.copyValue(values.get(key)))
            }
            return result
        }
        if ((source is ArrayList)) {
            var copy = ArrayList.new()
            for (child in JR.iterable(source)) {
                copy.add(GDInstruction.copyValue(child))
            }
            return copy
        }
        if (JR.className(source).isArray()) {
            var length = Array.getLength(source)
            var component = JR.className(source).getComponentType()
            var copy = Array.newInstance(component, length)
            if (component.isPrimitive()) {
                JR.arraycopy(source, 0, copy, 0, length)
            } else {
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < length))) break
                    var child = Array.get(source, i)
                    if ((child != null)) {
                        Array.set(copy, i, GDInstruction.copyValue(child))
                    }
                    }
                }
            }
            return copy
        }
        return source
    }
    

    copyToArgument(argument, source) {
        var target = this.arguments.get(GDInstructionOperands.unquote(argument))
        if ((target == null)) {
            return false
        }
        var owner = (JR.objectEquals(_type, "CopyVariableToArgument") ? this.scene : this.owner(source))
        if (!this.variables.has(owner, source)) {
            return false
        }
        var copy = GDInstruction.copyValue(this.variables.get(owner, source))
        if ((target is String)) {
            var path = target
            this.variables.set(this.owner(path), path, copy)
            return true
        }
        if (((target is JObject && JR.isA(target, "Hashtable")) && (copy is JObject && JR.isA(copy, "Hashtable")))) {
            var destination = target
            destination.clear()
            destination.putAll(copy)
            return true
        }
        if (((target is ArrayList) && (copy is ArrayList))) {
            var destination = target
            destination.clear()
            destination.addAll(copy)
            return true
        }
        if ((((JR.className(target) == JR.className(copy)) && JR.className(target).isArray()) && (Array.getLength(target) == Array.getLength(copy)))) {
            JR.arraycopy(copy, 0, target, 0, Array.getLength(copy))
            return true
        }
        return false
    }
    

    adjusted(original) {
        return this.adjusted(original, 2)
    }
    

    adjusted(original, operator) {
        var delta = this.n(JR.i32(operator + 1))
        var jswitch1 = this.p(operator)
        if (jswitch1 == "+") {
                return (original + delta)
        } else if (jswitch1 == "-") {
                return (original - delta)
        } else if (jswitch1 == "*") {
                return (original * delta)
        } else if (jswitch1 == "/") {
                return ((delta == 0) ? original : (original / delta))
        } else if (jswitch1 == "=") {
                return delta
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", "Audio operator " + JR.str(this.p(operator))))
        }
    }
    

    adjustAudioChannel() {
        var index = JR.d2i(this.n(1))
        var channel = ((((JR.objectEquals("ModPlayingOffsetSoundChannel", _type) || JR.objectEquals("SetSoundChannelPitch", _type)) || JR.objectEquals("SetSoundChannelVolume", _type)) ? this.game.soundChannels : this.game.musicChannels)).get(index)
        if ((channel == null)) {
            return false
        }
        if ((JR.objectEquals("ModPitchMusicChannel", _type) || JR.objectEquals("SetSoundChannelPitch", _type))) {
            GDGlobals.applyPitch(channel.player, this.adjusted(GDGlobals.pitch(channel)))
        } else if (_type.startsWith("ModPlayingOffset")) {
            var position = this.adjusted((channel.player.getMediaTime() / 1000000.0))
            channel.player.setMediaTime(JR.d2l(((JR.dmax(0, position) * 1000000))))
        } else {
            var music = channel
            var volume = JR.dmax(0, JR.dmin(100, this.adjusted((music.volume + music.volumeFraction))))
            var rounded = JR.i32(JR.round(volume))
            if ((rounded != music.volume)) {
                music.setVolume(rounded)
            }
            music.volume = rounded
            music.volumeFraction = (volume - rounded)
        }
        return true
    }
    

    flag(current) {
        return (JR.objectEquals("Toggle", this.p(1)) ? !current : (this.p(1) == "true"))
    }
    

    toggle(owner, path) {
        this.variables.set(owner, path, !JR.objectEquals(true, this.variables.get(owner, path)))
    }
    

    matches(left, op) {
        return GDInstructionOperands.compare(left, this.p(op), this.n(JR.i32(op + 1)))
    }
    

    readStructure(destination, source) {
        for (key in JR.iterable(source.keysAsArray())) {
            var child = JR.objectString(key)
            var value = source.get(child)
            if (((value is JSONObject) && this.variables.has(destination, child))) {
                var nested = this.variables.get(destination, child)
                if (((!((nested is String)) && !((nested is Num))) && !((nested is Boolean)))) {
                    this.readStructure(nested, value)
                    continue
                }
            }
            this.variables.set(destination, child, this.jsonValue(value))
        }
    }
    

    jsonValue(item) {
        if ((item == JSONObject.NULL)) {
            return ""
        }
        if ((item is JSONObject)) {
            var structure = HashMap.new()
            this.readStructure(structure, item)
            return structure
        }
        if ((item is JSONArray)) {
            var array = item
            var values = List.filled(JR.length(array), null)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < JR.length(array)))) break
                values[i] = this.jsonValue(array.get(i))
                }
            }
            return values
        }
        return item
    }
    

    followGroup() {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        var layerName = this.selection.get(0).gdObject.gdLayerName
        var left = Double.POSITIVE_INFINITY
        var top = Double.POSITIVE_INFINITY
        var right = Double.NEGATIVE_INFINITY
        var bottom = Double.NEGATIVE_INFINITY
        for (layer in JR.iterable(this.selection)) {
            if (layer.isDestroyed()) {
                continue
            }
            var anyType = layer.gdObject
            left = JR.dmin(left, GDInstructionOperands.property(anyType, "BoundingBoxLeft"))
            top = JR.dmin(top, GDInstructionOperands.property(anyType, "BoundingBoxTop"))
            right = JR.dmax(right, GDInstructionOperands.property(anyType, "BoundingBoxRight"))
            bottom = JR.dmax(bottom, GDInstructionOperands.property(anyType, "BoundingBoxBottom"))
        }
        if (!Double.isFinite(left)) {
            return false
        }
        var width = ((right - left) + (2 * this.n(2)))
        var height = ((bottom - top) + (2 * this.n(3)))
        var wrapper = JR.objectEquals(_type, "FollowObjectsWithCamera::FollowObjectsWithCamera")
        var maximum = this.n((wrapper ? 5 : 4))
        var speed = this.n((wrapper ? 8 : 5))
        var ratio = ((speed > 0) ? speed : 0.05)
        var screenWidth = this.util.SceneWindowWidth()
        var screenHeight = this.util.SceneWindowHeight()
        var targetZoom = JR.dmin(((maximum == 0) ? 1 : maximum), JR.dmin((screenWidth / JR.dmax(1, width)), (screenHeight / JR.dmax(1, height))))
        this.variables.set(this.scene, "__FollowObjects.CameraWidth", width)
        this.variables.set(this.scene, "__FollowObjects.CameraHeight", height)
        this.variables.set(this.scene, "__FollowObjects.CameraZoom", targetZoom)
        this.state.easeView(layerName, ((((left + right) - screenWidth)) / 2), ((((top + bottom) - screenHeight)) / 2), targetZoom, ratio)
        return true
    }
    

    copyView() {
        var source = this.s(1)
        var destination = this.s(3)
        var left = (this.copySetting(5) ? this.state.cameraLeft(source) : this.state.cameraLeft(destination))
        var top = (this.copySetting(6) ? this.state.cameraTop(source) : this.state.cameraTop(destination))
        this.state.centerWorldView(destination, left, top)
        if (this.copySetting(7)) {
            this.state.setCameraZoom(destination, this.state.cameraZoom(source))
        }
        if (this.copySetting(8)) {
            this.state.cameraAngles.put(destination, this.state.cameraAngles.getOrDefault(source, 0.0))
        }
        return true
    }
    

    copySetting(index) {
        var flag = this.p(index)
        return (((flag.isEmpty || JR.equalsIgnoreCase("yes", flag)) || JR.equalsIgnoreCase("true", flag)) || JR.equalsIgnoreCase("oui", flag))
    }
    

    travel(index, picked) {
        this.collect(this.p(1), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        if (true) {
            this.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    this.selected = JR.i32(this.selected + 1)
                }
                jfirst = false
                if (!((this.selected < this.selection.size()))) break
            var actor = this.selection.get(this.selected)
            if (((index >= 0) && (index != this.selected))) {
                continue
            }
            if (((picked.count > 0) && (actor != this.sourceLayerForTravel(picked)))) {
                continue
            }
            if (((this.state.paths.speed(actor) > 0) || this.state.paths.found(actor))) {
                continue
            }
            var minimum = JR.d2i((this.n(3)).abs)
            var maximum = JR.d2i((this.n(4)).abs)
            var distance = this.util.RandomInRange(((minimum == 0) ? 100 : minimum), ((maximum == 0) ? 200 : maximum))
            var spread = JR.d2i(((180 * ((1 - this.n(6))))))
            var direction = (((this.n(5) + this.util.RandomInRange(JR.i32(-spread), spread))) * Num.pi / 180)
            this.state.paths.destination(actor, JR.i32(actor.getXP() + JR.i32(JR.round((distance * (direction).cos)))), JR.i32(actor.getYP() + JR.i32(JR.round((distance * (direction).sin)))))
            }
        }
        return true
    }
    

    sourceLayerForTravel(picked) {
        for (layer in JR.iterable(picked)) {
            if (((layer != null) && this.selection.contains(layer))) {
                return layer
            }
        }
        return this.selection.get(this.selected)
    }
    

    withSceneCondition(node, count) {
        _behaviorExpressions.put(_type, node)
        _sceneConditionArguments = count
        return this
    }
    

    evaluateSceneCondition(index, picked) {
        var node = _behaviorExpressions.get(_type)
        if ((_sceneConditionArguments == 0)) {
            node.processExtensionParams(List.filled(1, null), List.filled(1, 0), List.filled(1, 0), List.filled(1, 0.0))
            return (_inverted != JR.objectEquals(true, node.getReturnValue()))
        }
        this.collect(this.p(1), this.selection)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < this.selection.size()))) break
            var layer = this.selection.get(i)
            if (((index >= 0) && (index != i))) {
                continue
            }
            if (((picked.count > 0) && (this.sourceLayer(this.selection) != layer))) {
                continue
            }
            node.processExtensionParams(["", layer], List.filled(2, 0), List.filled(2, 0), List.filled(2, 0.0))
            if (JR.objectEquals(true, node.getReturnValue())) {
                return !_inverted
            }
            }
        }
        return _inverted
    }
    

    withSettingsClient(client) {
        this.state.dialogs.bind(client)
        return this
    }
    

    withFloatingLabel(distance, seconds) {
        _noticeDistance = distance
        _noticeSeconds = seconds
        return this
    }
    

    afterDirectoryCreation(result) {
        _directoryResult = result
        return this
    }
    

    transition(start) {
        this.collect(this.p(0), this.selection)
        var matched = false
        for (layer in JR.iterable(this.selection)) {
            if (layer.isDestroyed()) {
                continue
            }
            if (!start) {
                matched = JR.or(matched, ((layer.transition.count != 0) && layer.transition[0].ended()))
            } else if (((layer.transition.count == 0) || layer.transition[0].ended())) {
                var color = this.s(2)
                layer.transition = [GDFlashTransition.new(this.state, (color.isEmpty ? 0 : GDRichText.rgb(color)), this.n(3), this.s(4), this.s(5), (this.p(6).isEmpty ? 255 : JR.d2i(this.n(6))))]
                matched = true
            }
        }
        return (_inverted != matched)
    }
    

    dialogueBox() {
        this.collect(this.p(0), this.selection)
        var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        var frame = this.state.frameIndex()
        var matches = false
        for (layer in JR.iterable(this.selection)) {
            var box = layer.dialogueBox
            if ((box == GDDialogueBox.EMPTY)) {
                continue
            }
            box.input(this.state, layer)
            var jswitch2 = operation
            if (jswitch2 == "IsOpen") {
                    matches = JR.or(matches, box.isOpen())
                    continue
            } else if (jswitch2 == "IsTyping") {
                    matches = JR.or(matches, box.typing())
                    continue
            } else if (jswitch2 == "IsWaitingForChoice") {
                    matches = JR.or(matches, box.waiting())
                    continue
            } else if (jswitch2 == "WasFinished") {
                    matches = JR.or(matches, box.finished(frame))
                    continue
            } else if (jswitch2 == "HasJustAdvanced") {
                    matches = JR.or(matches, box.advanced(frame))
                    continue
            } else if (jswitch2 == "WasTypedCharacter") {
                    matches = JR.or(matches, box.typed(frame))
                    continue
            } else if (jswitch2 == "WasChoicePicked") {
                    matches = JR.or(matches, box.chose(frame))
                    continue
            } else if (jswitch2 == "IsChoicePicked") {
                    matches = JR.or(matches, (box.chose(frame) && JR.objectEquals(box.picked(frame), this.s(1))))
                    continue
            } else if (jswitch2 == "Open") {
                    box.open(this.state)
                    
            } else if (jswitch2 == "Close") {
                    box.close(this.state)
                    
            } else if (jswitch2 == "Clear") {
                    box.clear()
                    
            } else if (jswitch2 == "SkipTyping") {
                    box.skip()
                    
            } else if (jswitch2 == "Advance") {
                    box.advance(this.state)
                    
            } else if (jswitch2 == "AddLine" || jswitch2 == "ShowLine") {
                    box.addLine(this.state, this.s(1), this.s(2), this.s(3), JR.objectEquals(operation, "ShowLine"))
                    
            } else if (jswitch2 == "AddChoice") {
                    box.addChoice(this.s(1), this.s(2))
                    
            } else if (jswitch2 == "SetTypingSpeed") {
                    box.setSpeed(this.n(1))
                    
            } else if (jswitch2 == "SetShouldPauseGame") {
                    box.setPause(this.state, (JR.equalsIgnoreCase("yes", this.p(1)) || (this.p(1) == "true")))
                    
            } else if (jswitch2 == "SetShouldShowPortrait") {
                    box.setPortrait((JR.equalsIgnoreCase("yes", this.p(1)) || (this.p(1) == "true")))
                    
            } else {
                    return false
            }
            matches = true
        }
        return (_inverted != matches)
    }
    

    withGamepadTester(controls, width, height, sceneWidth, sceneHeight) {
        _testerControls = controls
        _testerWidth = width
        _testerHeight = height
        _testerSceneWidth = sceneWidth
        _testerSceneHeight = sceneHeight
        return this
    }
    

    weaponHud() {
        this.collect(this.p(0), this.selection)
        var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        var matched = false
        for (layer in JR.iterable(this.selection)) {
            var hud = layer.weaponHud
            if ((hud == GDWeaponHud.EMPTY)) {
                continue
            }
            var jswitch3 = operation
            if (jswitch3 == "WasWeaponChanged") {
                    matched = JR.or(matched, hud.changed(this.state, layer))
                    continue
            } else if (jswitch3 == "SetSlot") {
                    hud.setSlot(JR.d2i(this.n(1)), this.s(3), JR.d2i(this.n(5)), JR.d2i(this.n(6)), JR.d2i(this.n(7)), (JR.objectEquals("yes", this.p(8)) || (this.p(8) == "true")))
                    
            } else if (jswitch3 == "SelectSlot") {
                    hud.select(JR.d2i(this.n(1)), this.state.frameIndex())
                    
            } else if (jswitch3 == "SetAmmo") {
                    hud.ammo(JR.d2i(this.n(1)), JR.d2i(this.n(2)), JR.d2i(this.n(3)))
                    
            } else if (jswitch3 == "SetReloadTimeLeft") {
                    hud.reload(this.n(1), this.n(2))
                    
            } else if (jswitch3 == "TriggerFireFlash" || jswitch3 == "TriggerEmptyFlash") {
                    hud.flash(JR.currentTimeMillis(), JR.objectEquals(operation, "TriggerEmptyFlash"))
                    
            } else {
                    return false
            }
            matched = true
        }
        return (_inverted != matched)
    }
    

    upgradePicker() {
        this.collect(this.p(0), this.selection)
        var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        var frame = this.state.frameIndex()
        var matches = false
        for (layer in JR.iterable(this.selection)) {
            var picker = layer.upgradePicker
            if ((picker == GDUpgradePicker.EMPTY)) {
                continue
            }
            picker.input(this.state, layer)
            var jswitch4 = operation
            if (jswitch4 == "IsOpen") {
                    matches = JR.or(matches, picker.isOpen())
                    continue
            } else if (jswitch4 == "WasCardPicked") {
                    matches = JR.or(matches, picker.wasPicked(frame))
                    continue
            } else if (jswitch4 == "IsCardPicked") {
                    matches = JR.or(matches, picker.picked(frame, this.s(1)))
                    continue
            } else if (jswitch4 == "WasRerolled") {
                    matches = JR.or(matches, picker.rerolled(frame))
                    continue
            } else if (jswitch4 == "Clear") {
                    picker.clear()
                    
            } else if (jswitch4 == "AddCard") {
                    picker.add(this.s(1), this.s(2), this.s(3), this.s(4), this.s(5), this.s(6), this.s(7))
                    
            } else if (jswitch4 == "SetTitle") {
                    picker.title = this.s(1)
                    
            } else if (jswitch4 == "SetSubtitle") {
                    picker.subtitle = this.s(1)
                    
            } else if (jswitch4 == "SetRerollText") {
                    picker.rerollText = this.s(1)
                    
            } else if (jswitch4 == "SetRerollCount") {
                    picker.rerolls = (0).max(JR.d2i(this.n(1)))
                    
            } else if (jswitch4 == "Open") {
                    picker.open(this.state)
                    
            } else if (jswitch4 == "Close") {
                    picker.close(this.state)
                    
            } else {
                    return false
            }
            matches = true
        }
        return (_inverted != matches)
    }
    

    inventory() {
        this.collect(this.p(0), this.selection)
        var op = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        var matched = false
        for (layer in JR.iterable(this.selection)) {
            var shop = layer.shop
            if ((shop == GDShopDialog.EMPTY)) {
                continue
            }
            shop.input(this.state, layer)
            if (true) {
            var source = null
                    var values = null
                    var path = null
                    var id = null
                    var item = null
                    var jswitch5 = op
            if (jswitch5 == "IsOpen") {
                    matched = JR.or(matched, layer.isVisible())
                    continue
            } else if (jswitch5 == "IsItemBought") {
                    matched = JR.or(matched, !shop.bought().isEmpty())
                    continue
            } else if (jswitch5 == "WasItemBought") {
                    matched = JR.or(matched, JR.objectEquals(shop.bought(), this.s(1)))
                    continue
            } else if (jswitch5 == "IsPurchaseFailed") {
                    matched = JR.or(matched, !shop.failure().isEmpty())
                    continue
            } else if (jswitch5 == "WasClosed") {
                    matched = JR.or(matched, shop.closed(this.state.frameIndex()))
                    continue
            } else if (jswitch5 == "IsItemLocked") {
                    matched = JR.or(matched, (shop.known(this.s(1)) && shop.item(this.s(1)).locked))
                    continue
            } else if (jswitch5 == "Open") {
                    shop.open(layer, this.state.frameIndex())
                    
            } else if (jswitch5 == "Amount") {
                    matched = JR.or(matched, this.matches(shop.amount(), 1))
                    continue
            } else if (jswitch5 == "SetAmount") {
                    shop.amount(JR.d2i(this.adjusted(shop.amount(), 1)))
                    
            } else if (jswitch5 == "SetAmountInstantly") {
                    shop.amount(JR.d2i(this.n(1)))
                    
            } else if (jswitch5 == "SetMoney") {
                    shop.money(this.s(1), JR.d2i(this.n(2)))
                    
            } else if (jswitch5 == "AddItem") {
                    shop.add(this.s(1), this.s(2), this.s(3), JR.d2i(this.n(4)), this.s(5), this.s(6))
                    
            } else if (jswitch5 == "AddItemsFromVariable") {
                    source = this.p(1)
                    values = this.variables.get(this.owner(source), source)
                    if (true) {
                        var i = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                i = JR.i32(i + 1)
                            }
                            jfirst = false
                            if (!(this.variables.has(values, JR.str(i)))) break
                        var row = this.variables.get(values, JR.str(i))
                        shop.add(JR.objectString(this.variables.get(row, "Id")), JR.objectString(this.variables.get(row, "Title")), JR.objectString(this.variables.get(row, "Description")), JR.d2i(this.numericVariable(row, "Price")), JR.objectString(this.variables.get(row, "Icon")), JR.objectString(this.variables.get(row, "Category")))
                        }
                    }
                    
            } else if (jswitch5 == "SaveToVariable" || jswitch5 == "LoadFromVariable") {
                    path = JR.str(this.p(1)) + ".ShopInventory"
                    if (JR.objectEquals("SaveToVariable", op)) {
                        this.variables.set(this.owner(path), path, shop.save())
                    } else if (this.variables.has(this.owner(path), path)) {
                        shop.load(JR.objectString(this.variables.get(this.owner(path), path)))
                    }
                    
            } else {
                    id = this.s(1)
                    if (!shop.known(id)) {
                        continue
                    }
                    item = shop.item(id)
                    var jswitch6 = op
                    if (jswitch6 == "SetItemMaxLevel") {
                            item.max = (0).max(JR.d2i(this.n(2)))
                            
                    } else if (jswitch6 == "SetItemLevel") {
                            item.level = (0).max(JR.d2i(this.n(2)))
                            
                    } else if (jswitch6 == "SetItemPriceMultiplier") {
                            item.multiplier = JR.dmax(0, this.n(2))
                            
                    } else if (jswitch6 == "SetItemCurrency") {
                            item.currency = this.s(2)
                            
                    } else if (jswitch6 == "SetItemCanBeEquipped") {
                            item.equip = (JR.objectEquals("yes", this.p(2)) || (this.p(2) == "true"))
                            
                    } else if (jswitch6 == "EquipItem") {
                            shop.equip(item)
                            
                    } else if (jswitch6 == "LockItem") {
                            item.locked = (JR.objectEquals("yes", this.p(2)) || (this.p(2) == "true"))
                            item.lockReason = this.s(3)
                            
                    } else {
                            return false
                    }
                    
            }
            }
            matched = true
        }
        return (_inverted != matched)
    }
    

    dialog() {
        if (JR.objectEquals(_type, "SettingsDialog::IsToggleOn")) {
            return (_inverted != ((this.state.dialogs.number(this.s(1)) >= 0.5)))
        }
        if (JR.objectEquals(_type, "SettingsDialog::ChoiceValue")) {
            return (_inverted != GDInstructionOperands.compare(JR.compareTo(this.state.dialogs.label(this.s(3)), this.s(2)), this.p(1), 0))
        }
        this.collect(this.p(0), this.selection)
        var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
        var matched = false
        for (layer in JR.iterable(this.selection)) {
            var dialog = layer.dialog
            if ((dialog == GDSettingsDialog.EMPTY)) {
                continue
            }
            dialog.input(this.state, layer)
            var jswitch7 = operation
            if (jswitch7 == "AddSlider") {
                    dialog.slider(this.state, this.s(1), this.s(2), this.n(3), this.n(4), this.n(5), this.n(6), this.s(7), this.s(8))
                    
            } else if (jswitch7 == "AddChoice") {
                    dialog.choice(this.state, this.s(1), this.s(2), this.s(3), JR.d2i(this.n(4)), this.s(5))
                    
            } else if (jswitch7 == "AddToggle") {
                    dialog.toggle(this.state, this.s(1), this.s(2), (JR.equalsIgnoreCase("yes", this.p(3)) || (this.p(3) == "true")), this.s(4))
                    
            } else if (jswitch7 == "SetDescription") {
                    dialog.describe(this.s(1), this.s(2))
                    
            } else if (jswitch7 == "Open") {
                    dialog.open(this.state, layer)
                    
            } else if (jswitch7 == "IsOpen") {
                    matched = JR.or(matched, layer.isVisible())
                    continue
            } else if (jswitch7 == "WasClosed") {
                    matched = JR.or(matched, dialog.wasClosed(this.state.frameIndex()))
                    continue
            } else if (jswitch7 == "WasAnySettingChanged") {
                    matched = JR.or(matched, dialog.changed(this.state.frameIndex()))
                    continue
            } else if (jswitch7 == "IsSelectionMoved") {
                    matched = JR.or(matched, dialog.moved(this.state.frameIndex()))
                    continue
            } else if (jswitch7 == "IsButtonClicked") {
                    matched = JR.or(matched, dialog.clicked(this.s(1)))
                    continue
            } else {
                    return false
            }
            matched = true
        }
        return (_inverted != matched)
    }
    

    withAbsorptionSlots(source, target) {
        _absorptionSource = source
        _absorptionTarget = target
        return this
    }
    

    execute(index, picked) {
        this.context = picked
        this.selection.clear()
        this.selected = 0
        if ((!_directoryResult.isEmpty && !JR.objectEquals(GDDirectories.OK, this.variables.get(this.scene, _directoryResult)))) {
            return false
        }
        if ((((JR.objectEquals(_type, "Absorbus::PlaceImage") || JR.objectEquals(_type, "Absorbus::RemoveWithImage")) || JR.objectEquals(_type, "Absorbus::Absorb")) || JR.objectEquals(_type, "Absorbus::AreGoingNearer"))) {
            return (_inverted != GDAbsorbus.execute(this, _type, picked, _absorptionSource, _absorptionTarget))
        }
        if (_type.startsWith("JointConnector::")) {
            return GDJointConnector.execute(this, _type, picked, index)
        }
        if ((JR.objectEquals(_type, "DungeonGenerator::GenerateDungeonRooms") || JR.objectEquals(_type, "DungeonGenerator::GenerateDungeonCave"))) {
            return GDDungeonGenerator.generate(this, _type.endsWith("Cave"), _namedObjects, _dungeonImages)
        }
        if (JR.objectEquals(_type, "DungeonGenerator::IsRoomEntrance")) {
            this.collect(this.p(1), this.selection)
            return (_inverted != ((!this.selection.isEmpty() && (this.numericVariable(this.sourceLayer(this.selection).gdObject, "__DungeonGenerator.IsRoomEntrance") != 0))))
        }
        if (_type.startsWith("DialogueTree::")) {
            return (_inverted != this.state.dialogue.execute(this, JR.substring(_type, JR.length("DialogueTree::")), this.state.frameIndex()))
        }
        if (_type.startsWith("BoidsMovement::BoidsMovement::")) {
            var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
            if (JR.objectEquals("MoveToObject", operation)) {
                this.collect(this.p(2), this.selection)
                if (this.selection.isEmpty()) {
                    return false
                }
                var target = this.selection.get(0)
                this.collect(this.p(0), this.selection)
                var weight = this.n(3)
                for (bird in JR.iterable(this.selection)) {
                    this.state.flock.seek(bird, target, weight)
                }
            } else if (JR.objectEquals("MoveToPosition", operation)) {
                var x = this.n(2)
                var y = this.n(3)
                var weight = this.n(4)
                this.collect(this.p(0), this.selection)
                for (bird in JR.iterable(this.selection)) {
                    this.state.flock.seek(bird, x, y, weight)
                }
            } else if (JR.objectEquals("AvoidObject", operation)) {
                var radius = this.n(3)
                var weight = this.n(4)
                var obstacles = ArrayList.new()
                this.collect(this.p(2), obstacles)
                this.collect(this.p(0), this.selection)
                for (bird in JR.iterable(this.selection)) {
                    for (obstacle in JR.iterable(obstacles)) {
                        if ((bird != obstacle)) {
                            this.state.flock.avoid(bird, obstacle.gdObject.CenterX(), obstacle.gdObject.CenterY(), radius, weight)
                        }
                    }
                }
            } else if (operation.startsWith("Set")) {
                this.collect(this.p(0), this.selection)
                var key = JR.substring(operation, 3)
                var value = this.n(2)
                for (bird in JR.iterable(this.selection)) {
                    this.state.flock.set(bird, key, value)
                }
            }
            return true
        }
        if ((JR.objectEquals(_type, "GameOverDialog::GameOverDialog::SetScore") || JR.objectEquals(_type, "GameOverDialog::GameOverDialog::IsRetryClicked"))) {
            this.collect(this.p(0), this.selection)
            var accepted = false
            for (dialogLayer in JR.iterable(this.selection)) {
                var gameOver = dialogLayer.gameOverDialog
                if ((gameOver == GDGameOverDialog.EMPTY)) {
                    continue
                }
                if (_type.endsWith("::SetScore")) {
                    gameOver.setScore(JR.d2i(this.n(1)))
                    accepted = true
                } else {
                    accepted = JR.or(accepted, gameOver.retryClicked(this.state, dialogLayer))
                }
            }
            return (_inverted != accepted)
        }
        if ((this.state.quests.enabled && (((((((_type.startsWith("InventoryUI::") || _type.startsWith("Objectives::")) || _type.startsWith("ObjectiveMarker::")) || _type.startsWith("PauseMenu::PauseDialog::")) || JR.objectEquals(_type, "Inventories::SetItemCount")) || JR.objectEquals(_type, "Inventories::SetIsItemEquipped")) || JR.objectEquals(_type, "Inventories::RemoveItem"))))) {
            return (_inverted != this.state.quests.process(this, _type))
        }
        if (_type.startsWith("CharacterSelector::CharacterSelector::")) {
            this.collect(this.p(0), this.selection)
            var operation = JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))
            var matched = false
            for (layer in JR.iterable(this.selection)) {
                if ((layer.characterSelector != GDCharacterSelector.EMPTY)) {
                    matched = JR.or(matched, layer.characterSelector.process(this, layer, operation))
                }
            }
            return (_inverted != matched)
        }
        if (_type.startsWith("WeaponHUD::WeaponHUD::")) {
            return this.weaponHud()
        }
        if (_type.startsWith("UpgradePicker::UpgradePicker::")) {
            return this.upgradePicker()
        }
        if (_type.startsWith("DialogueBox::DialogueBox::")) {
            return this.dialogueBox()
        }
        if (JR.objectEquals(_type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffect")) {
            return this.transition(true)
        }
        if (JR.objectEquals(_type, "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd")) {
            return this.transition(false)
        }
        if ((_type.startsWith("Shop::ShopDialog::") || _type.startsWith("Shop::CurrencyCounter::"))) {
            return this.inventory()
        }
        if (JR.objectEquals(_type, "FloatingText::FloatingText::SetText")) {
            this.collect(this.p(0), this.selection)
            if (this.selection.isEmpty()) {
                return false
            }
            var label = this.selection.get(JR.i32(this.selection.size() - 1))
            label.floatingLabel = this.s(2)
            this.state.tweens.start(label, "Notice", false, (label.getYP() - _noticeDistance), "easeOutQuad", this.state.sceneTime(), JR.d2l(((1000 * _noticeSeconds))), true)
            return true
        }
        if ((_type.startsWith("SettingsDialog::") || _type.startsWith("PauseMenu::PauseDialog::"))) {
            return this.dialog()
        }
        if (_type.startsWith("TitleMenu::TitleMenu::")) {
            var name = this.p(0)
            this.collect(name, this.selection)
            var check = _type.endsWith("::WasAnyButtonClicked")
            var clicked = false
            for (layer in JR.iterable(this.selection)) {
                var menu = layer.titleMenu
                if ((menu == GDTitleMenu.EMPTY)) {
                    continue
                }
                if ((check && menu.input(this.state, layer))) {
                    this.state.titleClicks.put(name, menu.clicked())
                    clicked = true
                } else if (_type.endsWith("::SetButtonEnabled")) {
                    menu.enable(this.s(1), (JR.equalsIgnoreCase("yes", this.p(2)) || JR.equalsIgnoreCase("true", this.p(2))))
                } else if ((_type.endsWith("::ShowMenu") || _type.endsWith("::HideMenu"))) {
                    menu.show(layer, _type.endsWith("::ShowMenu"))
                }
            }
            if ((check && !clicked)) {
                this.state.titleClicks.remove(name)
            }
            return (!check || (_inverted != clicked))
        }
        if ((_choiceBounds.count > 0)) {
            this.collect(_choiceName, this.selection)
            for (choice in JR.iterable(this.selection)) {
                if (this.state.choiceClicked(choice, _choiceBounds)) {
                    return !_inverted
                }
            }
            return _inverted
        }
        if ((JR.objectEquals("RTSUnitSelection::IsSelected", _type) || JR.objectEquals("RTSUnitSelection::IsPreSelected", _type))) {
            this.collect(this.p(1), this.selection)
            var pending = _type.endsWith("::IsPreSelected")
            for (unit in JR.iterable(picked)) {
                if (((unit != null) && this.selection.contains(unit))) {
                    return (_inverted != this.state.unitSelection.contains(unit, pending))
                }
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < this.selection.size()))) break
                var candidate = this.selection.get(i)
                if (((index >= 0) && (i != index))) {
                    continue
                }
                if ((_inverted != this.state.unitSelection.contains(candidate, pending))) {
                    return true
                }
                }
            }
            return false
        }
        if (JR.objectEquals(_type, "TileMapTools::TileIdAtObject")) {
            return this.gridCell()
        }
        if ((_sceneConditionArguments >= 0)) {
            return this.evaluateSceneCondition(index, picked)
        }
        var name = this.p(0)
        if (true) {
        var masks = null
                var painters = null
                var beforeFlag = null
                var sceneFlag = null
                var flagValue = null
                var actualFlag = null
                var owner = null
                var children = null
                var key = null
                var destination = null
                var globalFlag = null
                var activeFlag = null
                var playback = null
                var music = null
                var angleLayer = null
                var previousAngle = null
                var angleValue = null
                var channel = null
                var soundIndex = null
                var stringField = null
                var stringOwner = null
                var currentText = null
                var serialized = null
                var parsed = null
                var destinationPath = null
                var destinationOwner = null
                var globalTextPath = null
                var fieldDot = null
                var rootField = null
                var textPath = null
                var textPrefix = null
                var numericPath = null
                var next = null
                var accumulate = null
                var stored = null
                var prior = null
                var result = null
                var previous = null
                var operand = null
                var horizontal = null
                var touchScreenFactory = null
                var matchRequired = null
                var visibleOnly = null
                var joystickPressed = null
                var item = null
                var itemCount = null
                var destinationsForDistance = null
                var distanceLimit = null
                var sources = null
                var linked = null
                var foundLink = null
                var linkedPartners = null
                var partners = null
                var sign = null
                var scale = null
                var layerScale = null
                var jswitch8 = _type
        var jcase8 = (jswitch8 == "ObjectSlicer::SliceObjectIntoPieces") ? 0 : (jswitch8 == "CreateByName") ? 1 : (jswitch8 == "TileMapTools::SnapOnTile" || jswitch8 == "TileMapTools::SetTileIdAtObject" || jswitch8 == "TileMapTools::RemoveTileAtObject") ? 2 : (jswitch8 == "RTSUnitSelection::RTSUnitSelection") ? 3 : (jswitch8 == "RoomBasedCameraMovement::ActiveRoomChanged") ? 4 : (jswitch8 == "RoomBasedCameraMovement::IsCameraMoving") ? 5 : (jswitch8 == "RoomBasedCameraMovement::IsCameraZooming") ? 6 : (jswitch8 == "RoomBasedCameraMovement::MoveCameraToActiveRoom") ? 7 : (jswitch8 == "Noise::Create") ? 8 : (jswitch8 == "Noise::SetSeed") ? 9 : (jswitch8 == "Noise::SetFrequency") ? 10 : (jswitch8 == "Noise::SetOctaves") ? 11 : (jswitch8 == "Noise::SetPersistence") ? 12 : (jswitch8 == "Noise::SetLacunarity") ? 13 : (jswitch8 == "Checkpoints::SaveCheckpoint" || jswitch8 == "Checkpoints::CheckpointExist" || jswitch8 == "Checkpoints::LoadCheckpoint") ? 14 : (jswitch8 == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject") ? 15 : (jswitch8 == "RectangularFloodFill::RectangularFloodFill") ? 16 : (jswitch8 == "ChatBubble::ChatBubble::DrawChatBubble" || jswitch8 == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag") ? 17 : (jswitch8 == "SpriteMasking::Mask") ? 18 : (jswitch8 == "SpriteMasking::MaskWithShapePainter") ? 19 : (jswitch8 == "CurvedMovement::CreatePathFromSvg") ? 20 : (jswitch8 == "CurvedMovement::ScalePath") ? 21 : (jswitch8 == "SetSceneVariableAsBoolean") ? 22 : (jswitch8 == "SceneVariableAsBoolean") ? 23 : (jswitch8 == "ToggleSceneVariableAsBoolean") ? 24 : (jswitch8 == "ToggleGlobalVariableAsBoolean") ? 25 : (jswitch8 == "PushNumber" || jswitch8 == "SceneVariablePushNumber") ? 26 : (jswitch8 == "GlobalVariablePushString" || jswitch8 == "PushString") ? 27 : (jswitch8 == "ArrayTools::AppendAll") ? 28 : (jswitch8 == "ArrayTools::ObjectShuffle") ? 29 : (jswitch8 == "ArrayTools::Shuffle" || jswitch8 == "ArrayTools::Sort") ? 30 : (jswitch8 == "VariableClearChildren" || jswitch8 == "ClearVariableChildren") ? 31 : (jswitch8 == "SceneVariableRemoveAt" || jswitch8 == "GlobalVariableRemoveAt") ? 32 : (jswitch8 == "SceneVariableChildCount") ? 33 : (jswitch8 == "RemoveVariableAt") ? 34 : (jswitch8 == "VariableRemoveChild") ? 35 : (jswitch8 == "VariableChildExists2") ? 36 : (jswitch8 == "VariableChildCount") ? 37 : (jswitch8 == "CompareArgumentAsNumber") ? 38 : (jswitch8 == "CopyVariableToArgument" || jswitch8 == "CopyVariableToArgument2") ? 39 : (jswitch8 == "CopyArgumentToVariable2") ? 40 : (jswitch8 == "SendAsyncRequest") ? 41 : (jswitch8 == "UnloadFile") ? 42 : (jswitch8 == "SpatialSound::SetSoundPosition") ? 43 : (jswitch8 == "SpatialSound::SetListenerPosition") ? 44 : (jswitch8 == "GlobalVariableAsBoolean") ? 45 : (jswitch8 == "SetGlobalVariableAsBoolean") ? 46 : (jswitch8 == "GlobalVolume") ? 47 : (jswitch8 == "Toolbar::SelectedTool") ? 48 : (jswitch8 == "Toolbar::SetTool") ? 49 : (jswitch8 == "Toolbar::UpdateToolSelection") ? 50 : (jswitch8 == "SetGlobalVolume" || jswitch8 == "ModGlobalVolume") ? 51 : (jswitch8 == "SetSoundChannelPitch" || jswitch8 == "SetSoundChannelVolume" || jswitch8 == "SetMusicChannelVolume" || jswitch8 == "ModVolumeMusicCanal" || jswitch8 == "ModPitchMusicChannel" || jswitch8 == "ModPlayingOffsetMusicChannel" || jswitch8 == "ModPlayingOffsetSoundChannel") ? 52 : (jswitch8 == "SoundChannelPlayingOffset" || jswitch8 == "MusicChannelPlayingOffset") ? 53 : (jswitch8 == "SoundChannelPitch") ? 54 : (jswitch8 == "StopSoundChannel") ? 55 : (jswitch8 == "StopMusicChannel") ? 56 : (jswitch8 == "UnloadAllAudio") ? 57 : (jswitch8 == "MusicPlaying") ? 58 : (jswitch8 == "MusicPaused") ? 59 : (jswitch8 == "SoundChannelVolume") ? 60 : (jswitch8 == "MusicChannelVolume" || jswitch8 == "MusicCanalVolume") ? 61 : (jswitch8 == "FileSystem::MakeDirectory" || jswitch8 == "FileSystem.MakeDirectory") ? 62 : (jswitch8 == "Screenshot::TakeScreenshot") ? 63 : (jswitch8 == "ShowLayer" || jswitch8 == "HideLayer") ? 64 : (jswitch8 == "LayerVisible") ? 65 : (jswitch8 == "SetWindowTitle") ? 66 : (jswitch8 == "SetAdaptGameResolutionAtRuntime") ? 67 : (jswitch8 == "SetGameResolutionResizeMode") ? 68 : (jswitch8 == "HideCursor" || jswitch8 == "CacheSouris") ? 69 : (jswitch8 == "ShowCursor" || jswitch8 == "MontreSouris") ? 70 : (jswitch8 == "IsMouseInsideCanvas") ? 71 : (jswitch8 == "CameraBorderLeft") ? 72 : (jswitch8 == "CameraBorderTop") ? 73 : (jswitch8 == "CameraBorderRight") ? 74 : (jswitch8 == "CameraBorderBottom") ? 75 : (jswitch8 == "CameraAngle") ? 76 : (jswitch8 == "SetCameraAngle" || jswitch8 == "RotateCamera") ? 77 : (jswitch8 == "SetGameResolutionSize") ? 78 : (jswitch8 == "FollowObjectsWithCamera::FollowObjectsWithCamera" || jswitch8 == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera") ? 79 : (jswitch8 == "CopyCameraSettings::CopyCameraSettings") ? 80 : (jswitch8 == "TravelToRandomPositions::TravelToRandomPositions") ? 81 : (jswitch8 == "Tween::TweenSceneVariableNumber3") ? 82 : (jswitch8 == "Tween::TweenCameraPosition") ? 83 : (jswitch8 == "ZoomCamera") ? 84 : (jswitch8 == "SetCameraCenterX") ? 85 : (jswitch8 == "SetCameraCenterY") ? 86 : (jswitch8 == "ClampCamera") ? 87 : (jswitch8 == "DragCameraWithPointer::DragCameraWithPointer") ? 88 : (jswitch8 == "PauseMusicChannel" || jswitch8 == "ResumeMusicChannel" || jswitch8 == "RePlaySoundCanal" || jswitch8 == "PauseSoundCanal" || jswitch8 == "FadeMusicVolume" || jswitch8 == "FadeSoundVolume") ? 89 : (jswitch8 == "MouseX" || jswitch8 == "CursorX") ? 90 : (jswitch8 == "MouseY" || jswitch8 == "SourisY") ? 91 : (jswitch8 == "SoundPaused") ? 92 : (jswitch8 == "SoundStopped") ? 93 : (jswitch8 == "SoundPlaying") ? 94 : (jswitch8 == "VarScene") ? 95 : (jswitch8 == "NumberVariable") ? 96 : (jswitch8 == "StringVariable") ? 97 : (jswitch8 == "SetStringVariable") ? 98 : (jswitch8 == "JSONToVariableStructure2" || jswitch8 == "JSONToGlobalVariableStructure") ? 99 : (jswitch8 == "ModVarGlobalTxt") ? 100 : (jswitch8 == "ModVarGlobal") ? 101 : (jswitch8 == "ModVarSceneTxt") ? 102 : (jswitch8 == "ModVarScene") ? 103 : (jswitch8 == "SetNumberVariable") ? 104 : (jswitch8 == "PinchGesture::IsPinching") ? 105 : (jswitch8 == "TouchX" || jswitch8 == "TouchY") ? 106 : (jswitch8 == "HasTouchEnded") ? 107 : (jswitch8 == "SystemInfo::HasTouchScreen") ? 108 : (jswitch8 == "SystemInfo::IsPreview") ? 109 : (jswitch8 == "AnyKeyReleased") ? 110 : (jswitch8 == "VoiceRecognition::StartListening") ? 111 : (jswitch8 == "VoiceRecognition::OnSuccess") ? 112 : (jswitch8 == "VoiceRecognition::OnError") ? 113 : (jswitch8 == "Gamepads::C_Any_Button_pressed") ? 114 : (jswitch8 == "Gamepads::C_Button_released") ? 115 : (jswitch8 == "SpriteMultitouchJoystick::StickForce" || jswitch8 == "SpriteMultitouchJoystick::StickAngle") ? 116 : (jswitch8 == "Gamepads::StickForce") ? 117 : (jswitch8 == "Gamepads::IsButtonJustPressed") ? 118 : (jswitch8 == "Gamepads::C_any_button_released") ? 119 : (jswitch8 == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide") ? 120 : (jswitch8 == "Player::IsSteppingOnFloor") ? 121 : (jswitch8 == "MousePointerLock::RequestPointerLock") ? 122 : (jswitch8 == "MousePointerLock::ExitPointerLock") ? 123 : (jswitch8 == "MousePointerLock::isPointerActuallyLocked") ? 124 : (jswitch8 == "MousePointerLock::isPointerLockUnavailable") ? 125 : (jswitch8 == "MousePointerLock::isPointerLocked" || jswitch8 == "MousePointerLock::isEmulatingPointerLock") ? 126 : (jswitch8 == "MousePointerLock::IsMoving") ? 127 : (jswitch8 == "MousePointerLock::MovementX" || jswitch8 == "MousePointerLock::MovementY") ? 128 : (jswitch8 == "MousePointerLock::TouchSpeedFactor") ? 129 : (jswitch8 == "MousePointerLock::SetMovementX") ? 130 : (jswitch8 == "MousePointerLock::SetMovementY") ? 131 : (jswitch8 == "MousePointerLock::SetTouchSpeedFactor") ? 132 : (jswitch8 == "CursorMovement::CursorIsMoving") ? 133 : (jswitch8 == "CursorMovement::CursorStayStill") ? 134 : (jswitch8 == "Gamepads::C_Controller_X_is_connected") ? 135 : (jswitch8 == "Gamepads::C_Controller_type") ? 136 : (jswitch8 == "Gamepads::C_Axis_pushed" || jswitch8 == "SpriteMultitouchJoystick::IsDirectionPushed4Way") ? 137 : (jswitch8 == "Gamepads::C_Button_pressed") ? 138 : (jswitch8 == "SpriteMultitouchJoystick::IsButtonPressed") ? 139 : (jswitch8 == "BackButton::onBackButtonPressed") ? 140 : (jswitch8 == "KeyFromTextPressed" || jswitch8 == "KeyPressed") ? 141 : (jswitch8 == "DeviceVibration::StartVibration") ? 142 : (jswitch8 == "DeviceVibration::StartVibrationPattern") ? 143 : (jswitch8 == "SaveState::SetVariableSaveConfiguration") ? 144 : (jswitch8 == "SaveState::SaveJustSucceeded" || jswitch8 == "SaveState::SaveJustFailed" || jswitch8 == "SaveState::LoadJustSucceeded" || jswitch8 == "SaveState::LoadJustFailed") ? 145 : (jswitch8 == "SaveState::TimeSinceLastSave" || jswitch8 == "SaveState::TimeSinceLastLoad") ? 146 : (jswitch8 == "DeviceSensors::ActivateOrientationListener") ? 147 : (jswitch8 == "DeviceSensors::DeactivateOrientationListener") ? 148 : (jswitch8 == "DeviceSensors::OrientationSensorActive") ? 149 : (jswitch8 == "DeviceVibration::StopVibration") ? 150 : (jswitch8 == "ResetTimer") ? 151 : (jswitch8 == "NoCollisionPoint" || jswitch8 == "AnyCollisionPoint") ? 152 : (jswitch8 == "NoCursorOnVisibleObject" || jswitch8 == "NoCursorOnObject" || jswitch8 == "CursorOnAny") ? 153 : (jswitch8 == "NoJoystickPressed" || jswitch8 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed") ? 154 : (jswitch8 == "MouseButtonFromTextPressed" || jswitch8 == "SourisBouton" || jswitch8 == "MouseButtonPressed") ? 155 : (jswitch8 == "SwipeGesture::EnableSwipeDetection") ? 156 : (jswitch8 == "SwipeGesture::SetLayer") ? 157 : (jswitch8 == "SwipeGesture::DrawSwipe") ? 158 : (jswitch8 == "SwipeGesture::IsSwipeInProgress") ? 159 : (jswitch8 == "SwipeGesture::HasSwipeJustEnded") ? 160 : (jswitch8 == "SwipeGesture::SwipeDirection_4way") ? 161 : (jswitch8 == "SwipeGesture::Distance" || jswitch8 == "SwipeGesture::Duration") ? 162 : (jswitch8 == "AnyKeyPressed") ? 163 : (jswitch8 == "NbObjet") ? 164 : (jswitch8 == "KeyReleased") ? 165 : (jswitch8 == "MouseButtonReleased") ? 166 : (jswitch8 == "Physics2::GravityY") ? 167 : (jswitch8 == "Physics2::PrismaticJointLimitsEnabled" || jswitch8 == "Physics2::PrismaticJointMotorEnabled" || jswitch8 == "Physics2::RevoluteJointLimitsEnabled" || jswitch8 == "Physics2::RevoluteJointMotorEnabled" || jswitch8 == "Physics2::WheelJointMotorEnabled") ? 168 : (jswitch8 == "Physics2::DistanceJointDampingRatio" || jswitch8 == "Physics2::DistanceJointFrequency" || jswitch8 == "Physics2::DistanceJointLength" || jswitch8 == "Physics2::EnablePrismaticJointLimits" || jswitch8 == "Physics2::EnablePrismaticJointMotor" || jswitch8 == "Physics2::EnableRevoluteJointMotor" || jswitch8 == "Physics2::EnableWheelJointMotor" || jswitch8 == "Physics2::FrictionJointMaxForce" || jswitch8 == "Physics2::FrictionJointMaxTorque" || jswitch8 == "Physics2::GearJointRatio" || jswitch8 == "Physics2::MotorJointAngularOffset" || jswitch8 == "Physics2::MotorJointCorrectionFactor" || jswitch8 == "Physics2::MotorJointMaxForce" || jswitch8 == "Physics2::MotorJointMaxTorque" || jswitch8 == "Physics2::MotorJointOffset" || jswitch8 == "Physics2::MouseJointDampingRatio" || jswitch8 == "Physics2::MouseJointFrequency" || jswitch8 == "Physics2::MouseJointMaxForce" || jswitch8 == "Physics2::PrismaticJointLimits" || jswitch8 == "Physics2::PrismaticJointMaxMotorForce" || jswitch8 == "Physics2::PrismaticJointMotorSpeed" || jswitch8 == "Physics2::RevoluteJointLimits" || jswitch8 == "Physics2::RevoluteJointMaxMotorTorque" || jswitch8 == "Physics2::RopeJointMaxLength" || jswitch8 == "Physics2::WeldJointDampingRatio" || jswitch8 == "Physics2::WeldJointFrequency" || jswitch8 == "Physics2::WheelJointDampingRatio" || jswitch8 == "Physics2::WheelJointFrequency" || jswitch8 == "Physics2::RevoluteJointMotorSpeed" || jswitch8 == "Physics2::EnableRevoluteJointLimits" || jswitch8 == "Physics2::WheelJointMaxMotorTorque" || jswitch8 == "Physics2::WheelJointMotorSpeed") ? 169 : (jswitch8 == "Physics2::Gravity") ? 170 : (jswitch8 == "Physics2::TimeScale") ? 171 : (jswitch8 == "Physics2::JointReactionForce") ? 172 : (jswitch8 == "Physics2::MouseJointTarget") ? 173 : (jswitch8 == "Physics2::Remove joint") ? 174 : (jswitch8 == "HasAnyTouchOrMouseStarted" || jswitch8 == "HasAnyTouchStarted") ? 175 : (jswitch8 == "KeyFromTextJustPressed") ? 176 : (jswitch8 == "SetBooleanVariable") ? 177 : (jswitch8 == "BooleanVariable") ? 178 : (jswitch8 == "VarGlobalTxt") ? 179 : (jswitch8 == "BuiltinCommonInstructions::CompareStrings") ? 180 : (jswitch8 == "TimerPaused") ? 181 : (jswitch8 == "PauseTimer") ? 182 : (jswitch8 == "UnPauseTimer") ? 183 : (jswitch8 == "RepeatEveryXSeconds::Repeat") ? 184 : (jswitch8 == "Timer") ? 185 : (jswitch8 == "KeyFromTextReleased") ? 186 : (jswitch8 == "CompareTimer") ? 187 : (jswitch8 == "Inventories::HasItem") ? 188 : (jswitch8 == "Inventories::AddItem" || jswitch8 == "Inventories::RemoveItem") ? 189 : (jswitch8 == "Sticker::IsStuck" || jswitch8 == "Sticker::Sticker::IsStuck") ? 190 : (jswitch8 == "Distance") ? 191 : (jswitch8 == "LinkTools::LinkPathFinding::MoveTo" || jswitch8 == "LinkTools::LinkPathFinding::ForgetPath" || jswitch8 == "LinkTools::LinkPathFinding::HasReachedNode" || jswitch8 == "LinkTools::LinkPathFinding::HasReachedDestination" || jswitch8 == "LinkTools::LinkPathFinding::IsMoving") ? 192 : (jswitch8 == "LinkTools::CanReach") ? 193 : (jswitch8 == "LinkTools::CanReachWithMaxWeight" || jswitch8 == "LinkTools::CanReachWithMaxLength") ? 194 : (jswitch8 == "Isometry::SnapObjectToIsometricVirtualGrid") ? 195 : (jswitch8 == "LinkTools::LinkIsometricRectangularNeighbors") ? 196 : (jswitch8 == "MinesweeperFunctions::CalculateGridNeighbors") ? 197 : (jswitch8 == "LinkTools::LinkHexagonalNeighbors") ? 198 : (jswitch8 == "LinkedObjects::PickObjectsLinkedTo") ? 199 : (jswitch8 == "LinkedObjects::RemoveLinkBetween") ? 200 : (jswitch8 == "LinkedObjects::RemoveAllLinksOf") ? 201 : (jswitch8 == "RectangleMovement::MoveToNearestCorner" || jswitch8 == "RectangleMovement::MoveAlongBorderOfObject") ? 202 : (jswitch8 == "LinkedObjects::LinkObjects") ? 203 : (jswitch8 == "CharacterMovement::ChooseAnimationDirection") ? 204 : (jswitch8 == "PickRandomInstance" || jswitch8 == "AjoutHasard") ? 205 : (jswitch8 == "ObjectStack::Contains" || jswitch8 == "ObjectStack::ContainsAt" || jswitch8 == "ObjectStack::HasOnTop" || jswitch8 == "ObjectStack::ContainsBetween") ? 206 : (jswitch8 == "SnapToGrid::SnapObjectToVirtualGrid") ? 207 : (jswitch8 == "AjoutObjConcern" || jswitch8 == "PickAllInstances") ? 208 : (jswitch8 == "Raycaster3D::RaycastFromCameraCenter") ? 209 : (jswitch8 == "SceneInstancesCount") ? 210 : (jswitch8 == "BuiltinCommonInstructions::CompareNumbers" || jswitch8 == "Egal") ? 211 : (jswitch8 == "RenderToSprite::RenderObject") ? 212 : (jswitch8 == "AllBinaryProject::Show") ? 213 : (jswitch8 == "RenderToSprite::RenderScene") ? 214 : (jswitch8 == "FixCamera") ? 215 : (jswitch8 == "CentreCamera" || jswitch8 == "CenterCameraOnObject") ? 216 : (jswitch8 == "SceneJustResumed") ? 217 : (jswitch8 == "WithThreeJS::Rotate3DCameraLikeHead") ? 218 : (jswitch8 == "ChangeTimeScale") ? 219 : (jswitch8 == "ChangeLayerTimeScale") ? 220 : (jswitch8 == "TimeScale") ? 221 : (jswitch8 == "CameraCenterX") ? 222 : (jswitch8 == "CameraCenterY") ? 223 : (jswitch8 == "LayerTimeScale") ? 224 : 225
        while (true) {
            if (jcase8 <= 0) {
                return this.sliceObjects(picked)
            }
            if (jcase8 <= 1) {
                if (true) {
                    var requested = this.s(2)
                    if (!_namedObjects.containsKey(requested)) {
                        return false
                    }
                    var created = _namedObjects.get(requested).create(this.state, JR.d2i(this.n(3)), JR.d2i(this.n(4)), this.s(5))
                    this.pick(picked, created)
                    return true
                }
            }
            if (jcase8 <= 2) {
                return this.gridCell()
            }
            if (jcase8 <= 3) {
                if (true) {
                    if ((_selectionBoxes.count == 0)) {
                        return false
                    }
                    var boxes = _selectionBoxes[0]
                    if ((boxes.instances.size() == 0)) {
                        boxes.create(this.state, 0, 0, this.s(3))
                    }
                    var painter = boxes.instances.get(0)
                    painter.gdObject.zOrder = JR.d2i(this.n(4))
                    painter.setPosition(painter.getXP(), painter.getYP(), painter.gdObject.zOrder)
                    this.state.updateDepth(painter)
                    this.collect(this.p(1), this.selection)
                    this.state.unitSelection.update(this.state, this.selection, painter, this.util.MouseX(), this.util.MouseY(), this.p(7), this.p(5), this.p(6), _boxColor)
                    return true
                }
            }
            if (jcase8 <= 4) {
                return (_inverted != this.state.roomCamera.changed)
            }
            if (jcase8 <= 5) {
                return (_inverted != this.state.roomCamera.moving)
            }
            if (jcase8 <= 6) {
                return (_inverted != this.state.roomCamera.zooming)
            }
            if (jcase8 <= 7) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    var triggers = ArrayList.new()
                    this.collect(this.p(2), triggers)
                    if (triggers.isEmpty()) {
                        return false
                    }
                    this.state.roomCamera.follow(this.state, this.selection, triggers.get(0).gdObject, this.s(3), this.n(4), this.n(5), this.n(6), this.n(7), this.util.SceneWindowWidth(), this.util.SceneWindowHeight())
                    return true
                }
            }
            if (jcase8 <= 8) {
                this.state.noiseFrequencies.putIfAbsent(this.s(1), 1.0)
                return true
            }
            if (jcase8 <= 9) {
                this.state.noise.setSeed(JR.d2i(this.n(1)))
                return true
            }
            if (jcase8 <= 10) {
                this.state.noiseFrequencies.put(this.s(2), this.n(1))
                return true
            }
            if (jcase8 <= 11) {
                this.state.noiseOctaves.put(this.s(2), (1).max(JR.d2i(this.n(1))))
                return true
            }
            if (jcase8 <= 12) {
                this.state.noisePersistence.put(this.s(2), this.n(1))
                return true
            }
            if (jcase8 <= 13) {
                this.state.noiseLacunarity.put(this.s(2), this.n(1))
                return true
            }
            if (jcase8 <= 14) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    var save = _type.endsWith("::SaveCheckpoint")
                    var exists = _type.endsWith("::CheckpointExist")
                    if (this.selection.isEmpty()) {
                        return (exists && _inverted)
                    }
                    var key = this.s((save ? 4 : (exists ? 2 : 3)))
                    var horizontal = "__Checkpoints.Position.X" + JR.str(key)
                    var vertical = "__Checkpoints.Position.Y" + JR.str(key)
                    if (save) {
                        var x = this.n(2)
                        var y = this.n(3)
                        var selectedOwner = false
                        for (candidate in JR.iterable(this.context)) {
                            if (this.selection.contains(candidate)) {
                                selectedOwner = true
                                break
                            }
                        }
                        for (owner in JR.iterable(this.selection)) {
                            if ((selectedOwner && (owner != this.sourceLayer(this.selection)))) {
                                continue
                            }
                            this.variables.set(owner.gdObject, horizontal, x)
                            this.variables.set(owner.gdObject, vertical, y)
                        }
                        return true
                    }
                    var owner = this.sourceLayer(this.selection).gdObject
                    var present = (this.variables.has(owner, horizontal) && this.variables.has(owner, vertical))
                    if (exists) {
                        return (_inverted != present)
                    }
                    if ((!present && ((JR.equalsIgnoreCase("yes", this.p(4)) || JR.equalsIgnoreCase("true", this.p(4)))))) {
                        return true
                    }
                    var x = (present ? JR.d2i(this.numericVariable(owner, horizontal)) : 0)
                    var y = (present ? JR.d2i(this.numericVariable(owner, vertical)) : 0)
                    var targets = ArrayList.new()
                    this.collect(this.p(2), targets)
                    for (target in JR.iterable(targets)) {
                        target.setPosition(x, y, target.getZP())
                        target.updateGDObject(0)
                    }
                    return true
                }
            }
            if (jcase8 <= 15) {
                if (true) {
                    var copies = _namedObjects.get(this.p(1))
                    if ((copies == null)) {
                        return false
                    }
                    copies.createGrid(this.state, JR.d2i(this.n(2)), JR.d2i(this.n(3)), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8), this.s(9), JR.d2i(this.n(10)))
                    return true
                }
            }
            if (jcase8 <= 16) {
                if (true) {
                    if ((_floodTiles.count == 0)) {
                        return false
                    }
                    this.collect(this.p(1), this.selection)
                    for (rectangle in JR.iterable(this.selection)) {
                        _floodTiles[0].fill(this.state, rectangle.gdObject, this.n(3), this.n(4), this.s(5), JR.d2i(this.n(6)))
                    }
                    return true
                }
            }
            if (jcase8 <= 17) {
                this.collect(name, this.selection)
                if ((this.selection.isEmpty() || (_bubble == GDChatBubble.NONE))) {
                    return false
                }
                _bubble.update(JR.d2i(this.n(2)), JR.d2i(this.n(3)), this.bubbleString(0), this.bubbleString(1))
                return true
            }
            if (jcase8 <= 18) {
                masks = ArrayList.new()
                this.collect(this.p(2), masks)
                if (masks.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)
                for (masked in JR.iterable(this.selection)) {
                    masked.clipToSprite(masks.get(0), _maskAnchorX, _maskAnchorY)
                }
                return !this.selection.isEmpty()
            }
            if (jcase8 <= 19) {
                painters = ArrayList.new()
                this.collect(this.p(2), painters)
                if (painters.isEmpty()) {
                    return false
                }
                this.collect(this.p(1), this.selection)
                for (masked in JR.iterable(this.selection)) {
                    masked.fieldMask = painters.get(0).field
                }
                return !this.selection.isEmpty()
            }
            if (jcase8 <= 20) {
                this.state.curves.create(this.s(1), this.s(2))
                return true
            }
            if (jcase8 <= 21) {
                this.state.curves.scale(this.s(1), this.n(2), this.n(3))
                return true
            }
            if (jcase8 <= 22) {
                beforeFlag = (this.variables.has(this.scene, name) ? this.variables.get(this.scene, name) : null)
                sceneFlag = this.flag(((beforeFlag is Num) ? (JR.doubleValue((beforeFlag)) != 0) : JR.objectEquals(true, beforeFlag)))
                if ((beforeFlag is Num)) {
                    this.variables.set(this.scene, name, (sceneFlag ? 1 : 0))
                } else {
                    this.variables.set(this.scene, name, sceneFlag)
                }
                return true
            }
            if (jcase8 <= 23) {
                flagValue = this.variables.get(this.scene, name)
                actualFlag = ((flagValue is Num) ? (JR.doubleValue((flagValue)) != 0) : JR.objectEquals(true, flagValue))
                return (_inverted != ((actualFlag == (this.p(1) == "true"))))
            }
            if (jcase8 <= 24) {
                this.toggle(this.scene, name)
                return true
            }
            if (jcase8 <= 25) {
                this.toggle(this.game, name)
                return true
            }
            if (jcase8 <= 26) {
                this.variables.resize((JR.objectEquals(_type, "PushNumber") ? this.owner(name) : this.scene), name, 0, this.n(1), true)
                return true
            }
            if (jcase8 <= 27) {
                this.variables.pushString((JR.objectEquals(_type, "GlobalVariablePushString") ? this.game : this.owner(name)), name, this.s(1))
                return true
            }
            if (jcase8 <= 28) {
                this.variables.appendAll(this.scene, this.p(1), this.p(2))
                return true
            }
            if (jcase8 <= 29) {
                this.collect(this.p(1), this.selection)
                for (targetLayer in JR.iterable(this.selection)) {
                    this.variables.reorder(targetLayer.gdObject, this.p(2), true)
                }
                return true
            }
            if (jcase8 <= 30) {
                this.variables.reorder(this.scene, this.p(1), JR.objectEquals(_type, "ArrayTools::Shuffle"))
                return true
            }
            if (jcase8 <= 31) {
                owner = this.owner(name)
                children = this.variables.get(owner, name)
                if ((children is List)) {
                    this.variables.set(owner, name, JR.listOf(0, Fn.new { List.filled(0, null) }))
                } else if (((children != null) && JR.className(children).isArray())) {
                    this.variables.set(owner, name, Array.newInstance(JR.className(children).getComponentType(), 0))
                } else if ((children is HashMap)) {
                    (children).clear()
                }
                return true
            }
            if (jcase8 <= 32) {
                this.variables.removeAt((JR.objectEquals(_type, "GlobalVariableRemoveAt") ? this.game : this.scene), name, JR.d2i(this.n(1)))
                return true
            }
            if (jcase8 <= 33) {
                return (_inverted != this.matches(this.variables.count(this.scene, name), 1))
            }
            if (jcase8 <= 34) {
                this.variables.resize(this.owner(name), name, JR.d2i(this.n(1)), 0, false)
                return true
            }
            if (jcase8 <= 35) {
                this.variables.removeChild(this.owner(name), name, this.s(1))
                return true
            }
            if (jcase8 <= 36) {
                return (_inverted != this.variables.has(this.owner(name), JR.str(JR.str(name) + ".") + JR.str(this.s(1))))
            }
            if (jcase8 <= 37) {
                return (_inverted != this.matches(this.variables.count(this.owner(name), name), 1))
            }
            if (jcase8 <= 38) {
                return (_inverted != this.matches(this.number(GDInstructionOperands.unquote(name)), 1))
            }
            if (jcase8 <= 39) {
                return this.copyToArgument(name, this.structurePath(this.p(1)))
            }
            if (jcase8 <= 40) {
                key = GDInstructionOperands.unquote(name)
                if (!this.arguments.containsKey(key)) {
                    return false
                }
                destination = this.structurePath(this.p(1))
                this.variables.set(this.owner(destination), destination, GDInstruction.copyValue(this.arguments.get(key)))
                return true
            }
            if (jcase8 <= 41) {
                this.state.request(this.s(0), this.s(1), this.s(2), this.s(3), this.p(4), this.p(5), List.filled(0, null))
                return true
            }
            if (jcase8 <= 42) {
                this.state.unloadStorage(this.s(0))
                return true
            }
            if (jcase8 <= 43) {
                this.game.positionSound(JR.d2i(this.n(1)), this.n(2), this.n(3), this.n(4))
                return true
            }
            if (jcase8 <= 44) {
                this.game.moveListener(this.n(0), this.n(1), this.n(2))
                return true
            }
            if (jcase8 <= 45) {
                globalFlag = this.variables.get(this.game, name)
                activeFlag = ((globalFlag is Num) ? (JR.doubleValue((globalFlag)) != 0) : JR.objectEquals(true, globalFlag))
                return (_inverted != ((activeFlag == (this.p(1) == "true"))))
            }
            if (jcase8 <= 46) {
                this.variables.set(this.game, name, (this.p(1) == "true"))
                return true
            }
            if (jcase8 <= 47) {
                return (_inverted != this.matches(this.game.masterVolume(), 1))
            }
            if (jcase8 <= 48) {
                return (_inverted != GDInstructionOperands.compare(JR.compareTo(this.state.selectedTool, this.s(2)), this.p(1), 0))
            }
            if (jcase8 <= 49) {
                this.state.selectedTool = this.s(2)
                this.collect(this.p(1), this.selection)
                for (button in JR.iterable(this.selection)) {
                    this.state.setSwitch(button, JR.objectEquals(this.state.selectedTool, this.variables.get(button.gdObject, "BuildingName")))
                }
                return true
            }
            if (jcase8 <= 50) {
                this.collect(this.p(1), this.selection)
                for (button in JR.iterable(this.selection)) {
                    if (this.state.justSwitched(button, true)) {
                        for (otherButton in JR.iterable(this.selection)) {
                            if ((otherButton != button)) {
                                this.state.setSwitch(otherButton, false)
                            }
                        }
                        break
                    }
                }
                this.state.selectedTool = "None"
                for (button in JR.iterable(this.selection)) {
                    if (this.state.checked(button)) {
                        this.state.selectedTool = JR.str(this.variables.get(button.gdObject, "BuildingName"))
                        break
                    }
                }
                return true
            }
            if (jcase8 <= 51) {
                this.game.setMasterVolume(this.adjusted(this.game.masterVolume(), 1))
                return true
            }
            if (jcase8 <= 52) {
                return this.adjustAudioChannel()
            }
            if (jcase8 <= 53) {
                playback = ((JR.objectEquals("SoundChannelPlayingOffset", _type) ? this.game.soundChannels : this.game.musicChannels)).get(JR.d2i(this.n(1)))
                return (_inverted != this.matches(((playback == null) ? 0 : (playback.player.getMediaTime() / 1000000.0)), 2))
            }
            if (jcase8 <= 54) {
                return (_inverted != this.matches(GDGlobals.pitch(this.game.soundChannels.get(JR.d2i(this.n(1)))), 2))
            }
            if (jcase8 <= 55) {
                this.game.stopSoundChannel(JR.d2i(this.n(1)))
                return true
            }
            if (jcase8 <= 56) {
                this.game.stopMusicChannel(JR.d2i(this.n(1)))
                return true
            }
            if (jcase8 <= 57) {
                this.game.unloadAllAudio(_channels)
                return true
            }
            if (jcase8 <= 58) {
                return (_inverted != this.game.musicPlaying(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 59) {
                return (_inverted != this.game.musicPaused(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 60) {
                if (true) {
                    var channel = this.game.soundChannels.get(JR.d2i(this.n(1)))
                    return (_inverted != this.matches(((channel == null) ? 0 : (channel.volume + channel.volumeFraction)), 2))
                }
            }
            if (jcase8 <= 61) {
                music = this.game.musicChannels.get(JR.d2i(this.n(1)))
                return (_inverted != this.matches(((music == null) ? 0 : (music.volume + music.volumeFraction)), 2))
            }
            if (jcase8 <= 62) {
                if (true) {
                    var created = GDDirectories.getInstance().makeDirectory(this.s(0))
                    if (!this.p(1).isEmpty) {
                        this.variables.set(this.scene, this.p(1), (created ? GDDirectories.OK : GDDirectories.ERROR))
                    }
                    return created
                }
            }
            if (jcase8 <= 63) {
                GDScreenshot.getInstance().save(this.s(1))
                return true
            }
            if (jcase8 <= 64) {
                this.state.setLayerVisible(this.s(1), JR.objectEquals(_type, "ShowLayer"))
                return true
            }
            if (jcase8 <= 65) {
                return (_inverted != this.state.layerVisible(this.s(1)))
            }
            if (jcase8 <= 66) {
                ABToGBUtil.getInstance().abCanvas.setTitle(this.s(1))
                return true
            }
            if (jcase8 <= 67) {
                this.util.setAdaptResolution(((JR.objectEquals("yes", this.p(1)) || JR.objectEquals("oui", this.p(1))) || (this.p(1) == "true")), ((_parameters.count >= 4) ? JR.d2i(this.n(2)) : 0), ((_parameters.count >= 4) ? JR.d2i(this.n(3)) : 0))
                return true
            }
            if (jcase8 <= 68) {
                this.util.setResizeMode(this.s(1))
                return true
            }
            if (jcase8 <= 69) {
                GDPointer.getInstance().setVisible(false)
                return true
            }
            if (jcase8 <= 70) {
                GDPointer.getInstance().setVisible(true)
                return true
            }
            if (jcase8 <= 71) {
                return (_inverted != this.util.mouseInsideCanvas())
            }
            if (jcase8 <= 72) {
                return (_inverted != this.matches(this.state.cameraLeft(this.s(1)), 3))
            }
            if (jcase8 <= 73) {
                return (_inverted != this.matches(this.state.cameraTop(this.s(1)), 3))
            }
            if (jcase8 <= 74) {
                return (_inverted != this.matches(JR.i32(this.state.cameraLeft(this.s(1)) + this.util.SceneWindowWidth()), 3))
            }
            if (jcase8 <= 75) {
                return (_inverted != this.matches(JR.i32(this.state.cameraTop(this.s(1)) + this.util.SceneWindowHeight()), 3))
            }
            if (jcase8 <= 76) {
                return (_inverted != this.matches(this.state.cameraAngles.getOrDefault(this.s(3), 0.0), 1))
            }
            if (jcase8 <= 77) {
                angleLayer = this.s(3)
                previousAngle = this.state.cameraAngles.getOrDefault(angleLayer, 0.0)
                angleValue = this.n(2)
                var jswitch9 = this.p(1)
                if (jswitch9 == "+") {
                        angleValue = (previousAngle + angleValue)
                        
                } else if (jswitch9 == "-") {
                        angleValue = (previousAngle - angleValue)
                        
                } else if (jswitch9 == "*") {
                        angleValue = (previousAngle * angleValue)
                        
                } else if (jswitch9 == "/") {
                        if ((angleValue == 0)) {
                            return false
                        }
                        angleValue = (previousAngle / angleValue)
                        
                } else if (jswitch9 == "=" || jswitch9 == "") {
                        
                } else {
                        Fiber.abort(JR.exception("IllegalArgumentException", "Camera rotation operator " + JR.str(this.p(1))))
                }
                this.state.cameraAngles.put(angleLayer, angleValue)
                return true
            }
            if (jcase8 <= 78) {
                this.util.setResolution(JR.d2i(this.n(1)), JR.d2i(this.n(2)))
                return true
            }
            if (jcase8 <= 79) {
                return this.followGroup()
            }
            if (jcase8 <= 80) {
                return this.copyView()
            }
            if (jcase8 <= 81) {
                return this.travel(index, picked)
            }
            if (jcase8 <= 82) {
                this.state.tweens.startSceneVariable(this.scene, this.variables, this.s(1), this.structurePath(this.p(2)), this.n(3), this.s(4), this.state.sceneTime(), JR.round((1000 * this.n(5))))
                return true
            }
            if (jcase8 <= 83) {
                this.state.tweens.startCamera(this.state, this.s(1), this.s(4), (this.n(2) - (this.util.SceneWindowWidth() / 2.0)), (this.n(3) - (this.util.SceneWindowHeight() / 2.0)), this.s(6), JR.round(this.n(5)))
                return true
            }
            if (jcase8 <= 84) {
                this.state.setCameraZoom(this.s(2), this.n(1))
                return true
            }
            if (jcase8 <= 85) {
                return this.moveCamera(true)
            }
            if (jcase8 <= 86) {
                return this.moveCamera(false)
            }
            if (jcase8 <= 87) {
                this.clampCamera()
                return true
            }
            if (jcase8 <= 88) {
                this.dragCamera()
                return true
            }
            if (jcase8 <= 89) {
                channel = JR.d2i(this.n(1))
                if ((channel >= 0)) {
                    this.state.channel(this.game, channel, _type, JR.d2i(this.n(2)), this.n(3))
                }
                return true
            }
            if (jcase8 <= 90) {
                return (_inverted != this.matches((this.util.MouseX() + this.state.cameraX.getOrDefault(this.s(3), 0)), 1))
            }
            if (jcase8 <= 91) {
                return (_inverted != this.matches((this.util.MouseY() + this.state.cameraY.getOrDefault(this.s(3), 0)), 1))
            }
            if (jcase8 <= 92) {
                return (_inverted != this.game.soundPaused(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 93) {
                return (_inverted != this.game.soundStopped(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 94) {
                soundIndex = JR.d2i(this.n(1))
                return (_inverted != ((!this.game.soundPaused(soundIndex) && !this.game.soundStopped(soundIndex))))
            }
            if (jcase8 <= 95) {
                if (name.contains("[")) {
                    var reference = this.structurePath(name)
                    var left = (this.variables.has(this.scene, reference) ? JR.doubleValue((this.variables.get(this.scene, reference))) : 0)
                    return (_inverted != this.matches(left, 1))
                }
            }
            if (jcase8 <= 96) {
                return (_inverted != this.matches(this.number(name), 1))
            }
            if (jcase8 <= 97) {
                stringField = (name.contains("].") ? this.structurePath(name) : name)
                stringOwner = this.owner(stringField)
                currentText = (this.variables.has(stringOwner, stringField) ? JR.objectString(this.variables.get(stringOwner, stringField)) : "")
                return (_inverted != GDInstructionOperands.compare(JR.compareTo(currentText, this.s(2)), this.p(1), 0))
            }
            if (jcase8 <= 98) {
                this.variables.set(this.owner(name), (name.contains("].") ? this.structurePath(name) : name), this.s(2))
                return true
            }
            if (jcase8 <= 99) {
                serialized = this.s(0)
                if (serialized.isEmpty) {
                    return false
                }
                parsed = JSONObject.new(serialized)
                destinationPath = this.p(1)
                destinationOwner = (JR.objectEquals(_type, "JSONToVariableStructure2") ? this.scene : this.game)
                if (this.variables.has(destinationOwner, destinationPath)) {
                    this.readStructure(this.variables.get(destinationOwner, destinationPath), parsed)
                } else {
                    this.variables.set(destinationOwner, destinationPath, this.jsonValue(parsed))
                }
                return true
            }
            if (jcase8 <= 100) {
                globalTextPath = this.structurePath(name)
                fieldDot = JR.indexOf(globalTextPath, ".".bytes[0])
                rootField = ((fieldDot > 0) ? JR.substring(globalTextPath, 0, fieldDot) : globalTextPath)
                if ((this.game.implicitStructureStrings.containsKey(globalTextPath) || !this.variables.has(this.game, rootField))) {
                    this.game.implicitStructureStrings.put(globalTextPath, this.s(2))
                    return true
                }
                this.variables.set(this.game, globalTextPath, this.s(2))
                return true
            }
            if (jcase8 <= 101) {
                this.variables.set(this.game, name, this.adjusted(this.numericVariable(this.game, name), 1))
                return true
            }
            if (jcase8 <= 102) {
                textPath = this.structurePath(name)
                textPrefix = ((JR.objectEquals("+", this.p(1)) && this.variables.has(this.scene, textPath)) ? JR.str(this.variables.get(this.scene, textPath)) : "")
                this.variables.set(this.scene, textPath, JR.str(textPrefix) + JR.str(this.s(2)))
                return true
            }
            if (jcase8 <= 103) {
                numericPath = this.structurePath(name)
                next = this.n(2)
                accumulate = (this.p(2).contains("TimeDelta(") && ((JR.objectEquals("+", this.p(1)) || JR.objectEquals("-", this.p(1)))))
                stored = ((JR.objectEquals("=", this.p(1)) || !this.variables.has(this.scene, numericPath)) ? 0 : JR.doubleValue((this.variables.get(this.scene, numericPath))))
                prior = (accumulate ? (stored + this.state.sceneFractions.getOrDefault(numericPath, 0.0)) : stored)
                result = 0.0
                var jswitch10 = this.p(1)
                if (jswitch10 == "+") {
                        result = (prior + next)
                        
                } else if (jswitch10 == "-") {
                        result = (prior - next)
                        
                } else if (jswitch10 == "*") {
                        result = (prior * next)
                        
                } else if (jswitch10 == "/") {
                        result = (prior / next)
                        
                } else {
                        result = next
                }
                this.variables.set(this.scene, numericPath, result)
                if ((this.p(2).contains(".DraggableSliderControl::") || (((JR.objectEquals("=", this.p(1)) && ((this.p(2).contains("/") || this.p(2).contains("ExtendedMath::")))) && (result != JR.rint(result)))))) {
                    this.state.sliderNumbers.put(numericPath, result)
                } else {
                    this.state.sliderNumbers.remove(numericPath)
                }
                if (accumulate) {
                    var written = JR.doubleValue((this.variables.get(this.scene, numericPath)))
                    this.state.sceneFractions.put(numericPath, (result - written))
                } else {
                    this.state.sceneFractions.remove(numericPath)
                }
                return true
            }
            if (jcase8 <= 104) {
                if ((name.contains("].") && (JR.indexOf(name, "[".bytes[0]) > 0))) {
                    var field = this.structurePath(name)
                    var root = this.owner(field)
                    var priorChildValue = (JR.objectEquals("=", this.p(1)) ? 0 : this.numericVariable(root, field))
                    this.variables.set(root, field, this.adjusted(priorChildValue, 1))
                    return true
                }
                if (((((name.contains(".") && !name.startsWith("this.")) && this.variables.has(this.owner(name), JR.substring(name, 0, JR.indexOf(name, ".".bytes[0]))))) || ((((JR.indexOf(name, "[".bytes[0]) > 0) && name.endsWith("]")) && this.variables.has(this.owner(name), JR.substring(name, 0, JR.indexOf(name, "[".bytes[0]))))))) {
                    var path = this.structurePath(name)
                    var variableOwner = this.owner(path)
                    var oldValue = (JR.objectEquals("=", this.p(1)) ? 0 : this.numericVariable(variableOwner, path))
                    this.variables.set(variableOwner, path, this.adjusted(oldValue, 1))
                    return true
                }
                if ((JR.objectEquals("=", this.p(1)) && this.variables.has(this.owner(name), name))) {
                    this.variables.set(this.owner(name), name, this.n(2))
                    return true
                }
                previous = this.state.eventNumbers.getOrDefault(name, 0.0)
                operand = this.n(2)
                var jswitch11 = this.p(1)
                if (jswitch11 == "+") {
                        this.state.eventNumbers.put(name, (previous + operand))
                        
                } else if (jswitch11 == "-") {
                        this.state.eventNumbers.put(name, (previous - operand))
                        
                } else if (jswitch11 == "*") {
                        this.state.eventNumbers.put(name, (previous * operand))
                        
                } else if (jswitch11 == "/") {
                        this.state.eventNumbers.put(name, (previous / operand))
                        
                } else {
                        this.state.eventNumbers.put(name, operand)
                }
                return true
            }
            if (jcase8 <= 105) {
                return (_inverted != this.state.pinching())
            }
            if (jcase8 <= 106) {
                horizontal = JR.objectEquals(_type, "TouchX")
                return (_inverted != this.matches(JR.i32(this.state.touchCoordinate(JR.d2i(this.n(1)), horizontal) + ((horizontal ? this.state.cameraLeft(this.s(4)) : this.state.cameraTop(this.s(4))))), 2))
            }
            if (jcase8 <= 107) {
                return (_inverted != this.state.ended(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 108) {
                touchScreenFactory = TouchScreenFactory.getInstance()
                return (_inverted != ((touchScreenFactory.isTouch() && ((!GDConfig.getInstance().isFingerControls() || (touchScreenFactory.getTouchScreenType() != TouchScreenTypesFactory.getInstance().NOTOUCH))))))
            }
            if (jcase8 <= 109) {
                return _inverted
            }
            if (jcase8 <= 110) {
                return (_inverted != this.state.anyKeyReleased())
            }
            if (jcase8 <= 111) {
                this.state.voiceRecognition.listen(this.s(1))
                return true
            }
            if (jcase8 <= 112) {
                return (_inverted != this.state.voiceRecognition.success())
            }
            if (jcase8 <= 113) {
                return (_inverted != this.state.voiceRecognition.failed())
            }
            if (jcase8 <= 114) {
                return (_inverted != this.state.buttonHeld(JR.d2i(this.n(1)), ""))
            }
            if (jcase8 <= 115) {
                return (_inverted != this.state.buttonReleased(JR.d2i(this.n(1)), this.s(2)))
            }
            if (jcase8 <= 116) {
                return (_inverted != GDInstructionOperands.compare(this.state.touchStick(JR.d2i(this.n(3)), this.s(4), _type.endsWith("StickAngle")), this.p(1), this.n(2)))
            }
            if (jcase8 <= 117) {
                return (_inverted != GDInstructionOperands.compare(this.state.stick(JR.d2i(this.n(3)), this.s(4), false), this.p(1), this.n(2)))
            }
            if (jcase8 <= 118) {
                return (_inverted != this.state.gamepadJustPressed(JR.d2i(this.n(1)), this.s(2)))
            }
            if (jcase8 <= 119) {
                return (_inverted != this.state.anyGamepadButtonReleased(JR.d2i(this.n(1))))
            }
            if (jcase8 <= 120) {
                return (_inverted != this.state.touchBeganOnSide(JR.equalsIgnoreCase("Left", this.s(2)), this.util.SceneWindowWidth()))
            }
            if (jcase8 <= 121) {
                if (true) {
                    var end = JR.i32(_parameters.count - 1)
                    var animationIndex = JR.parseInt(this.p(end), 10)
                    this.collect(this.p(1), this.selection)
                    for (player in JR.iterable(this.selection)) {
                        if ((!this.state.platforms.grounded(player) || !JR.objectEquals(this.p(animationIndex), player.gdObject.getAnimationFromIndex(player.gdObject.animation)))) {
                            continue
                        }
                        var frame = player.getIndexedAnimationInterface().getFrame()
                        if (true) {
                            var i = JR.i32(animationIndex + 1)
                            var jfirst = true
                            while (true) {
                                if (!jfirst) {
                                    i = JR.i32(i + 1)
                                }
                                jfirst = false
                                if (!((i < end))) break
                            if ((frame == JR.parseInt(this.p(i), 10))) {
                                return !_inverted
                            }
                            }
                        }
                    }
                    return _inverted
                }
            }
            if (jcase8 <= 122) {
                this.state.relativePointer.request(this.util.MouseX(), this.util.MouseY())
                return true
            }
            if (jcase8 <= 123) {
                this.state.relativePointer.exit()
                return true
            }
            if (jcase8 <= 124) {
                return _inverted
            }
            if (jcase8 <= 125) {
                return !_inverted
            }
            if (jcase8 <= 126) {
                return (_inverted != this.state.relativePointer.active())
            }
            if (jcase8 <= 127) {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                return (_inverted != (((this.state.relativePointer.dx != 0) || (this.state.relativePointer.dy != 0))))
            }
            if (jcase8 <= 128) {
                this.state.relativePointer.hover(this.util.MouseX(), this.util.MouseY())
                return (_inverted != this.matches((_type.endsWith("MovementX") ? this.state.relativePointer.dx : this.state.relativePointer.dy), 1))
            }
            if (jcase8 <= 129) {
                return (_inverted != this.matches(this.state.relativePointer.touchSpeed, 1))
            }
            if (jcase8 <= 130) {
                this.state.relativePointer.dx = this.adjusted(this.state.relativePointer.dx, 1)
                return true
            }
            if (jcase8 <= 131) {
                this.state.relativePointer.dy = this.adjusted(this.state.relativePointer.dy, 1)
                return true
            }
            if (jcase8 <= 132) {
                this.state.relativePointer.touchSpeed = this.adjusted(this.state.relativePointer.touchSpeed, 1)
                return true
            }
            if (jcase8 <= 133) {
                return (_inverted != this.state.cursorMoving(this.util.MouseX(), this.util.MouseY()))
            }
            if (jcase8 <= 134) {
                return (_inverted != this.state.cursorStill(this.util.MouseX(), this.util.MouseY(), this.n(1)))
            }
            if (jcase8 <= 135) {
                return (_inverted != !this.state.gamepadType(JR.d2i(this.n(1))).isEmpty())
            }
            if (jcase8 <= 136) {
                if (true) {
                    var controllerPlayer = this.n(1)
                    var controllerType = this.s(2)
                    if (((((controllerPlayer < 1) || (controllerPlayer > 5)) || (controllerPlayer != JR.d2i(controllerPlayer))) || controllerType.isEmpty)) {
                        return _inverted
                    }
                    var controllerName = this.state.gamepadType(JR.d2i(controllerPlayer))
                    var length = JR.length(controllerType)
                    if (true) {
                        var offset = 0
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                offset = JR.i32(offset + 1)
                            }
                            jfirst = false
                            if (!((offset <= JR.i32(JR.length(controllerName) - length)))) break
                        if (JR.regionMatches(controllerName, true, offset, controllerType, 0, length)) {
                            return !_inverted
                        }
                        }
                    }
                    return _inverted
                }
            }
            if (jcase8 <= 137) {
                return (_inverted != this.state.held(this.s(3)))
            }
            if (jcase8 <= 138) {
                if ((this.state.gamepadCount() > 0)) {
                    return (_inverted != this.state.buttonHeld(JR.d2i(this.n(1)), this.s(2)))
                }
                return (_inverted != this.state.held(this.s(2)))
            }
            if (jcase8 <= 139) {
                return (_inverted != this.state.held(this.s(2)))
            }
            if (jcase8 <= 140) {
                return (_inverted != this.state.justPressed("Escape"))
            }
            if (jcase8 <= 141) {
                return (_inverted != this.state.held(this.s(1)))
            }
            if (jcase8 <= 142) {
                this.state.vibration.start(JR.d2i(this.n(0)))
                return true
            }
            if (jcase8 <= 143) {
                this.state.vibration.startPattern(this.s(0))
                return true
            }
            if (jcase8 <= 144) {
                this.state.saves.configure(this.p(1), (JR.equalsIgnoreCase("yes", this.p(2)) || (this.p(2) == "true")), this.s(3))
                return true
            }
            if (jcase8 <= 145) {
                return (_inverted != this.state.saves.completed(_type.startsWith("SaveState::Save"), _type.endsWith("Succeeded"), this.state.frameIndex()))
            }
            if (jcase8 <= 146) {
                return (_inverted != this.matches(this.state.saves.elapsed(_type.endsWith("Save"), this.state.sceneTime()), 1))
            }
            if (jcase8 <= 147) {
                this.state.listenForOrientation(true)
                return true
            }
            if (jcase8 <= 148) {
                this.state.listenForOrientation(false)
                return true
            }
            if (jcase8 <= 149) {
                return (_inverted != this.state.orientationActive())
            }
            if (jcase8 <= 150) {
                this.state.vibration.stop()
                return true
            }
            if (jcase8 <= 151) {
                this.state.resetTimer(this.s(1))
                return true
            }
            if (jcase8 <= 152) {
                if (true) {
                    var requireHit = JR.objectEquals(_type, "AnyCollisionPoint")
                    var pointX = this.n(1)
                    var pointY = this.n(2)
                    this.collect(name, this.selection)
                    for (candidate in JR.iterable(this.selection)) {
                        if ((!candidate.isDestroyed() && this.state.platforms.contains(candidate, JR.i32(JR.round((pointX + (_originX * (candidate.gdObject.scaleX).abs)))), JR.i32(JR.round((pointY + (_originY * (candidate.gdObject.scaleY).abs))))))) {
                            return (_inverted != requireHit)
                        }
                    }
                    return (_inverted == requireHit)
                }
            }
            if (jcase8 <= 153) {
                matchRequired = JR.objectEquals(_type, "CursorOnAny")
                visibleOnly = JR.objectEquals(_type, "NoCursorOnVisibleObject")
                this.collect(name, this.selection)
                for (candidate in JR.iterable(this.selection)) {
                    if ((visibleOnly && !candidate.isVisible())) {
                        continue
                    }
                    if ((!candidate.isDestroyed() && this.state.overPointer(candidate, this.util.MouseX(), this.util.MouseY()))) {
                        return (_inverted != matchRequired)
                    }
                }
                return (_inverted == matchRequired)
            }
            if (jcase8 <= 154) {
                this.collect(name, this.selection)
                joystickPressed = false
                for (joystick in JR.iterable(this.selection)) {
                    if (this.state.pressing(joystick)) {
                        joystickPressed = true
                        break
                    }
                }
                return (_inverted != ((JR.objectEquals("NoJoystickPressed", _type) ? !joystickPressed : joystickPressed)))
            }
            if (jcase8 <= 155) {
                return (_inverted != this.state.pointerDown(this.s(1)))
            }
            if (jcase8 <= 156) {
                this.state.swipe.enabled = (this.p(1) == "true")
                if (!this.state.swipe.enabled) {
                    this.state.swipe.active = false
                }
                return true
            }
            if (jcase8 <= 157) {
                this.state.swipe.layer = this.s(2)
                return true
            }
            if (jcase8 <= 158) {
                this.collect(this.p(1), this.selection)
                if (this.state.swipe.active) {
                    for (painter in JR.iterable(this.selection)) {
                        if ((painter.primitiveDrawing is GDPrimitiveDrawing)) {
                            var swipe = this.state.swipe
                            (painter.primitiveDrawing).draw(false, (swipe.x - painter.getXP()), (swipe.y - painter.getYP()), JR.i32(swipe.lastX - painter.getXP()), JR.i32(swipe.lastY - painter.getYP()), JR.d2i(this.n(2)))
                        }
                    }
                }
                return true
            }
            if (jcase8 <= 159) {
                return (_inverted != this.state.swipe.active)
            }
            if (jcase8 <= 160) {
                return (_inverted != ((this.state.frameIndex() == this.state.swipe.endFrame)))
            }
            if (jcase8 <= 161) {
                return (_inverted != this.state.swipe.direction(this.s(1)))
            }
            if (jcase8 <= 162) {
                return (_inverted != this.matches(this.state.swipe.value(_type, this.state.sceneTime()), 1))
            }
            if (jcase8 <= 163) {
                return (_inverted != this.state.anyKeyPressed())
            }
            if (jcase8 <= 164) {
                return (_inverted != this.matches(this.countInstances(name, (this.instanceFilters.count > 0)), 1))
            }
            if (jcase8 <= 165) {
                return (_inverted != this.state.justReleased(this.s(1)))
            }
            if (jcase8 <= 166) {
                return (_inverted != this.state.pointerReleased(this.s(1)))
            }
            if (jcase8 <= 167) {
                this.state.physics().changeGravityY(this)
                return true
            }
            if (jcase8 <= 168) {
                return (_inverted != ((this.state.physics().jointValue(JR.substring(_type, JR.length("Physics2::")), JR.d2i(this.n(2))) != 0)))
            }
            if (jcase8 <= 169) {
                this.state.physics().adjustJoint(_type, this)
                return true
            }
            if (jcase8 <= 170) {
                this.state.physics().gravity(this.n(2), this.n(3))
                return true
            }
            if (jcase8 <= 171) {
                this.state.physics().timeScale(this.n(2))
                return true
            }
            if (jcase8 <= 172) {
                return (_inverted != this.matches(this.state.physics().reactionForce(JR.d2i(this.n(2))), 3))
            }
            if (jcase8 <= 173) {
                this.state.physics().target(JR.d2i(this.n(2)), this.n(3), this.n(4))
                return true
            }
            if (jcase8 <= 174) {
                this.state.physics().remove(JR.d2i(this.n(2)))
                return true
            }
            if (jcase8 <= 175) {
                return (_inverted != this.state.touchStarted)
            }
            if (jcase8 <= 176) {
                return (_inverted != this.state.justPressed(this.s(1)))
            }
            if (jcase8 <= 177) {
                if (name.contains(".")) {
                    var booleanOwner = this.owner(name)
                    var current = (this.variables.has(booleanOwner, name) && JR.objectEquals(true, this.variables.get(booleanOwner, name)))
                    this.variables.set(booleanOwner, name, this.flag(current))
                    return true
                }
                this.state.eventNumbers.put(name, (this.flag((this.state.eventNumbers.getOrDefault(name, 0.0) != 0)) ? 1.0 : 0.0))
                return true
            }
            if (jcase8 <= 178) {
                if (name.contains(".")) {
                    var booleanOwner = this.owner(name)
                    var current = (this.variables.has(booleanOwner, name) && JR.objectEquals(true, this.variables.get(booleanOwner, name)))
                    return (_inverted != ((current == (this.p(1) == "true"))))
                }
                return (_inverted != ((((this.state.eventNumbers.getOrDefault(name, 0.0) != 0)) == (this.p(1) == "true"))))
            }
            if (jcase8 <= 179) {
                if (true) {
                    var variable = this.structurePath(name)
                    var value = (this.variables.has(this.game, variable) ? JR.str(this.variables.get(this.game, variable)) : this.game.implicitStructureStrings.getOrDefault(variable, ""))
                    return (_inverted != GDInstructionOperands.compare(JR.compareTo(value, this.s(2)), this.p(1), 0))
                }
            }
            if (jcase8 <= 180) {
                if ((name.endsWith(".ObjectName()") && this.state.hasPointerInput())) {
                    this.collect(JR.substring(name, 0, JR.i32(JR.length(name) - JR.length(".ObjectName()"))), this.selection)
                    for (candidate in JR.iterable(this.selection)) {
                        if ((((this.state.pressing(candidate) || this.state.clicked(candidate))) && GDInstructionOperands.compare(JR.compareTo(candidate.gdObject.name, this.s(2)), this.p(1), 0))) {
                            return !_inverted
                        }
                    }
                    return _inverted
                }
                return (_inverted != GDInstructionOperands.compare(JR.compareTo(this.s(0), this.s(2)), this.p(1), 0))
            }
            if (jcase8 <= 181) {
                return (_inverted != this.state.timerPaused(this.s(1)))
            }
            if (jcase8 <= 182) {
                this.state.pauseTimer(this.s(1), true)
                return true
            }
            if (jcase8 <= 183) {
                this.state.pauseTimer(this.s(1), false)
                return true
            }
            if (jcase8 <= 184) {
                return (_inverted != this.state.repeatEvery(this.s(1), this.n(2)))
            }
            if (jcase8 <= 185) {
                return (_inverted != ((this.state.timerSeconds(this.s(2)) >= this.n(1))))
            }
            if (jcase8 <= 186) {
                return (_inverted != this.state.justReleased(this.s(1)))
            }
            if (jcase8 <= 187) {
                return (_inverted != this.matches(this.state.timerSeconds(this.s(1)), 2))
            }
            if (jcase8 <= 188) {
                item = this.s(2)
                itemCount = JR.str(JR.str(JR.str("Inventories." + JR.str(this.s(1))) + ".") + JR.str(item)) + ".Count"
                return (_inverted != (((!item.isEmpty && this.variables.has(this.scene, itemCount)) && (JR.doubleValue((this.variables.get(this.scene, itemCount))) > 0))))
            }
            if (jcase8 <= 189) {
                return _behaviorExpressions.get(_type).processExtensionParams(["", this.s(1), this.s(2)], List.filled(3, 0), List.filled(3, 0), List.filled(3, 0.0))
            }
            if (jcase8 <= 190) {
                if (true) {
                    var first = (JR.objectEquals(_type, "Sticker::IsStuck") ? 1 : 0)
                    this.collect(this.p(first), this.selection)
                    var parents = ArrayList.new()
                    this.collect(this.p(JR.i32(first + 2)), parents)
                    if ((_resultNode >= 0)) {
                        var matches = this.state.picks(_resultNode)
                        matches.reset()
                        var found = false
                        for (child in JR.iterable(this.selection)) {
                            matches.consider(child)
                            var attached = false
                            for (parent in JR.iterable(parents)) {
                                if (this.state.attached(child, parent)) {
                                    attached = true
                                    break
                                }
                            }
                            if ((attached != _inverted)) {
                                matches.include(child)
                                found = true
                            }
                        }
                        return found
                    }
                    for (child in JR.iterable(this.selection)) {
                        for (parent in JR.iterable(parents)) {
                            if (this.state.attached(child, parent)) {
                                return !_inverted
                            }
                        }
                    }
                    return _inverted
                }
            }
            if (jcase8 <= 191) {
                if (_distanceTargets) {
                    return this.selectDistanceTargets()
                }
                if ((_resultNode >= 0)) {
                    return this.objects(name, index, picked)
                }
                this.collect(name, this.selection)
                destinationsForDistance = ArrayList.new()
                this.collect(this.p(1), destinationsForDistance)
                distanceLimit = this.n(2)
                for (from in JR.iterable(this.selection)) {
                    if (from.isDestroyed()) {
                        continue
                    }
                    for (to in JR.iterable(destinationsForDistance)) {
                        if (((from == to) || to.isDestroyed())) {
                            continue
                        }
                        var dx = JR.i32(to.gdObject.CenterX() - from.gdObject.CenterX())
                        var dy = JR.i32(to.gdObject.CenterY() - from.gdObject.CenterY())
                        if ((_inverted != (((((dx * dx) + (dy * dy))).sqrt < distanceLimit)))) {
                            this.pick(picked, from)
                            return true
                        }
                    }
                }
                return false
            }
            if (jcase8 <= 192) {
                return (_inverted != GDLinkedGrid.pathAction(this, JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2))))
            }
            if (jcase8 <= 193) {
                return this.canReach(picked)
            }
            if (jcase8 <= 194) {
                return (_inverted != GDLinkedGrid.reach(this, _resultNode, JR.objectEquals(_type, "LinkTools::CanReachWithMaxWeight")))
            }
            if (jcase8 <= 195) {
                return GDLinkedGrid.snap(this)
            }
            if (jcase8 <= 196) {
                return GDLinkedGrid.linkIsometric(this)
            }
            if (jcase8 <= 197) {
                return this.calculateGridNeighbors()
            }
            if (jcase8 <= 198) {
                return this.linkHexagonalNeighbors(picked)
            }
            if (jcase8 <= 199) {
                this.collect(this.p(1), this.selection)
                sources = ArrayList.new()
                this.collect(this.p(2), sources)
                if ((!sources.isEmpty() && (picked.count > 0))) {
                    var source = this.sourceLayer(sources)
                    sources.clear()
                    sources.add(source)
                }
                linked = this.state.picks(_resultNode)
                linked.reset()
                foundLink = false
                for (candidate in JR.iterable(this.selection)) {
                    linked.consider(candidate)
                    for (source in JR.iterable(sources)) {
                        if ((candidate.linkedGDGameLayerList.contains(source) || source.linkedGDGameLayerList.contains(candidate))) {
                            linked.include(candidate)
                            if (!foundLink) {
                                this.pick(picked, candidate)
                            }
                            foundLink = true
                            break
                        }
                    }
                }
                return (_inverted != foundLink)
            }
            if (jcase8 <= 200) {
                this.collect(this.p(1), this.selection)
                linkedPartners = ArrayList.new()
                this.collect(this.p(2), linkedPartners)
                for (source in JR.iterable(this.selection)) {
                    for (partner in JR.iterable(linkedPartners)) {
                        source.linkedGDGameLayerList.remove(partner)
                        partner.linkedGDGameLayerList.remove(source)
                    }
                }
                return true
            }
            if (jcase8 <= 201) {
                this.collect(this.p(1), this.selection)
                for (selectedOwner in JR.iterable(picked)) {
                    if (((selectedOwner != null) && this.selection.contains(selectedOwner))) {
                        this.selection.clear()
                        this.selection.add(selectedOwner)
                        break
                    }
                }
                for (linkedOwner in JR.iterable(this.selection)) {
                    GDInstruction.unlinkAll(linkedOwner)
                }
                return true
            }
            if (jcase8 <= 202) {
                return this.followRectangleBorder(picked)
            }
            if (jcase8 <= 203) {
                this.collect(this.p(1), this.selection)
                if ((_createdOrbitTarget && (this.selection.size() > 1))) {
                    this.selection.subList(0, JR.i32(this.selection.size() - 1)).clear()
                }
                partners = ArrayList.new()
                this.collect(this.p(2), partners)
                if (((this.instanceFilters.count > 0) && (picked.count == 1))) {
                    GDInstruction.restrictLinkSource(this.selection, picked[0])
                    GDInstruction.restrictLinkSource(partners, picked[0])
                }
                if (((this.nearestNode >= 0) && this.state.nearestByNode.containsKey(this.nearestNode))) {
                    var nearest = this.state.nearestByNode.get(this.nearestNode)
                    if (this.selection.contains(nearest)) {
                        this.selection.clear()
                        this.selection.add(nearest)
                    }
                    if (partners.contains(nearest)) {
                        partners.clear()
                        partners.add(nearest)
                    }
                }
                for (first in JR.iterable(this.selection)) {
                    for (second in JR.iterable(partners)) {
                        GDInstruction.link(first, second)
                    }
                }
                return true
            }
            if (jcase8 <= 204) {
                return this.objects(this.p(1), index, picked)
            }
            if (jcase8 <= 205) {
                return this.objects((this.p(1).isEmpty ? name : this.p(1)), index, picked)
            }
            if (jcase8 <= 206) {
                return this.objects(this.p(3), index, picked)
            }
            if (jcase8 <= 207) {
                return this.objects(this.p(1), index, picked)
            }
            if (jcase8 <= 208) {
                this.collect((this.p(1).isEmpty ? name : this.p(1)), this.selection)
                return !_inverted
            }
            if (jcase8 <= 209) {
                return (_inverted != this.castViewRay(picked))
            }
            if (jcase8 <= 210) {
                return (_inverted != this.matches(this.countInstances(this.p(1), false), 2))
            }
            if (jcase8 <= 211) {
                return (_inverted != this.matches(this.n(0), 1))
            }
            if (jcase8 <= 212) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return false
                    }
                    var sprites = ArrayList.new()
                    this.collect(this.p(2), sprites)
                    if (sprites.isEmpty()) {
                        return false
                    }
                    var target = (_createdOrbitTarget ? sprites.get(JR.i32(sprites.size() - 1)) : this.sourceLayer(sprites))
                    return this.state.renderStroke(this.sourceLayer(this.selection), target)
                }
            }
            if (jcase8 <= 213) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    var canvas = this.pickedViewLayer()
                    if ((canvas.renderView == GDRenderView.EMPTY)) {
                        canvas.renderView = GDRenderView.new()
                    }
                    canvas.renderView.showProject(this.s(2), JR.d2i(this.n(3)), JR.d2i(this.n(4)))
                    return true
                }
            }
            if (jcase8 <= 214) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    var target = this.pickedViewLayer()
                    if ((target.renderView == GDRenderView.EMPTY)) {
                        target.renderView = GDRenderView.new()
                    }
                    target.renderView.capture(this.state.layerManager, this.state.cameraLeft(""), this.state.cameraTop(""), this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), this.p(2))
                    return true
                }
            }
            if (jcase8 <= 215) {
                if (true) {
                    this.collect(this.p(1), this.selection)
                    if (this.selection.isEmpty()) {
                        return true
                    }
                    var focus = this.pickedViewLayer().gdObject
                    var camera = this.s(6)
                    var width = this.util.SceneWindowWidth()
                    var height = this.util.SceneWindowHeight()
                    var left = (JR.d2i(this.n(2))).max((JR.i32(JR.d2i(this.n(4)) - width)).min(JR.i32(focus.X() + JR.idiv((JR.i32(focus.width - width)), 2))))
                    var top = (JR.d2i(this.n(3))).max((JR.i32(JR.d2i(this.n(5)) - height)).min(JR.i32(focus.Y() + JR.idiv((JR.i32(focus.height - height)), 2))))
                    this.state.centerWorldView(camera, left, top)
                    return true
                }
            }
            if (jcase8 <= 216) {
                this.collect(this.p(1), this.selection)
                if (!this.selection.isEmpty()) {
                    var focus = this.selection.get(0).gdObject
                    var camera = this.s(3)
                    var left = JR.i32(JR.i32(focus.X() + JR.idiv(focus.width, 2)) - JR.idiv(this.util.SceneWindowWidth(), 2))
                    var top = JR.i32(JR.i32(focus.Y() + JR.idiv(focus.height, 2)) - JR.idiv(this.util.SceneWindowHeight(), 2))
                    if (_roomView) {
                        this.state.centerWorldView(camera, left, top)
                        return true
                    }
                    var physicsTarget = (this.state.hasPhysics() && this.state.physics().hasAnchor(this.selection.get(0), "Center"))
                    if ((physicsTarget && ((JR.equalsIgnoreCase("yes", this.p(2)) || JR.equalsIgnoreCase("true", this.p(2)))))) {
                        this.state.physics().followCamera(camera, this.selection.get(0))
                    }
                    if ((((this.state.usesGroupCamera(camera) || this.state.platforms.hasBodies()) || this.state.topDown.usesGrid(this.selection.get(0))) || this.state.hasPhysics())) {
                        this.state.centerWorldView(camera, left, top)
                    } else {
                        this.setCameraOrigin(camera, (this.state.cameraLeft(camera) + left), JR.i32(this.state.cameraTop(camera) + top))
                    }
                }
                return true
            }
            if (jcase8 <= 217) {
                return (_inverted != this.state.resumed)
            }
            if (jcase8 <= 218) {
                sign = (JR.objectEquals("-", this.p(1)) ? -1 : 1)
                if (JR.objectEquals("=", this.p(1))) {
                    this.state.cameraPitch = 0
                    this.state.cameraYaw = 0
                }
                if (!this.p(2).isEmpty) {
                    this.state.cameraPitch = (this.state.cameraPitch + (sign * this.n(2)))
                }
                if (!this.p(3).isEmpty) {
                    this.state.cameraYaw = (this.state.cameraYaw + (sign * this.n(3)))
                }
                return true
            }
            if (jcase8 <= 219) {
                scale = this.n(1)
                if (((scale >= 0) && Double.isFinite(scale))) {
                    this.state.timeScale = scale
                }
                return true
            }
            if (jcase8 <= 220) {
                layerScale = this.n(2)
                if (((layerScale >= 0) && Double.isFinite(layerScale))) {
                    this.state.layerTimeScale.put(this.s(1), layerScale)
                }
                return true
            }
            if (jcase8 <= 221) {
                return (_inverted != this.matches(this.state.timeScale, 1))
            }
            if (jcase8 <= 222) {
                return (_inverted != this.matches((this.state.cameraLeft(this.s(3)) + (this.util.SceneWindowWidth() / 2.0)), 1))
            }
            if (jcase8 <= 223) {
                return (_inverted != this.matches((this.state.cameraTop(this.s(3)) + (this.util.SceneWindowHeight() / 2.0)), 1))
            }
            if (jcase8 <= 224) {
                return (_inverted != this.matches(this.state.layerTimeScale.getOrDefault(this.s(1), 1.0), 2))
            }
            if (jcase8 <= 225) {
                return this.objects(name, index, picked)
            }
            break
        }
        }
    }
    

    withNumberFilter(name, operator, value, inverted) {
        _numberFilters.add([name, operator, value, JR.str(inverted)])
        return this
    }
    

    matchesNumbers(anyType) {
        for (filter in JR.iterable(_numberFilters)) {
            var value = this.numericVariable(anyType, filter[0])
            if (((filter[3] == "true") == GDInstructionOperands.compare(value, filter[1], this.number(filter[2])))) {
                return false
            }
        }
        return true
    }
    

    withStringFilter(name, operator, text, inverted) {
        _stringFilters.add([name, operator, text, JR.str(inverted)])
        return this
    }
    

    withCaptionFilter(operator, text, inverted) {
        _captionFilters.add([operator, text, JR.str(inverted)])
        return this
    }
    

    matchesCaptions(layer) {
        for (filter in JR.iterable(_captionFilters)) {
            var comparison = JR.compareTo(layer.Text(), this.text(filter[1]))
            if (((filter[2] == "true") == GDInstructionOperands.compare(comparison, filter[0], 0))) {
                return false
            }
        }
        return true
    }
    

    matchesStrings(anyType) {
        for (filter in JR.iterable(_stringFilters)) {
            var stored = (this.variables.has(anyType, filter[0]) ? JR.objectString(this.variables.get(anyType, filter[0])) : "")
            if (((filter[3] == "true") == GDInstructionOperands.compare(JR.compareTo(stored, this.text(filter[2])), filter[1], 0))) {
                return false
            }
        }
        return true
    }
    

    withAccumulatedForce() {
        _accumulatedForce = true
        return this
    }
    

    withBehaviorAction(node, defaults) {
        _behaviorAction = true
        _behaviorExpressions.put(_type, node)
        _behaviorDefaults = defaults
        return this
    }
    

    withHealthDefaults(initial, maximum) {
        _healthDefaults = [["Health", "Number", initial], ["CurrentHealth", "Number", initial], ["MaxHealth", "Number", maximum]]
        return this
    }
    

    withSwipe(seconds, distance) {
        _swipeSeconds = seconds
        _swipeDistance = distance
        return this
    }
    

    withBehaviorExpression(function, node) {
        _behaviorExpressions.put(function, node)
        return this
    }
    

    behaviorValue(layer, function, argument) {
        var name = JR.replace(function, "::this.gdUtil.", "::")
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
            var elements = ArrayList.new()
            this.collect(argument.trim(), elements)
            if (elements.isEmpty()) {
                return -1
            }
            var stack = this.state.stack(layer)
            if (((this.selected < this.selection.size()) && elements.contains(this.selection.get(this.selected)))) {
                return stack.indexOf(this.selection.get(this.selected))
            }
            return stack.indexOf(this.sourceLayer(elements))
        }
        if (name.endsWith(".ObjectSpawner::SpawnerCapacity")) {
            return this.state.spawner(layer).capacity
        }
        if (name.endsWith(".ObjectSpawner::SpawnPeriod")) {
            return this.state.spawner(layer).period
        }
        if ((name.endsWith("::AimingAngle") || name.contains(".PlayingCard::"))) {
            return super.behaviorValue(layer, function, argument)
        }
        var expression = _behaviorExpressions.get(name)
        if ((expression == null)) {
            return super.behaviorValue(layer, function, argument)
        }
        var behavior = JR.substring(name, JR.i32(JR.indexOf(name, ".".bytes[0]) + 1), JR.indexOf(name, "::"))
        var arguments = (argument.isEmpty ? ["", layer, behavior] : ["", layer, behavior, this.number(argument)])
        expression.processExtensionParams(arguments, List.filled(arguments.count, 0), List.filled(arguments.count, 0), List.filled(arguments.count, 0.0))
        return JR.doubleValue((expression.getReturnValue()))
    }
    

    withButtonFilter(type, inverted) {
        _buttonFilter = type
        _buttonInverted = inverted
        return this
    }
    

    buttonMatches(layer, type) {
        if (!this.state.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        if (type.endsWith("::IsClicked")) {
            return this.state.clicked(layer)
        }
        if (type.endsWith("::IsPressed")) {
            return this.state.pressing(layer)
        }
        if (type.endsWith("::IsPressedOutside")) {
            return this.state.pressedOutside(layer)
        }
        var over = this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
        if (type.endsWith("::IsHovered")) {
            return (over && !this.state.pressing(layer))
        }
        return ((!over && !this.state.pressing(layer)) && !this.state.pressedOutside(layer))
    }
    

    withPointerSelection(name) {
        this.pointerSelection = name
        return this
    }
    

    withCollisionOrigin(x, y) {
        _originX = x
        _originY = y
        return this
    }
    

    withPointerSource() {
        this.pointerSource = true
        return this
    }
    

    withPointerFilter() {
        _pointerFilter = true
        return this
    }
    

    withCreatedMarchingField(width, height) {
        _fieldCellWidth = width
        _fieldCellHeight = height
        return this.withNewestInstance()
    }
    

    withNewestStackMember() {
        _newestStackMember = true
        return this
    }
    

    withCreatedOrbitTarget() {
        return this.withNewestInstance()
    }
    

    withNewestInstance() {
        _createdOrbitTarget = true
        return this
    }
    

    withPlatformCollisionSelection() {
        _platformCollisionSelection = true
        return this
    }
    

    withIteratedCollisionTarget() {
        _iteratedCollisionTarget = true
        return this
    }
    

    withCollisionSlot(slot) {
        _collisionSlot = slot
        return this
    }
    

    static tileOverlap(map, left, top, right, bottom) {
        var surfaces = map.tileSurfaces
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 4)
                }
                jfirst = false
                if (!((i < surfaces.count))) break
            if (((((right > JR.i32(map.getXP() + surfaces[i])) && (bottom > JR.i32(map.getYP() + surfaces[JR.i32(i + 1)]))) && (left < JR.i32(map.getXP() + surfaces[JR.i32(i + 2)]))) && (top < JR.i32(map.getYP() + surfaces[JR.i32(i + 3)])))) {
                return true
            }
            }
        }
        return false
    }
    

    static intersectsTiles(map, other) {
        var surfaces = other.tileSurfaces
        if ((surfaces == GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.tileOverlap(map, GDInstructionOperands.property(other.gdObject, "BoundingBoxLeft"), GDInstructionOperands.property(other.gdObject, "BoundingBoxTop"), GDInstructionOperands.property(other.gdObject, "BoundingBoxRight"), GDInstructionOperands.property(other.gdObject, "BoundingBoxBottom"))
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 4)
                }
                jfirst = false
                if (!((i < surfaces.count))) break
            if (GDInstruction.tileOverlap(map, JR.i32(other.getXP() + surfaces[i]), JR.i32(other.getYP() + surfaces[JR.i32(i + 1)]), JR.i32(other.getXP() + surfaces[JR.i32(i + 2)]), JR.i32(other.getYP() + surfaces[JR.i32(i + 3)]))) {
                return true
            }
            }
        }
        return false
    }
    

    static orbitContact(surface, moving, contact) {
        var angle = ((surface.Angle()) * Num.pi / 180)
        var cos = (angle).cos
        var sin = (angle).sin
        var dx = JR.i32(moving.CenterX() - surface.CenterX())
        var dy = JR.i32(moving.CenterY() - surface.CenterY())
        var c = (cos).abs
        var s = (sin).abs
        if ((((2 * (dx).abs) > ((moving.width + (c * surface.width)) + (s * surface.height))) || ((2 * (dy).abs) > ((moving.height + (s * surface.width)) + (c * surface.height))))) {
            return false
        }
        var u = ((dx * cos) + (dy * sin))
        var v = ((dy * cos) - (dx * sin))
        var along = (((((surface.width + (c * moving.width)) + (s * moving.height))) * 0.5) - (u).abs)
        var across = (((((surface.height + (s * moving.width)) + (c * moving.height))) * 0.5) - (v).abs)
        if (((along < 0) || (across < 0))) {
            return false
        }
        if ((contact.count == 3)) {
            var sign = JR.copySign(1.0, ((along < across) ? u : v))
            contact[0] = (sign * (((along < across) ? cos : -sin)))
            contact[1] = (sign * (((along < across) ? sin : cos)))
            contact[2] = (JR.dmin(along, across) + 1)
        }
        return true
    }
    

    static fieldContact(field, body, displacement) {
        var left = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxLeft")
        var right = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxRight")
        var top = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxTop")
        var bottom = GDInstructionOperands.edgeCoordinate(body, "BoundingBoxBottom")
        var west = 0
        var east = 0
        var north = 0
        var south = 0
        var bounds = field.hitboxes()
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 4)
                }
                jfirst = false
                if (!((i < bounds.count))) break
            var x = bounds[i]
            var y = bounds[JR.i32(i + 1)]
            var endX = JR.i32(x + bounds[JR.i32(i + 2)])
            var endY = JR.i32(y + bounds[JR.i32(i + 3)])
            if (((((right <= x) || (left >= endX)) || (top >= endY)) || (bottom <= y))) {
                continue
            }
            if ((displacement.count == 0)) {
                return true
            }
            west = JR.dmax(west, (right - x))
            east = JR.dmax(east, (endX - left))
            north = JR.dmax(north, (bottom - y))
            south = JR.dmax(south, (endY - top))
            }
        }
        if ((west == 0)) {
            return false
        }
        var dx = ((west < east) ? -(west).ceil : (east).ceil)
        var dy = ((north < south) ? -(north).ceil : (south).ceil)
        displacement[0] = (((dx).abs < (dy).abs) ? dx : 0)
        displacement[1] = (((dx).abs < (dy).abs) ? 0 : dy)
        return true
    }
    

    static intersects(first, second) {
        if ((((first == second) || first.isDestroyed()) || second.isDestroyed())) {
            return false
        }
        if ((first.field != GDMarchingField.EMPTY)) {
            return GDInstruction.fieldContact(first.field, second, GDInstruction.NO_CONTACT)
        }
        if ((second.field != GDMarchingField.EMPTY)) {
            return GDInstruction.fieldContact(second.field, first, GDInstruction.NO_CONTACT)
        }
        if ((first.hasPathBox() && second.hasPathBox())) {
            return first.pathContact(second)
        }
        var a = first.gdObject
        var b = second.gdObject
        if ((b.orbitSurface && (JR.i32(a.Angle()) == 0))) {
            return GDInstruction.orbitContact(b, a, GDInstruction.NO_CONTACT)
        }
        if ((a.orbitSurface && (JR.i32(b.Angle()) == 0))) {
            return GDInstruction.orbitContact(a, b, GDInstruction.NO_CONTACT)
        }
        if (((((((JR.i32(a.Angle()) == 0) && (JR.i32(b.Angle()) == 0)) && (a.width > 0)) && (a.height > 0)) && (b.width > 0)) && (b.height > 0))) {
            if (((a.collisionParts().count > 0) && (b.collisionParts().count == 0))) {
                return a.intersectsCenteredParts(b)
            }
            if (((b.collisionParts().count > 0) && (a.collisionParts().count == 0))) {
                return b.intersectsCenteredParts(a)
            }
        }
        if ((((((a.width > 0) && (b.width > 0)) && (a.height > 0)) && (b.height > 0)) && (((((GDInstructionOperands.property(a, "BoundingBoxRight") < GDInstructionOperands.property(b, "BoundingBoxLeft")) || (GDInstructionOperands.property(b, "BoundingBoxRight") < GDInstructionOperands.property(a, "BoundingBoxLeft"))) || (GDInstructionOperands.property(a, "BoundingBoxBottom") < GDInstructionOperands.property(b, "BoundingBoxTop"))) || (GDInstructionOperands.property(b, "BoundingBoxBottom") < GDInstructionOperands.property(a, "BoundingBoxTop")))))) {
            return false
        }
        if ((first.tileSurfaces != GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.intersectsTiles(first, second)
        }
        if ((second.tileSurfaces != GDGameLayer.NO_TILE_SURFACES)) {
            return GDInstruction.intersectsTiles(second, first)
        }
        if (((((b.width == 0) && (b.height == 0)) && (a.width > 0)) && (a.height > 0))) {
            return second.getCollidableInferface().isCollision(second, first)
        }
        return first.getCollidableInferface().isCollision(first, second)
    }
    

    static restrictLinkSource(layers, source) {
        if (layers.contains(source)) {
            layers.clear()
            layers.add(source)
        }
    }
    

    followRectangleBorder(picked) {
        this.collect(this.p(1), this.selection)
        if ((picked.count == 1)) {
            GDInstruction.restrictLinkSource(this.selection, picked[0])
        }
        var centers = ArrayList.new()
        this.collect(this.p(3), centers)
        var chooseCorner = JR.objectEquals(_type, "RectangleMovement::MoveToNearestCorner")
        for (moving in JR.iterable(this.selection)) {
            if ((moving.isDestroyed() || (moving.rectanglePath == GDRectanglePath.EMPTY))) {
                continue
            }
            var selectedCenter = -1
            var distance = Double.POSITIVE_INFINITY
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < centers.size()))) break
                var center = centers.get(i)
                if (((moving == center) || center.isDestroyed())) {
                    continue
                }
                if (moving.linkedGDGameLayerList.contains(center)) {
                    selectedCenter = i
                    break
                }
                var nextDistance = GDInstructionOperands.distanceToClosestEdge(center, moving)
                if ((nextDistance < distance)) {
                    distance = nextDistance
                    selectedCenter = i
                }
                }
            }
            if ((selectedCenter < 0)) {
                continue
            }
            var center = centers.get(selectedCenter)
            if (!moving.linkedGDGameLayerList.contains(center)) {
                GDInstruction.link(moving, center)
                this.variables.set(moving.gdObject, "__RectangleMovement.Linked", true)
                this.variables.set(moving.gdObject, "__RectangleMovement.DistanceToClosestEdge", distance)
            }
            var path = moving.rectanglePath
            path.set("SetLeft", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft"))
            path.set("SetRight", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight"))
            path.set("SetTop", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop"))
            path.set("SetBottom", GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom"))
            if (chooseCorner) {
                path.nearestCorner(GDInstructionOperands.movingCenter(moving, true), GDInstructionOperands.movingCenter(moving, false))
            }
        }
        return true
    }
    

    withUnlinkOnDelete() {
        _unlinkOnDelete = true
        return this
    }
    

    static unlinkAll(owner) {
        var links = owner.linkedGDGameLayerList
        if (true) {
            var n = JR.i32(links.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    n = JR.i32(n - 1)
                }
                jfirst = false
                if (!((n >= 0))) break
            var partner = links.get(n)
            partner.linkedGDGameLayerList.remove(owner)
            }
        }
        links.clear()
    }
    

    static link(first, second) {
        if ((((first == second) || first.isDestroyed()) || second.isDestroyed())) {
            return
        }
        if (!first.linkedGDGameLayerList.contains(second)) {
            first.linkedGDGameLayerList.add(second)
        }
        if (!second.linkedGDGameLayerList.contains(first)) {
            second.linkedGDGameLayerList.add(first)
        }
    }
    

    static bombCoordinate(position) {
        return JR.imul(JR.i32(JR.round((position / GDInstruction.BOMB_CELL))), GDInstruction.BOMB_CELL)
    }
    

    canPutBomb(player) {
        var settings = JR.str("__behavior." + JR.str(this.p(1))) + "."
        var capacity = JR.d2i(this.numericVariable(player.gdObject, JR.str(settings) + "BombCapacity"))
        var id = JR.d2i(this.numericVariable(player.gdObject, JR.str(settings) + "Id"))
        var x = GDInstruction.bombCoordinate(player.gdObject.X())
        var y = GDInstruction.bombCoordinate(player.gdObject.Y())
        this.collectScene(this.p(2), this.state.bombCandidates)
        var owned = 0
        for (bomb in JR.iterable(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue
            }
            if (((bomb.gdObject.X() == x) && (bomb.gdObject.Y() == y))) {
                return false
            }
            if ((this.numericVariable(bomb.gdObject, JR.str("__behavior." + JR.str(this.p(3))) + ".PlayerId") == id)) {
                owned = JR.i32(owned + 1)
            }
        }
        return (owned < capacity)
    }
    

    putBomb(player) {
        var factory = _namedObjects.get(this.p(2))
        if (((factory == null) || !this.canPutBomb(player))) {
            return
        }
        var settings = JR.str("__behavior." + JR.str(this.p(1))) + "."
        var id = JR.d2i(this.numericVariable(player.gdObject, JR.str(settings) + "Id"))
        var range = JR.d2i(this.numericVariable(player.gdObject, JR.str(settings) + "BombRange"))
        var x = GDInstruction.bombCoordinate(player.gdObject.X())
        var y = GDInstruction.bombCoordinate(player.gdObject.Y())
        var bomb = factory.create(this.state, x, y, "")
        var behavior = JR.str("__behavior." + JR.str(this.p(3))) + "."
        this.variables.set(bomb.gdObject, JR.str(behavior) + "PlayerId", id)
        this.variables.set(bomb.gdObject, JR.str(this.p(3)) + "::PlayerId", id)
        this.variables.set(bomb.gdObject, JR.str(behavior) + "ExplosionRange", range)
        this.variables.set(bomb.gdObject, "IsOverlaping." + JR.str(id), true)
        this.state.resetObjectTimer(bomb, "Detonator")
        bomb.gdObject.zOrder = JR.i32(JR.i32(bomb.gdObject.placementDepthBase + y) + GDInstruction.BOMB_DEPTH)
        bomb.moveDXYZ(0, 0, JR.i32(bomb.gdObject.zOrder - bomb.getZP()))
        this.state.updateDepth(bomb)
    }
    

    bombContact(player, allow) {
        var key = "IsOverlaping." + JR.str(JR.d2i(this.numericVariable(player.gdObject, JR.str("__behavior." + JR.str(this.p(1))) + ".Id")))
        this.collectScene(this.p(2), this.state.bombCandidates)
        for (bomb in JR.iterable(this.state.bombCandidates)) {
            if (bomb.isDestroyed()) {
                continue
            }
            var touching = GDInstruction.intersects(player, bomb)
            if (allow) {
                if (touching) {
                    this.variables.set(bomb.gdObject, key, true)
                }
                continue
            }
            if (JR.objectEquals(true, this.variables.get(bomb.gdObject, key))) {
                var distance = JR.hypot(JR.i32(player.gdObject.CenterX() - bomb.gdObject.CenterX()), JR.i32(player.gdObject.CenterY() - bomb.gdObject.CenterY()))
                if ((distance <= GDInstruction.BOMB_CLEARANCE)) {
                    continue
                }
                this.variables.set(bomb.gdObject, key, false)
            }
            if (touching) {
                this.state.topDown.separate(player, bomb)
            }
        }
    }
    

    calculateGridNeighbors() {
        this.collect(this.p(1), this.selection)
        var neighbors = ArrayList.new()
        this.collect(this.p(2), neighbors)
        for (cell in JR.iterable(this.selection)) {
            if (cell.isDestroyed()) {
                continue
            }
            var tile = cell.gdObject
            var centerX = tile.CenterX()
            var centerY = tile.CenterY()
            var count = 0
            if (true) {
                var row = -1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        row = JR.i32(row + 1)
                    }
                    jfirst = false
                    if (!((row <= 1))) break
                if (true) {
                    var column = -1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            column = JR.i32(column + 1)
                        }
                        jfirst = false
                        if (!((column <= 1))) break
                    var x = JR.i32(centerX + JR.imul(column, tile.width))
                    var y = JR.i32(centerY + JR.imul(row, tile.width))
                    for (neighbor in JR.iterable(neighbors)) {
                        if (((neighbor == cell) || neighbor.isDestroyed())) {
                            continue
                        }
                        if (this.linkPoint(neighbor, (x + (_originX * (neighbor.gdObject.scaleX).abs)), (y + (_originY * (neighbor.gdObject.scaleY).abs)))) {
                            count = JR.i32(count + 1)
                            break
                        }
                    }
                    }
                }
                }
            }
            this.variables.set(tile, GDInstructionOperands.GRID_NEIGHBORS, count)
        }
        return true
    }
    

    linkHexagonalNeighbors(picked) {
        this.collect(this.p(1), this.selection)
        if ((picked.count == 1)) {
            GDInstruction.restrictLinkSource(this.selection, picked[0])
        }
        var neighbors = ArrayList.new()
        this.collect(this.p(2), neighbors)
        var width = this.n(3)
        var row = (this.n(4) * 0.75)
        for (source in JR.iterable(this.selection)) {
            if (source.isDestroyed()) {
                continue
            }
            for (neighbor in JR.iterable(neighbors)) {
                if (((neighbor == source) || neighbor.isDestroyed())) {
                    continue
                }
                var x = (source.gdObject.X() + (_originX * (neighbor.gdObject.scaleX).abs))
                var y = (source.gdObject.Y() + (_originY * (neighbor.gdObject.scaleY).abs))
                if ((((((this.linkPoint(neighbor, (x + width), y) || this.linkPoint(neighbor, (x - width), y)) || this.linkPoint(neighbor, (x + (width / 2)), (y + row))) || this.linkPoint(neighbor, (x - (width / 2)), (y + row))) || this.linkPoint(neighbor, (x + (width / 2)), (y - row))) || this.linkPoint(neighbor, (x - (width / 2)), (y - row)))) {
                    GDInstruction.link(source, neighbor)
                }
            }
        }
        return true
    }
    

    linkPoint(neighbor, x, y) {
        return this.state.platforms.contains(neighbor, JR.i32(JR.round(x)), JR.i32(JR.round(y)))
    }
    

    canReach(picked) {
        var result = this.state.picks(_resultNode)
        result.reset()
        this.collectScene(this.p(1), this.selection)
        for (candidate in JR.iterable(this.selection)) {
            result.consider(candidate)
        }
        this.collect(this.p(1), this.selection)
        var remaining = IdentityHashMap.new()
        for (candidate in JR.iterable(this.selection)) {
            if (!candidate.isDestroyed()) {
                remaining.put(candidate, true)
            }
        }
        var queue = ArrayList.new()
        this.collect(this.p(2), queue)
        var head = 0
        var distance = 0
        var found = false
        while ((head < queue.size())) {
            var end = queue.size()
            while ((head < end)) {
                var source = queue.get(Fn.new {
var jold = head
head = JR.i32(jold + 1)
return jold
}.call())
                if (source.isDestroyed()) {
                    continue
                }
                if ((distance == 0)) {
                    this.variables.set(source.gdObject, "__linkTools.weightSum", 0)
                }
                var links = source.linkedGDGameLayerList
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < links.size()))) break
                    var adjacent = links.get(i)
                    if ((remaining.remove(adjacent) == null)) {
                        continue
                    }
                    result.include(adjacent)
                    this.variables.set(adjacent.gdObject, "__linkTools.weightSum", JR.i32(distance + 1))
                    queue.add(adjacent)
                    if (!found) {
                        this.pick(picked, adjacent)
                    }
                    found = true
                    }
                }
            }
            distance = JR.i32(distance + 1)
        }
        return (_inverted != found)
    }
    

    withCollisionPair(output, moving) {
        _resultNode = output
        _pairSelection = true
        _movingPair = moving
        return this
    }
    

    selectPhysicsPairs() {
        var matches = this.state.picks(_resultNode)
        matches.reset()
        var targets = ArrayList.new()
        this.collect(this.p(2), targets)
        var started = JR.objectEquals(_type, "Physics2::CollisionStarted")
        for (layer in JR.iterable(this.selection)) {
            matches.consider(layer)
        }
        if (!_inverted) {
            for (target in JR.iterable(targets)) {
                matches.consider(target)
            }
        }
        var found = false
        for (layer in JR.iterable(this.selection)) {
            if (layer.isDestroyed()) {
                continue
            }
            var hit = false
            for (target in JR.iterable(targets)) {
                if ((((layer != target) && !target.isDestroyed()) && this.state.physics().touching(layer, target, started))) {
                    hit = true
                    if (!_inverted) {
                        matches.include(target)
                    }
                }
            }
            if ((hit != _inverted)) {
                matches.include(layer)
                found = true
            }
        }
        return found
    }
    

    selectPair() {
        var matches = this.state.picks(_resultNode)
        matches.reset()
        var targets = ArrayList.new()
        this.collect(this.p(1), targets)
        for (layer in JR.iterable(this.selection)) {
            matches.consider(layer)
        }
        for (layer in JR.iterable(targets)) {
            matches.consider(layer)
        }
        var found = false
        for (source in JR.iterable(this.selection)) {
            if (source.isDestroyed()) {
                continue
            }
            var blocked = false
            for (target in JR.iterable(targets)) {
                if (((source == target) || target.isDestroyed())) {
                    continue
                }
                var a = source.gdObject
                var b = target.gdObject
                var x = (a.X() - (a.boxOriginX * (a.scaleX).abs))
                var y = (a.Y() - (a.boxOriginY * (a.scaleY).abs))
                var u = (b.X() - (b.boxOriginX * (b.scaleX).abs))
                var v = (b.Y() - (b.boxOriginY * (b.scaleY).abs))
                if ((((((x + a.width) <= u) || (x >= (u + b.width))) || ((y + a.height) <= v)) || (y >= (v + b.height)))) {
                    continue
                }
                if (_inverted) {
                    blocked = true
                    break
                }
                if (_movingPair) {
                    if ((((_pairFrame == this.state.frameIndex()) && (_previousPairX == a.X())) && (_previousPairY == a.Y()))) {
                        Fiber.abort(JR.exception("IllegalStateException", "Collision loop did not move " + JR.str(a.name)))
                    }
                    _pairFrame = this.state.frameIndex()
                    _previousPairX = a.X()
                    _previousPairY = a.Y()
                }
                matches.include(source)
                matches.include(target)
                return true
            }
            if ((_inverted && !blocked)) {
                matches.include(source)
                found = true
            }
        }
        return found
    }
    

    saveActionPair(source, target) {
        _collisionContext[0] = source
        _collisionContext[1] = target
        this.pick(_collisionContext, source)
        var targetIndex = JR.i32(_collisionActionOffset + _collisionSlot)
        if (((_collisionSlot >= 0) && (targetIndex < _collisionContext.count))) {
            _collisionContext[targetIndex] = target
        }
    }
    

    filteredContact(source, target) {
        var a = source.gdObject
        var b = target.gdObject
        if ((((_parameters.count > 4) && (JR.i32(a.Angle()) == 0)) && (JR.i32(b.Angle()) == 0))) {
            var tolerance = (JR.objectEquals("yes", this.p(4)) ? 1 : 0)
            return ((((JR.i32(a.X() + a.width) >= JR.i32(b.X() + tolerance)) && (JR.i32(b.X() + b.width) >= JR.i32(a.X() + tolerance))) && (JR.i32(a.Y() + a.height) >= JR.i32(b.Y() + tolerance))) && (JR.i32(b.Y() + b.height) >= JR.i32(a.Y() + tolerance)))
        }
        return GDInstruction.intersects(source, target)
    }
    

    collisionSelection(picked) {
        var targets = ArrayList.new()
        this.collect(this.p(1), targets)
        var filter = JR.objectEquals(_type, "CollisionNP")
        var selection = this.state.picks(_resultNode)
        if (filter) {
            selection.reset()
        }
        var matched = false
        for (source in JR.iterable(this.selection)) {
            if (source.isDestroyed()) {
                continue
            }
            var overlap = false
            for (target in JR.iterable(targets)) {
                if (((source == target) || target.isDestroyed())) {
                    continue
                }
                overlap = (filter ? this.filteredContact(source, target) : GDInstruction.intersects(source, target))
                if (overlap) {
                    if ((((filter && !matched) && !_inverted) && (_collisionActionOffset >= 0))) {
                        this.saveActionPair(source, target)
                    }
                    break
                }
            }
            if (filter) {
                selection.consider(source)
                if ((_inverted != overlap)) {
                    if (!matched) {
                        this.pick(picked, source)
                        this.pick(_createSource, source)
                    }
                    selection.include(source)
                    matched = true
                }
            } else if ((overlap != JR.objectEquals(_type, "AllCollide"))) {
                return _inverted
            }
        }
        return (filter ? matched : !_inverted)
    }
    

    colliding(picked) {
        var candidates = ArrayList.new()
        this.collect(this.p(1), candidates)
        if (((_iteratedCollisionTarget && (_collisionSlot >= 0)) && (_collisionSlot < picked.count))) {
            var iteration = picked[_collisionSlot]
            if (!candidates.contains(iteration)) {
                return _inverted
            }
            candidates.clear()
            candidates.add(iteration)
        }
        if ((_targetCollision >= 0)) {
            var hits = this.state.picks(_targetCollision)
            hits.reset()
            var found = false
            for (second in JR.iterable(candidates)) {
                hits.consider(second)
                if (second.isDestroyed()) {
                    continue
                }
                var contact = false
                for (first in JR.iterable(this.selection)) {
                    if ((((first != second) && !first.isDestroyed()) && this.filteredContact(first, second))) {
                        contact = true
                        if ((_collisionActionOffset >= 0)) {
                            this.saveActionPair(first, second)
                        } else {
                            this.pick(_collisionContext, first)
                        }
                        if (((_collisionSlot >= 0) && (_collisionSlot < _collisionContext.count))) {
                            _collisionContext[_collisionSlot] = second
                        }
                        break
                    }
                }
                if ((contact != _inverted)) {
                    hits.include(second)
                    found = true
                }
            }
            return found
        }
        for (first in JR.iterable(this.selection)) {
            if (first.isDestroyed()) {
                continue
            }
            for (second in JR.iterable(candidates)) {
                if (((first == second) || second.isDestroyed())) {
                    continue
                }
                if (GDInstruction.intersects(first, second)) {
                    if (_inverted) {
                        return false
                    }
                    if ((_collisionActionOffset >= 0)) {
                        this.saveActionPair(first, second)
                    }
                    this.pick(picked, first)
                    if (((_collisionSlot >= 0) && (_collisionSlot < picked.count))) {
                        picked[_collisionSlot] = second
                    }
                    return true
                }
            }
        }
        return _inverted
    }
    

    dragCamera() {
        if (((this.state.startedTouches() > 0) && !this.state.hasPointer(_cameraPointer))) {
            _cameraPointer = this.state.startedId(0)
            _previousPointerX = this.state.touchCoordinate(_cameraPointer, true)
            _previousPointerY = this.state.touchCoordinate(_cameraPointer, false)
        }
        if (!this.state.hasPointer(_cameraPointer)) {
            _cameraPointer = -1
            return
        }
        var name = this.s(2)
        var direction = this.s(3)
        var x = this.state.touchCoordinate(_cameraPointer, true)
        var y = this.state.touchCoordinate(_cameraPointer, false)
        var dx = (JR.objectEquals(direction, "vertical") ? 0 : JR.i32(_previousPointerX - x))
        var dy = (JR.objectEquals(direction, "horizontal") ? 0 : JR.i32(_previousPointerY - y))
        _previousPointerX = x
        _previousPointerY = y
        if (_roomView) {
            var zoom = this.state.cameraZoom(name)
            this.state.centerWorldView(name, JR.i32(this.state.cameraLeft(name) + JR.i32(JR.round((dx / zoom)))), JR.i32(this.state.cameraTop(name) + JR.i32(JR.round((dy / zoom)))))
            return
        }
        this.setCameraOrigin(name, JR.i32(this.state.cameraLeft(name) + dx), JR.i32(this.state.cameraTop(name) + dy))
    }
    

    withDistanceTargets(output) {
        _distanceTargets = true
        _resultNode = output
        return this
    }
    

    selectDistanceTargets() {
        var result = this.state.picks(_resultNode)
        result.reset()
        this.collect(this.p(1), this.selection)
        var nearest = this.state.nearestByNode.get(this.nearestNode)
        var matched = false
        if (true) {
            this.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    this.selected = JR.i32(this.selected + 1)
                }
                jfirst = false
                if (!((this.selected < this.selection.size()))) break
            var target = this.selection.get(this.selected)
            result.consider(target)
            if (((((nearest == null) || (nearest == target)) || nearest.isDestroyed()) || target.isDestroyed())) {
                continue
            }
            var dx = JR.i32(target.gdObject.CenterX() - nearest.gdObject.CenterX())
            var dy = JR.i32(target.gdObject.CenterY() - nearest.gdObject.CenterY())
            if ((_inverted != ((JR.hypot(dx, dy) < this.n(2))))) {
                result.include(target)
                matched = true
            }
            }
        }
        return matched
    }
    

    withNearestNode(node) {
        this.nearestNode = node
        return this
    }
    

    withObjectSlot(slot) {
        _objectSlot = slot
        return this
    }
    

    pick(picked, layer) {
        if (((_objectSlot >= 0) && (_objectSlot < picked.count))) {
            picked[_objectSlot] = layer
        }
    }
    

    objects(name, index, picked) {
        var sceneIndex = (((index >= 0) && JR.objectEquals(name, this.pointerSelection)) && !name.isEmpty)
        if ((this.arguments.get(name) is GDGameLayer)) {
            this.selection.add(this.arguments.get(name))
        } else if (sceneIndex) {
            this.collectScene(name, this.selection)
        } else {
            this.collect(name, this.selection)
        }
        if ((((((((((((JR.objectEquals(_type, "VarObjet") && this.p(3).contains(".Variable(")) && !this.p(3).startsWith(JR.str(name) + "."))) || _platformCollisionSelection) || JR.objectEquals(_type, "Raycast")) || JR.objectEquals(_type, "RaycastToPosition")) || JR.objectEquals(_type, "CollisionPoint")) || JR.objectEquals(_type, "PickRandomInstance")) || JR.objectEquals(_type, "AjoutHasard")) || _type.startsWith("ObjectStack::Contains")) || JR.objectEquals(_type, "ObjectStack::HasOnTop"))) {
        } else if (((_objectSlot >= 0) && (_objectSlot < picked.count))) {
            var layer = picked[_objectSlot]
            if (((((layer != null) && (this.instanceFilters.count > 0)) && JR.objectEquals(name, layer.gdObject.name)) && !this.selection.contains(layer))) {
                return false
            }
            if (((layer != null) && ((JR.objectEquals(name, layer.gdObject.name) || this.selection.contains(layer))))) {
                this.selection.clear()
                this.selection.add(layer)
            }
        } else {
            for (layer in JR.iterable(picked)) {
                if (((((layer != null) && (this.instanceFilters.count > 0)) && JR.objectEquals(name, layer.gdObject.name)) && !this.selection.contains(layer))) {
                    return false
                }
                if (((layer != null) && ((JR.objectEquals(name, layer.gdObject.name) || this.selection.contains(layer))))) {
                    this.selection.clear()
                    this.selection.add(layer)
                    break
                }
            }
        }
        if (((_createdOrbitTarget && (index < 0)) && (this.selection.size() > 1))) {
            this.selection.subList(0, JR.i32(this.selection.size() - 1)).clear()
        }
        if ((index >= 0)) {
            if ((index >= this.selection.size())) {
                this.selection.clear()
            } else {
                var layer = this.selection.get(index)
                this.selection.clear()
                if ((!sceneIndex || this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY()))) {
                    this.selection.add(layer)
                    if (sceneIndex) {
                        for (node in JR.iterable(this.instanceFilters)) {
                            this.state.picks(node).restrict(this.selection)
                        }
                    }
                }
            }
        }
        if (_behaviorAction) {
            var action = _behaviorExpressions.get(_type)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < this.selection.size()))) break
                this.selected = i
                action.applyTo(this, this.selection.get(i), _healthDefaults)
                }
            }
            return true
        }
        if (_pairSelection) {
            return this.selectPair()
        }
        if (((_resultNode >= 0) && ((JR.objectEquals(_type, "Physics2::Collision") || JR.objectEquals(_type, "Physics2::CollisionStarted"))))) {
            return this.selectPhysicsPairs()
        }
        if (((JR.objectEquals(_type, "NoneCollide") || JR.objectEquals(_type, "AllCollide")) || ((JR.objectEquals(_type, "CollisionNP") && (_resultNode >= 0))))) {
            return this.collisionSelection(picked)
        }
        if (JR.objectEquals(_type, "CollisionNP")) {
            return this.colliding(picked)
        }
        if ((JR.objectEquals(_type, "RaycastToPosition") || JR.objectEquals(_type, "Raycast"))) {
            if ((_resultNode >= 0)) {
                this.state.picks(_resultNode).reset()
            }
            return this.raycast(picked)
        }
        if (((((_resultNode >= 0) || JR.objectEquals(_type, "PickRandomInstance")) || JR.objectEquals(_type, "AjoutHasard")) || JR.objectEquals(_type, "EstTourne"))) {
            var matches = this.state.picks(_resultNode)
            matches.reset()
            if ((JR.objectEquals(_type, "PickRandomInstance") || JR.objectEquals(_type, "AjoutHasard"))) {
                var chosen = matches.choose(this.selection, this.state.instanceRandom)
                if ((chosen && !_inverted)) {
                    matches.restrict(this.selection)
                    this.pick(picked, this.selection.get(0))
                }
                return (_inverted != chosen)
            }
            if (JR.objectEquals(_type, "EstTourne")) {
                var targets = ArrayList.new()
                this.collect(this.p(1), targets)
                return matches.facing(this.selection, targets, this.n(2), _inverted)
            }
            var found = false
            if (true) {
                this.selected = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        this.selected = JR.i32(this.selected + 1)
                    }
                    jfirst = false
                    if (!((this.selected < this.selection.size()))) break
                var layer = this.selection.get(this.selected)
                matches.consider(layer)
                if ((!layer.isDestroyed() && (_inverted != this.test(layer)))) {
                    matches.include(layer)
                    if (!found) {
                        if (JR.objectEquals("CollisionPoint", _type)) {
                            this.pick(picked, layer)
                        }
                        this.pick(_createSource, layer)
                    }
                    found = true
                }
                }
            }
            return found
        }
        if (JR.objectEquals(_type, "PickNearest")) {
            this.state.nearestByNode.remove(this.nearestNode)
            if (this.selection.isEmpty()) {
                return false
            }
            var x = this.n(1)
            var y = this.n(2)
            var nearest = this.selection.get(0)
            var best = JR.hypot((nearest.gdObject.CenterX() - x), (nearest.gdObject.CenterY() - y))
            for (candidate in JR.iterable(this.selection)) {
                var distance = JR.hypot((candidate.gdObject.CenterX() - x), (candidate.gdObject.CenterY() - y))
                if ((_inverted ? (distance > best) : (distance < best))) {
                    nearest = candidate
                    best = distance
                }
            }
            this.pick(picked, nearest)
            if ((this.nearestNode >= 0)) {
                this.state.nearestByNode.put(this.nearestNode, nearest)
            }
            return true
        }
        if (((this.nearestNode >= 0) && this.selection.contains(this.state.nearestByNode.get(this.nearestNode)))) {
            this.selection.clear()
            this.selection.add(this.state.nearestByNode.get(this.nearestNode))
        }
        if (JR.objectEquals(_type, "PickedInstancesCount")) {
            return (_inverted != this.matches(this.pickedCount(name, this.selection), 1))
        }
        var action = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((_type.startsWith("LevelSelector::LevelSelector::") && !_type.endsWith("::IsAnyLevelChosen"))) || (_orbitDefaults != GDInstruction.NO_ORBIT)) || JR.objectEquals(_type, "ObjectStack::ObjectStack::AddOnTop")) || JR.objectEquals(_type, "ObjectStack::ObjectStack::Remove")) || JR.objectEquals(_type, "ObjectStack::ObjectStack::Clear")) || _type.startsWith("Recolorizer::")) || JR.objectEquals(_type, "PlayingCard::PlayingCard::SetCardId")) || JR.objectEquals(_type, "GamepadTester::GamepadTester::SetPlayerId")) || JR.objectEquals(_type, "CancellableDraggable::CancellableDraggable::CancelLastDragging")) || JR.objectEquals(_type, "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) || JR.objectEquals(_type, "Sticker::Sticker::Unstick")) || JR.objectEquals(_type, "ObjectStack::ObjectStack::MoveInto")) || JR.objectEquals(_type, "ObjectStack::ObjectStack::Shuffle")) || JR.objectEquals(_type, "ThreeDFlip::ThreeDFlip::Flip")) || JR.objectEquals(_type, "Territory::Territory::Initialize")) || JR.objectEquals(_type, "PathPainter::PathPainter::Abort")) || JR.objectEquals(_type, "PathPainter::PathPainter::Reset")) || JR.objectEquals(_type, "PathPainter::PathPainter::DrawPathOnField")) || JR.objectEquals(_type, "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) || ((_type.startsWith("Turret::Turret::") && !JR.objectEquals(_type, "Turret::Turret::IsMoving")))) || JR.objectEquals(_type, "ThreeDFlip::ThreeDFlip::FlipToSecond")) || ((_type.startsWith("Flash::Flash") && !_type.endsWith("::IsFlashing")))) || JR.objectEquals(_type, "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) || _type.startsWith("VideoAction::")) || JR.objectEquals(_type, "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) || JR.objectEquals(_type, "ObjectSpawner::ObjectSpawner::SpawnObject")) || ((((_type.startsWith("MarchingSquares::MarchingSquaresBehavior::") && !_type.endsWith("::ContainsPoint")) && !_type.endsWith("::CheckFieldValue")) && !_type.endsWith("::CheckFillOutside")))) || _type.startsWith("PrimitiveDrawing::")) || ((_type.startsWith("Physics2::Add") && _type.contains("Joint")))) || JR.objectEquals(_type, "Physics2::SetFixedRotation")) || JR.objectEquals(_type, "Physics2::SetDynamic")) || JR.objectEquals(_type, "Physics2::ApplyImpulse")) || JR.objectEquals(_type, "Physics2::ApplyForceTowardPosition")) || JR.objectEquals(_type, "Physics2::SetStatic")) || JR.objectEquals(_type, "Physics2::LinearVelocityX")) || JR.objectEquals(_type, "Physics2::LinearVelocityY")) || JR.objectEquals(_type, "Physics2::LinearVelocityAngle")) || JR.objectEquals(_type, "Physics2::LinearDamping")) || JR.objectEquals(_type, "Physics2::ApplyForce")) || JR.objectEquals(_type, "Physics2::ApplyImpulseTowardPosition")) || JR.objectEquals(_type, "Physics2::ApplyPolarImpulse")) || JR.objectEquals(_type, "Physics2::ApplyPolarForce")) || JR.objectEquals(_type, "Physics2::ApplyTorque")) || JR.objectEquals(_type, "ModVarObjet")) || JR.objectEquals(_type, "OpacityCapability::OpacityBehavior::SetValue")) || JR.objectEquals(_type, "Player::PlayerBehavior::PutBomb")) || JR.objectEquals(_type, "Player::PlayerBehavior::AllowToWalkOnBomb")) || JR.objectEquals(_type, "Player::PlayerBehavior::SeparateFromBomb")) || JR.objectEquals(_type, "PauseObjectTimer")) || JR.objectEquals(_type, "UnPauseObjectTimer")) || JR.objectEquals(_type, "RemoveObjectTimer")) || JR.objectEquals(_type, "Delete")) || JR.objectEquals(_type, "ResetObjectTimer")) || JR.objectEquals(_type, "SetNumberObjectVariable")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectPositionTween2")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectOpacityTween2")) || JR.objectEquals(_type, "Tween::AddObjectOpacityTween")) || JR.objectEquals(_type, "Tween::AddObjectScaleTween")) || JR.objectEquals(_type, "Tween::AddObjectAngleTween")) || JR.objectEquals(_type, "Tween::AddObjectPositionTween")) || JR.objectEquals(_type, "Tween::AddObjectPositionXTween")) || JR.objectEquals(_type, "Tween::AddObjectPositionYTween")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectPositionXTween2")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectPositionYTween2")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectScaleTween2")) || JR.objectEquals(_type, "SetCenter")) || JR.objectEquals(_type, "SetCenterX")) || JR.objectEquals(_type, "SetCenterY")) || JR.objectEquals(_type, "FlippableCapability::FlippableBehavior::FlipY")) || JR.objectEquals(_type, "FlippableCapability::FlippableBehavior::FlipX")) || JR.objectEquals(_type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) || JR.objectEquals(_type, "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) || JR.objectEquals(_type, "ActivateBehavior")) || _type.startsWith("TopDownMovementBehavior::Simulate")) || JR.objectEquals(_type, "AdvancedJump::HorizontalDash::SimulateDashKey")) || JR.objectEquals(_type, "AdvancedJump::DiveDash::SimulateDiveKey")) || _type.startsWith("HedgehogPlatformer::HedgehogCharacter::Simulate")) || JR.objectEquals(_type, "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateLeftKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateRightKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateJumpKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateUpKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateDownKey")) || JR.objectEquals(_type, "PlatformBehavior::SimulateLadderKey")) || JR.objectEquals(_type, "TextContainerCapability::TextContainerBehavior::SetValue")) || JR.objectEquals(_type, "TextInput::TextInputObject::SetText")) || JR.objectEquals(_type, "TextInput::TextInputObject::Focus")) || JR.objectEquals(_type, "TextObject::String")) || JR.objectEquals(_type, "EnableEffect")) || JR.objectEquals(_type, "SetEffectStringParameter")) || JR.objectEquals(_type, "SetEffectDoubleParameter")) || JR.objectEquals(_type, "SnapToGrid::SnapObjectToVirtualGrid")) || JR.objectEquals(_type, "SetStringObjectVariable")) || JR.objectEquals(_type, "SetBooleanObjectVariable")) || JR.objectEquals(_type, "SetObjectVariableAsBoolean")) || JR.objectEquals(_type, "Sticker::Sticker::Stick")) || JR.objectEquals(_type, "ToggleObjectVariableAsBoolean")) || JR.objectEquals(_type, "PushStringToObjectVariable")) || JR.objectEquals(_type, "PushNumberToObjectVariable")) || JR.objectEquals(_type, "ObjectVariableRemoveAt")) || JR.objectEquals(_type, "PlatformBehavior::SetCanJump")) || JR.objectEquals(_type, "PlatformBehavior::JumpSpeed")) || JR.objectEquals(_type, "PlatformBehavior::SimulateControl")) || JR.objectEquals(_type, "PlatformBehavior::JumpSustainTime")) || JR.objectEquals(_type, "PlatformBehavior::Gravity")) || JR.objectEquals(_type, "PlatformBehavior::MaxFallingSpeed")) || JR.objectEquals(_type, "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) || JR.objectEquals(_type, "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) || JR.objectEquals(_type, "SetX")) || JR.objectEquals(_type, "SetY")) || JR.objectEquals(_type, "Show")) || JR.objectEquals(_type, "Hide")) || JR.objectEquals(_type, "BehaviorRemapper::RemapForPlatformer::SetCustom")) || JR.objectEquals(_type, "PauseAnimation")) || JR.objectEquals(_type, "PlayAnimation")) || JR.objectEquals(_type, "AnimatableCapability::AnimatableBehavior::PauseAnimation")) || JR.objectEquals(_type, "AnimatableCapability::AnimatableBehavior::PlayAnimation")) || JR.objectEquals(_type, "BBText::SetWrappingWidth")) || JR.objectEquals(_type, "BBText::SetColor")) || JR.objectEquals(_type, "TextObject::Text::SetFontSize")) || JR.objectEquals(_type, "TextObject::Scale")) || JR.objectEquals(_type, "TextObject::WrappingWidth")) || JR.objectEquals(_type, "ResourceBar::ResourceBar::SetValue")) || JR.objectEquals(_type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) || JR.objectEquals(_type, "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) || JR.objectEquals(_type, "Tween::StopTween")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectVariableTween3")) || JR.objectEquals(_type, "Tween::TweenBehavior::AddObjectOpacityTween3")) || ((_type.startsWith("AbilityBar::AbilityBar::") && !_type.endsWith("::WasTriggered")))) || JR.objectEquals(_type, "ScoreCounter::ScoreCounter::SetScore")) || JR.objectEquals(_type, "PanelSpriteButton::PanelSpriteButton::SetLabelText")) || JR.objectEquals(_type, "PanelSpriteButton::PanelSpriteButton::SetOpacity")) || JR.objectEquals(_type, "PanelSpriteButton::PanelSpriteButton::Activate")) || JR.objectEquals(_type, "TopDownMovementBehavior::MaxSpeed")) || JR.objectEquals(_type, "TopDownMovementBehavior::Deceleration")) || _type.startsWith("TileMap::Set")) || JR.objectEquals(_type, "TopDownMovementBehavior::IgnoreDefaultControls")) || JR.objectEquals(_type, "ChangeLayer")) || JR.objectEquals(_type, "ChangeScaleWidth")) || JR.objectEquals(_type, "ChangeScaleHeight")) || JR.objectEquals(_type, "SetXY")) || JR.objectEquals(_type, "MettreXY")) || JR.objectEquals(_type, "MettreX")) || JR.objectEquals(_type, "MettreY")) || JR.objectEquals(_type, "Health::Health::Hit")) || JR.objectEquals(_type, "Health::Health::SetHealth")) || JR.objectEquals(_type, "MagneticEffect::MagneticEffect::Attraction")) || JR.objectEquals(_type, "MagneticEffect::MagneticEffect::StopAttraction")) || ((_type.startsWith("RectangleMovement::RectangleMovement::") && !_type.contains("::Is")))) || JR.objectEquals(_type, "CurvedMovement::SpeedPathMovement::SetPath")) || JR.objectEquals(_type, "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) || JR.objectEquals(_type, "CurvedMovement::SpeedPathMovement::AccelarateAt")) || JR.objectEquals(_type, "AddForceVers")) || JR.objectEquals(_type, "AddForceTowardObject")) || JR.objectEquals(_type, "PutAroundPosition")) || JR.objectEquals(_type, "PutAroundObject")) || JR.objectEquals(_type, "AddForceAL")) || JR.objectEquals(_type, "AddForceXY")) || JR.objectEquals(_type, "ChangeScale")) || JR.objectEquals(_type, "ChangePlan")) || JR.objectEquals(_type, "SetZOrder")) || JR.objectEquals(_type, "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) || JR.objectEquals(_type, "SpineObject::SpineObject::SetAnimation")) || JR.objectEquals(_type, "ChangeAnimationSpeedScale")) || JR.objectEquals(_type, "PlatformBehavior::MaxSpeed")) || JR.objectEquals(_type, "FlipX")) || JR.objectEquals(_type, "AnimatableCapability::AnimatableBehavior::SetName")) || _type.startsWith("Bounce::Bounce::BounceOff")) || JR.objectEquals(_type, "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) || JR.objectEquals(_type, "DraggablePhysics::DraggablePhysics::SetMaxForce")) || JR.objectEquals(_type, "DraggablePhysics::DraggablePhysics::SetMouseButton")) || JR.objectEquals(_type, "DraggablePhysics::DraggablePhysics::SetFrequency")) || JR.objectEquals(_type, "DraggablePhysics::DraggablePhysics::SetDamping")) || JR.objectEquals(_type, "DraggablePhysics::DraggablePhysics::ReleaseDrag")) || JR.objectEquals(_type, "PanelSpriteSlider::PanelSpriteSlider::SetValue")) || JR.objectEquals(_type, "PanelSpriteSlider::PanelSpriteSlider::Activate")) || JR.objectEquals(_type, "ScalableCapability::ScalableBehavior::SetX")) || JR.objectEquals(_type, "ScalableCapability::ScalableBehavior::SetY")) || JR.objectEquals(_type, "ResizableCapability::ResizableBehavior::SetWidth")) || JR.objectEquals(_type, "ResizableCapability::ResizableBehavior::SetHeight")) || JR.objectEquals(_type, "FaceForward::FaceForward::SetRotationSpeed")) || JR.objectEquals(_type, "Checkbox::Checkbox::SetChecked")) || JR.objectEquals(_type, "DraggableSliderControl::DraggableSliderControl::SetValue")) || JR.objectEquals(_type, "DraggableSliderControl::DraggableSliderControl::SetValueMax")) || JR.objectEquals(_type, "BitmapText::SetTint")) || JR.objectEquals(_type, "BitmapText::BitmapTextObject::SetText")) || JR.objectEquals(_type, "BitmapText::BitmapTextObject::SetOpacity")) || JR.objectEquals(_type, "ScalableCapability::ScalableBehavior::SetValue")) || JR.objectEquals(_type, "ChangeColor")) || JR.objectEquals(_type, "Opacity")) || JR.objectEquals(_type, "Rotate")) || JR.objectEquals(_type, "RotateTowardPosition")) || JR.objectEquals(_type, "TourneVersPos")) || JR.objectEquals(_type, "TourneVers")) || JR.objectEquals(_type, "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) || JR.objectEquals(_type, "RotateTowardAngle")) || JR.objectEquals(_type, "TiledUnitsBar::TiledUnitsBar::SetValue")) || JR.objectEquals(_type, "TiledSpriteObject::Width")) || JR.objectEquals(_type, "TiledSpriteObject::SetOpacity")) || JR.objectEquals(_type, "TiledSpriteObject::XOffset")) || JR.objectEquals(_type, "TiledSpriteObject::YOffset")) || JR.objectEquals(_type, "SeparateFromObjects")) || JR.objectEquals(_type, "AddForceTowardPosition")) || JR.objectEquals(_type, "PathfindingBehavior::MaxSpeed")) || JR.objectEquals(_type, "PathfindingBehavior::SetDestination")) || JR.objectEquals(_type, "NavMeshPathfinding::MoveTo")) || JR.objectEquals(_type, "CharacterMovement::ChooseAnimationDirection")) || JR.objectEquals(_type, "DrawPathfinding::DrawPathfinding::DrawPathfinding")) || JR.objectEquals(_type, "SetAngle")) || JR.objectEquals(_type, "ChangeDirection")) || JR.objectEquals(_type, "Arreter")) || JR.objectEquals(_type, "ClearForces")) || JR.objectEquals(_type, "ChangeSprite")) || JR.objectEquals(_type, "ChangeAnimation")) || JR.objectEquals(_type, "SetAnimationName")) || JR.objectEquals(_type, "AnimatableCapability::AnimatableBehavior::SetIndex"))
        var end = this.selection.size()
        if (true) {
            this.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    this.selected = JR.i32(this.selected + 1)
                }
                jfirst = false
                if (!((this.selected < end))) break
            var layer = this.selection.get(this.selected)
            if (action) {
                if ((!_buttonFilter.isEmpty && (_buttonInverted == this.buttonMatches(layer, _buttonFilter)))) {
                    continue
                }
                if (((this.matchesNumbers(layer.gdObject) && this.matchesStrings(layer.gdObject)) && this.matchesCaptions(layer))) {
                    this.change(layer)
                }
            } else if ((_pointerFilter && !this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY()))) {
                continue
            } else if ((_inverted != this.test(layer))) {
                this.pick(picked, layer)
                return true
            }
            }
        }
        return action
    }
    

    test(layer) {
        if (JR.objectEquals("GamepadTester::GamepadTester::PlayerId", _type)) {
            return ((layer.gamepadTester.count > 0) && this.matches(layer.gamepadTester[0].player, 1))
        }
        if (JR.objectEquals("ResizableCapability::ResizableBehavior::Width", _type)) {
            return this.matches(((layer.strokeSurface == GDStrokeSurface.EMPTY) ? layer.gdObject.width : layer.strokeSurface.width()), 2)
        }
        if (JR.objectEquals("ResizableCapability::ResizableBehavior::Height", _type)) {
            return this.matches(((layer.strokeSurface == GDStrokeSurface.EMPTY) ? layer.gdObject.height : layer.strokeSurface.height()), 2)
        }
        if (_type.startsWith("PathPainter::PathPainter::")) {
            if (!this.state.fieldPaths.containsKey(layer)) {
                return false
            }
            var path = this.state.fieldPaths.get(layer)
            var x = this.number("CursorX()")
            var y = this.number("CursorY()")
            if (path.step(this.state.frameIndex(), this.state.pointerDown("Left"), x, y)) {
                path.display(layer, x, y)
            }
            if (_type.endsWith("::HasIntersectionWithBall")) {
                var fields = ArrayList.new()
                this.collect(this.p(2), fields)
                for (field in JR.iterable(fields)) {
                    if ((!field.isDestroyed() && path.intersects(field.field, x, y))) {
                        return true
                    }
                }
                return false
            }
            return path.condition(_type)
        }
        var anyType = layer.gdObject
        if (_type.startsWith("PlayingCard::PlayingCard::Check")) {
            return this.checkCard(layer, _type, this.p(1), this.p(2))
        }
        if (JR.objectEquals("ObjectStack::ObjectStack::CheckHeight", _type)) {
            return (this.state.stack(layer).size() == this.n(2))
        }
        if (JR.objectEquals("MarchingSquares::MarchingSquaresBehavior::ContainsPoint", _type)) {
            return layer.field.contains(this.n(2), this.n(3))
        }
        if (JR.objectEquals("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue", _type)) {
            return (layer.field.valueAt(this.n(2), this.n(3)) > this.n(4))
        }
        if (JR.objectEquals("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside", _type)) {
            return (layer.field.fillOutside() == this.copySetting(2))
        }
        if (JR.objectEquals("ToggleSwitch::ToggleSwitch::IsChecked", _type)) {
            return layer.control().checked()
        }
        if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled", _type)) {
            return this.state.justSwitched(layer, this.state.checked(layer))
        }
        if (JR.objectEquals("PanelSpriteButton::PanelSpriteButton::IsActivated", _type)) {
            return this.state.enabled(layer, "ButtonFSM")
        }
        if ((((_type.startsWith("ButtonStates::ButtonFSM::") || _type.startsWith("PanelSpriteButton::PanelSpriteButton::"))) && (((((_type.endsWith("::IsIdle") || _type.endsWith("::IsClicked")) || _type.endsWith("::IsPressed")) || _type.endsWith("::IsPressedOutside")) || _type.endsWith("::IsHovered"))))) {
            var buttonBehavior = (_type.startsWith("PanelSpriteButton::") ? "ButtonFSM" : this.p(1))
            return (this.state.enabled(layer, buttonBehavior) && this.buttonMatches(layer, _type))
        }
        if (JR.objectEquals(_type, "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned")) {
            return this.state.spawner(layer).spawned
        }
        if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked", _type)) {
            return this.state.checked(layer)
        }
        if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked", _type)) {
            return this.state.justSwitched(layer, true)
        }
        if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked", _type)) {
            return this.state.justSwitched(layer, false)
        }
        if (JR.objectEquals("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered", _type)) {
            return (layer.isVisible() && this.state.hovered(layer, this.util.MouseX(), this.util.MouseY()))
        }
        if (JR.objectEquals("DraggablePhysics::DraggablePhysics::IsBeingDragged", _type)) {
            return this.state.physics().dragging(layer)
        }
        if ((JR.objectEquals("MultitouchJoystick::MultitouchJoystick::IsPressed", _type) || JR.objectEquals("MultitouchJoystick::MultitouchButton::IsPressed", _type))) {
            return this.state.pressing(layer)
        }
        if (JR.objectEquals("MultitouchJoystick::MultitouchButton::IsReleased", _type)) {
            return this.state.clicked(layer)
        }
        if (JR.objectEquals("ObjectStack::ObjectStack::Height", _type)) {
            return this.matches(this.state.stack(layer).size(), 2)
        }
        if (JR.objectEquals("ObjectStack::ObjectStack::IsEmpty", _type)) {
            return this.state.stack(layer).isEmpty()
        }
        if ((((JR.objectEquals("ObjectStack::Contains", _type) || JR.objectEquals("ObjectStack::ContainsAt", _type)) || JR.objectEquals("ObjectStack::HasOnTop", _type)) || JR.objectEquals("ObjectStack::ContainsBetween", _type))) {
            var owners = ArrayList.new()
            this.collect(this.p(1), owners)
            for (candidate in JR.iterable(this.context)) {
                if (((candidate != null) && owners.contains(candidate))) {
                    owners.clear()
                    owners.add(candidate)
                    break
                }
            }
            var interval = JR.objectEquals(_type, "ObjectStack::ContainsBetween")
            var at = JR.objectEquals(_type, "ObjectStack::ContainsAt")
            var low = ((interval || at) ? JR.d2i(this.n(4)) : 0)
            var high = (interval ? JR.d2i(this.n(5)) : (at ? low : Integer.MAX_VALUE))
            for (owner in JR.iterable(owners)) {
                var stack = this.state.stack(owner)
                var position = stack.indexOf(layer)
                if ((position < 0)) {
                    continue
                }
                if (JR.objectEquals(_type, "ObjectStack::HasOnTop")) {
                    if ((position == JR.i32(stack.size() - 1))) {
                        return true
                    }
                } else if (((position >= low) && (position <= high))) {
                    return true
                }
            }
            return false
        }
        if (JR.objectEquals("ThreeDFlip::ThreeDFlip::IsFlipped", _type)) {
            return this.state.flipped(layer)
        }
        if (JR.objectEquals("AdvancedJump::AdvancedJump::CanCoyoteJump", _type)) {
            return this.state.platforms.canCoyoteJump(layer)
        }
        if (JR.objectEquals("AbilityBar::AbilityBar::WasTriggered", _type)) {
            return layer.abilities.triggered(this.s(1))
        }
        if (JR.objectEquals("ScoreCounter::ScoreCounter::Score", _type)) {
            return this.matches(layer.score(), 1)
        }
        if (JR.objectEquals(_type, "Swipe::Swipe::IsDone")) {
            var gesture = this.state.objectSwipe
            gesture.enabled = true
            return (((gesture.endFrame == this.state.frameIndex()) && ((gesture.end - gesture.start) <= (_swipeSeconds * 1000))) && (gesture.measure("Length") >= _swipeDistance))
        }
        if ((JR.objectEquals("DraggableSliderControl::DraggableSliderControl::IsBeingDragged", _type) && this.state.hasViewControl(layer))) {
            return this.state.draggingControl(layer)
        }
        if (_type.startsWith("RectangleMovement::RectangleMovement::Is")) {
            return layer.rectanglePath.matches(JR.substring(_type, JR.i32(JR.lastIndexOf(_type, ":".bytes[0]) + 1)))
        }
        if ((_type.startsWith("Flash::Flash") && _type.endsWith("::IsFlashing"))) {
            var kind = JR.substring(_type, 7, JR.lastIndexOf(_type, "::"))
            return this.state.flash(layer, this.p(1), kind, 0.1).running()
        }
        if (JR.objectEquals(_type, "CurvedMovement::SpeedPathMovement::Speed")) {
            return this.matches(this.state.curves.speed(layer), 2)
        }
        if (JR.objectEquals(_type, "Player::PlayerBehavior::CanPutBomb")) {
            return this.canPutBomb(layer)
        }
        if (_behaviorExpressions.containsKey(_type)) {
            var node = _behaviorExpressions.get(_type)
            var args = List.filled(JR.i32(_parameters.count + 1), null)
            args[1] = layer
            args[2] = this.p(1)
            var others = ArrayList.new()
            if (true) {
                var p = 2
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        p = JR.i32(p + 1)
                    }
                    jfirst = false
                    if (!((p < _parameters.count))) break
                this.collect(this.p(p), others)
                args[JR.i32(p + 1)] = (others.isEmpty() ? this.s(p) : others.get(0))
                }
            }
            node.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
            var result = node.getReturnValue()
            if (((result is String) && (_parameters.count >= 4))) {
                return GDInstructionOperands.compare(JR.compareTo((result), this.s(3)), this.p(2), 0)
            }
            if ((((result is Num) && (_parameters.count >= 4)) && ((((JR.objectEquals("=", this.p(2)) || JR.objectEquals("!=", this.p(2))) || this.p(2).startsWith("<")) || this.p(2).startsWith(">"))))) {
                return this.matches(JR.doubleValue((result)), 2)
            }
            return JR.objectEquals(true, result)
        }
        if (true) {
        var stick = null
                var stickX = null
                var stickY = null
                var pushed = null
                var distanceTargets = null
                var limit = null
                var booleanPath = null
                var objectNumber = null
                var value = null
                var effect = null
                var colliders = null
                var vx = null
                var vy = null
                var angle = null
                var jswitch12 = _type
        var jcase12 = (jswitch12 == "Tween::Exists" || jswitch12 == "Tween::HasFinished") ? 0 : (jswitch12 == "Tween::IsPlaying") ? 1 : (jswitch12 == "CompareObjectTimer") ? 2 : (jswitch12 == "AnimatableCapability::AnimatableBehavior::Index") ? 3 : (jswitch12 == "OpacityCapability::OpacityBehavior::Value") ? 4 : (jswitch12 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" || jswitch12 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way") ? 5 : (jswitch12 == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround") ? 6 : (jswitch12 == "TopDownMovementBehavior::IsMoving") ? 7 : (jswitch12 == "Distance") ? 8 : (jswitch12 == "ZOrder" || jswitch12 == "Plan") ? 9 : (jswitch12 == "TileMap::TilemapJsonFile") ? 10 : (jswitch12 == "TileMap::DisplayMode") ? 11 : (jswitch12 == "TileMap::LayerIndex") ? 12 : (jswitch12 == "Sprite") ? 13 : (jswitch12 == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround") ? 14 : (jswitch12 == "PathfindingBehavior::Speed") ? 15 : (jswitch12 == "BehaviorActivated") ? 16 : (jswitch12 == "CharacterMovement::IsMoving") ? 17 : (jswitch12 == "NavMeshPathfinding::DestinationReached") ? 18 : (jswitch12 == "NavMeshPathfinding::PathFound") ? 19 : (jswitch12 == "Physics2::IsSleeping") ? 20 : (jswitch12 == "Physics2::JointFirstObject") ? 21 : (jswitch12 == "PathfindingBehavior::PathFound") ? 22 : (jswitch12 == "ScalableCapability::ScalableBehavior::X") ? 23 : (jswitch12 == "ScalableCapability::ScalableBehavior::Y") ? 24 : (jswitch12 == "ResizableCapability::ResizableBehavior::Width") ? 25 : (jswitch12 == "ResizableCapability::ResizableBehavior::Height") ? 26 : (jswitch12 == "ScaleWidth") ? 27 : (jswitch12 == "BBText::IsWrappingWidth") ? 28 : (jswitch12 == "Video::ToggleRequested") ? 29 : (jswitch12 == "Video::WasPlaying") ? 30 : (jswitch12 == "Video::WasPaused") ? 31 : (jswitch12 == "Video::Play") ? 32 : (jswitch12 == "Video::Pause") ? 33 : (jswitch12 == "Video::Mute") ? 34 : (jswitch12 == "Video::Loop") ? 35 : (jswitch12 == "Video::Volume") ? 36 : (jswitch12 == "Video::CurrentTime") ? 37 : (jswitch12 == "Opacity" || jswitch12 == "CompareOpacity" || jswitch12 == "TextObject::Opacity") ? 38 : (jswitch12 == "PosX") ? 39 : (jswitch12 == "PosY") ? 40 : (jswitch12 == "ObjectVariableChildCount") ? 41 : (jswitch12 == "BooleanObjectVariable") ? 42 : (jswitch12 == "ObjectVariableAsBoolean") ? 43 : (jswitch12 == "TextInput::TextInputObject::IsInputSubmitted") ? 44 : (jswitch12 == "TextInput::TextInputObject::Focused") ? 45 : (jswitch12 == "CompareObjectText" || jswitch12 == "TextInput::TextInputObject::Text") ? 46 : (jswitch12 == "TextContainerCapability::TextContainerBehavior::Value") ? 47 : (jswitch12 == "VarObjet") ? 48 : (jswitch12 == "NumberObjectVariable") ? 49 : (jswitch12 == "StringObjectVariable") ? 50 : (jswitch12 == "IsEffectEnabled") ? 51 : (jswitch12 == "Checkbox::Checkbox::IsChecked") ? 52 : (jswitch12 == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged") ? 53 : (jswitch12 == "LevelSelector::LevelSelector::IsAnyLevelChosen") ? 54 : (jswitch12 == "TopDownMovementBehavior::XVelocity") ? 55 : (jswitch12 == "TopDownMovementBehavior::YVelocity") ? 56 : (jswitch12 == "Visible") ? 57 : (jswitch12 == "Invisible") ? 58 : (jswitch12 == "Arret") ? 59 : (jswitch12 == "Animation") ? 60 : (jswitch12 == "PlatformBehavior::CanJump") ? 61 : (jswitch12 == "PlatformBehavior::IsJumping") ? 62 : (jswitch12 == "Turret::Turret::IsMoving") ? 63 : (jswitch12 == "PlatformBehavior::IsMoving") ? 64 : (jswitch12 == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle") ? 65 : (jswitch12 == "PlatformBehavior::IsFalling") ? 66 : (jswitch12 == "PlatformBehavior::IsOnLadder") ? 67 : (jswitch12 == "PlatformBehavior::IsOnFloor") ? 68 : (jswitch12 == "PanelSpriteButton::PanelSpriteButton::IsClicked" || jswitch12 == "ButtonStates::ButtonFSM::IsClicked") ? 69 : (jswitch12 == "ObjectTimerPaused") ? 70 : (jswitch12 == "ObjectTimer") ? 71 : (jswitch12 == "ButtonStates::ButtonFSM::IsHovered") ? 72 : (jswitch12 == "PanelSpriteButton::PanelSpriteButton::IsPressed" || jswitch12 == "ButtonStates::ButtonFSM::IsPressed") ? 73 : (jswitch12 == "FlippableCapability::FlippableBehavior::FlippedX") ? 74 : (jswitch12 == "FlippableCapability::FlippableBehavior::FlippedY") ? 75 : (jswitch12 == "HasNoForces") ? 76 : (jswitch12 == "DraggableBehavior::Dragged") ? 77 : (jswitch12 == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled") ? 78 : (jswitch12 == "DraggableBehavior::Dropped") ? 79 : (jswitch12 == "Physics2::IsStatic") ? 80 : (jswitch12 == "Physics2::LinearVelocityLength") ? 81 : (jswitch12 == "Physics2::CollisionStarted" || jswitch12 == "Physics2::Collision") ? 82 : (jswitch12 == "CollisionPoint") ? 83 : (jswitch12 == "SpineObject::SpineObject::Animation") ? 84 : (jswitch12 == "AnimatableCapability::AnimatableBehavior::Name") ? 85 : (jswitch12 == "AnimationName") ? 86 : (jswitch12 == "SourisSurObjet" || jswitch12 == "IsCursorOnObject") ? 87 : (jswitch12 == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded") ? 88 : (jswitch12 == "AnimationEnded" || jswitch12 == "AnimationEnded2") ? 89 : (jswitch12 == "AngleOfDisplacement" || jswitch12 == "IsTotalForceAngleAround") ? 90 : 91
        while (true) {
            if (jcase12 <= 0) {
                return this.state.tweens.finished(layer, this.s(2))
            }
            if (jcase12 <= 1) {
                return this.state.tweens.playing(layer, this.s(2))
            }
            if (jcase12 <= 2) {
                return this.matches(this.state.objectSeconds(layer, this.s(1)), 2)
            }
            if (jcase12 <= 3) {
                return this.matches(anyType.animation, 2)
            }
            if (jcase12 <= 4) {
                return this.matches(anyType.opacity, 2)
            }
            if (jcase12 <= 5) {
                if ((!((anyType is SoftJoystickInterface)) || !this.state.pointerDown())) {
                    return false
                }
                stick = anyType
                if (!this.state.hasPointer(stick.getId())) {
                    return false
                }
                stickX = stick.StickForceX()
                stickY = stick.StickForceY()
                if ((JR.dmax((stickX).abs, (stickY).abs) < 0.1)) {
                    return false
                }
                if (_type.endsWith("8Way")) {
                    var vertical = (((stickY).abs > (0.4142 * (stickX).abs)) ? (((stickY < 0) ? "Down" : "Up")) : "")
                    var horizontal = (((stickX).abs > (0.4142 * (stickY).abs)) ? (((stickX < 0) ? "Left" : "Right")) : "")
                    return (JR.str(vertical) + JR.str(horizontal)).equalsIgnoreCase(this.s(1))
                }
                pushed = (((stickX).abs > (stickY).abs) ? (((stickX < 0) ? "Left" : "Right")) : (((stickY < 0) ? "Down" : "Up")))
                return JR.equalsIgnoreCase(pushed, this.s(1))
            }
            if (jcase12 <= 6) {
                return this.state.topDown.movingAround(layer, this.n(2), this.n(3))
            }
            if (jcase12 <= 7) {
                return ((this.state.topDown.moving(layer) || (layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() != 0)) || (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() != 0))
            }
            if (jcase12 <= 8) {
                distanceTargets = ArrayList.new()
                this.collect(this.p(1), distanceTargets)
                limit = this.n(2)
                for (otherLayer in JR.iterable(distanceTargets)) {
                    if ((((layer != otherLayer) && !otherLayer.isDestroyed()) && (JR.hypot(JR.i32(otherLayer.gdObject.CenterX() - anyType.CenterX()), JR.i32(otherLayer.gdObject.CenterY() - anyType.CenterY())) < limit))) {
                        return true
                    }
                }
                return false
            }
            if (jcase12 <= 9) {
                return this.matches(JR.i32(anyType.zOrder - anyType.placementDepthBase), 1)
            }
            if (jcase12 <= 10) {
                return JR.objectEquals(layer.tiledScene.file, this.p(1))
            }
            if (jcase12 <= 11) {
                return JR.objectEquals(layer.tiledScene.mode, this.s(1))
            }
            if (jcase12 <= 12) {
                return this.matches(layer.tiledScene.index, 1)
            }
            if (jcase12 <= 13) {
                return this.matches(layer.getIndexedAnimationInterface().getFrame(), 1)
            }
            if (jcase12 <= 14) {
                return this.state.paths.movingAround(layer, this.n(2), this.n(3))
            }
            if (jcase12 <= 15) {
                return this.matches(this.state.paths.speed(layer), 2)
            }
            if (jcase12 <= 16) {
                return this.state.enabled(layer, this.p(1))
            }
            if (jcase12 <= 17) {
                return (this.state.topDown.moving(layer) || (this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9)))
            }
            if (jcase12 <= 18) {
                return this.state.navigation.reached(layer)
            }
            if (jcase12 <= 19) {
                return this.state.navigation.found(layer)
            }
            if (jcase12 <= 20) {
                return this.state.physics().sleeping(layer)
            }
            if (jcase12 <= 21) {
                return this.state.physics().firstJointBody(layer, JR.d2i(this.n(2)))
            }
            if (jcase12 <= 22) {
                return this.state.paths.found(layer)
            }
            if (jcase12 <= 23) {
                return this.matches(anyType.scaleX, 2)
            }
            if (jcase12 <= 24) {
                return this.matches(anyType.scaleY, 2)
            }
            if (jcase12 <= 25) {
                return this.matches(anyType.width, 2)
            }
            if (jcase12 <= 26) {
                return this.matches(anyType.height, 2)
            }
            if (jcase12 <= 27) {
                return this.matches(anyType.scaleX, 1)
            }
            if (jcase12 <= 28) {
                return this.matches(layer.textStyle().wrap, 1)
            }
            if (jcase12 <= 29) {
                if (true) {
                    if (!this.state.overPointer(layer, this.util.MouseX(), this.util.MouseY())) {
                        return anyType.video.toggleRequested(false)
                    }
                    if (this.state.held("Space")) {
                        return anyType.video.toggleRequested(true)
                    }
                    if (!this.state.pointerReleased("Left")) {
                        return anyType.video.toggleRequested(false)
                    }
                    var videoControls = ArrayList.new()
                    this.collect(this.p(1), videoControls)
                    for (button in JR.iterable(videoControls)) {
                        if (this.state.clicked(button)) {
                            return anyType.video.toggleRequested(true)
                        }
                    }
                    this.collect(this.p(2), videoControls)
                    for (control in JR.iterable(videoControls)) {
                        if (this.state.clicked(control)) {
                            return anyType.video.toggleRequested(false)
                        }
                    }
                    return anyType.video.toggleRequested(this.state.clicked(layer))
                }
            }
            if (jcase12 <= 30) {
                return anyType.video.wasPlaying()
            }
            if (jcase12 <= 31) {
                return !anyType.video.wasPlaying()
            }
            if (jcase12 <= 32) {
                return anyType.video.playing()
            }
            if (jcase12 <= 33) {
                return !anyType.video.playing()
            }
            if (jcase12 <= 34) {
                return anyType.video.muted()
            }
            if (jcase12 <= 35) {
                return anyType.video.looping()
            }
            if (jcase12 <= 36) {
                return this.matches(anyType.video.volume(), 1)
            }
            if (jcase12 <= 37) {
                return this.matches(anyType.video.time(), 1)
            }
            if (jcase12 <= 38) {
                return this.matches(anyType.opacity, 1)
            }
            if (jcase12 <= 39) {
                return this.matches(anyType.X(), 1)
            }
            if (jcase12 <= 40) {
                return this.matches(anyType.Y(), 1)
            }
            if (jcase12 <= 41) {
                return this.matches(this.variables.count(anyType, this.structurePath(this.p(1))), 2)
            }
            if (jcase12 <= 42) {
                booleanPath = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1))
                return (((this.variables.has(anyType, booleanPath) && JR.objectEquals(true, this.variables.get(anyType, booleanPath)))) == (this.p(2) == "true"))
            }
            if (jcase12 <= 43) {
                return (JR.objectEquals(true, this.variables.get(anyType, this.p(1))) == (this.p(2) == "true"))
            }
            if (jcase12 <= 44) {
                return this.isSubmitted(layer)
            }
            if (jcase12 <= 45) {
                return layer.getDimensionalBehavior().getAnimationBehavior().hasFocus()
            }
            if (jcase12 <= 46) {
                return GDInstructionOperands.compare(JR.compareTo(layer.Text(), this.s(2)), this.p(1), 0)
            }
            if (jcase12 <= 47) {
                return GDInstructionOperands.compare(JR.compareTo(layer.Text(), this.s(3)), this.p(2), 0)
            }
            if (jcase12 <= 48) {
                if ((this.p(3).contains(".Variable(") || (this.variables.get(anyType, this.p(1)) is String))) {
                    return this.matches(this.numericVariable(anyType, this.p(1)), 2)
                }
            }
            if (jcase12 <= 49) {
                objectNumber = this.variables.get(anyType, this.p(1))
                return this.matches(((objectNumber is Num) ? JR.doubleValue((objectNumber)) : 0), 2)
            }
            if (jcase12 <= 50) {
                value = (this.variables.has(anyType, this.p(1)) ? JR.objectString(this.variables.get(anyType, this.p(1))) : "")
                return GDInstructionOperands.compare(JR.compareTo(value, this.s(3)), this.p(2), 0)
            }
            if (jcase12 <= 51) {
                effect = this.s(1)
                return (anyType.hasEffect(effect) && !JR.objectEquals("false", this.state.effects(layer).get(effect)))
            }
            if (jcase12 <= 52) {
                return layer.control().checked()
            }
            if (jcase12 <= 53) {
                return (this.state.enabled(layer, "PanelSpriteSlider") && this.state.pressing(layer))
            }
            if (jcase12 <= 54) {
                return (layer.selector.chosen > 0)
            }
            if (jcase12 <= 55) {
                return this.matches(this.state.topDown.velocity(layer, true), 2)
            }
            if (jcase12 <= 56) {
                return this.matches(this.state.topDown.velocity(layer, false), 2)
            }
            if (jcase12 <= 57) {
                return layer.isVisible()
            }
            if (jcase12 <= 58) {
                return !layer.isVisible()
            }
            if (jcase12 <= 59) {
                return (((layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() == 0) && (layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() == 0)) && (layer.getVelocityProperties().getVelocityZBasicDecimalP().getUnscaled() == 0))
            }
            if (jcase12 <= 60) {
                return this.matches(anyType.animation, 1)
            }
            if (jcase12 <= 61) {
                return this.state.platforms.canJump(layer)
            }
            if (jcase12 <= 62) {
                return this.state.platforms.jumping(layer)
            }
            if (jcase12 <= 63) {
                return layer.gdObject.turret(this.p(1)).moving()
            }
            if (jcase12 <= 64) {
                return this.state.platforms.moving(layer)
            }
            if (jcase12 <= 65) {
                return this.state.platforms.movingEvenALittle(layer)
            }
            if (jcase12 <= 66) {
                return this.state.platforms.falling(layer)
            }
            if (jcase12 <= 67) {
                return this.state.platforms.onLadder(layer)
            }
            if (jcase12 <= 68) {
                return this.state.platforms.grounded(layer)
            }
            if (jcase12 <= 69) {
                return this.state.clicked(layer)
            }
            if (jcase12 <= 70) {
                return this.state.objectTimerPaused(layer, this.s(1))
            }
            if (jcase12 <= 71) {
                return this.state.objectTimerReached(layer, this.s(1), this.n(2))
            }
            if (jcase12 <= 72) {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
            }
            if (jcase12 <= 73) {
                return this.state.pressing(layer)
            }
            if (jcase12 <= 74) {
                return (anyType.scaleX < 0)
            }
            if (jcase12 <= 75) {
                return (anyType.scaleY < 0)
            }
            if (jcase12 <= 76) {
                return (((this.state.eventForces.speed(layer) == 0) && (layer.isMovingX() == 0)) && (layer.isMovingY() == 0))
            }
            if (jcase12 <= 77) {
                return this.state.dragging(layer, this.p(1))
            }
            if (jcase12 <= 78) {
                return this.state.dragCancelled(layer)
            }
            if (jcase12 <= 79) {
                return this.state.dropped(layer)
            }
            if (jcase12 <= 80) {
                return this.state.physics().stationary(layer)
            }
            if (jcase12 <= 81) {
                return this.matches(JR.hypot(this.state.physics().velocity(layer, true), this.state.physics().velocity(layer, false)), 2)
            }
            if (jcase12 <= 82) {
                colliders = ArrayList.new()
                this.collect(this.p(2), colliders)
                return this.state.physics().touching(layer, colliders, JR.objectEquals("Physics2::CollisionStarted", _type))
            }
            if (jcase12 <= 83) {
                return this.state.platforms.contains(layer, JR.i32(JR.round((this.n(1) + (_originX * (anyType.scaleX).abs)))), JR.i32(JR.round((this.n(2) + (_originY * (anyType.scaleY).abs)))))
            }
            if (jcase12 <= 84) {
                return GDInstructionOperands.compare(anyType.animationMixingDuration, this.p(1), this.n(2))
            }
            if (jcase12 <= 85) {
                return GDInstructionOperands.compare(JR.compareTo(anyType.getAnimationFromIndex(anyType.animation), this.s(3)), this.p(2), 0)
            }
            if (jcase12 <= 86) {
                return JR.objectEquals(this.s(1), anyType.getAnimationFromIndex(anyType.animation))
            }
            if (jcase12 <= 87) {
                return this.state.hovered(layer, this.util.MouseX(), this.util.MouseY())
            }
            if (jcase12 <= 88) {
                return (layer.singleFrameEnded() || layer.hasAnimationEnded())
            }
            if (jcase12 <= 89) {
                return layer.hasAnimationEnded()
            }
            if (jcase12 <= 90) {
                vx = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                vy = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                angle = ((this.state.eventForces.speed(layer) > 0) ? this.state.eventForces.angle(layer) : (((vy).atan(vx)) * 180 / Num.pi))
                if (JR.objectEquals("AngleOfDisplacement", _type)) {
                    return (((this.n(1) - (((angle < 0) ? (angle + 360) : angle)))).abs < (this.n(2) / 2))
                }
                return GDInstruction.around(angle, this.n(1), this.n(2))
            }
            if (jcase12 <= 91) {
                return this.matches(GDInstructionOperands.property(anyType, _type), 1)
            }
            break
        }
        }
    }
    

    static around(angle, target, tolerance) {
        return ((JR.IEEEremainder((angle - target), 360)).abs <= tolerance)
    }
    

    centerPosition(position, size, op) {
        var center = (position + (size * 0.5))
        var value = this.n(JR.i32(op + 1))
        var jswitch13 = this.p(op)
        if (jswitch13 == "+") {
                return JR.i32(position + JR.d2i(value))
        } else if (jswitch13 == "-") {
                return JR.i32(position - JR.d2i(value))
        } else if (jswitch13 == "*") {
                return JR.d2i((((center * value) - (size * 0.5))))
        } else if (jswitch13 == "/") {
                return ((value == 0) ? position : JR.d2i((((center / value) - (size * 0.5)))))
        } else {
                return JR.d2i(((value - (size * 0.5))))
        }
    }
    

    reflect(factory) {
        this.collect(this.p(5), this.selection)
        if (this.selection.isEmpty()) {
            return false
        }
        var surface = this.selection.get(0).getYP()
        this.collect(this.p(2), this.selection)
        if (true) {
            this.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    this.selected = JR.i32(this.selected + 1)
                }
                jfirst = false
                if (!((this.selected < this.selection.size()))) break
            var source = this.selection.get(this.selected)
            if (source.isDestroyed()) {
                continue
            }
            if (!this.state.reflections.containsKey(source)) {
                this.state.reflections.put(source, HashMap.new())
            }
            var copies = this.state.reflections.get(source)
            var target = this.p(1)
            var x = source.getXP()
            var y = JR.i32(JR.i32(JR.i32(JR.imul(2, surface) - source.getYP()) - source.gdObject.height) + JR.d2i(this.n(3)))
            if ((!copies.containsKey(target) || copies.get(target).isDestroyed())) {
                copies.put(target, factory.create(this.state, x, y, this.s(7)))
            }
            var mirror = copies.get(target)
            if ((JR.objectEquals("yes", this.p(8)) || JR.objectEquals("true", this.p(8)))) {
                mirror.setDestroyed(true)
                copies.remove(target)
                continue
            }
            mirror.setVisible((source.isVisible() && (y >= (source.getYP() + this.n(9)))))
            mirror.reflect(source, x, y, JR.d2i(this.n(4)))
            }
        }
        return true
    }
    

    bounce(layer) {
        var obstacles = ArrayList.new()
        this.collect(this.p(2), obstacles)
        for (obstacle in JR.iterable(obstacles)) {
            if (((obstacle == layer) || obstacle.isDestroyed())) {
                continue
            }
            if ((obstacle.field != GDMarchingField.EMPTY)) {
                var shift = List.filled(2, 0.0)
                if (!GDInstruction.fieldContact(obstacle.field, layer, shift)) {
                    continue
                }
                var horizontal = (shift[0] != 0)
                var sign = ((((horizontal ? shift[0] : shift[1])) < 0) ? -1 : 1)
                if (horizontal) {
                    var value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(JR.imul(sign, JR.i32(JR.i64((value).abs))))
                } else {
                    var value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                    layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(JR.imul(sign, JR.i32(JR.i64((value).abs))))
                }
                this.state.eventForces.reflect(layer, horizontal, sign)
                layer.setPosition(JR.i32(layer.getXP() + JR.d2i(shift[0])), JR.i32(layer.getYP() + JR.d2i(shift[1])), layer.getZP())
                layer.gdObject.forceAngle = layer.linearVelocityAngle()
                layer.updateGDObject(0)
                break
            }
            if ((((obstacle.gdObject.orbitSurface && (JR.i32(layer.gdObject.Angle()) == 0)) && (this.state.eventForces.speed(layer) > 0)) && JR.objectEquals(_type, "Bounce::Bounce::BounceOff"))) {
                var contact = List.filled(3, 0.0)
                if (!GDInstruction.orbitContact(obstacle.gdObject, layer.gdObject, contact)) {
                    continue
                }
                this.state.eventForces.reflectNormal(layer, contact[0], contact[1])
                layer.setPosition(JR.i32(layer.getXP() + JR.i32(JR.round((contact[0] * contact[2])))), JR.i32(layer.getYP() + JR.i32(JR.round((contact[1] * contact[2])))), layer.getZP())
                layer.updateGDObject(0)
                break
            }
            var dx = JR.i32((layer.getX2()).min(obstacle.getX2()) - (layer.getXP()).max(obstacle.getXP()))
            var dy = JR.i32((layer.getY2()).min(obstacle.getY2()) - (layer.getYP()).max(obstacle.getYP()))
            if (((dx < 0) || (dy < 0))) {
                continue
            }
            var horizontal = (_type.endsWith("Horizontally") || ((!_type.endsWith("Vertically") && (dx < dy))))
            var x = layer.getXP()
            var y = layer.getYP()
            if (horizontal) {
                var sign = ((JR.i32(x + layer.getX2()) < JR.i32(obstacle.getXP() + obstacle.getX2())) ? -1 : 1)
                var value = layer.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityXBasicDecimalP().setint(JR.imul(sign, JR.i32(JR.i64((value).abs))))
                this.state.eventForces.reflect(layer, true, sign)
                layer.setPosition(JR.i32(x + JR.imul(sign, (JR.i32(dx + 1)))), y, layer.getZP())
            } else {
                var sign = ((JR.i32(y + layer.getY2()) < JR.i32(obstacle.getYP() + obstacle.getY2())) ? -1 : 1)
                var value = layer.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
                layer.getVelocityProperties().getVelocityYBasicDecimalP().setint(JR.imul(sign, JR.i32(JR.i64((value).abs))))
                this.state.eventForces.reflect(layer, false, sign)
                layer.setPosition(x, JR.i32(y + JR.imul(sign, (JR.i32(dy + 1)))), layer.getZP())
            }
            layer.gdObject.forceAngle = layer.linearVelocityAngle()
            layer.updateGDObject(0)
            break
        }
    }
    

    speedValue(current, operator) {
        var operand = this.n(JR.i32(operator + 1))
        var jswitch14 = this.p(operator)
        if (jswitch14 == "+") {
                return (current + operand)
        } else if (jswitch14 == "-") {
                return (current - operand)
        } else if (jswitch14 == "*") {
                return (current * operand)
        } else if (jswitch14 == "/") {
                return ((operand == 0) ? current : (current / operand))
        } else {
                return operand
        }
    }
    

    spawn(index, picked, target) {
        _spawnTarget[0] = target
        return this.execute(index, picked)
    }
    

    static moveStackRange(destination, height, source, lower, upper) {
        var first = (0).max(lower)
        var last = (upper).min(JR.i32(source.size() - 1))
        if ((first > last)) {
            return
        }
        var position = ((height < 0) ? (0).max(JR.i32(destination.size() + height)) : (height).min(destination.size()))
        var moved = ArrayList.new(source.subList(first, JR.i32(last + 1)))
        source.subList(first, JR.i32(last + 1)).clear()
        destination.addAll((position).min(destination.size()), moved)
    }
    

    change(layer) {
        if (((layer.strokeSurface != GDStrokeSurface.EMPTY) && _type.startsWith("PrimitiveDrawing::"))) {
            var surface = layer.strokeSurface
            if (true) {
            var centerX = null
                    var centerY = null
                    var jswitch15 = _type
            var jcase15 = (jswitch15 == "PrimitiveDrawing::Drawer::ClearShapes") ? 0 : (jswitch15 == "PrimitiveDrawing::OutlineColor" || jswitch15 == "PrimitiveDrawing::FillColor") ? 1 : (jswitch15 == "PrimitiveDrawing::LineV2") ? 2 : (jswitch15 == "PrimitiveDrawing::Circle") ? 3 : 4
            while (true) {
                if (jcase15 <= 0) {
                    surface.clear()
                    return
                }
                if (jcase15 <= 1) {
                    surface.setColor(GDRichText.rgb(this.s(1)))
                    return
                }
                if (jcase15 <= 2) {
                    if (true) {
                        var x = this.n(3)
                        var y = this.n(4)
                        var start = ((surface.width() == 0) && (this.state.pressNumber() > 0))
                        var priorX = (start ? x : this.n(1))
                        var priorY = (start ? y : this.n(2))
                        surface.stroke((priorX - layer.getXP()), (priorY - layer.getYP()), (x - layer.getXP()), (y - layer.getYP()), this.n(5))
                        return
                    }
                }
                if (jcase15 <= 3) {
                    centerX = (this.n(1) - layer.getXP())
                    centerY = (this.n(2) - layer.getYP())
                    surface.stroke(centerX, centerY, centerX, centerY, (2 * this.n(3)))
                    return
                }
                if (jcase15 <= 4) {
                    break
                }
                break
            }
            }
        }
        if (((_fieldCellWidth > 0) && (layer.field == GDMarchingField.EMPTY))) {
            layer.initField(this.util.SceneWindowWidth(), this.util.SceneWindowHeight(), _fieldCellWidth, _fieldCellHeight)
            layer.field.setInterpolated(true)
            layer.field.setFill(255, 255, 255, 255)
        }
        if (_type.startsWith("Flash::Flash")) {
            var kind = JR.substring(_type, 7, JR.lastIndexOf(_type, "::"))
            var flash = this.state.flash(layer, this.p(1), kind, 0.1)
            if (_type.endsWith("::Stop")) {
                flash.stop(layer, this.state)
            } else if (_type.endsWith("::SetHalfPeriodTime")) {
                flash.period(this.adjusted(flash.period(), 2))
            } else if (_type.endsWith("::Flash")) {
                var opacity = JR.objectEquals(kind, "FlashOpacity")
                flash.start(layer, this.state, this.n((opacity ? 3 : 2)), (JR.objectEquals(kind, "FlashColor") ? this.util.createTint(GDInstruction.tintColor(this.s(3))) : layer.gdObject.basicColor), (opacity ? this.n(4) : 0), (JR.objectEquals(kind, "FlashEffect") ? this.s(3) : ""))
            }
            return
        }
        if (true) {
        var priorId = null
                var playerId = null
                var additions = null
                var stack = null
                var removals = null
                var owner = null
                var legacyFlip = null
                var flip = null
                var diskX = null
                var diskY = null
                var absolute = null
                var shiftX = null
                var shiftY = null
                var jointId = null
                var output = null
                var handle = null
                var joint = null
                var physics = null
                var velocityX = null
                var v = null
                var radians = null
                var velocity = null
                var forceAngleRadians = null
                var magnitude = null
                var enabled = null
                var speedSetting = null
                var motionSetting = null
                var x = null
                var y = null
                var duration = null
                var animationOperand = null
                var oldAnimation = null
                var change = null
                var nextAnimation = null
                var nameIndex = null
                var nextX = null
                var nextY = null
                var horizontal = null
                var current = null
                var operand = null
                var result = null
                var field = null
                var number = null
                var priorNumber = null
                var updated = null
                var scaleValue = null
                var starPath = null
                var stars = null
                var operandZ = null
                var hitArgs = null
                var healthArgs = null
                var magnets = null
                var magnet = null
                var magneticX = null
                var magneticY = null
                var separation = null
                var destinations = null
                var target = null
                var heading = null
                var forceX = null
                var forceY = null
                var walking = null
                var navigating = null
                var fromAngle = null
                var angleDistance = null
                var turnLimit = null
                var barriers = null
                var aimX = null
                var aimY = null
                var dx = null
                var dy = null
                var setting = null
                var inputValue = null
                var tint = null
                var changeWidth = null
                var dimension = null
                var operatorIndex = null
                var value = null
                var opacity = null
                var scale = null
                var delta = null
                var previous = null
                var prefix = null
                var bases = null
                var effect = null
                var effects = null
                var jswitch16 = _type
        var jcase16 = (jswitch16 == "PlayingCard::PlayingCard::SetCardId") ? 0 : (jswitch16 == "GamepadTester::GamepadTester::SetPlayerId") ? 1 : (jswitch16 == "Player::PlayerBehavior::PutBomb") ? 2 : (jswitch16 == "Player::PlayerBehavior::AllowToWalkOnBomb") ? 3 : (jswitch16 == "Player::PlayerBehavior::SeparateFromBomb") ? 4 : (jswitch16 == "ObjectStack::ObjectStack::MoveInto") ? 5 : (jswitch16 == "ObjectStack::ObjectStack::AddOnTop") ? 6 : (jswitch16 == "ObjectStack::ObjectStack::Remove") ? 7 : (jswitch16 == "ObjectStack::ObjectStack::Clear") ? 8 : (jswitch16 == "ObjectStack::ObjectStack::Shuffle") ? 9 : (jswitch16 == "ThreeDFlip::ThreeDFlip::Flip") ? 10 : (jswitch16 == "ThreeDFlip::ThreeDFlip::FlipToSecond") ? 11 : (jswitch16 == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity") ? 12 : (jswitch16 == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod") ? 13 : (jswitch16 == "ObjectSpawner::ObjectSpawner::SpawnObject") ? 14 : (jswitch16 == "FlipX") ? 15 : (jswitch16 == "FlippableCapability::FlippableBehavior::FlipX" || jswitch16 == "FlippableCapability::FlippableBehavior::FlipY") ? 16 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::ClearField") ? 17 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth") ? 18 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight") ? 19 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside") ? 20 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::SetThreshold") ? 21 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::MergeField") ? 22 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::TransformField") ? 23 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" || jswitch16 == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom") ? 24 : (jswitch16 == "Territory::Territory::Initialize") ? 25 : (jswitch16 == "PathPainter::PathPainter::DrawPathOnField") ? 26 : (jswitch16 == "PathPainter::PathPainter::Abort" || jswitch16 == "PathPainter::PathPainter::Reset") ? 27 : (jswitch16 == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked") ? 28 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::ClampField") ? 29 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::SetGridValue") ? 30 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::AddHill") ? 31 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::AddLine") ? 32 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::AddDisk" || jswitch16 == "MarchingSquares::MarchingSquaresBehavior::MaskDisk") ? 33 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::DrawField") ? 34 : (jswitch16 == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes") ? 35 : (jswitch16 == "SnapToGrid::SnapObjectToVirtualGrid") ? 36 : (jswitch16 == "PrimitiveDrawing::OutlineOpacity") ? 37 : (jswitch16 == "PrimitiveDrawing::OutlineSize") ? 38 : (jswitch16 == "PrimitiveDrawing::Rectangle") ? 39 : (jswitch16 == "PrimitiveDrawing::FillOpacity") ? 40 : (jswitch16 == "PrimitiveDrawing::OutlineColor" || jswitch16 == "PrimitiveDrawing::FillColor" || jswitch16 == "PrimitiveDrawing::LineV2" || jswitch16 == "PrimitiveDrawing::Line" || jswitch16 == "PrimitiveDrawing::Circle") ? 41 : (jswitch16 == "Physics2::AddDistanceJoint" || jswitch16 == "Physics2::AddRevoluteJointBetweenTwoBodies" || jswitch16 == "Physics2::AddPrismaticJoint" || jswitch16 == "Physics2::AddPulleyJoint" || jswitch16 == "Physics2::AddGearJoint" || jswitch16 == "Physics2::AddWheelJoint" || jswitch16 == "Physics2::AddWeldJoint" || jswitch16 == "Physics2::AddRopeJoint" || jswitch16 == "Physics2::AddFrictionJoint" || jswitch16 == "Physics2::AddMotorJoint") ? 42 : (jswitch16 == "Physics2::AddMouseJoint") ? 43 : (jswitch16 == "Physics2::AddRevoluteJoint") ? 44 : (jswitch16 == "Physics2::SetFixedRotation") ? 45 : (jswitch16 == "Physics2::SetDynamic") ? 46 : (jswitch16 == "Physics2::SetStatic") ? 47 : (jswitch16 == "Physics2::LinearVelocityX" || jswitch16 == "Physics2::LinearVelocityY") ? 48 : (jswitch16 == "Physics2::LinearVelocityAngle") ? 49 : (jswitch16 == "Physics2::LinearDamping") ? 50 : (jswitch16 == "Physics2::ApplyForce") ? 51 : (jswitch16 == "Physics2::ApplyPolarImpulse" || jswitch16 == "Physics2::ApplyPolarForce") ? 52 : (jswitch16 == "Physics2::ApplyTorque") ? 53 : (jswitch16 == "Physics2::ApplyImpulse") ? 54 : (jswitch16 == "Physics2::ApplyImpulseTowardPosition") ? 55 : (jswitch16 == "Physics2::ApplyForceTowardPosition") ? 56 : (jswitch16 == "ActivateBehavior") ? 57 : (jswitch16 == "PanelSpriteButton::PanelSpriteButton::Activate") ? 58 : (jswitch16 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl") ? 59 : (jswitch16 == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress") ? 60 : (jswitch16 == "TileMap::SetAnimationSpeedScale") ? 61 : (jswitch16 == "TileMap::SetDisplayMode") ? 62 : (jswitch16 == "TileMap::SetLayerIndex") ? 63 : (jswitch16 == "TileMap::SetTilemapJsonFile") ? 64 : (jswitch16 == "TopDownMovementBehavior::IgnoreDefaultControls") ? 65 : (jswitch16 == "TopDownMovementBehavior::MaxSpeed" || jswitch16 == "TopDownMovementBehavior::Deceleration") ? 66 : (jswitch16 == "TopDownMovementBehavior::SimulateLeftKey") ? 67 : (jswitch16 == "TopDownMovementBehavior::SimulateRightKey") ? 68 : (jswitch16 == "TopDownMovementBehavior::SimulateUpKey") ? 69 : (jswitch16 == "TopDownMovementBehavior::SimulateDownKey") ? 70 : (jswitch16 == "TopDownMovementBehavior::SimulateControl") ? 71 : (jswitch16 == "AdvancedJump::HorizontalDash::SimulateDashKey") ? 72 : (jswitch16 == "AdvancedJump::DiveDash::SimulateDiveKey") ? 73 : (jswitch16 == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey") ? 74 : (jswitch16 == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey") ? 75 : (jswitch16 == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" || jswitch16 == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey") ? 76 : (jswitch16 == "PlatformBehavior::SimulateLeftKey") ? 77 : (jswitch16 == "PlatformBehavior::SimulateRightKey") ? 78 : (jswitch16 == "PlatformBehavior::SimulateUpKey") ? 79 : (jswitch16 == "PlatformBehavior::SimulateDownKey") ? 80 : (jswitch16 == "PlatformBehavior::SimulateLadderKey") ? 81 : (jswitch16 == "PlatformBehavior::SimulateJumpKey") ? 82 : (jswitch16 == "Tween::StopTween") ? 83 : (jswitch16 == "Tween::TweenBehavior::AddObjectVariableTween3") ? 84 : (jswitch16 == "Tween::TweenBehavior::AddObjectOpacityTween3") ? 85 : (jswitch16 == "Tween::TweenBehavior::AddObjectOpacityTween2" || jswitch16 == "Tween::AddObjectOpacityTween") ? 86 : (jswitch16 == "Tween::TweenBehavior::AddObjectScaleTween2" || jswitch16 == "Tween::AddObjectScaleTween") ? 87 : (jswitch16 == "Tween::AddObjectAngleTween") ? 88 : (jswitch16 == "Tween::TweenBehavior::AddObjectPositionTween2" || jswitch16 == "Tween::AddObjectPositionTween") ? 89 : (jswitch16 == "Tween::TweenBehavior::AddObjectPositionXTween2" || jswitch16 == "Tween::TweenBehavior::AddObjectPositionYTween2") ? 90 : (jswitch16 == "Tween::AddObjectPositionXTween" || jswitch16 == "Tween::AddObjectPositionYTween") ? 91 : (jswitch16 == "SetCenter" || jswitch16 == "SetCenterX" || jswitch16 == "SetCenterY") ? 92 : (jswitch16 == "PlatformBehavior::MaxSpeed") ? 93 : (jswitch16 == "SpineObject::SpineObject::SetAnimation") ? 94 : (jswitch16 == "ChangeAnimationSpeedScale" || jswitch16 == "AnimatableCapability::AnimatableBehavior::SetSpeedScale") ? 95 : (jswitch16 == "Show" || jswitch16 == "Hide") ? 96 : (jswitch16 == "PauseAnimation" || jswitch16 == "AnimatableCapability::AnimatableBehavior::PauseAnimation") ? 97 : (jswitch16 == "PlayAnimation" || jswitch16 == "AnimatableCapability::AnimatableBehavior::PlayAnimation") ? 98 : (jswitch16 == "ChangeSprite") ? 99 : (jswitch16 == "ChangeAnimation" || jswitch16 == "AnimatableCapability::AnimatableBehavior::SetIndex") ? 100 : (jswitch16 == "AnimatableCapability::AnimatableBehavior::SetName" || jswitch16 == "SetAnimationName") ? 101 : (jswitch16 == "TextContainerCapability::TextContainerBehavior::SetValue") ? 102 : (jswitch16 == "TextInput::TextInputObject::Focus") ? 103 : (jswitch16 == "TextInput::TextInputObject::SetText" || jswitch16 == "TextObject::String") ? 104 : (jswitch16 == "PlatformBehavior::JumpSpeed") ? 105 : (jswitch16 == "PlatformBehavior::Gravity") ? 106 : (jswitch16 == "PlatformBehavior::MaxFallingSpeed") ? 107 : (jswitch16 == "PlatformBehavior::JumpSustainTime") ? 108 : (jswitch16 == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight") ? 109 : (jswitch16 == "PlatformerTrajectory::PlatformerEvaluator::DrawJump") ? 110 : (jswitch16 == "PrimitiveDrawing::Drawer::ClearShapes") ? 111 : (jswitch16 == "PlatformBehavior::SetCanJump") ? 112 : (jswitch16 == "PlatformBehavior::SimulateControl") ? 113 : (jswitch16 == "ChangeLayer") ? 114 : (jswitch16 == "SetXY" || jswitch16 == "MettreXY") ? 115 : (jswitch16 == "SetX" || jswitch16 == "SetY" || jswitch16 == "MettreX" || jswitch16 == "MettreY") ? 116 : (jswitch16 == "VideoAction::Play") ? 117 : (jswitch16 == "VideoAction::Pause") ? 118 : (jswitch16 == "VideoAction::Mute") ? 119 : (jswitch16 == "VideoAction::Loop") ? 120 : (jswitch16 == "VideoAction::SetVolume") ? 121 : (jswitch16 == "VideoAction::SetTime") ? 122 : (jswitch16 == "ModVarObjet" || jswitch16 == "SetNumberObjectVariable") ? 123 : (jswitch16 == "Bounce::Bounce::BounceOff" || jswitch16 == "Bounce::Bounce::BounceOffHorizontally" || jswitch16 == "Bounce::Bounce::BounceOffVertically") ? 124 : (jswitch16 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue") ? 125 : (jswitch16 == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue") ? 126 : (jswitch16 == "ResourceBar::ResourceBar::SetValue") ? 127 : (jswitch16 == "AbilityBar::AbilityBar::AddAbility") ? 128 : (jswitch16 == "AbilityBar::AbilityBar::SetLocked") ? 129 : (jswitch16 == "AbilityBar::AbilityBar::SetHighlighted") ? 130 : (jswitch16 == "AbilityBar::AbilityBar::ResetAllCooldowns") ? 131 : (jswitch16 == "ScoreCounter::ScoreCounter::SetScore") ? 132 : (jswitch16 == "PanelSpriteButton::PanelSpriteButton::SetLabelText") ? 133 : (jswitch16 == "TextObject::Text::SetFontSize") ? 134 : (jswitch16 == "TextObject::Scale") ? 135 : (jswitch16 == "TextObject::WrappingWidth") ? 136 : (jswitch16 == "BBText::SetWrappingWidth") ? 137 : (jswitch16 == "BBText::SetColor") ? 138 : (jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" || jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" || jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" || jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" || jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" || jswitch16 == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects") ? 139 : (jswitch16 == "ScalableCapability::ScalableBehavior::SetY" || jswitch16 == "ChangeScaleHeight") ? 140 : (jswitch16 == "ScalableCapability::ScalableBehavior::SetX" || jswitch16 == "ChangeScaleWidth") ? 141 : (jswitch16 == "ChangeScale") ? 142 : (jswitch16 == "LevelSelector::LevelSelector::SetUnlockedLevelCount") ? 143 : (jswitch16 == "LevelSelector::LevelSelector::SetStarsFromArray") ? 144 : (jswitch16 == "LevelSelector::LevelSelector::GoToPageOfLevel") ? 145 : (jswitch16 == "SetZOrder" || jswitch16 == "ChangePlan") ? 146 : (jswitch16 == "Health::Health::Hit") ? 147 : (jswitch16 == "Health::Health::SetHealth") ? 148 : (jswitch16 == "Turret::Turret::MoveClockwise") ? 149 : (jswitch16 == "Turret::Turret::MoveCounterClockwise") ? 150 : (jswitch16 == "Turret::Turret::MoveToward") ? 151 : (jswitch16 == "Turret::Turret::SetAimingAngleToward") ? 152 : (jswitch16 == "Turret::Turret::SetAimingAngle") ? 153 : (jswitch16 == "PutAroundObject") ? 154 : (jswitch16 == "PutAroundPosition") ? 155 : (jswitch16 == "MagneticEffect::MagneticEffect::StopAttraction") ? 156 : (jswitch16 == "MagneticEffect::MagneticEffect::Attraction") ? 157 : (jswitch16 == "RectangleMovement::RectangleMovement::ToogleClockwise") ? 158 : (jswitch16 == "RectangleMovement::RectangleMovement::TeleportToCorner") ? 159 : (jswitch16 == "RectangleMovement::RectangleMovement::SetLeft" || jswitch16 == "RectangleMovement::RectangleMovement::SetRight" || jswitch16 == "RectangleMovement::RectangleMovement::SetTop" || jswitch16 == "RectangleMovement::RectangleMovement::SetBottom" || jswitch16 == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" || jswitch16 == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration") ? 160 : (jswitch16 == "CurvedMovement::SpeedPathMovement::SetPath") ? 161 : (jswitch16 == "CurvedMovement::SpeedPathMovement::SetPositionOnPath") ? 162 : (jswitch16 == "CurvedMovement::SpeedPathMovement::AccelarateAt") ? 163 : (jswitch16 == "TourneVers" || jswitch16 == "AddForceTowardObject" || jswitch16 == "AddForceVers") ? 164 : (jswitch16 == "AddForceAL") ? 165 : (jswitch16 == "AddForceXY") ? 166 : (jswitch16 == "Delete") ? 167 : (jswitch16 == "PauseObjectTimer" || jswitch16 == "UnPauseObjectTimer") ? 168 : (jswitch16 == "RemoveObjectTimer") ? 169 : (jswitch16 == "ResetObjectTimer") ? 170 : (jswitch16 == "DrawPathfinding::DrawPathfinding::DrawPathfinding") ? 171 : (jswitch16 == "PathfindingBehavior::MaxSpeed") ? 172 : (jswitch16 == "CharacterMovement::ChooseAnimationDirection") ? 173 : (jswitch16 == "NavMeshPathfinding::MoveTo") ? 174 : (jswitch16 == "PathfindingBehavior::SetDestination") ? 175 : (jswitch16 == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick") ? 176 : (jswitch16 == "RotateTowardAngle") ? 177 : (jswitch16 == "TiledUnitsBar::TiledUnitsBar::SetValue") ? 178 : (jswitch16 == "TiledSpriteObject::XOffset") ? 179 : (jswitch16 == "TiledSpriteObject::YOffset") ? 180 : (jswitch16 == "SeparateFromObjects") ? 181 : (jswitch16 == "AddForceTowardPosition") ? 182 : (jswitch16 == "TourneVersPos" || jswitch16 == "RotateTowardPosition") ? 183 : (jswitch16 == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked") ? 184 : (jswitch16 == "DraggablePhysics::DraggablePhysics::SetMouseButton") ? 185 : (jswitch16 == "DraggablePhysics::DraggablePhysics::ReleaseDrag") ? 186 : (jswitch16 == "DraggablePhysics::DraggablePhysics::SetMaxForce" || jswitch16 == "DraggablePhysics::DraggablePhysics::SetFrequency" || jswitch16 == "DraggablePhysics::DraggablePhysics::SetDamping") ? 187 : (jswitch16 == "FaceForward::FaceForward::SetRotationSpeed") ? 188 : (jswitch16 == "PanelSpriteSlider::PanelSpriteSlider::SetValue") ? 189 : (jswitch16 == "PanelSpriteSlider::PanelSpriteSlider::Activate") ? 190 : (jswitch16 == "Checkbox::Checkbox::SetChecked") ? 191 : (jswitch16 == "DraggableSliderControl::DraggableSliderControl::SetValue") ? 192 : (jswitch16 == "DraggableSliderControl::DraggableSliderControl::SetValueMax") ? 193 : (jswitch16 == "BitmapText::SetTint") ? 194 : (jswitch16 == "BitmapText::BitmapTextObject::SetText") ? 195 : (jswitch16 == "BehaviorRemapper::RemapForPlatformer::SetCustom") ? 196 : (jswitch16 == "Recolorizer::SpriteRecolorizer::Recolorize" || jswitch16 == "Recolorizer::PanelSpriteRecolorizer::Recolorize" || jswitch16 == "Recolorizer::TiledSpriteRecolorizer::Recolorize") ? 197 : (jswitch16 == "Recolorizer::SpriteRecolorizer::ResetColor" || jswitch16 == "Recolorizer::PanelSpriteRecolorizer::ResetColor" || jswitch16 == "Recolorizer::TiledSpriteRecolorizer::ResetColor") ? 198 : (jswitch16 == "ChangeColor") ? 199 : (jswitch16 == "ResizableCapability::ResizableBehavior::SetWidth" || jswitch16 == "ResizableCapability::ResizableBehavior::SetHeight") ? 200 : (jswitch16 == "TiledSpriteObject::Width") ? 201 : (jswitch16 == "OpacityCapability::OpacityBehavior::SetValue" || jswitch16 == "TiledSpriteObject::SetOpacity" || jswitch16 == "PanelSpriteButton::PanelSpriteButton::SetOpacity" || jswitch16 == "BitmapText::BitmapTextObject::SetOpacity" || jswitch16 == "Opacity") ? 202 : (jswitch16 == "ScalableCapability::ScalableBehavior::SetValue") ? 203 : (jswitch16 == "Rotate") ? 204 : (jswitch16 == "ChangeDirection" || jswitch16 == "SetAngle") ? 205 : (jswitch16 == "Arreter" || jswitch16 == "ClearForces") ? 206 : (jswitch16 == "SetStringObjectVariable") ? 207 : (jswitch16 == "CancellableDraggable::CancellableDraggable::CancelLastDragging" || jswitch16 == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS") ? 208 : (jswitch16 == "Sticker::Sticker::Unstick") ? 209 : (jswitch16 == "Sticker::Sticker::Stick") ? 210 : (jswitch16 == "SetObjectVariableAsBoolean" || jswitch16 == "SetBooleanObjectVariable") ? 211 : (jswitch16 == "ToggleObjectVariableAsBoolean") ? 212 : (jswitch16 == "PushStringToObjectVariable") ? 213 : (jswitch16 == "ObjectVariableRemoveAt") ? 214 : (jswitch16 == "PushNumberToObjectVariable") ? 215 : 216
        while (true) {
            if (jcase16 <= 0) {
                this.setCardId(layer, this.p(1), this.n(2))
                break
            }
            if (jcase16 <= 1) {
                priorId = ((layer.gamepadTester.count == 0) ? 1 : layer.gamepadTester[0].player)
                playerId = JR.d2i(this.adjusted(priorId, 1))
                layer.gamepadTester = [GDGamepadTester.new(this.state, playerId, _testerControls, _testerWidth, _testerHeight, _testerSceneWidth, _testerSceneHeight)]
                layer.setTextGeometry(_testerWidth, _testerHeight)
                break
            }
            if (jcase16 <= 2) {
                this.putBomb(layer)
                break
            }
            if (jcase16 <= 3) {
                this.bombContact(layer, true)
                break
            }
            if (jcase16 <= 4) {
                this.bombContact(layer, false)
                break
            }
            if (jcase16 <= 5) {
                if (true) {
                    var sources = ArrayList.new()
                    this.collect(this.p(3), sources)
                    var height = JR.d2i(this.n(2))
                    var lower = JR.d2i(this.n(5))
                    var upper = JR.d2i(this.n(6))
                    for (source in JR.iterable(sources)) {
                        GDInstruction.moveStackRange(this.state.stack(layer), height, this.state.stack(source), lower, upper)
                    }
                    break
                }
            }
            if (jcase16 <= 6) {
                additions = ArrayList.new()
                this.collect(this.p(2), additions)
                if ((_newestStackMember && (additions.size() > 1))) {
                    additions.subList(0, JR.i32(additions.size() - 1)).clear()
                }
                stack = this.state.stack(layer)
                for (addition in JR.iterable(additions)) {
                    if (!stack.contains(addition)) {
                        stack.add(addition)
                    }
                }
                break
            }
            if (jcase16 <= 7) {
                removals = ArrayList.new()
                this.collect(this.p(2), removals)
                this.state.stack(layer).removeAll(removals)
                break
            }
            if (jcase16 <= 8) {
                this.state.stack(layer).clear()
                break
            }
            if (jcase16 <= 9) {
                if (true) {
                    var cards = this.state.stack(layer)
                    if (true) {
                        var i = JR.i32(cards.size() - 1)
                        var jfirst = true
                        while (true) {
                            if (!jfirst) {
                                i = JR.i32(i - 1)
                            }
                            jfirst = false
                            if (!((i > 0))) break
                        var otherIndex = JR.d2i(((JR.random() * (JR.i32(i + 1)))))
                        var card = cards.get(i)
                        cards.set(i, cards.get(otherIndex))
                        cards.set(otherIndex, card)
                        }
                    }
                    break
                }
            }
            if (jcase16 <= 10) {
                layer.gdObject.scaleX = -layer.gdObject.scaleX
                break
            }
            if (jcase16 <= 11) {
                this.state.flip(layer, (JR.objectEquals("yes", this.p(2)) || JR.objectEquals("true", this.p(2))))
                break
            }
            if (jcase16 <= 12) {
                owner = this.state.spawner(layer)
                owner.capacity = JR.d2i(this.adjusted(owner.capacity, 2))
                break
            }
            if (jcase16 <= 13) {
                this.state.spawner(layer).period = JR.dmax(0, this.n(2))
                break
            }
            if (jcase16 <= 14) {
                this.state.spawner(layer).spawn(this.state, layer, _spawnTarget[0])
                break
            }
            if (jcase16 <= 15) {
                legacyFlip = ((JR.objectEquals("yes", this.p(1)) || JR.objectEquals("oui", this.p(1))) || (this.p(1) == "true"))
                layer.gdObject.scaleX = ((layer.gdObject.scaleX).abs * ((legacyFlip ? -1 : 1)))
                break
            }
            if (jcase16 <= 16) {
                flip = ((JR.objectEquals("yes", this.p(2)) || JR.objectEquals("oui", this.p(2))) || (this.p(2) == "true"))
                if (_type.endsWith("FlipY")) {
                    layer.gdObject.scaleY = ((layer.gdObject.scaleY).abs * ((flip ? -1 : 1)))
                } else {
                    layer.gdObject.scaleX = ((layer.gdObject.scaleX).abs * ((flip ? -1 : 1)))
                }
                break
            }
            if (jcase16 <= 17) {
                layer.field.clear()
                break
            }
            if (jcase16 <= 18) {
                layer.field.setCellSize(this.n(2), layer.field.cellHeight())
                break
            }
            if (jcase16 <= 19) {
                layer.field.setCellSize(layer.field.cellWidth(), this.n(2))
                break
            }
            if (jcase16 <= 20) {
                layer.field.setFillOutside(this.copySetting(2))
                break
            }
            if (jcase16 <= 21) {
                layer.field.setThreshold(this.n(2))
                break
            }
            if (jcase16 <= 22) {
                if (true) {
                    var fields = ArrayList.new()
                    this.collect(this.p(2), fields)
                    var operation = this.s(4)
                    for (field in JR.iterable(fields)) {
                        if (!field.isDestroyed()) {
                            layer.field.merge(field.field, operation)
                        }
                    }
                    break
                }
            }
            if (jcase16 <= 23) {
                layer.field.transform(this.n(2), this.n(3))
                break
            }
            if (jcase16 <= 24) {
                layer.field.flood(this.n(2), this.n(3), this.n(4), this.n(5), (this.p(6).isEmpty ? 0 : this.n(6)), _type.endsWith("::UpsidedownFloodFrom"))
                break
            }
            if (jcase16 <= 25) {
                layer.field.initializeTerritory(19)
                break
            }
            if (jcase16 <= 26) {
                if (true) {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break
                    }
                    var fields = ArrayList.new()
                    this.collect(this.p(2), fields)
                    for (field in JR.iterable(fields)) {
                        if (!field.isDestroyed()) {
                            this.state.fieldPaths.get(layer).deposit(field.field)
                        }
                    }
                    break
                }
            }
            if (jcase16 <= 27) {
                if (true) {
                    if (!this.state.fieldPaths.containsKey(layer)) {
                        break
                    }
                    var path = this.state.fieldPaths.get(layer)
                    var cursorX = this.number("CursorX()")
                    var cursorY = this.number("CursorY()")
                    path.reset((_type.endsWith("::Reset") && this.state.pointerDown("Left")), cursorX, cursorY)
                    path.display(layer, cursorX, cursorY)
                    break
                }
            }
            if (jcase16 <= 28) {
                this.state.setSwitch(layer, !this.state.checked(layer))
                break
            }
            if (jcase16 <= 29) {
                layer.field.clamp(this.n(2), this.n(3))
                break
            }
            if (jcase16 <= 30) {
                layer.field.setGridValue(JR.d2i(this.n(2)), JR.d2i(this.n(3)), this.n(4))
                break
            }
            if (jcase16 <= 31) {
                layer.field.hill(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), this.s(8))
                break
            }
            if (jcase16 <= 32) {
                layer.field.stroke(this.n(2), this.n(3), this.n(4), this.n(5), this.n(6), this.n(7), false)
                break
            }
            if (jcase16 <= 33) {
                diskX = this.n(2)
                diskY = this.n(3)
                layer.field.stroke(diskX, diskY, diskX, diskY, this.n(4), this.n(5), _type.endsWith("MaskDisk"), (_type.endsWith("AddDisk") && JR.objectEquals("Addition", this.s(6))))
                break
            }
            if (jcase16 <= 34) {
                layer.field.draw()
                break
            }
            if (jcase16 <= 35) {
                layer.field.updateHitboxes()
                break
            }
            if (jcase16 <= 36) {
                if (true) {
                    var cellWidth = this.n(2)
                    var cellHeight = this.n(3)
                    if (((cellWidth <= 0) || (cellHeight <= 0))) {
                        break
                    }
                    var offsetX = this.n(4)
                    var offsetY = this.n(5)
                    var x = JR.i32(JR.round(((cellWidth * (((((layer.gdObject.X() - offsetX)) / cellWidth) + 0.5)).floor) + offsetX)))
                    var y = JR.i32(JR.round(((cellHeight * (((((layer.gdObject.Y() - offsetY)) / cellHeight) + 0.5)).floor) + offsetY)))
                    layer.setPosition(x, y, layer.getZP())
                    layer.updateGDObject(0)
                    break
                }
            }
            if (jcase16 <= 37) {
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    var outline = layer.primitiveDrawing
                    outline.outlineOpacity = (0).max((255).min(JR.d2i(this.adjusted(outline.outlineOpacity, 1))))
                }
                break
            }
            if (jcase16 <= 38) {
                if ((_drawingStyle && (layer.primitiveDrawing is GDPrimitiveDrawing))) {
                    var outlines = layer.primitiveDrawing
                    outlines.outlineSize = (0).max(JR.d2i(this.adjusted(outlines.outlineSize, 1)))
                    break
                }
                layer.control().thickness = (0).max(JR.i32(JR.round(this.adjusted(layer.control().thickness, 1))))
                break
            }
            if (jcase16 <= 39) {
                if ((_drawingStyle && (layer.primitiveDrawing is GDPrimitiveDrawing))) {
                    var rectangles = layer.primitiveDrawing
                    var ox = (rectangles.absolute ? layer.getXP() : 0)
                    var oy = (rectangles.absolute ? layer.getYP() : 0)
                    rectangles.rectangle(JR.i32(JR.d2i(this.n(1)) - ox), JR.i32(JR.d2i(this.n(2)) - oy), JR.i32(JR.d2i(this.n(3)) - ox), JR.i32(JR.d2i(this.n(4)) - oy))
                    break
                }
                this.state.addViewControl(layer)
                absolute = ((layer.primitiveDrawing is GDPrimitiveDrawing) && (layer.primitiveDrawing).absolute)
                shiftX = (absolute ? layer.getXP() : 0)
                shiftY = (absolute ? layer.getYP() : 0)
                layer.control().rectangle(JR.i32(JR.d2i(this.n(1)) - shiftX), JR.i32(JR.d2i(this.n(2)) - shiftY), JR.i32(JR.d2i(this.n(3)) - shiftX), JR.i32(JR.d2i(this.n(4)) - shiftY), layer.control().outline)
                break
            }
            if (jcase16 <= 40) {
                if ((layer.field != GDMarchingField.EMPTY)) {
                    layer.field.setFillOpacity(JR.d2i(this.adjusted(layer.field.fillOpacity(), 1)))
                }
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    var painter = layer.primitiveDrawing
                    painter.fillOpacity = (0).max((255).min(JR.d2i(this.adjusted(painter.fillOpacity, 1))))
                }
                break
            }
            if (jcase16 <= 41) {
                if (((layer.field != GDMarchingField.EMPTY) && JR.objectEquals(_type, "PrimitiveDrawing::FillColor"))) {
                    layer.field.setFillColor(GDRichText.rgb(this.s(1)))
                    break
                }
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    var drawing = layer.primitiveDrawing
                    if (_type.endsWith("Color")) {
                        var rgb = this.s(1)
                        drawing.color(_type.endsWith("FillColor"), (JR.objectEquals(";;", rgb) ? 0 : GDRichText.rgb(rgb)))
                    } else {
                        var originX = (drawing.absolute ? layer.getXP() : 0)
                        var originY = (drawing.absolute ? layer.getYP() : 0)
                        var circle = _type.endsWith("Circle")
                        drawing.draw(circle, JR.i32(JR.i32(JR.round(this.n(1))) - originX), JR.i32(JR.i32(JR.round(this.n(2))) - originY), (circle ? 0 : JR.i32(JR.i32(JR.round(this.n(3))) - originX)), (circle ? 0 : JR.i32(JR.i32(JR.round(this.n(4))) - originY)), JR.i32(JR.round(this.n((circle ? 3 : 5)))))
                    }
                }
                break
            }
            if (jcase16 <= 42) {
                jointId = 0
                if (JR.objectEquals("Physics2::AddGearJoint", _type)) {
                    jointId = this.state.physics().gear(this)
                } else {
                    var partners = ArrayList.new()
                    this.collect(this.p((JR.objectEquals("Physics2::AddMotorJoint", _type) ? 2 : 4)), partners)
                    if (partners.isEmpty()) {
                        break
                    }
                    jointId = this.state.physics().connect(_type, layer, this.sourceLayer(partners), this)
                }
                output = this.p(JR.i32(_parameters.count - 1))
                if (((jointId > 0) && !output.isEmpty)) {
                    this.variables.set(this.scene, output, jointId)
                }
                break
            }
            if (jcase16 <= 43) {
                handle = this.state.physics().mouse(layer, this.n(2), this.n(3), (this.p(4).isEmpty ? 500 : this.n(4)), (this.p(5).isEmpty ? 10 : this.n(5)), (this.p(6).isEmpty ? 1 : this.n(6)))
                if (!this.p(7).isEmpty) {
                    this.variables.set(this.scene, this.p(7), handle)
                }
                break
            }
            if (jcase16 <= 44) {
                if (!this.state.physics().ready()) {
                    this.state.afterSeconds(0, GDInstruction_GDInstruction_Anon_change_1.new(this))
                    break
                }
                joint = this.state.physics().pivot(layer, this.n(2), this.n(3), JR.objectEquals("yes", this.p(4)), this.n(5), this.n(6), this.n(7), JR.objectEquals("yes", this.p(8)), this.n(9), this.n(10))
                if (!this.p(11).isEmpty) {
                    this.variables.set(this.scene, this.p(11), joint)
                }
                break
            }
            if (jcase16 <= 45) {
                this.state.physics().fixedRotation(layer, (JR.objectEquals("yes", this.p(2)) || (this.p(2) == "true")))
                break
            }
            if (jcase16 <= 46) {
                this.state.physics().dynamic(layer)
                break
            }
            if (jcase16 <= 47) {
                this.state.physics().stationaryMode(layer)
                break
            }
            if (jcase16 <= 48) {
                physics = this.state.physics()
                velocityX = _type.endsWith("X")
                v = this.speedValue(physics.velocity(layer, velocityX), 2)
                physics.velocity(layer, (velocityX ? v : physics.velocity(layer, true)), (velocityX ? physics.velocity(layer, false) : v))
                break
            }
            if (jcase16 <= 49) {
                radians = ((this.n(2)) * Num.pi / 180)
                velocity = this.n(3)
                this.state.physics().velocity(layer, (velocity * (radians).cos), (velocity * (radians).sin))
                break
            }
            if (jcase16 <= 50) {
                this.state.physics().damping(layer, this.speedValue(this.state.physics().damping(layer), 2))
                break
            }
            if (jcase16 <= 51) {
                this.state.physics().forceAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                break
            }
            if (jcase16 <= 52) {
                forceAngleRadians = ((this.n(2)) * Num.pi / 180)
                magnitude = this.n(3)
                if (JR.objectEquals(_type, "Physics2::ApplyPolarImpulse")) {
                    this.state.physics().impulseAt(layer, ((forceAngleRadians).cos * magnitude), ((forceAngleRadians).sin * magnitude), this.n(4), this.n(5))
                } else {
                    this.state.physics().forceAt(layer, ((forceAngleRadians).cos * magnitude), ((forceAngleRadians).sin * magnitude), this.n(4), this.n(5))
                }
                break
            }
            if (jcase16 <= 53) {
                this.state.physics().torque(layer, this.n(2))
                break
            }
            if (jcase16 <= 54) {
                this.state.physics().impulseAt(layer, this.n(2), this.n(3), this.n(4), this.n(5))
                break
            }
            if (jcase16 <= 55) {
                this.state.physics().impulseToward(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                break
            }
            if (jcase16 <= 56) {
                this.state.physics().force(layer, this.n(2), this.n(3), this.n(4), this.n(5), this.n(6))
                break
            }
            if (jcase16 <= 57) {
                enabled = ((JR.objectEquals("yes", this.p(2)) || JR.objectEquals("oui", this.p(2))) || (this.p(2) == "true"))
                if (JR.objectEquals("PlatformerObject", this.p(1))) {
                    this.state.platforms.active(layer, enabled)
                } else {
                    this.state.enableBehavior(layer, this.p(1), enabled)
                }
                break
            }
            if (jcase16 <= 58) {
                this.state.enableBehavior(layer, "ButtonFSM", ((JR.objectEquals("yes", this.p(1)) || JR.objectEquals("oui", this.p(1))) || (this.p(1) == "true")))
                break
            }
            if (jcase16 <= 59) {
                this.state.enableBehavior(layer, "Joystick", (JR.objectEquals("yes", this.p(1)) || (this.p(1) == "true")))
                break
            }
            if (jcase16 <= 60) {
                if (((layer.gdObject is SoftJoystickInterface) && (this.state.startedTouches() > 0))) {
                    var id = this.state.startedId(0)
                    (layer.gdObject).setId(id)
                    layer.setPosition(JR.i32(this.state.touchCoordinate(id, true) - JR.idiv(layer.gdObject.width, 2)), JR.i32(this.state.touchCoordinate(id, false) - JR.idiv(layer.gdObject.height, 2)), layer.getZP())
                    layer.updateGDObject(0)
                    this.state.enableBehavior(layer, "Joystick", true)
                }
                break
            }
            if (jcase16 <= 61) {
                layer.tiledScene.speed = this.adjusted(layer.tiledScene.speed, 1)
                break
            }
            if (jcase16 <= 62) {
                layer.tiledScene.mode = this.s(1)
                break
            }
            if (jcase16 <= 63) {
                layer.tiledScene.index = JR.d2i(this.adjusted(layer.tiledScene.index, 1))
                break
            }
            if (jcase16 <= 64) {
                layer.tiledScene.file = this.p(1)
                break
            }
            if (jcase16 <= 65) {
                this.state.topDown.ignoreDefaultControls(layer, (JR.objectEquals("yes", this.p(2)) || JR.equalsIgnoreCase("true", this.p(2))))
                break
            }
            if (jcase16 <= 66) {
                speedSetting = _type.endsWith("::MaxSpeed")
                motionSetting = this.state.topDown.setting(layer, speedSetting, _initialMotionSetting)
                this.state.topDown.configure(layer, speedSetting, this.adjusted(motionSetting, 2))
                break
            }
            if (jcase16 <= 67) {
                this.state.topDown.control(layer, "Left")
                break
            }
            if (jcase16 <= 68) {
                this.state.topDown.control(layer, "Right")
                break
            }
            if (jcase16 <= 69) {
                this.state.topDown.control(layer, "Up")
                break
            }
            if (jcase16 <= 70) {
                this.state.topDown.control(layer, "Down")
                break
            }
            if (jcase16 <= 71) {
                this.state.topDown.control(layer, this.s(2))
                break
            }
            if (jcase16 <= 72) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dash(layer)
                }
                break
            }
            if (jcase16 <= 73) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.platforms.dive(layer)
                }
                break
            }
            if (jcase16 <= 74) {
                this.state.hedgehog.control(layer, "Left")
                break
            }
            if (jcase16 <= 75) {
                this.state.hedgehog.control(layer, "Right")
                break
            }
            if (jcase16 <= 76) {
                this.state.hedgehog.control(layer, "Jump")
                break
            }
            if (jcase16 <= 77) {
                this.state.platforms.control(layer, "Left")
                break
            }
            if (jcase16 <= 78) {
                this.state.platforms.control(layer, "Right")
                break
            }
            if (jcase16 <= 79) {
                this.state.platforms.control(layer, "Up")
                break
            }
            if (jcase16 <= 80) {
                this.state.platforms.control(layer, "Down")
                break
            }
            if (jcase16 <= 81) {
                this.state.platforms.control(layer, "Ladder")
                break
            }
            if (jcase16 <= 82) {
                this.state.platforms.control(layer, "Jump")
                break
            }
            if (jcase16 <= 83) {
                this.state.tweens.stop(layer, this.s(2), (JR.objectEquals("yes", this.p(3)) || (this.p(3) == "true")))
                break
            }
            if (jcase16 <= 84) {
                this.state.tweens.startVariable(layer, this.s(2), this.structurePath(this.p(3)), this.variables, this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(((1000 * this.n(6)))), (JR.objectEquals("yes", this.p(7)) || (this.p(7) == "true")))
                break
            }
            if (jcase16 <= 85) {
                this.state.tweens.startOpacity(layer, this.s(3), this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(((1000 * this.n(6)))), (JR.objectEquals("yes", this.p(7)) || (this.p(7) == "true")))
                break
            }
            if (jcase16 <= 86) {
                this.state.tweens.startOpacity(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(((this.n(5) * ((_type.endsWith("Tween2") ? 1000 : 1))))), ((JR.objectEquals("yes", this.p(6)) || JR.objectEquals("oui", this.p(6))) || (this.p(6) == "true")))
                break
            }
            if (jcase16 <= 87) {
                this.state.tweens.startScale(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JR.round((this.n(6) * ((_type.endsWith("Tween2") ? 1000 : 1)))), ((JR.objectEquals("yes", this.p(7)) || JR.objectEquals("oui", this.p(7))) || (this.p(7) == "true")))
                break
            }
            if (jcase16 <= 88) {
                this.state.tweens.startAngle(layer, this.s(2), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(this.n(5)), (JR.objectEquals("yes", this.p(6)) || JR.objectEquals("oui", this.p(6))))
                break
            }
            if (jcase16 <= 89) {
                this.state.tweens.startPosition(layer, this.s(2), this.n(3), this.n(4), this.s(5), this.state.sceneTime(), JR.d2l(((this.n(6) * ((_type.endsWith("Tween2") ? 1000 : 1))))), (JR.objectEquals("yes", this.p(7)) || JR.objectEquals("oui", this.p(7))))
                break
            }
            if (jcase16 <= 90) {
                this.state.tweens.start(layer, this.s(2), _type.endsWith("XTween2"), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(((this.n(5) * 1000))), ((JR.objectEquals("yes", this.p(6)) || JR.objectEquals("oui", this.p(6))) || (this.p(6) == "true")))
                break
            }
            if (jcase16 <= 91) {
                this.state.tweens.start(layer, this.s(2), _type.endsWith("XTween"), this.n(3), this.s(4), this.state.sceneTime(), JR.d2l(this.n(5)), (JR.objectEquals("yes", this.p(6)) || JR.objectEquals("oui", this.p(6))))
                break
            }
            if (jcase16 <= 92) {
                x = (JR.objectEquals(_type, "SetCenterY") ? layer.getXP() : this.centerPosition(layer.getXP(), layer.gdObject.width, 1))
                y = (JR.objectEquals(_type, "SetCenterX") ? layer.getYP() : this.centerPosition(layer.getYP(), layer.gdObject.height, (JR.objectEquals(_type, "SetCenter") ? 3 : 1)))
                layer.setPosition(x, y, layer.getZP())
                layer.updateGDObject(0)
                break
            }
            if (jcase16 <= 93) {
                this.state.platforms.setMaximumSpeed(layer, this.speedValue(this.state.platforms.maximumSpeed(layer), 2))
                break
            }
            if (jcase16 <= 94) {
                duration = this.adjusted(layer.gdObject.animationMixingDuration, 1)
                if (Float.isFinite(duration)) {
                    layer.gdObject.animationMixingDuration = JR.dmax(0, duration)
                }
                break
            }
            if (jcase16 <= 95) {
                layer.gdObject.timeScale = this.speedValue(layer.gdObject.timeScale, (JR.objectEquals("ChangeAnimationSpeedScale", _type) ? 1 : 2))
                break
            }
            if (jcase16 <= 96) {
                layer.setVisible(JR.objectEquals(_type, "Show"))
                break
            }
            if (jcase16 <= 97) {
                layer.pauseAnimation()
                break
            }
            if (jcase16 <= 98) {
                layer.animationPaused = false
                break
            }
            if (jcase16 <= 99) {
                layer.changeFrame(JR.d2i(this.n(2)))
                break
            }
            if (jcase16 <= 100) {
                animationOperand = (JR.objectEquals("ChangeAnimation", _type) ? 2 : 3)
                if ((JR.objectEquals("=", this.p(JR.i32(animationOperand - 1))) && this.p(animationOperand).startsWith("\""))) {
                    if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(animationOperand)))) {
                        layer.resetAnimation()
                    }
                    break
                }
                oldAnimation = layer.gdObject.animation
                change = JR.d2i(this.n(animationOperand))
                nextAnimation = 0
                var jswitch17 = this.p(JR.i32(animationOperand - 1))
                if (jswitch17 == "+") {
                        nextAnimation = JR.i32(oldAnimation + change)
                        
                } else if (jswitch17 == "-") {
                        nextAnimation = JR.i32(oldAnimation - change)
                        
                } else if (jswitch17 == "*") {
                        nextAnimation = JR.imul(oldAnimation, change)
                        
                } else if (jswitch17 == "/") {
                        if ((change == 0)) {
                            return
                        }
                        nextAnimation = JR.idiv(oldAnimation, change)
                        
                } else {
                        nextAnimation = change
                }
                if (layer.gdObject.setAnimationByIndex(nextAnimation)) {
                    layer.resetAnimation()
                }
                break
            }
            if (jcase16 <= 101) {
                nameIndex = (JR.objectEquals(_type, "SetAnimationName") ? 1 : 3)
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(nameIndex)))) {
                    layer.resetAnimation()
                }
                break
            }
            if (jcase16 <= 102) {
                layer.setText(this.s(3))
                break
            }
            if (jcase16 <= 103) {
                GDTextInputFocus.getInstance().focus(layer)
                break
            }
            if (jcase16 <= 104) {
                layer.setText((JR.objectEquals("+", this.p(1)) ? JR.str(layer.Text()) + JR.str(this.s(2)) : this.s(2)))
                break
            }
            if (jcase16 <= 105) {
                this.state.platforms.jumpSpeed(layer, this.adjusted(this.state.platforms.jumpSpeed(layer), 2))
                break
            }
            if (jcase16 <= 106) {
                this.state.platforms.gravity(layer, this.adjusted(this.state.platforms.gravity(layer), 2))
                break
            }
            if (jcase16 <= 107) {
                this.state.platforms.maxFall(layer, this.adjusted(this.state.platforms.maxFall(layer), 2))
                break
            }
            if (jcase16 <= 108) {
                this.state.platforms.sustain(layer, this.adjusted(this.state.platforms.sustain(layer), 2))
                break
            }
            if (jcase16 <= 109) {
                this.state.platforms.jumpHeight(layer, this.n(2))
                break
            }
            if (jcase16 <= 110) {
                if (true) {
                    var jumpPainters = ArrayList.new()
                    this.collect(this.p(2), jumpPainters)
                    for (jumpPainter in JR.iterable(jumpPainters)) {
                        if ((jumpPainter.primitiveDrawing is GDPrimitiveDrawing)) {
                            this.state.platforms.drawJump(layer, jumpPainter.primitiveDrawing)
                        }
                    }
                    break
                }
            }
            if (jcase16 <= 111) {
                if ((layer.primitiveDrawing is GDPrimitiveDrawing)) {
                    (layer.primitiveDrawing).clearShapes()
                }
                break
            }
            if (jcase16 <= 112) {
                this.state.platforms.allowJump(layer)
                break
            }
            if (jcase16 <= 113) {
                this.state.platforms.control(layer, this.s(2))
                break
            }
            if (jcase16 <= 114) {
                if (true) {
                    var destination = this.s(1)
                    var anyType = layer.gdObject
                    if (JR.objectEquals(destination, anyType.gdLayerName)) {
                        break
                    }
                    var offset = this.state.layerDepthOffset(destination)
                    anyType.gdLayerName = destination
                    if (((offset > 200) || (anyType.placementDepthBase > 200))) {
                        var logical = JR.i32(anyType.zOrder - anyType.placementDepthBase)
                        anyType.placementDepthBase = offset
                        anyType.zOrder = JR.i32(logical + offset)
                        if ((layer.getZP() != anyType.zOrder)) {
                            layer.setPosition(layer.getXP(), layer.getYP(), anyType.zOrder)
                            this.state.updateDepth(layer)
                        }
                    }
                    break
                }
            }
            if (jcase16 <= 115) {
                if ((JR.objectEquals("+", this.p(1)) && JR.objectEquals("+", this.p(3)))) {
                    this.state.eventForces.moveBy(layer, this.n(2), this.n(4), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    break
                }
                nextX = JR.d2i(((this.n(2) * ((JR.objectEquals("*", this.p(1)) ? layer.gdObject.X() : 1)))))
                nextY = JR.d2i(((this.n(4) * ((JR.objectEquals("*", this.p(3)) ? layer.gdObject.Y() : 1)))))
                layer.gdObject.setX(nextX)
                layer.gdObject.setY(nextY)
                layer.updatePosition()
                break
            }
            if (jcase16 <= 116) {
                horizontal = (JR.objectEquals(_type, "MettreX") || JR.objectEquals(_type, "SetX"))
                current = (horizontal ? layer.gdObject.X() : layer.gdObject.Y())
                operand = this.n(2)
                result = 0
                var jswitch18 = this.p(1)
                if (jswitch18 == "=" || jswitch18 == "") {
                        result = JR.d2i(operand)
                        
                } else if (jswitch18 == "+") {
                        result = JR.d2i(((current + operand)))
                        
                } else if (jswitch18 == "-") {
                        result = JR.d2i(((current - operand)))
                        
                } else if (jswitch18 == "*") {
                        result = JR.d2i(((current * operand)))
                        
                } else if (jswitch18 == "/") {
                        if ((operand == 0)) {
                            return
                        }
                        result = JR.d2i(((current / operand)))
                        
                } else {
                        Fiber.abort(JR.exception("IllegalArgumentException", this.p(1)))
                }
                if (horizontal) {
                    layer.gdObject.setX(result)
                } else {
                    layer.gdObject.setY(result)
                }
                layer.updatePosition()
                break
            }
            if (jcase16 <= 117) {
                layer.gdObject.video.play()
                break
            }
            if (jcase16 <= 118) {
                layer.gdObject.video.pause()
                break
            }
            if (jcase16 <= 119) {
                layer.gdObject.video.mute((JR.equalsIgnoreCase("yes", this.p(1)) || JR.equalsIgnoreCase("true", this.p(1))))
                break
            }
            if (jcase16 <= 120) {
                layer.gdObject.video.loop((JR.equalsIgnoreCase("yes", this.p(1)) || JR.equalsIgnoreCase("true", this.p(1))))
                break
            }
            if (jcase16 <= 121) {
                layer.gdObject.video.volume(this.adjusted(layer.gdObject.video.volume(), 1))
                break
            }
            if (jcase16 <= 122) {
                layer.gdObject.video.seek(this.adjusted(layer.gdObject.video.time(), 1))
                break
            }
            if (jcase16 <= 123) {
                field = (this.p(1).contains("[") ? this.structurePath(this.p(1)) : this.p(1))
                number = this.n(3)
                priorNumber = ((JR.objectEquals("=", this.p(2)) || !this.variables.has(layer.gdObject, field)) ? 0 : JR.doubleValue((this.variables.get(layer.gdObject, field))))
                updated = 0.0
                var jswitch19 = this.p(2)
                if (jswitch19 == "+") {
                        updated = (priorNumber + number)
                        
                } else if (jswitch19 == "-") {
                        updated = (priorNumber - number)
                        
                } else if (jswitch19 == "*") {
                        updated = (priorNumber * number)
                        
                } else if (jswitch19 == "/") {
                        if ((number == 0)) {
                            return
                        }
                        updated = (priorNumber / number)
                        
                } else {
                        updated = number
                }
                this.variables.set(layer.gdObject, field, updated)
                break
            }
            if (jcase16 <= 124) {
                this.bounce(layer)
                break
            }
            if (jcase16 <= 125) {
                layer.control().setMaximum(this.adjusted(layer.control().maximum(), 1))
                break
            }
            if (jcase16 <= 126) {
                if (layer.viewControl.isMeter()) {
                    layer.control().setValue(this.adjusted(layer.control().value(), 1))
                    break
                }
                layer.setBarValue(this.adjusted(layer.barValue(), 1))
                break
            }
            if (jcase16 <= 127) {
                layer.setBarValue(this.adjusted(layer.barValue(), 1))
                break
            }
            if (jcase16 <= 128) {
                layer.abilities.add(this.s(1), this.s(2), this.s(3), this.s(4), this.n(5), JR.d2i(this.n(6)))
                break
            }
            if (jcase16 <= 129) {
                layer.abilities.lock(this.s(1), ((JR.objectEquals("yes", this.p(2)) || JR.objectEquals("oui", this.p(2))) || (this.p(2) == "true")))
                break
            }
            if (jcase16 <= 130) {
                layer.abilities.highlight(this.s(1), ((JR.objectEquals("yes", this.p(2)) || JR.objectEquals("oui", this.p(2))) || (this.p(2) == "true")))
                break
            }
            if (jcase16 <= 131) {
                layer.abilities.reset()
                break
            }
            if (jcase16 <= 132) {
                layer.setScore(this.adjusted(layer.score(), 1))
                break
            }
            if (jcase16 <= 133) {
                if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(this.s(1)))) {
                    layer.resetAnimation()
                }
                break
            }
            if (jcase16 <= 134) {
                layer.textStyle().fontPixels = this.adjusted(layer.textStyle().fontPixels, 1)
                layer.textStyle().refreshDimensions()
                break
            }
            if (jcase16 <= 135) {
                layer.textStyle().fontScale = (this.adjusted(layer.textStyle().fontScale, 1)).abs
                layer.textStyle().refreshDimensions()
                break
            }
            if (jcase16 <= 136) {
                layer.textStyle().naturalWrap = this.adjusted(layer.textStyle().naturalWrap, 1)
                layer.textStyle().refreshDimensions()
                break
            }
            if (jcase16 <= 137) {
                layer.textStyle().wrap = (0).max(JR.d2i(this.adjusted(layer.textStyle().wrap, 1)))
                break
            }
            if (jcase16 <= 138) {
                layer.textStyle().color = GDRichText.rgb(this.s(1))
                break
            }
            if (jcase16 <= 139) {
                this.orbit(layer)
                break
            }
            if (jcase16 <= 140) {
                layer.gdObject.scaleY = JR.dmax(0, this.adjusted(layer.gdObject.scaleY, (JR.objectEquals(_type, "ChangeScaleHeight") ? 1 : 2)))
                layer.setScalable()
                layer.updateGDObject(0)
                layer.updateSize()
                break
            }
            if (jcase16 <= 141) {
                layer.setScaleWidth(JR.dmax(0, this.adjusted(layer.gdObject.scaleX, (JR.objectEquals(_type, "ChangeScaleWidth") ? 1 : 2))))
                break
            }
            if (jcase16 <= 142) {
                scaleValue = this.n(2)
                layer.gdObject.scaleX = scaleValue
                layer.gdObject.scaleY = scaleValue
                layer.updateSize()
                break
            }
            if (jcase16 <= 143) {
                layer.selector.unlocked = JR.d2i(this.adjusted(layer.selector.unlocked, 1))
                break
            }
            if (jcase16 <= 144) {
                starPath = this.structurePath(this.p(1))
                stars = this.variables.get(this.owner(starPath), starPath)
                if ((stars is List)) {
                    layer.selector.setStars(stars)
                }
                break
            }
            if (jcase16 <= 145) {
                layer.selector.goToLevel(JR.d2i(this.n(1)))
                break
            }
            if (jcase16 <= 146) {
                operandZ = this.n(2)
                layer.gdObject.zOrder = JR.d2i(((JR.objectEquals("+", this.p(1)) ? (layer.gdObject.zOrder + operandZ) : (JR.objectEquals("-", this.p(1)) ? (layer.gdObject.zOrder - operandZ) : operandZ))))
                if (JR.objectEquals("=", this.p(1))) {
                    layer.gdObject.zOrder = JR.i32(layer.gdObject.zOrder + layer.gdObject.placementDepthBase)
                }
                if ((layer.getZP() != layer.gdObject.zOrder)) {
                    layer.moveDXYZ(0, 0, JR.i32(layer.gdObject.zOrder - layer.getZP()))
                    this.state.updateDepth(layer)
                }
                break
            }
            if (jcase16 <= 147) {
                hitArgs = [_healthDefaults, layer, this.p(1), this.n(2), this.p(3), this.p(4)]
                _behaviorExpressions.get(_type).processExtensionParams(hitArgs, List.filled(6, 0), List.filled(6, 0), List.filled(6, 0.0))
                break
            }
            if (jcase16 <= 148) {
                healthArgs = ["", layer, this.p(1), this.n(2)]
                _behaviorExpressions.get(_type).processExtensionParams(healthArgs, List.filled(4, 0), List.filled(4, 0), List.filled(4, 0.0))
                break
            }
            if (jcase16 <= 149) {
                layer.gdObject.turret(this.p(1)).moveClockwise()
                break
            }
            if (jcase16 <= 150) {
                layer.gdObject.turret(this.p(1)).moveCounterClockwise()
                break
            }
            if (jcase16 <= 151) {
                layer.gdObject.turret(this.p(1)).moveToward(layer.gdObject, this.n(2), this.n(3), this.n(4))
                break
            }
            if (jcase16 <= 152) {
                layer.gdObject.turret(this.p(1)).aimToward(layer, this.n(2), this.n(3))
                break
            }
            if (jcase16 <= 153) {
                layer.gdObject.turret(this.p(1)).aim(layer, this.n(2))
                break
            }
            if (jcase16 <= 154) {
                if (true) {
                    var centers = ArrayList.new()
                    this.collect(this.p(1), centers)
                    if (centers.isEmpty()) {
                        break
                    }
                    var pivot = this.sourceLayer(centers).gdObject
                    var radius = this.n(2)
                    var bearing = ((this.n(3)) * Num.pi / 180)
                    layer.setPosition(JR.i32(JR.i32(JR.round((pivot.CenterX() + (radius * (bearing).cos)))) - JR.idiv(layer.gdObject.width, 2)), JR.i32(JR.i32(JR.round((pivot.CenterY() + (radius * (bearing).sin)))) - JR.idiv(layer.gdObject.height, 2)), layer.getZP())
                    layer.updateGDObject(0)
                    break
                }
            }
            if (jcase16 <= 155) {
                if (true) {
                    var radius = this.n(3)
                    var bearing = ((this.n(4)) * Num.pi / 180)
                    layer.setPosition(JR.i32(JR.i32(JR.round((this.n(1) + (radius * (bearing).cos)))) - JR.idiv(layer.gdObject.width, 2)), JR.i32(JR.i32(JR.round((this.n(2) + (radius * (bearing).sin)))) - JR.idiv(layer.gdObject.height, 2)), layer.getZP())
                    layer.updateGDObject(0)
                    break
                }
            }
            if (jcase16 <= 156) {
                this.state.attracted.remove(layer)
                break
            }
            if (jcase16 <= 157) {
                magnets = ArrayList.new()
                this.collect(this.p(2), magnets)
                if (magnets.isEmpty()) {
                    break
                }
                magnet = this.sourceLayer(magnets)
                magneticX = JR.i32(magnet.gdObject.CenterX() - layer.gdObject.CenterX())
                magneticY = JR.i32(magnet.gdObject.CenterY() - layer.gdObject.CenterY())
                separation = JR.hypot(magneticX, magneticY)
                if ((separation < this.n(3))) {
                    this.state.attracted.put(layer, true)
                }
                if (this.state.attracted.containsKey(layer)) {
                    if (((separation == 0) || GDInstruction.intersects(layer, magnet))) {
                        this.state.eventForces.stop(layer)
                    } else {
                        var speed = this.n(4)
                        if (Double.isFinite(speed)) {
                            this.state.eventForces.impulse(layer, (((magneticY).atan(magneticX)) * 180 / Num.pi), speed, this.util.globalsGameTickTimeDelayHelper.timeDelta)
                        }
                    }
                    if (((!JR.objectEquals("yes", this.p(5)) && !(this.p(5) == "true")) && (separation >= this.n(3)))) {
                        this.state.attracted.remove(layer)
                    }
                }
                break
            }
            if (jcase16 <= 158) {
                layer.rectanglePath.toggle()
                break
            }
            if (jcase16 <= 159) {
                layer.rectanglePath.corner(this.s(2))
                break
            }
            if (jcase16 <= 160) {
                layer.rectanglePath.set(JR.substring(_type, JR.i32(JR.lastIndexOf(_type, ":".bytes[0]) + 1)), this.n(2))
                break
            }
            if (jcase16 <= 161) {
                this.state.curves.assign(layer, this.s(2), (JR.objectEquals("yes", this.p(4)) || JR.objectEquals("true", this.p(4))))
                break
            }
            if (jcase16 <= 162) {
                this.state.curves.position(layer, this.n(3))
                break
            }
            if (jcase16 <= 163) {
                this.state.curves.accelerate(layer, this.n(2), this.n(3))
                break
            }
            if (jcase16 <= 164) {
                destinations = ArrayList.new()
                this.collect(this.p(1), destinations)
                if (destinations.isEmpty()) {
                    break
                }
                target = destinations.get(0).gdObject
                heading = (((JR.i32(target.CenterY() - layer.gdObject.CenterY())).atan(JR.i32(target.CenterX() - layer.gdObject.CenterX()))) * 180 / Num.pi)
                if (JR.objectEquals("TourneVers", _type)) {
                    if (((target.CenterX() != layer.gdObject.CenterX()) || (target.CenterY() != layer.gdObject.CenterY()))) {
                        layer.gdObject.setAngle(JR.i16(JR.round(heading)), layer)
                    }
                    break
                }
                if ((this.n(3) == 0)) {
                    this.state.eventForces.impulse(layer, heading, this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                } else if ((JR.objectEquals(_type, "AddForceTowardObject") && JR.objectEquals("1", this.p(3)))) {
                    this.state.eventForces.add(layer, heading, this.n(2))
                } else {
                    layer.AddForceUsingPolarCoordinates(heading, this.n(2), this.n(3))
                }
                break
            }
            if (jcase16 <= 165) {
                if (((((_accumulatedForce || _createdOrbitTarget) || this.p(2).contains(".Value("))) && (this.n(3) != 0))) {
                    this.state.eventForces.add(layer, this.n(1), this.n(2))
                } else if (((this.n(3) == 0) && !this.p(1).contains("LinearVelocityAngle("))) {
                    this.state.eventForces.impulse(layer, this.n(1), this.n(2), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                } else {
                    layer.AddForceUsingPolarCoordinates((this.p(1).contains("LinearVelocityAngle(") ? layer.linearVelocityAngle() : this.n(1)), this.n(2), this.n(3))
                }
                break
            }
            if (jcase16 <= 166) {
                forceX = this.n(1)
                forceY = this.n(2)
                if (JR.objectEquals("1", this.p(3))) {
                    this.state.eventForces.setVelocity(layer, forceX, forceY)
                } else {
                    this.state.eventForces.impulseXY(layer, forceX, forceY, this.util.globalsGameTickTimeDelayHelper.timeDelta, this.state.frameIndex())
                }
                break
            }
            if (jcase16 <= 167) {
                if (_unlinkOnDelete) {
                    GDInstruction.unlinkAll(layer)
                }
                this.state.forgetStroke(layer)
                this.state.flock.remove(layer)
                layer.setDestroyed(true)
                break
            }
            if (jcase16 <= 168) {
                this.state.pauseObjectTimer(layer, this.s(1), JR.objectEquals("PauseObjectTimer", _type))
                break
            }
            if (jcase16 <= 169) {
                this.state.removeObjectTimer(layer, this.s(1))
                break
            }
            if (jcase16 <= 170) {
                this.state.resetObjectTimer(layer, this.s(1))
                break
            }
            if (jcase16 <= 171) {
                layer.pathOverlay = this.state.paths
                break
            }
            if (jcase16 <= 172) {
                this.state.paths.setSpeedLimit(layer, this.adjusted(this.state.paths.limit(layer), 2))
                break
            }
            if (jcase16 <= 173) {
                walking = this.state.topDown.moving(layer)
                navigating = (this.state.enabled(layer, this.p(2)) && (this.state.navigation.distanceSquared(layer) > 9))
                this.state.enableBehavior(layer, this.p(4), walking)
                this.state.enableBehavior(layer, this.p(5), navigating)
                if (((!walking && !navigating) && layer.gdObject.setAnimation(layer.gdObject.getAnimation("Idle")))) {
                    layer.resetAnimation()
                }
                break
            }
            if (jcase16 <= 174) {
                if (this.state.enabled(layer, this.p(1))) {
                    this.state.navigation.destination(layer, JR.i32(JR.round(this.n(2))), JR.i32(JR.round(this.n(3))))
                }
                break
            }
            if (jcase16 <= 175) {
                this.state.paths.destination(layer, JR.d2i(this.n(3)), JR.d2i(this.n(4)))
                break
            }
            if (jcase16 <= 176) {
                if (!_creationBindings.isEmpty()) {
                    this.state.activateJoystick(layer, _creationBindings.get(0))
                }
                break
            }
            if (jcase16 <= 177) {
                fromAngle = layer.gdObject.Angle()
                angleDistance = JR.IEEEremainder((this.n(1) - fromAngle), 360)
                turnLimit = ((this.n(2) == 0) ? 180 : ((this.n(2)).abs * this.util.TimeDelta()))
                layer.gdObject.setAngle(JR.i16(JR.round((fromAngle + JR.dmax(-turnLimit, JR.dmin(turnLimit, angleDistance))))), layer)
                break
            }
            if (jcase16 <= 178) {
                layer.setUnits(this.n(2))
                break
            }
            if (jcase16 <= 179) {
                layer.textureOffsetX = this.adjusted(layer.textureOffsetX, 1)
                break
            }
            if (jcase16 <= 180) {
                layer.textureOffsetY = this.adjusted(layer.textureOffsetY, 1)
                break
            }
            if (jcase16 <= 181) {
                barriers = ArrayList.new()
                this.collect(this.p(1), barriers)
                for (barrier in JR.iterable(barriers)) {
                    if (((barrier != layer) && !barrier.isDestroyed())) {
                        if (this.state.navigation.containsObstacle(barrier)) {
                            this.state.topDown.useNavigationCollision(layer)
                        } else {
                            this.state.topDown.separate(layer, barrier)
                        }
                    }
                }
                break
            }
            if (jcase16 <= 182) {
                aimX = (this.n(1) - layer.gdObject.CenterX())
                aimY = (this.n(2) - layer.gdObject.CenterY())
                if (((aimX != 0) || (aimY != 0))) {
                    var targetHeading = (((aimY).atan(aimX)) * 180 / Num.pi)
                    if (JR.objectEquals("1", this.p(4))) {
                        this.state.eventForces.add(layer, targetHeading, this.n(3))
                    } else {
                        this.state.eventForces.impulse(layer, targetHeading, this.n(3), this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
                break
            }
            if (jcase16 <= 183) {
                dx = ((this.n(1) - layer.gdObject.X()) - (layer.gdObject.width * 0.5))
                dy = ((this.n(2) - layer.gdObject.Y()) - (layer.gdObject.height * 0.5))
                if (((dx != 0) || (dy != 0))) {
                    var destination = (((dy).atan(dx)) * 180 / Num.pi)
                    var speed = (this.n(3)).abs
                    var limit = ((speed == 0) ? 180 : (speed * this.util.TimeDelta()))
                    var rotation = JR.IEEEremainder((destination - layer.gdObject.Angle()), 360)
                    var angle = (layer.gdObject.Angle() + JR.dmax(-limit, JR.dmin(limit, rotation)))
                    layer.gdObject.setAngle(JR.i16(JR.round(angle)), layer)
                }
                break
            }
            if (jcase16 <= 184) {
                setting = (((_parameters.count > 2) && !this.p(2).isEmpty) ? this.p(2) : this.p(1))
                this.state.setSwitch(layer, (JR.equalsIgnoreCase("yes", setting) || (setting == "true")))
                break
            }
            if (jcase16 <= 185) {
                this.state.physics().dragButton(layer, this.s(3))
                break
            }
            if (jcase16 <= 186) {
                this.state.physics().release(layer)
                break
            }
            if (jcase16 <= 187) {
                this.state.physics().dragSetting(layer, JR.substring(_type, JR.i32(JR.lastIndexOf(_type, "::") + 2)), this.n(3))
                break
            }
            if (jcase16 <= 188) {
                this.variables.set(layer.gdObject, JR.str("__behavior." + JR.str(this.p(1))) + ".RotationSpeed", this.n(2))
                break
            }
            if (jcase16 <= 189) {
                this.state.panelControls.set(layer, this.n(2))
                break
            }
            if (jcase16 <= 190) {
                this.state.enableBehavior(layer, "PanelSpriteSlider", ((JR.objectEquals("yes", this.p(1)) || JR.objectEquals("oui", this.p(1))) || (this.p(1) == "true")))
                break
            }
            if (jcase16 <= 191) {
                layer.control().setChecked(this.copySetting(2))
                break
            }
            if (jcase16 <= 192) {
                inputValue = JR.dmin(this.n(2), this.state.sliderMaximum.getOrDefault(layer, Double.MAX_VALUE))
                this.state.sliderValues.put(layer, inputValue)
                if (this.state.hasViewControl(layer)) {
                    layer.control().setValue(inputValue)
                }
                break
            }
            if (jcase16 <= 193) {
                if (true) {
                    var maximum = this.n(2)
                    this.state.sliderMaximum.put(layer, maximum)
                    this.state.sliderValues.put(layer, JR.dmin(maximum, this.state.sliderValues.getOrDefault(layer, 0.0)))
                    if (this.state.hasViewControl(layer)) {
                        layer.control().setMaximum(maximum)
                    }
                    break
                }
            }
            if (jcase16 <= 194) {
                layer.bitmapText.setTint(GDInstruction.tintColor(this.s(1)))
                break
            }
            if (jcase16 <= 195) {
                layer.bitmapText.setText(JR.str(((JR.objectEquals("+", this.p(1)) ? layer.bitmapText.text() : ""))) + JR.str(this.s(2)))
                break
            }
            if (jcase16 <= 196) {
                this.state.platforms.mapControls(layer, this.p(2), this.p(3), this.p(4), this.p(5), this.p(6))
                break
            }
            if (jcase16 <= 197) {
                this.recolor(layer)
                break
            }
            if (jcase16 <= 198) {
                layer.recolorizer = GDRecolorizer.EMPTY
                break
            }
            if (jcase16 <= 199) {
                tint = (this.p(1).contains("RandomColor::") ? (JR.or(0xff000000, this.util.Random(0xffffff))) : GDInstruction.tintColor(this.s(1)))
                layer.gdObject.basicColor = this.util.createTint(tint)
                layer.setBasicColor(layer.gdObject.basicColor)
                break
            }
            if (jcase16 <= 200) {
                changeWidth = _type.endsWith("::SetWidth")
                dimension = (0).max(JR.i32(JR.round(this.adjusted((changeWidth ? layer.gdObject.width : layer.gdObject.height), 2))))
                layer.gdObject.updateSize((changeWidth ? dimension : layer.gdObject.width), (changeWidth ? layer.gdObject.height : dimension))
                layer.updateSize()
                break
            }
            if (jcase16 <= 201) {
                layer.gdObject.updateSize((0).max(JR.i32(JR.round(this.adjusted(layer.gdObject.width, 1)))), layer.gdObject.height)
                layer.updateSize()
                break
            }
            if (jcase16 <= 202) {
                operatorIndex = (JR.objectEquals(_type, "OpacityCapability::OpacityBehavior::SetValue") ? 2 : 1)
                value = this.n(JR.i32(operatorIndex + 1))
                opacity = 0.0
                var jswitch20 = this.p(operatorIndex)
                if (jswitch20 == "+") {
                        opacity = (layer.gdObject.opacity + value)
                        
                } else if (jswitch20 == "-") {
                        opacity = (layer.gdObject.opacity - value)
                        
                } else if (jswitch20 == "*") {
                        opacity = (layer.gdObject.opacity * value)
                        
                } else if (jswitch20 == "/") {
                        opacity = ((value == 0) ? layer.gdObject.opacity : (layer.gdObject.opacity / value))
                        
                } else {
                        opacity = value
                }
                layer.gdObject.opacity = (0).max((255).min(opacity))
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                break
            }
            if (jcase16 <= 203) {
                scale = this.adjusted(layer.gdObject.scaleX, 2)
                layer.gdObject.scaleX = scale
                layer.gdObject.scaleY = scale
                layer.setScalable()
                layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                break
            }
            if (jcase16 <= 204) {
                this.state.eventForces.rotate(layer, (this.n(1) * this.util.TimeDelta()))
                break
            }
            if (jcase16 <= 205) {
                delta = this.n(2)
                previous = layer.gdObject.Angle()
                layer.gdObject.setAngle(JR.i16(JR.d2i(((JR.objectEquals("+", this.p(1)) ? (previous + delta) : (JR.objectEquals("-", this.p(1)) ? (previous - delta) : delta))))), layer)
                break
            }
            if (jcase16 <= 206) {
                this.state.eventForces.stop(layer)
                break
            }
            if (jcase16 <= 207) {
                prefix = ((JR.objectEquals("+", this.p(2)) && this.variables.has(layer.gdObject, this.p(1))) ? JR.objectString(this.variables.get(layer.gdObject, this.p(1))) : "")
                this.variables.set(layer.gdObject, this.p(1), JR.str(prefix) + JR.str(this.s(3)))
                break
            }
            if (jcase16 <= 208) {
                if (((this.selection.size() == 1) || this.state.dropped(layer))) {
                    var milliseconds = (this.n(2) * ((_type.endsWith("DraggingS") ? 1000 : 1)))
                    this.state.cancelDrag(layer, JR.round(milliseconds), this.s(3))
                }
                break
            }
            if (jcase16 <= 209) {
                this.state.unstick(layer)
                break
            }
            if (jcase16 <= 210) {
                bases = ArrayList.new()
                this.collect(this.p(2), bases)
                if (!bases.isEmpty()) {
                    var base = this.sourceLayer(bases)
                    if (((this.instanceFilters.count > 0) && (bases.size() > 1))) {
                        for (candidate in JR.iterable(bases)) {
                            if (GDInstruction.intersects(layer, candidate)) {
                                base = candidate
                                break
                            }
                        }
                    }
                    this.state.stick(layer, base)
                }
                break
            }
            if (jcase16 <= 211) {
                if (JR.equalsIgnoreCase("Toggle", this.p(2))) {
                    this.toggle(layer.gdObject, this.p(1))
                } else {
                    this.variables.set(layer.gdObject, this.p(1), ((this.p(2) == "true") || JR.objectEquals("yes", this.p(2))))
                }
                break
            }
            if (jcase16 <= 212) {
                this.toggle(layer.gdObject, this.p(1))
                break
            }
            if (jcase16 <= 213) {
                this.variables.pushString(layer.gdObject, this.p(1), this.s(2))
                break
            }
            if (jcase16 <= 214) {
                this.variables.resize(layer.gdObject, this.p(1), JR.d2i(this.n(2)), 0, false)
                break
            }
            if (jcase16 <= 215) {
                this.variables.resize(layer.gdObject, this.p(1), 0, this.n(2), true)
                break
            }
            if (jcase16 <= 216) {
                effect = this.s(1)
                if (!layer.gdObject.hasEffect(effect)) {
                    return
                }
                effects = this.state.effects(layer)
                if (JR.objectEquals(_type, "EnableEffect")) {
                    effects.put(effect, JR.str((JR.objectEquals("yes", this.p(2)) || JR.objectEquals("oui", this.p(2)))))
                } else {
                    effects.put(JR.str(JR.str(effect) + "/") + JR.str(this.s(2)), (JR.objectEquals(_type, "SetEffectDoubleParameter") ? JR.float(this.n(3)) : this.s(3)))
                }
                this.applyEffectColor(layer, effect, effects)
            }
            break
        }
        }
    }
    

    static tintColor(color) {
        if (((JR.length(color) == 7) && color.startsWith("#"))) {
            return JR.or(0xff000000, JR.parseInt(JR.substring(color, 1), 16))
        }
        var first = JR.indexOf(color, ";".bytes[0])
        var last = JR.lastIndexOf(color, ";".bytes[0])
        if (((first < 1) || (last <= first))) {
            Fiber.abort(JR.exception("NumberFormatException", color))
        }
        return BasicColorUtil.getInstance().getARGB(255, JR.parseInt(JR.substring(color, 0, first).trim(), 10), JR.parseInt(JR.substring(color, JR.i32(first + 1), last).trim(), 10), JR.parseInt(JR.substring(color, JR.i32(last + 1)).trim(), 10))
    }
    

    applyEffectColor(layer, effect, effects) {
        var color = effects.getOrDefault(JR.str(effect) + "/color", "")
        if (JR.objectEquals("false", effects.get(effect))) {
            if ((JR.objectEquals(effect, effects.get("/activeColor")) && this.state.originalColors.containsKey(layer))) {
                layer.gdObject.basicColor = this.state.originalColors.remove(layer)
                layer.setBasicColor(layer.gdObject.basicColor)
                effects.remove("/activeColor")
            }
            return
        }
        if (color.isEmpty) {
            return
        }
        var argb = 0
        var jerror2 = Fiber.new {
            argb = GDInstruction.tintColor(color)
        }.try()
        if (jerror2 != null) {
            var jcaught2 = JR.caught(jerror2)
            if (JR.isA(jcaught2, "NumberFormatException")) {
                var invalidColor = jcaught2
            return
            } else {
                Fiber.abort(jcaught2)
            }
        }
        if (!this.state.originalColors.containsKey(layer)) {
            this.state.originalColors.put(layer, layer.gdObject.basicColor)
        }
        effects.put("/activeColor", effect)
        layer.gdObject.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(argb)
        layer.setBasicColor(layer.gdObject.basicColor)
    }
    

    static clamp(offset, min, max, size) {
        if ((JR.i32(max - min) < size)) {
            return JR.i32(min + JR.idiv((JR.i32(JR.i32(max - min) - size)), 2))
        }
        return (min).max((offset).min(JR.i32(max - size)))
    }
    

    expressionProperty(anyType, name) {
        if (((JR.objectEquals("ClampCamera", _type) || JR.objectEquals("SetCameraCenterX", _type)) || JR.objectEquals("SetCameraCenterY", _type))) {
            if (JR.objectEquals("X", name)) {
                return JR.i32(JR.i32(anyType.X() + this.state.cameraLeft(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, true))
            }
            if (JR.objectEquals("Y", name)) {
                return JR.i32(JR.i32(anyType.Y() + this.state.cameraTop(anyType.gdLayerName)) - this.state.projectedOrigin(anyType.gdLayerName, false))
            }
        }
        return super.expressionProperty(anyType, name)
    }
    

    pickedViewLayer() {
        for (layer in JR.iterable(this.context)) {
            if (((layer != null) && this.selection.contains(layer))) {
                return layer
            }
        }
        return this.selection.get(0)
    }
    

    clampCamera() {
        var name = this.s(5)
        var width = this.util.SceneWindowWidth()
        var height = this.util.SceneWindowHeight()
        var zoom = this.state.cameraZoom(name)
        var visibleWidth = (1).max(JR.i32(JR.round((width / zoom))))
        var visibleHeight = (1).max(JR.i32(JR.round((height / zoom))))
        var dx = JR.idiv((JR.i32(width - visibleWidth)), 2)
        var dy = JR.idiv((JR.i32(height - visibleHeight)), 2)
        var left = JR.i32(JR.d2i(this.n(1)) - dx)
        var top = JR.i32(JR.d2i(this.n(2)) - dy)
        var right = JR.i32(JR.d2i(this.n(3)) - dx)
        var bottom = JR.i32(JR.d2i(this.n(4)) - dy)
        this.state.limitFollow(name, left, top, right, bottom, visibleWidth, visibleHeight)
        this.setCameraOrigin(name, GDInstruction.clamp(this.state.cameraLeft(name), left, right, visibleWidth), GDInstruction.clamp(this.state.cameraTop(name), top, bottom, visibleHeight))
    }
    

    moveCamera(horizontal) {
        var name = this.s(3)
        var left = this.state.cameraLeft(name)
        var top = this.state.cameraTop(name)
        var halfSize = JR.idiv(((horizontal ? this.util.SceneWindowWidth() : this.util.SceneWindowHeight())), 2)
        var center = JR.i32(((horizontal ? left : top)) + halfSize)
        var operand = this.n(2)
        var next = 0
        var jswitch21 = this.p(1)
        if (jswitch21 == "+") {
                next = JR.d2i(((center + operand)))
                
        } else if (jswitch21 == "-") {
                next = JR.d2i(((center - operand)))
                
        } else if (jswitch21 == "*") {
                next = JR.d2i(((center * operand)))
                
        } else if (jswitch21 == "/") {
                if ((operand == 0)) {
                    return false
                }
                next = JR.d2i(((center / operand)))
                
        } else if (jswitch21 == "=" || jswitch21 == "") {
                next = JR.d2i(operand)
                
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", "Camera operator " + JR.str(this.p(1))))
        }
        if (_roomView) {
            this.state.centerWorldView(name, (horizontal ? JR.i32(next - halfSize) : left), (horizontal ? top : JR.i32(next - halfSize)))
        } else {
            this.setCameraOrigin(name, (horizontal ? JR.i32(next - halfSize) : left), (horizontal ? top : JR.i32(next - halfSize)))
        }
        return true
    }
    

    setCameraOrigin(name, nextX, nextY) {
        if ((this.state.hasPhysics() || this.state.platforms.hasBodies())) {
            this.state.centerWorldView(name, nextX, nextY)
            return
        }
        var deltaX = JR.i32(this.state.cameraLeft(name) - nextX)
        var deltaY = JR.i32(this.state.cameraTop(name) - nextY)
        if (((deltaX == 0) && (deltaY == 0))) {
            return
        }
        var manager = this.state.layerManager
        if ((manager != null)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < manager.getSize()))) break
                if ((manager.getLayerAt(i) is GDGameLayer)) {
                    var layer = manager.getLayerAt(i)
                    if (JR.objectEquals(name, layer.gdObject.gdLayerName)) {
                        layer.setPosition(JR.i32(layer.getXP() + deltaX), JR.i32(layer.getYP() + deltaY), layer.getZP())
                        layer.updateGDObject(this.util.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
                }
            }
        }
        this.state.cameraX.put(name, nextX)
        this.state.cameraY.put(name, nextY)
    }
    

    static hit(x, y, dx, dy, left, top, right, bottom, far) {
        var enter = 0
        var exit = 1
        if ((dx == 0)) {
            if (((x < left) || (x > right))) {
                return Double.NaN
            }
        } else {
            enter = JR.dmax(enter, ((((((dx > 0) ? left : right)) - x)) / dx))
            exit = JR.dmin(exit, ((((((dx > 0) ? right : left)) - x)) / dx))
        }
        if ((dy == 0)) {
            if (((y < top) || (y > bottom))) {
                return Double.NaN
            }
        } else {
            enter = JR.dmax(enter, ((((((dy > 0) ? top : bottom)) - y)) / dy))
            exit = JR.dmin(exit, ((((((dy > 0) ? bottom : top)) - y)) / dy))
        }
        return ((enter > exit) ? Double.NaN : (far ? exit : enter))
    }
    

    static boxHit(state, distance, left, top, right, bottom, z, depth) {
        var dx = (state.rayDX * distance)
        var dy = (state.rayDY * distance)
        var entry = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, false)
        var exit = GDInstruction.hit(state.rayX, state.rayY, dx, dy, left, top, right, bottom, true)
        var dz = (state.rayDZ * distance)
        if ((dz == 0)) {
            if (((state.rayZ < z) || (state.rayZ > (z + depth)))) {
                return Double.NaN
            }
        } else {
            entry = JR.dmax(entry, ((((((dz > 0) ? z : (z + depth))) - state.rayZ)) / dz))
            exit = JR.dmin(exit, ((((((dz > 0) ? (z + depth) : z)) - state.rayZ)) / dz))
        }
        return ((entry <= exit) ? (entry * distance) : Double.NaN)
    }
    

    castViewRay(picked) {
        if (!this.state.hasViewRay) {
            Fiber.abort(JR.exception("IllegalStateException", "Camera view ray unavailable"))
        }
        var range = this.n(2)
        if (!((range > 0))) {
            return false
        }
        this.collect(this.p(1), this.selection)
        var best = -1
        var nearest = Double.POSITIVE_INFINITY
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < this.selection.size()))) break
            var layer = this.selection.get(index)
            if (layer.isDestroyed()) {
                continue
            }
            var anyType = layer.gdObject
            if (!this.variables.has(anyType, "ProjectionDepth")) {
                continue
            }
            var z = JR.doubleValue((this.variables.get(anyType, "ProjectionZ")))
            var depth = JR.doubleValue((this.variables.get(anyType, "ProjectionDepth")))
            var hit = GDInstruction.boxHit(this.state, range, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), z, depth)
            if ((hit < nearest)) {
                nearest = hit
                best = index
            }
            }
        }
        if ((best < 0)) {
            return false
        }
        this.state.intersectionX = (this.state.rayX + (nearest * this.state.rayDX))
        this.state.intersectionY = (this.state.rayY + (nearest * this.state.rayDY))
        this.pick(picked, this.selection.get(best))
        return true
    }
    

    withRayMask(name, animation, polygons) {
        var masks = List.filled(JR.i32(_rayMasks.count + 1), null)
        JR.arraycopy(_rayMasks, 0, masks, 0, _rayMasks.count)
        masks[_rayMasks.count] = GDInstruction_RayMask.new(name, animation, polygons)
        _rayMasks = masks
        return this
    }
    

    static hitPolygon(points, x, y, dx, dy, far) {
        var best = Double.NaN
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 2)
                }
                jfirst = false
                if (!((i < points.count))) break
            var next = JR.irem((JR.i32(i + 2)), points.count)
            var edgeX = (points[next] - points[i])
            var edgeY = (points[JR.i32(next + 1)] - points[JR.i32(i + 1)])
            var cross = ((dx * edgeY) - (dy * edgeX))
            if (((cross).abs < 1e-10)) {
                continue
            }
            var px = (points[i] - x)
            var py = (points[JR.i32(i + 1)] - y)
            var t = ((((px * edgeY) - (py * edgeX))) / cross)
            var u = ((((px * dy) - (py * dx))) / cross)
            if (((((u < 0) || (u > 1)) || (t < 0)) || (t > 1))) {
                continue
            }
            if ((Double.isNaN(best) || ((far ? (t > best) : (t < best))))) {
                best = t
            }
            }
        }
        return best
    }
    

    spriteHit(anyType, x, y, dx, dy, far) {
        for (mask in JR.iterable(_rayMasks)) {
            if ((!JR.objectEquals(mask.name, anyType.name) || (mask.animation != anyType.animation))) {
                continue
            }
            if (((anyType.scaleX == 0) || (anyType.scaleY == 0))) {
                return Double.NaN
            }
            var originX = ((anyType.scaleX < 0) ? anyType.X2() : anyType.X())
            var originY = ((anyType.scaleY < 0) ? anyType.Y2() : anyType.Y())
            var best = Double.NaN
            for (polygon in JR.iterable(mask.polygons)) {
                var t = GDInstruction.hitPolygon(polygon, (((x - originX)) / anyType.scaleX), (((y - originY)) / anyType.scaleY), (dx / anyType.scaleX), (dy / anyType.scaleY), far)
                if ((Double.isNaN(best) || ((far ? (t > best) : (t < best))))) {
                    best = t
                }
            }
            return best
        }
        return GDInstruction.hit(x, y, dx, dy, anyType.X(), anyType.Y(), anyType.X2(), anyType.Y2(), far)
    }
    

    raycast(picked) {
        var x = this.n(1)
        var y = this.n(2)
        var polar = JR.objectEquals(_type, "Raycast")
        var first = this.n(3)
        var second = this.n(4)
        var dx = (polar ? ((((first) * Num.pi / 180)).cos * second) : (first - x))
        var dy = (polar ? ((((first) * Num.pi / 180)).sin * second) : (second - y))
        var far = _inverted
        var best = (far ? -1 : 2)
        var found = -1
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < this.selection.size()))) break
            var anyType = this.selection.get(i).gdObject
            var radians = (((polar ? anyType.Angle() : 0)) * Num.pi / 180)
            var cos = (radians).cos
            var sin = (radians).sin
            var ox = ((x + (_originX * (anyType.scaleX).abs)) - anyType.CenterX())
            var oy = ((y + (_originY * (anyType.scaleY).abs)) - anyType.CenterY())
            var fraction = this.spriteHit(anyType, ((anyType.CenterX() + (ox * cos)) + (oy * sin)), ((anyType.CenterY() + (oy * cos)) - (ox * sin)), ((dx * cos) + (dy * sin)), ((dy * cos) - (dx * sin)), far)
            if ((far ? (fraction >= best) : (fraction <= best))) {
                best = fraction
                found = i
            }
            }
        }
        if ((found < 0)) {
            return false
        }
        this.variables.set(this.scene, this.p(5), (x + (best * dx)))
        this.variables.set(this.scene, this.p(6), (y + (best * dy)))
        if ((_resultNode >= 0)) {
            var hits = this.state.picks(_resultNode)
            for (target in JR.iterable(this.selection)) {
                hits.consider(target)
            }
            hits.include(this.selection.get(found))
        }
        this.pick(picked, this.selection.get(found))
        return true
    }
}

import "../../../../java/lang/reflect/Array" for Array
import "../../../../java/lang/reflect/Modifier" for Modifier
import "../../../../org/allbinary/game/configuration/persistance/GDStructure" for GDStructure
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/game/layer/GDMarchingField" for GDMarchingField
import "../../../../org/allbinary/game/layer/GDRectanglePath" for GDRectanglePath
import "../../../../org/allbinary/game/layer/GDStrokeSurface" for GDStrokeSurface
import "../../../../org/allbinary/game/layer/GDWorldImage" for GDWorldImage
import "../../../../javax/microedition/lcdui/Image" for Image
import "../../../../org/allbinary/game/layer/GDRenderView" for GDRenderView
import "../../../../org/allbinary/game/layer/GDChatBubble" for GDChatBubble
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText
import "../../../../org/allbinary/game/layer/GDPrimitiveDrawing" for GDPrimitiveDrawing
import "../../../../org/allbinary/game/layer/SoftJoystickInterface" for SoftJoystickInterface
import "../../../../org/allbinary/game/layout/GDScreenshot" for GDScreenshot
import "../../../../org/allbinary/game/layout/GDPointer" for GDPointer
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/input/motion/button/TouchScreenFactory" for TouchScreenFactory
import "../../../../org/allbinary/input/motion/button/TouchScreenTypesFactory" for TouchScreenTypesFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/json/me/JSONArray" for JSONArray
import "../../../../org/json/me/JSONObject" for JSONObject
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Float" for Float
import "../../../../java/lang/Double" for Double
import "../../../../java/lang/Boolean" for Boolean
import "../../../../java/lang/Runnable" for Runnable
import "./GDGameInputProcessor" for GDGameInputProcessor
import "./GDGlobals" for GDGlobals
import "./GDTextInputFocus" for GDTextInputFocus
import "./GDInstructionState" for GDInstructionState_Orbit
import "./GDRecolorizer" for GDRecolorizer
import "./GDRecolorizer" for GDRecolorizer_Rule
import "./GDSceneSave" for GDSceneSave_Definition
import "./GDFlashTransition" for GDFlashTransition
import "./GDDialogueBox" for GDDialogueBox
import "./GDWeaponHud" for GDWeaponHud
import "./GDUpgradePicker" for GDUpgradePicker
import "./GDShopDialog" for GDShopDialog
import "./GDSettingsDialog" for GDSettingsDialog
import "./GDDirectories" for GDDirectories
import "./GDAbsorbus" for GDAbsorbus
import "./GDJointConnector" for GDJointConnector
import "./GDDungeonGenerator" for GDDungeonGenerator
import "./GDGameOverDialog" for GDGameOverDialog
import "./GDCharacterSelector" for GDCharacterSelector
import "./GDTitleMenu" for GDTitleMenu
import "./ABToGBUtil" for ABToGBUtil
import "./GDLinkedGrid" for GDLinkedGrid
import "./GDGamepadTester" for GDGamepadTester

class GDInstruction_RayMask is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstruction_RayMask" }

  name { _name }
  name=(value) { _name = value }
  animation { _animation }
  animation=(value) { _animation = value }
  polygons { _polygons }
  polygons=(value) { _polygons = value }

  initZeroes_GDInstruction_RayMask() {
    _name = null
    _animation = 0
    _polygons = null
  }
  initFields_GDInstruction_RayMask() {
            
            
            
  }
        
        construct new(name, animation, polygons) {
    initZeroes_GDInstruction_RayMask()
        super()
        initFields_GDInstruction_RayMask()
            _name = name
            _animation = animation
            _polygons = polygons
        }
}

class GDInstruction_GDInstruction_Anon_change_1 is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstruction_GDInstruction_Anon_change_1" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDInstruction_GDInstruction_Anon_change_1() {
    _jouter = null
  }
  initFields_GDInstruction_GDInstruction_Anon_change_1() {
            
  }
        
        construct new(jouter) {
    initZeroes_GDInstruction_GDInstruction_Anon_change_1()
        super()
        initFields_GDInstruction_GDInstruction_Anon_change_1()
            _jouter = jouter
        }
        

        run() {
            var jerror3 = Fiber.new {
                _jouter.execute()
            }.try()
            if (jerror3 != null) {
                var jcaught3 = JR.caught(jerror3)
                if (JR.isA(jcaught3, "Exception")) {
                    var error = jcaught3
                Fiber.abort(JR.exception("IllegalStateException", error))
                } else {
                    Fiber.abort(jcaught3)
                }
            }
        }
}

