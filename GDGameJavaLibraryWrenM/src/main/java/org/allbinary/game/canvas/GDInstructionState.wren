// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, IllegalStateException, ClassNotFoundException, NoSuchMethodException

// Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState" }
  static Swipe { GDInstructionState_Swipe }
  static Orbit { GDInstructionState_Orbit }
  static OrientationSource { GDInstructionState_OrientationSource }
  static GDInstructionState_Anon_afterSeconds_1 { GDInstructionState_GDInstructionState_Anon_afterSeconds_1 }
  static GDInstructionState_Anon_request_1 { GDInstructionState_GDInstructionState_Anon_request_1 }

    static RETURN_TWEEN { "__CancellableDraggable" }
    static orientationSource {
    if (__orientationSource_set == null) {
      __orientationSource_set = true
      __orientationSource = GDInstructionState_OrientationSource.new()
    }
    return __orientationSource
  }
  static orientationSource=(value) {
    __orientationSource_set = true
    __orientationSource = value
  }
    static NO_PHYSICS_POINTER {
    if (__NO_PHYSICS_POINTER_set == null) {
      __NO_PHYSICS_POINTER_set = true
      __NO_PHYSICS_POINTER = Integer.MIN_VALUE
    }
    return __NO_PHYSICS_POINTER
  }
  static NO_PHYSICS_POINTER=(value) {
    __NO_PHYSICS_POINTER_set = true
    __NO_PHYSICS_POINTER = value
  }
  dialogue { _dialogue }
  dialogue=(value) { _dialogue = value }
  layerManager { _layerManager }
  layerManager=(value) { _layerManager = value }
  variables { _variables }
  variables=(value) { _variables = value }
  quests { _quests }
  quests=(value) { _quests = value }
  layerTimeScale { _layerTimeScale }
  layerTimeScale=(value) { _layerTimeScale = value }
  cameraZooms { _cameraZooms }
  cameraZooms=(value) { _cameraZooms = value }
  dungeonLayers { _dungeonLayers }
  dungeonLayers=(value) { _dungeonLayers = value }
  cameraAngles { _cameraAngles }
  cameraAngles=(value) { _cameraAngles = value }
  cameraX { _cameraX }
  cameraX=(value) { _cameraX = value }
  cameraY { _cameraY }
  cameraY=(value) { _cameraY = value }
  originalColors { _originalColors }
  originalColors=(value) { _originalColors = value }
  effects { _effects }
  effects=(value) { _effects = value }
  storage { _storage }
  storage=(value) { _storage = value }
  down { _down }
  down=(value) { _down = value }
  pressed { _pressed }
  pressed=(value) { _pressed = value }
  released { _released }
  released=(value) { _released = value }
  releasedControllers { _releasedControllers }
  releasedControllers=(value) { _releasedControllers = value }
  voiceRecognition { _voiceRecognition }
  voiceRecognition=(value) { _voiceRecognition = value }
  controllerPresses { _controllerPresses }
  controllerPresses=(value) { _controllerPresses = value }
  controllerReleases { _controllerReleases }
  controllerReleases=(value) { _controllerReleases = value }
  heldButtons { _heldButtons }
  heldButtons=(value) { _heldButtons = value }
  controllerDown { _controllerDown }
  controllerDown=(value) { _controllerDown = value }
  sceneStarted { _sceneStarted }
  sceneStarted=(value) { _sceneStarted = value }
  fades { _fades }
  fades=(value) { _fades = value }
  responses { _responses }
  responses=(value) { _responses = value }
  heldEvents { _heldEvents }
  heldEvents=(value) { _heldEvents = value }
  opened { _opened }
  opened=(value) { _opened = value }
  resumed { _resumed }
  resumed=(value) { _resumed = value }
  touchStarted { _touchStarted }
  touchStarted=(value) { _touchStarted = value }
  attracted { _attracted }
  attracted=(value) { _attracted = value }
  curves { _curves }
  curves=(value) { _curves = value }
  swipe { _swipe }
  swipe=(value) { _swipe = value }
  objectSwipe { _objectSwipe }
  objectSwipe=(value) { _objectSwipe = value }
  touchStarts { _touchStarts }
  touchStarts=(value) { _touchStarts = value }
  touchEnds { _touchEnds }
  touchEnds=(value) { _touchEnds = value }
  layerListMap { _layerListMap }
  layerListMap=(value) { _layerListMap = value }
  touchPoints { _touchPoints }
  touchPoints=(value) { _touchPoints = value }
  structureStrings { _structureStrings }
  structureStrings=(value) { _structureStrings = value }
  clickedObject { _clickedObject }
  clickedObject=(value) { _clickedObject = value }
  pressedPoints { _pressedPoints }
  pressedPoints=(value) { _pressedPoints = value }
  clickStarts { _clickStarts }
  clickStarts=(value) { _clickStarts = value }
  clickEnds { _clickEnds }
  clickEnds=(value) { _clickEnds = value }
  layersVisible { _layersVisible }
  layersVisible=(value) { _layersVisible = value }
  disabledBehaviors { _disabledBehaviors }
  disabledBehaviors=(value) { _disabledBehaviors = value }
  bombCandidates { _bombCandidates }
  bombCandidates=(value) { _bombCandidates = value }
  stacks { _stacks }
  stacks=(value) { _stacks = value }
  flipNames { _flipNames }
  flipNames=(value) { _flipNames = value }
  spritePoints { _spritePoints }
  spritePoints=(value) { _spritePoints = value }
  reflections { _reflections }
  reflections=(value) { _reflections = value }
  pressedButton { _pressedButton }
  pressedButton=(value) { _pressedButton = value }
  pressNumber { _pressNumber }
  pressNumber=(value) { _pressNumber = value }
  randomIndex { _randomIndex }
  randomIndex=(value) { _randomIndex = value }
  selectorStart { _selectorStart }
  selectorStart=(value) { _selectorStart = value }
  switches { _switches }
  switches=(value) { _switches = value }
  previousSwitches { _previousSwitches }
  previousSwitches=(value) { _previousSwitches = value }
  selectedTool { _selectedTool }
  selectedTool=(value) { _selectedTool = value }
  shadows { _shadows }
  shadows=(value) { _shadows = value }
  panelControls { _panelControls }
  panelControls=(value) { _panelControls = value }
  eventForces { _eventForces }
  eventForces=(value) { _eventForces = value }
  joystickPads { _joystickPads }
  joystickPads=(value) { _joystickPads = value }
  stickAngles { _stickAngles }
  stickAngles=(value) { _stickAngles = value }
  touchSticks { _touchSticks }
  touchSticks=(value) { _touchSticks = value }
  idlePoint { _idlePoint }
  idlePoint=(value) { _idlePoint = value }
  dialogs { _dialogs }
  dialogs=(value) { _dialogs = value }
  titleClicks { _titleClicks }
  titleClicks=(value) { _titleClicks = value }
  orbits { _orbits }
  orbits=(value) { _orbits = value }
  sceneFractions { _sceneFractions }
  sceneFractions=(value) { _sceneFractions = value }
  eventNumbers { _eventNumbers }
  eventNumbers=(value) { _eventNumbers = value }
  groupCamera { _groupCamera }
  groupCamera=(value) { _groupCamera = value }
  drags { _drags }
  drags=(value) { _drags = value }
  dropped { _dropped }
  dropped=(value) { _dropped = value }
  dragOrigins { _dragOrigins }
  dragOrigins=(value) { _dragOrigins = value }
  dragReturns { _dragReturns }
  dragReturns=(value) { _dragReturns = value }
  cancelledDrags { _cancelledDrags }
  cancelledDrags=(value) { _cancelledDrags = value }
  spawners { _spawners }
  spawners=(value) { _spawners = value }
  linkMotion { _linkMotion }
  linkMotion=(value) { _linkMotion = value }
  sliderValues { _sliderValues }
  sliderValues=(value) { _sliderValues = value }
  sliderMaximum { _sliderMaximum }
  sliderMaximum=(value) { _sliderMaximum = value }
  viewControls { _viewControls }
  viewControls=(value) { _viewControls = value }
  controlPointers { _controlPointers }
  controlPointers=(value) { _controlPointers = value }
  sampledX { _sampledX }
  sampledX=(value) { _sampledX = value }
  sampledY { _sampledY }
  sampledY=(value) { _sampledY = value }
  sampledColor { _sampledColor }
  sampledColor=(value) { _sampledColor = value }
  sampled { _sampled }
  sampled=(value) { _sampled = value }
  strokeLayers { _strokeLayers }
  strokeLayers=(value) { _strokeLayers = value }
  strokeBackground { _strokeBackground }
  strokeBackground=(value) { _strokeBackground = value }
  displayImageUnavailable { _displayImageUnavailable }
  displayImageUnavailable=(value) { _displayImageUnavailable = value }
  noise { _noise }
  noise=(value) { _noise = value }
  fieldPaths { _fieldPaths }
  fieldPaths=(value) { _fieldPaths = value }
  noiseFrequencies { _noiseFrequencies }
  noiseFrequencies=(value) { _noiseFrequencies = value }
  noiseOctaves { _noiseOctaves }
  noiseOctaves=(value) { _noiseOctaves = value }
  noisePersistence { _noisePersistence }
  noisePersistence=(value) { _noisePersistence = value }
  noiseLacunarity { _noiseLacunarity }
  noiseLacunarity=(value) { _noiseLacunarity = value }
  rayX { _rayX }
  rayX=(value) { _rayX = value }
  rayY { _rayY }
  rayY=(value) { _rayY = value }
  rayZ { _rayZ }
  rayZ=(value) { _rayZ = value }
  rayDX { _rayDX }
  rayDX=(value) { _rayDX = value }
  rayDY { _rayDY }
  rayDY=(value) { _rayDY = value }
  rayDZ { _rayDZ }
  rayDZ=(value) { _rayDZ = value }
  intersectionX { _intersectionX }
  intersectionX=(value) { _intersectionX = value }
  intersectionY { _intersectionY }
  intersectionY=(value) { _intersectionY = value }
  hasViewRay { _hasViewRay }
  hasViewRay=(value) { _hasViewRay = value }
  cameraPitch { _cameraPitch }
  cameraPitch=(value) { _cameraPitch = value }
  cameraYaw { _cameraYaw }
  cameraYaw=(value) { _cameraYaw = value }
  relativePointer { _relativePointer }
  relativePointer=(value) { _relativePointer = value }
  timeScale { _timeScale }
  timeScale=(value) { _timeScale = value }
  dialogueDelta { _dialogueDelta }
  dialogueDelta=(value) { _dialogueDelta = value }
  orientationListening { _orientationListening }
  orientationListening=(value) { _orientationListening = value }
  orientationAvailable { _orientationAvailable }
  orientationAvailable=(value) { _orientationAvailable = value }
  orientationFromDevice { _orientationFromDevice }
  orientationFromDevice=(value) { _orientationFromDevice = value }
  alpha { _alpha }
  alpha=(value) { _alpha = value }
  beta { _beta }
  beta=(value) { _beta = value }
  gamma { _gamma }
  gamma=(value) { _gamma = value }
  saves { _saves }
  saves=(value) { _saves = value }
  flock { _flock }
  flock=(value) { _flock = value }
  vibration { _vibration }
  vibration=(value) { _vibration = value }
  sceneMillis { _sceneMillis }
  sceneMillis=(value) { _sceneMillis = value }
  objectTimers { _objectTimers }
  objectTimers=(value) { _objectTimers = value }
  tweens { _tweens }
  tweens=(value) { _tweens = value }
  cursorSampleFrame { _cursorSampleFrame }
  cursorSampleFrame=(value) { _cursorSampleFrame = value }
  lastCursorMotion { _lastCursorMotion }
  lastCursorMotion=(value) { _lastCursorMotion = value }
  cursorX { _cursorX }
  cursorX=(value) { _cursorX = value }
  cursorY { _cursorY }
  cursorY=(value) { _cursorY = value }
  movedCursor { _movedCursor }
  movedCursor=(value) { _movedCursor = value }
  deferred { _deferred }
  deferred=(value) { _deferred = value }
  timerStarts { _timerStarts }
  timerStarts=(value) { _timerStarts = value }
  pausedTimers { _pausedTimers }
  pausedTimers=(value) { _pausedTimers = value }
  sceneRemainder { _sceneRemainder }
  sceneRemainder=(value) { _sceneRemainder = value }
  layerRemainders { _layerRemainders }
  layerRemainders=(value) { _layerRemainders = value }
  layerDeltas { _layerDeltas }
  layerDeltas=(value) { _layerDeltas = value }
  frameTimes { _frameTimes }
  frameTimes=(value) { _frameTimes = value }
  framesPerSecond { _framesPerSecond }
  framesPerSecond=(value) { _framesPerSecond = value }
  frameIndex { _frameIndex }
  frameIndex=(value) { _frameIndex = value }
  generation { _generation }
  generation=(value) { _generation = value }
  lights { _lights }
  lights=(value) { _lights = value }
  topDown { _topDown }
  topDown=(value) { _topDown = value }
  roomCamera { _roomCamera }
  roomCamera=(value) { _roomCamera = value }
  unitSelection { _unitSelection }
  unitSelection=(value) { _unitSelection = value }
  sliderNumbers { _sliderNumbers }
  sliderNumbers=(value) { _sliderNumbers = value }
  paths { _paths }
  paths=(value) { _paths = value }
  navigation { _navigation }
  navigation=(value) { _navigation = value }
  flashes { _flashes }
  flashes=(value) { _flashes = value }
  platforms { _platforms }
  platforms=(value) { _platforms = value }
  hedgehog { _hedgehog }
  hedgehog=(value) { _hedgehog = value }
  worlds { _worlds }
  worlds=(value) { _worlds = value }
  jointConnectors { _jointConnectors }
  jointConnectors=(value) { _jointConnectors = value }
  externalX { _externalX }
  externalX=(value) { _externalX = value }
  externalY { _externalY }
  externalY=(value) { _externalY = value }
  worldImages { _worldImages }
  worldImages=(value) { _worldImages = value }
  followedViews { _followedViews }
  followedViews=(value) { _followedViews = value }
  followLimits { _followLimits }
  followLimits=(value) { _followLimits = value }
  lastPressedCode { _lastPressedCode }
  lastPressedCode=(value) { _lastPressedCode = value }
  keySeen { _keySeen }
  keySeen=(value) { _keySeen = value }
  polledLetters { _polledLetters }
  polledLetters=(value) { _polledLetters = value }
  controllerNames { _controllerNames }
  controllerNames=(value) { _controllerNames = value }
  controllerButtons { _controllerButtons }
  controllerButtons=(value) { _controllerButtons = value }
  lastButtonIds { _lastButtonIds }
  lastButtonIds=(value) { _lastButtonIds = value }
  stickPositions { _stickPositions }
  stickPositions=(value) { _stickPositions = value }
  pollsSpace { _pollsSpace }
  pollsSpace=(value) { _pollsSpace = value }
  pollsControl { _pollsControl }
  pollsControl=(value) { _pollsControl = value }
  releasedGroups { _releasedGroups }
  releasedGroups=(value) { _releasedGroups = value }
  linkedPresses { _linkedPresses }
  linkedPresses=(value) { _linkedPresses = value }
  nearestByNode { _nearestByNode }
  nearestByNode=(value) { _nearestByNode = value }
  instanceRandom { _instanceRandom }
  instanceRandom=(value) { _instanceRandom = value }
  instancePicks { _instancePicks }
  instancePicks=(value) { _instancePicks = value }
  oscillations { _oscillations }
  oscillations=(value) { _oscillations = value }
  attachments { _attachments }
  attachments=(value) { _attachments = value }
  depthOffsets { _depthOffsets }
  depthOffsets=(value) { _depthOffsets = value }
  creationDepths { _creationDepths }
  creationDepths=(value) { _creationDepths = value }
  initialDepthPending { _initialDepthPending }
  initialDepthPending=(value) { _initialDepthPending = value }
  initialDepthChecked { _initialDepthChecked }
  initialDepthChecked=(value) { _initialDepthChecked = value }

  initZeroes_GDInstructionState() {
    _dialogue = null
    _layerManager = null
    _variables = null
    _quests = null
    _layerTimeScale = null
    _cameraZooms = null
    _dungeonLayers = null
    _cameraAngles = null
    _cameraX = null
    _cameraY = null
    _originalColors = null
    _effects = null
    _storage = null
    _down = null
    _pressed = null
    _released = null
    _releasedControllers = null
    _voiceRecognition = null
    _controllerPresses = null
    _controllerReleases = null
    _heldButtons = null
    _controllerDown = null
    _sceneStarted = false
    _fades = null
    _responses = null
    _heldEvents = null
    _opened = false
    _resumed = false
    _touchStarted = false
    _attracted = null
    _curves = null
    _swipe = null
    _objectSwipe = null
    _touchStarts = null
    _touchEnds = null
    _layerListMap = null
    _touchPoints = null
    _structureStrings = null
    _clickedObject = null
    _pressedPoints = null
    _clickStarts = null
    _clickEnds = null
    _layersVisible = null
    _disabledBehaviors = null
    _bombCandidates = null
    _stacks = null
    _flipNames = null
    _spritePoints = null
    _reflections = null
    _pressedButton = 0
    _pressNumber = 0
    _randomIndex = 0
    _selectorStart = 0
    _switches = null
    _previousSwitches = null
    _selectedTool = null
    _shadows = null
    _panelControls = null
    _eventForces = null
    _joystickPads = null
    _stickAngles = null
    _touchSticks = null
    _idlePoint = null
    _dialogs = null
    _titleClicks = null
    _orbits = null
    _sceneFractions = null
    _eventNumbers = null
    _groupCamera = false
    _drags = null
    _dropped = null
    _dragOrigins = null
    _dragReturns = null
    _cancelledDrags = null
    _spawners = null
    _linkMotion = null
    _sliderValues = null
    _sliderMaximum = null
    _viewControls = null
    _controlPointers = null
    _sampledX = 0
    _sampledY = 0
    _sampledColor = 0
    _sampled = false
    _strokeLayers = null
    _strokeBackground = 0
    _displayImageUnavailable = false
    _noise = null
    _fieldPaths = null
    _noiseFrequencies = null
    _noiseOctaves = null
    _noisePersistence = null
    _noiseLacunarity = null
    _rayX = 0.0
    _rayY = 0.0
    _rayZ = 0.0
    _rayDX = 0.0
    _rayDY = 0.0
    _rayDZ = 0.0
    _intersectionX = 0.0
    _intersectionY = 0.0
    _hasViewRay = false
    _cameraPitch = 0.0
    _cameraYaw = 0.0
    _relativePointer = null
    _timeScale = 0.0
    _dialogueDelta = 0.0
    _orientationListening = false
    _orientationAvailable = false
    _orientationFromDevice = false
    _alpha = 0.0
    _beta = 0.0
    _gamma = 0.0
    _saves = null
    _flock = null
    _vibration = null
    _sceneMillis = 0
    _objectTimers = null
    _tweens = null
    _cursorSampleFrame = 0
    _lastCursorMotion = 0
    _cursorX = 0
    _cursorY = 0
    _movedCursor = false
    _deferred = null
    _timerStarts = null
    _pausedTimers = null
    _sceneRemainder = 0.0
    _layerRemainders = null
    _layerDeltas = null
    _frameTimes = null
    _framesPerSecond = 0.0
    _frameIndex = 0
    _generation = 0
    _lights = null
    _topDown = null
    _roomCamera = null
    _unitSelection = null
    _sliderNumbers = null
    _paths = null
    _navigation = null
    _flashes = null
    _platforms = null
    _hedgehog = null
    _worlds = null
    _jointConnectors = null
    _externalX = 0
    _externalY = 0
    _worldImages = null
    _followedViews = null
    _followLimits = null
    _lastPressedCode = 0
    _keySeen = false
    _polledLetters = 0
    _controllerNames = null
    _controllerButtons = null
    _lastButtonIds = null
    _stickPositions = null
    _pollsSpace = false
    _pollsControl = false
    _releasedGroups = null
    _linkedPresses = null
    _nearestByNode = null
    _instanceRandom = null
    _instancePicks = null
    _oscillations = null
    _attachments = null
    _depthOffsets = null
    _creationDepths = null
    _initialDepthPending = false
    _initialDepthChecked = false
  }
  initFields_GDInstructionState() {
        _dialogue = GDDialogueTree.new()
        _layerManager = AllBinaryGameLayerManager.getNullInstance()
        _variables = GDInstructionVariables.new()
        _quests = GDQuestUI.new()
        _layerTimeScale = HashMap.new()
        _cameraZooms = HashMap.new()
        _dungeonLayers = HashSet.new()
        _cameraAngles = HashMap.new()
        _cameraX = HashMap.new()
        _cameraY = HashMap.new()
        _originalColors = WeakHashMap.new()
        _effects = WeakHashMap.new()
        _storage = HashMap.new()
        _down = HashSet.new()
        _pressed = HashSet.new()
        _released = HashSet.new()
        _releasedControllers = HashSet.new()
        _voiceRecognition = GDVoiceRecognition.new()
        _controllerPresses = HashMap.new()
        _controllerReleases = HashMap.new()
        _heldButtons = HashMap.new()
        _controllerDown = HashMap.new()
        
        _fades = ArrayList.new()
        _responses = ConcurrentLinkedQueue.new()
        _heldEvents = HashSet.new()
        
        
        
        _attracted = WeakHashMap.new()
        _curves = GDCurvePath.new()
        _swipe = GDInstructionState_Swipe.new()
        _objectSwipe = GDInstructionState_Swipe.new()
        _touchStarts = ArrayList.new()
        _touchEnds = HashSet.new()
        _layerListMap = HashMap.new()
        _touchPoints = HashMap.new()
        _structureStrings = HashMap.new()
        _clickedObject = ""
        _pressedPoints = HashMap.new()
        _clickStarts = ArrayList.new()
        _clickEnds = ArrayList.new()
        _layersVisible = HashMap.new()
        _disabledBehaviors = WeakHashMap.new()
        _bombCandidates = ArrayList.new()
        _stacks = WeakHashMap.new()
        _flipNames = WeakHashMap.new()
        _spritePoints = HashMap.new()
        _reflections = WeakHashMap.new()
        _pressedButton = 1
        
        
        _selectorStart = -1
        _switches = WeakHashMap.new()
        _previousSwitches = WeakHashMap.new()
        _selectedTool = "None"
        _shadows = HashMap.new()
        _panelControls = GDPanelControls.new()
        _eventForces = GDEventForces.new()
        _joystickPads = HashMap.new()
        _stickAngles = HashMap.new()
        _touchSticks = HashMap.new()
        _idlePoint = GPoint.new(0, 0, 0)
        _dialogs = GDSettingsDialog_Values.new()
        _titleClicks = HashMap.new()
        _orbits = WeakHashMap.new()
        _sceneFractions = HashMap.new()
        _eventNumbers = HashMap.new()
        
        _drags = HashMap.new()
        _dropped = HashSet.new()
        _dragOrigins = WeakHashMap.new()
        _dragReturns = HashMap.new()
        _cancelledDrags = HashSet.new()
        _spawners = WeakHashMap.new()
        _linkMotion = WeakHashMap.new()
        _sliderValues = WeakHashMap.new()
        _sliderMaximum = WeakHashMap.new()
        _viewControls = ArrayList.new()
        _controlPointers = HashMap.new()
        
        
        
        
        _strokeLayers = ArrayList.new()
        
        
        _noise = GDNoise2D.new()
        _fieldPaths = WeakHashMap.new()
        _noiseFrequencies = HashMap.new()
        _noiseOctaves = HashMap.new()
        _noisePersistence = HashMap.new()
        _noiseLacunarity = HashMap.new()
        
        
        
        
        
        
        
        
        
        
        
        _relativePointer = GDRelativePointer.new()
        _timeScale = 1
        
        
        
        
        
        
        
        _saves = GDSceneSave.new()
        _flock = GDFlock.new()
        _vibration = GDDeviceVibration.new()
        
        _objectTimers = WeakHashMap.new()
        _tweens = GDPositionTweens.new()
        _cursorSampleFrame = -1
        
        
        
        
        _deferred = ArrayList.new()
        _timerStarts = HashMap.new()
        _pausedTimers = HashMap.new()
        
        _layerRemainders = HashMap.new()
        _layerDeltas = HashMap.new()
        _frameTimes = ArrayDeque.new()
        
        
        
        _lights = GDLightMap.new()
        _topDown = GDTopDownMotion.new()
        _roomCamera = GDRoomCamera.new()
        _unitSelection = GDRtsSelection.new()
        _sliderNumbers = HashMap.new()
        _paths = GDPathMotion.new()
        _navigation = GDPathMotion.new()
        _flashes = WeakHashMap.new()
        _platforms = GDPlatformMotion.new()
        _hedgehog = GDHedgehogMotion.new()
        _worlds = ArrayList.new(1)
        _jointConnectors = WeakHashMap.new()
        
        
        _worldImages = HashMap.new()
        _followedViews = HashMap.new()
        _followLimits = HashMap.new()
        
        
        
        _controllerNames = HashMap.new()
        _controllerButtons = HashMap.new()
        _lastButtonIds = HashMap.new()
        _stickPositions = HashMap.new()
        
        
        _releasedGroups = HashMap.new()
        _linkedPresses = ArrayDeque.new()
        _nearestByNode = HashMap.new()
        _instanceRandom = Random.new()
        _instancePicks = HashMap.new()
        _oscillations = WeakHashMap.new()
        _attachments = WeakHashMap.new()
        _depthOffsets = HashMap.new()
        _creationDepths = HashMap.new()
        
        
  }

  construct new() {
    initZeroes_GDInstructionState()
    super()
    initFields_GDInstructionState()
  }
    

    cameraZoom(layer) {
        return _cameraZooms.getOrDefault(layer, 1.0)
    }
    

    setCameraZoom(layer, zoom) {
        if (((zoom > 0) && Double.isFinite(zoom))) {
            _cameraZooms.put(layer, zoom)
            if (_dungeonLayers.contains(layer)) {
                this.projectView(layer, this.cameraLeft(layer), this.cameraTop(layer))
            }
        }
    }
    

    copyCameraAngle(source, destination) {
        _cameraAngles.put(destination, _cameraAngles.getOrDefault(source, 0.0))
    }
    

    cameraLeft(layer) {
        return _cameraX.getOrDefault(layer, 0)
    }
    

    cameraTop(layer) {
        return _cameraY.getOrDefault(layer, 0)
    }
    

    installVoiceRecognition(service) {
        _voiceRecognition = service
    }
    

    firstMatch(event, active) {
        if (active) {
            return _heldEvents.add(event)
        }
        _heldEvents.remove(event)
        return false
    }
    

    booleanArgument(values, numbers, index) {
        if ((((values != null) && (index < values.count)) && (values[index] != null))) {
            var value = JR.objectString(values[index])
            return (((value == "true") || JR.objectEquals("1", value)) || JR.equalsIgnoreCase("yes", value))
        }
        return (((numbers != null) && (index < numbers.count)) && (numbers[index] != 0))
    }
    

    swipePoint(expression) {
        return JR.d2i(_objectSwipe.measure(expression))
    }
    

    layerVisible(name) {
        return _layersVisible.getOrDefault(name, true)
    }
    

    setLayerVisible(name, visible) {
        _layersVisible.put(name, visible)
    }
    

    initiallyHidden(name) {
        _layersVisible.putIfAbsent(name, false)
    }
    

    inside(layer, point) {
        return this.inside(layer, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false))
    }
    

    inside(layer, x, y) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), layer.sliderCoordinate(x, y, true), layer.sliderCoordinate(x, y, false))
    }
    

    enableBehavior(layer, behavior, enabled) {
        if (enabled) {
            if (_disabledBehaviors.containsKey(layer)) {
                _disabledBehaviors.get(layer).remove(behavior)
            }
        } else {
            if (!_disabledBehaviors.containsKey(layer)) {
                _disabledBehaviors.put(layer, HashSet.new())
            }
            _disabledBehaviors.get(layer).add(behavior)
        }
    }
    

    initializeBombPlayer(layer, behavior, id, capacity, range, bombKey) {
        var prefix = JR.str("__behavior." + JR.str(behavior)) + "."
        _variables.set(layer.gdObject, JR.str(prefix) + "Id", id)
        _variables.set(layer.gdObject, JR.str(prefix) + "InitialBombCapacity", capacity)
        _variables.set(layer.gdObject, JR.str(prefix) + "InitialBombRange", range)
        _variables.set(layer.gdObject, JR.str(prefix) + "BombCapacity", capacity)
        _variables.set(layer.gdObject, JR.str(prefix) + "BombRange", range)
        _variables.set(layer.gdObject, JR.str(prefix) + "IsDead", false)
        if (!bombKey.isEmpty) {
            _variables.set(layer.gdObject, "Keys.Bomb", bombKey)
        }
    }
    

    enabled(layer, behavior) {
        return (!_disabledBehaviors.containsKey(layer) || !_disabledBehaviors.get(layer).contains(behavior))
    }
    

    stack(owner) {
        if (!_stacks.containsKey(owner)) {
            _stacks.put(owner, ArrayList.new())
        }
        var stack = _stacks.get(owner)
        if (true) {
            var i = JR.i32(stack.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            if (stack.get(i).isDestroyed()) {
                stack.remove(i)
            }
            }
        }
        return stack
    }
    

    configureFlip(layer, front, back) {
        if (!_flipNames.containsKey(layer)) {
            _flipNames.put(layer, [front, back])
        }
    }
    

    flipped(layer) {
        return (_flipNames.containsKey(layer) && JR.objectEquals(_flipNames.get(layer)[1], layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)))
    }
    

    flip(layer, back) {
        if (_flipNames.containsKey(layer)) {
            var name = _flipNames.get(layer)[(back ? 1 : 0)]
            if (layer.gdObject.setAnimation(layer.gdObject.getAnimation(name))) {
                layer.resetAnimation()
            }
        }
    }
    

    needsSpritePoints() {
        return _spritePoints.isEmpty()
    }
    

    registerPoint(name, animation, point, x, y) {
        this.registerPoint(name, animation, point, x, y, 0, 0)
    }
    

    registerPoint(name, animation, point, x, y, originX, originY) {
        _spritePoints.put(JR.str(JR.str(JR.str(JR.str(name) + "/") + JR.str(animation)) + "/") + JR.str(point), [x, y, originX, originY])
    }
    

    hasOffsetOrigin(anyType, point) {
        var xy = _spritePoints.get(JR.str(JR.str(JR.str(JR.str(anyType.name) + "/") + JR.str(anyType.animation)) + "/") + JR.str(point))
        return ((xy != null) && (((xy[2] != 0) || (xy[3] != 0))))
    }
    

    spriteWorldPoint(anyType, point, horizontal) {
        var xy = _spritePoints.get(JR.str(JR.str(JR.str(JR.str(anyType.name) + "/") + JR.str(anyType.animation)) + "/") + JR.str(point))
        var base = (horizontal ? anyType.X() : anyType.Y())
        if ((xy == null)) {
            return base
        }
        var x = ((JR.i32(xy[0] - xy[2])) * anyType.scaleX)
        var y = ((JR.i32(xy[1] - xy[3])) * anyType.scaleY)
        var angle = ((anyType.Angle()) * Num.pi / 180)
        var offset = (horizontal ? ((x * (angle).cos) - (y * (angle).sin)) : ((x * (angle).sin) + (y * (angle).cos)))
        return JR.i32(base + JR.i32(JR.round(offset)))
    }
    

    pointOffset(layer, point, axis, fallback) {
        if (_spritePoints.isEmpty()) {
            return fallback
        }
        var key = JR.str(JR.str(JR.str(JR.str(layer.gdObject.name) + "/") + JR.str(layer.gdObject.animation)) + "/") + JR.str(point)
        return (_spritePoints.containsKey(key) ? _spritePoints.get(key)[axis] : fallback)
    }
    

    pointerDown(name) {
        var code = (JR.equalsIgnoreCase("Right", name) ? 3 : (JR.equalsIgnoreCase("Middle", name) ? 2 : 1))
        return (this.pointerDown() && (_pressedButton == code))
    }
    

    pressNumber() {
        return _pressNumber
    }
    

    touchBeganOnSide(left, width) {
        for (id in JR.iterable(_touchStarts)) {
            if ((_pressedPoints.containsKey(id) && (((_pressedPoints.get(id).getX() < JR.idiv(width, 2))) == left))) {
                return true
            }
        }
        return false
    }
    

    pointerDown() {
        return !_pressedPoints.isEmpty()
    }
    

    randomIndex() {
        return _randomIndex
    }
    

    chooseRandom(layers, visibility) {
        var count = 0
        _randomIndex = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < layers.size()))) break
            var layer = layers.get(index)
            if ((layer.isDestroyed() || (((visibility != 0) && (((visibility > 0)) != layer.isVisible()))))) {
                continue
            }
            count = JR.i32(count + 1)
            if (((JR.random() * count) < 1)) {
                _randomIndex = index
            }
            }
        }
        return (count > 0)
    }
    

    pressedCenter(objects, horizontal, fallback) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < objects.size()))) break
            var layer = objects.get(index)
            if (this.pressing(layer)) {
                return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY())
            }
            }
        }
        return fallback
    }
    

    startingSelectors() {
        return ((_selectorStart >= 0) && (_selectorStart == _frameIndex))
    }
    

    updateSelector(layer) {
        if ((_selectorStart < 0)) {
            _selectorStart = _frameIndex
        }
        layer.selector.chosen = 0
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _clickEnds.size()))) break
            var point = _clickEnds.get(index)
            if ((this.inside(layer, _clickStarts.get(index)) && this.inside(layer, point))) {
                layer.selector.click(JR.i32(point.getX() - layer.getXP()), JR.i32(point.getY() - layer.getYP()))
            }
            }
        }
    }
    

    pressingAny(objects) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < objects.size()))) break
            if (this.pressing(objects.get(i))) {
                return true
            }
            }
        }
        return false
    }
    

    hasPointerInput() {
        return (!_pressedPoints.isEmpty() || !_clickEnds.isEmpty())
    }
    

    updateSwitch(layer, initial) {
        var value = _switches.getOrDefault(layer, initial)
        _previousSwitches.put(layer, value)
        if (!_switches.containsKey(layer)) {
            this.setSwitch(layer, value)
        }
        if (this.clicked(layer)) {
            this.setSwitch(layer, !value)
        }
    }
    

    setSwitch(layer, checked) {
        _switches.put(layer, checked)
        if (layer.gdObject.setAnimation(layer.gdObject.getAnimationFromIndex((checked ? 1 : 0)))) {
            layer.resetAnimation()
        }
    }
    

    checked(layer) {
        return _switches.getOrDefault(layer, false)
    }
    

    justSwitched(layer, value) {
        return ((this.checked(layer) == value) && (_previousSwitches.getOrDefault(layer, false) != value))
    }
    

    registerTouchStick(player, identifier, layers) {
        _touchSticks.put(JR.str(JR.str(player) + ":") + JR.str(identifier), layers)
    }
    

    touchStick(player, identifier, angle) {
        var layers = _touchSticks.get(JR.str(JR.str(player) + ":") + JR.str(identifier))
        if (((layers == null) || (layers.size() == 0))) {
            return 0
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < layers.size()))) break
            var layer = layers.get(index)
            if ((this.stickPosition(layer) != _idlePoint)) {
                return this.joystick(layer, angle)
            }
            }
        }
        return (angle ? this.joystick(layers.get(0), true) : 0)
    }
    

    stickPosition(layer) {
        for (id in JR.iterable(_pressedPoints.keySet())) {
            if ((this.inside(layer, _pressedPoints.get(id)) && _touchPoints.containsKey(id))) {
                return _touchPoints.get(id)
            }
        }
        return _idlePoint
    }
    

    joystick(layer, angle) {
        var point = this.stickPosition(layer)
        if ((point == _idlePoint)) {
            return (angle ? _stickAngles.getOrDefault(layer, 0.0) : 0)
        }
        var x = JR.i32(point.getX() - layer.gdObject.CenterX())
        var y = JR.i32(point.getY() - layer.gdObject.CenterY())
        var radius = JR.dmax(1, ((layer.gdObject.width).min(layer.gdObject.height) * 0.5))
        if (((x != 0) || (y != 0))) {
            _stickAngles.put(layer, (((y).atan(x)) * 180 / Num.pi))
        }
        return (angle ? _stickAngles.getOrDefault(layer, 0.0) : JR.dmin(1, (JR.hypot(x, y) / radius)))
    }
    

    activateJoystick(layer, pad) {
        if (!_joystickPads.containsKey(layer)) {
            _joystickPads.put(layer, pad.create(this, layer.getXP(), layer.getYP(), layer.gdObject.gdLayerName))
        }
        var handle = _joystickPads.get(layer)
        var radians = ((this.joystick(layer, true)) * Num.pi / 180)
        var distance = ((this.joystick(layer, false) * (layer.gdObject.width).min(layer.gdObject.height)) * 0.5)
        var x = JR.i32(JR.i32(layer.gdObject.CenterX() - JR.idiv(handle.gdObject.width, 2)) + JR.i32(JR.round((distance * (radians).cos))))
        var y = JR.i32(JR.i32(layer.gdObject.CenterY() - JR.idiv(handle.gdObject.height, 2)) + JR.i32(JR.round((distance * (radians).sin))))
        handle.setPosition(x, y, JR.i32(layer.getZP() + 1))
        handle.updateGDObject(0)
    }
    

    pressingX(layer) {
        for (id in JR.iterable(_pressedPoints.keySet())) {
            if ((this.inside(layer, _pressedPoints.get(id)) && _touchPoints.containsKey(id))) {
                var point = _touchPoints.get(id)
                return layer.sliderCoordinate(point.getX(), point.getY(), true)
            }
        }
        return layer.getXP()
    }
    

    pressedOutside(layer) {
        for (id in JR.iterable(_pressedPoints.keySet())) {
            if (((this.inside(layer, _pressedPoints.get(id)) && _touchPoints.containsKey(id)) && !this.inside(layer, _touchPoints.get(id)))) {
                return true
            }
        }
        return false
    }
    

    pressing(layer) {
        for (id in JR.iterable(_pressedPoints.keySet())) {
            if ((this.inside(layer, _pressedPoints.get(id)) && this.inside(layer, _touchPoints.get(id)))) {
                return true
            }
        }
        return false
    }
    

    overPointer(layer, x, y) {
        for (point in JR.iterable(_clickEnds)) {
            if (this.inside(layer, point)) {
                return true
            }
        }
        if (!_clickEnds.isEmpty()) {
            return false
        }
        return this.hovered(layer, x, y)
    }
    

    hovered(layer, x, y) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        for (point in JR.iterable(_touchPoints.values())) {
            if (this.inside(layer, point)) {
                return true
            }
        }
        if (layer.hasPathOrigin()) {
            return layer.pathContains(x, y)
        }
        return RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), x, y)
    }
    

    clickedIndex(layers) {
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
            if ((!layer.isDestroyed() && this.clicked(layer))) {
                return i
            }
            }
        }
        return -1
    }
    

    updateInputFocus(layer) {
        if (!_clickEnds.isEmpty()) {
            var last = JR.i32(_clickEnds.size() - 1)
            var focused = (((layer.isVisible() && layer.sceneLayerVisible) && this.inside(layer, _clickStarts.get(last))) && this.inside(layer, _clickEnds.get(last)))
            GDTextInputFocus.getInstance().click(layer, focused)
            if (focused) {
                GDTextInputFocus.getInstance().press(layer, JR.i32(_clickEnds.get(last).getX() - layer.getXP()))
            }
        }
    }
    

    static insideChoice(layer, point, bounds, start) {
        var x = JR.imul((JR.i32(point.getX() - layer.getXP())), bounds[0])
        var y = JR.imul((JR.i32(point.getY() - layer.getYP())), bounds[1])
        var width = layer.gdObject.width
        var height = layer.gdObject.height
        return ((((x >= JR.imul(bounds[start], width)) && (x < JR.imul((JR.i32(bounds[start] + bounds[JR.i32(start + 2)])), width))) && (y >= JR.imul(bounds[JR.i32(start + 1)], height))) && (y < JR.imul((JR.i32(bounds[JR.i32(start + 1)] + bounds[JR.i32(start + 3)])), height)))
    }
    

    dialogCoordinate(layer, horizontal) {
        if (_clickEnds.isEmpty()) {
            return -1
        }
        var index = JR.i32(_clickEnds.size() - 1)
        var start = _clickStarts.get(index)
        if (((((start.getX() < layer.getXP()) || (start.getX() >= layer.getX2())) || (start.getY() < layer.getYP())) || (start.getY() >= layer.getY2()))) {
            return -1
        }
        var end = _clickEnds.get(index)
        return (horizontal ? JR.i32(end.getX() - layer.getXP()) : JR.i32(end.getY() - layer.getYP()))
    }
    

    titleHit(layer, bounds) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return -1
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _clickEnds.size()))) break
            if (true) {
                var start = 2
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        start = JR.i32(start + 4)
                    }
                    jfirst = false
                    if (!((JR.i32(start + 3) < bounds.count))) break
                if ((GDInstructionState.insideChoice(layer, _clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, _clickEnds.get(i), bounds, start))) {
                    return JR.idiv((JR.i32(start - 2)), 4)
                }
                }
            }
            }
        }
        return -1
    }
    

    choiceClicked(layer, bounds) {
        if (!this.layerVisible(layer.gdObject.gdLayerName)) {
            return false
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _clickEnds.size()))) break
            if (true) {
                var start = 2
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        start = JR.i32(start + 4)
                    }
                    jfirst = false
                    if (!((JR.i32(start + 3) < bounds.count))) break
                if ((GDInstructionState.insideChoice(layer, _clickStarts.get(i), bounds, start) && GDInstructionState.insideChoice(layer, _clickEnds.get(i), bounds, start))) {
                    return true
                }
                }
            }
            }
        }
        return false
    }
    

    hasDialogueClick() {
        return !_clickEnds.isEmpty()
    }
    

    clicked(layer) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _clickEnds.size()))) break
            if ((this.inside(layer, _clickStarts.get(i)) && this.inside(layer, _clickEnds.get(i)))) {
                _clickedObject = layer.gdObject.name
                return true
            }
            }
        }
        return false
    }
    

    groupCoordinate(layer, pixel, horizontal) {
        var name = layer.gdObject.gdLayerName
        if ((!_groupCamera || !_followedViews.containsKey(name))) {
            return pixel
        }
        var util = GDUtil.getInstance()
        var center = JR.idiv(((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())), 2)
        return JR.i32(JR.i32(this.projectedOrigin(name, horizontal) + center) + JR.i32(JR.round(((JR.i32(pixel - center)) / this.cameraZoom(name)))))
    }
    

    overNamedObjects(scene, game, name, point) {
        var members = ArrayList.new()
        _variables.collect(scene, name, members)
        if (members.isEmpty()) {
            _variables.collect(game, name, members)
        }
        for (item in JR.iterable(members)) {
            if (((item.isDestroyed() || !item.isVisible()) || !this.layerVisible(item.gdObject.gdLayerName))) {
                continue
            }
            var x = this.groupCoordinate(item, point.getX(), true)
            var y = this.groupCoordinate(item, point.getY(), false)
            if ((item.viewControl != GDViewControl.EMPTY)) {
                if (item.viewControl.contains(JR.i32(x - item.getXP()), JR.i32(y - item.getYP()))) {
                    return true
                }
            } else if (((((x >= item.getXP()) && (x < item.getX2())) && (y >= item.getYP())) && (y < item.getY2()))) {
                return true
            }
        }
        return false
    }
    

    usesGroupCamera(layer) {
        return (_groupCamera && _followedViews.containsKey(layer))
    }
    

    dragCancelled(layer) {
        return _cancelledDrags.contains(layer)
    }
    

    cancelDrag(layer, duration, easing) {
        var origin = _dragOrigins.get(layer)
        if ((((((origin == null) || (origin.anyType != layer.gdObject)) || layer.isDestroyed()) || this.dragging(layer, origin.behavior)) || _dragReturns.containsKey(layer))) {
            return
        }
        _tweens.startPosition(layer, GDInstructionState.RETURN_TWEEN, origin.x, origin.y, easing, this.sceneTime(), (0).max(duration), false)
        this.enableBehavior(layer, origin.behavior, false)
        _dragReturns.put(layer, origin)
        _dragOrigins.remove(layer)
    }
    

    finishDragReturns() {
        if (_dragReturns.isEmpty()) {
            return
        }
        var layers = _dragReturns.keySet().iterator()
        while (layers.hasNext()) {
            var layer = layers.next()
            var origin = _dragReturns.get(layer)
            if ((layer.isDestroyed() || (layer.gdObject != origin.anyType))) {
                layers.remove()
            } else if (_tweens.finished(layer, GDInstructionState.RETURN_TWEEN)) {
                this.enableBehavior(layer, origin.behavior, true)
                _cancelledDrags.add(layer)
                layers.remove()
            }
        }
    }
    

    dragging(layer, behavior) {
        for (drag in JR.iterable(_drags.values())) {
            if (((drag.layer == layer) && JR.objectEquals(behavior, drag.behavior))) {
                return true
            }
        }
        return false
    }
    

    dropped(layer) {
        return _dropped.contains(layer)
    }
    

    beginDrag(id, candidates, behavior, originX, originY) {
        if (!_pressedPoints.containsKey(id)) {
            return
        }
        var point = _pressedPoints.get(id)
        var selected = this.pickAt(candidates, JR.i32(point.getX() + JR.i32(JR.round(originX))), JR.i32(point.getY() + JR.i32(JR.round(originY))))
        if ((selected < 0)) {
            return
        }
        var layer = candidates.get(selected)
        if ((!this.enabled(layer, behavior) || !layer.isVisible())) {
            return
        }
        if ((_drags.containsKey(id) && (JR.getZP(_drags.get(id).layer) > layer.getZP()))) {
            return
        }
        for (active in JR.iterable(_drags.values())) {
            if ((active.layer == layer)) {
                return
            }
        }
        _dragOrigins.put(layer, GDInstructionState_DragOrigin.new(layer, behavior))
        _drags.put(id, GDInstructionState_Drag.new(layer, behavior, this.groupCoordinate(layer, point.getX(), true), this.groupCoordinate(layer, point.getY(), false)))
    }
    

    startTouch(id, point) {
        _relativePointer.pressed(id, point)
        _drags.remove(id)
        _pressedButton = GDPointer.getInstance().latestButton()
        if ((_pressedButton == 1)) {
            this.controlInput(id, point, true, false)
        }
        _pressNumber = JR.i64(_pressNumber + 1)
        _touchStarted = true
        if ((_pressedButton == 1)) {
            _swipe.begin(id, point, _sceneMillis)
            _objectSwipe.begin(id, point, _sceneMillis)
        }
        _touchStarts.add(id)
        _pressedPoints.put(id, point)
        _touchPoints.put(id, point)
    }
    

    moveTouch(id, point, ended) {
        this.controlInput(id, point, false, ended)
        _swipe.move(id, point, ended, _sceneMillis, _frameIndex)
        _objectSwipe.move(id, point, ended, _sceneMillis, _frameIndex)
        if (_drags.containsKey(id)) {
            var drag = _drags.get(id)
            if ((!JR.isDestroyed(drag.layer) && this.enabled(drag.layer, drag.behavior))) {
                var previous = _touchPoints.getOrDefault(id, point)
                if (((!ended || (previous.getX() != point.getX())) || (previous.getY() != point.getY()))) {
                    JR.setPosition(drag.layer, (this.groupCoordinate(drag.layer, point.getX(), true) - drag.offsetX), (this.groupCoordinate(drag.layer, point.getY(), false) - drag.offsetY), JR.getZP(drag.layer))
                    JR.updateGDObject(drag.layer, 0)
                }
                if (ended) {
                    _dropped.add(drag.layer)
                }
            } else {
                _drags.remove(id)
            }
            if (ended) {
                _drags.remove(id)
            }
        }
        _relativePointer.moved(id, point, ended)
        if (ended) {
            _touchEnds.add(id)
            if (_pressedPoints.containsKey(id)) {
                _clickStarts.add(_pressedPoints.remove(id))
                _clickEnds.add(point)
            }
            _touchPoints.remove(id)
        } else if (_touchPoints.containsKey(id)) {
            _touchPoints.put(id, point)
        }
    }
    

    updateButton(layer, type, asset, idle, focused, pressed, easeIn, easeOut, fadeIn, fadeOut, thickness, outline, x, y) {
        if ((!layer.sceneLayerVisible || layer.isDestroyed())) {
            return
        }
        if (((((layer.bitmapText != GDBitmapText.EMPTY) && (layer.bitmapText.width() > 0)) && (layer.bitmapText.height() > 0)) && (((((layer.gdObject.width != layer.bitmapText.width()) || (layer.gdObject.height != layer.bitmapText.height())) || (layer.getWidth() != layer.bitmapText.width())) || (layer.getHeight() != layer.bitmapText.height()))))) {
            layer.setTextGeometry(layer.bitmapText.width(), layer.bitmapText.height())
        }
        var down = this.pressing(layer)
        var over = (!this.pressedOutside(layer) && this.hovered(layer, x, y))
        var active = (down || over)
        if ((layer.bitmapText != GDBitmapText.EMPTY)) {
            var effect = (down ? pressed : (over ? focused : idle))
            if (type.endsWith("ButtonObjectEffects")) {
                layer.bitmapText.buttonOutline((effect.isEmpty ? 0 : thickness), outline)
            } else if ((type.endsWith("ButtonColorTintTween") && !effect.isEmpty)) {
                layer.bitmapText.setTint(GDRichText.rgb(effect))
            }
            return
        }
        if ((layer.buttonEffect == GDButtonEffect.EMPTY)) {
            layer.buttonEffect = GDButtonEffect.new(type, asset, thickness, outline)
        }
        layer.buttonEffect.update(layer, (down ? "Pressed" : (over ? "Focused" : "Idle")), (down ? pressed : (over ? focused : idle)), this.sceneTime(), (active ? easeIn : easeOut), (active ? fadeIn : fadeOut))
    }
    

    spawner(layer) {
        if (!_spawners.containsKey(layer)) {
            _spawners.put(layer, GDObjectSpawner.new())
        }
        return _spawners.get(layer)
    }
    

    stepLinkedPaths(layers, behavior, elapsed, acceleration, maximum, rotate, rotationSpeed, offset) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var actor = layers.get(i)
            if (actor.isDestroyed()) {
                _linkMotion.remove(actor)
            } else if ((_linkMotion.containsKey(actor) && this.enabled(actor, behavior))) {
                _linkMotion.get(actor).step(actor, this.layerDelta(actor.gdObject.gdLayerName, elapsed), acceleration, maximum, rotate, rotationSpeed, offset)
            }
            }
        }
    }
    

    stepTurrets(layers, name, elapsed) {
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
            if ((!layer.isDestroyed() && this.enabled(layer, name))) {
                layer.gdObject.turret(name).step(layer, this.layerDelta(layer.gdObject.gdLayerName, elapsed))
            }
            }
        }
    }
    

    updateAbilities(layer) {
        layer.abilities.begin(this.sceneTime())
        if (((layer.isDestroyed() || !layer.sceneLayerVisible) || !layer.isVisible())) {
            return
        }
        if (layer.abilities.keys()) {
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < layer.abilities.count()))) break
                var key = layer.abilities.key(index)
                if (!key.isEmpty) {
                    layer.abilities.input(index, this.held(key), this.justPressed(key))
                }
                }
            }
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _clickStarts.size()))) break
            var down = _clickStarts.get(index)
            var up = _clickEnds.get(index)
            layer.abilities.click(JR.i32(down.getX() - layer.getXP()), JR.i32(down.getY() - layer.getYP()), JR.i32(up.getX() - layer.getXP()), JR.i32(up.getY() - layer.getYP()))
            }
        }
    }
    

    updateScroll(layer) {
        if ((!layer.sceneLayerVisible || layer.isDestroyed())) {
            layer.scrollView.end()
            return
        }
        var x = layer.getXP()
        var y = layer.getYP()
        for (id in JR.iterable(_pressedPoints.keySet())) {
            var start = _pressedPoints.get(id)
            if (_touchPoints.containsKey(id)) {
                layer.scrollView.drag(id, JR.i32(start.getX() - x), JR.i32(start.getY() - y), JR.i32(_touchPoints.get(id).getY() - y), false)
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
                if (!((i < _clickStarts.size()))) break
            var start = _clickStarts.get(i)
            layer.scrollView.drag(0, JR.i32(start.getX() - x), JR.i32(start.getY() - y), JR.i32(_clickEnds.get(i).getY() - y), true)
            }
        }
        if (_pressedPoints.isEmpty()) {
            layer.scrollView.end()
        }
    }
    

    pinching() {
        return (_touchPoints.size() == 2)
    }
    

    pinchCenter(horizontal, layer) {
        if (!this.pinching()) {
            return 0
        }
        var sum = 0
        for (point in JR.iterable(_touchPoints.values())) {
            sum = (sum + (horizontal ? point.getX() : point.getY()))
        }
        return ((sum / 2) + ((horizontal ? this.cameraLeft(layer) : this.cameraTop(layer))))
    }
    

    startedTouches() {
        return _touchStarts.size()
    }
    

    hasPointer(id) {
        return _touchPoints.containsKey(id)
    }
    

    startedId(index) {
        if (((index < 0) || (index >= _touchStarts.size()))) {
            return -1
        }
        return _touchStarts.get(index)
    }
    

    hasTouchEnded() {
        return !_touchEnds.isEmpty()
    }
    

    ended(id) {
        return _touchEnds.contains(id)
    }
    

    touchCoordinate(id, horizontal) {
        if (!_touchPoints.containsKey(id)) {
            return 0
        }
        var point = _touchPoints.get(id)
        return (horizontal ? point.getX() : point.getY())
    }
    

    draggingControl(layer) {
        return _controlPointers.containsValue(layer)
    }
    

    hasViewControl(layer) {
        return _viewControls.contains(layer)
    }
    

    addViewControl(layer) {
        if (!_viewControls.contains(layer)) {
            _viewControls.add(layer)
        }
    }
    

    controlInput(id, point, press, ended) {
        if (press) {
            _controlPointers.remove(id)
            for (control in JR.iterable(_viewControls)) {
                if ((((control.isVisible() && !control.isDestroyed()) && this.layerVisible(control.gdObject.gdLayerName)) && control.viewControl.contains(JR.i32(point.getX() - control.getXP()), JR.i32(point.getY() - control.getYP())))) {
                    _controlPointers.put(id, control)
                    break
                }
            }
        }
        if (_controlPointers.containsKey(id)) {
            var control = _controlPointers.get(id)
            control.viewControl.input(JR.i32(point.getX() - control.getXP()), press)
            _sliderValues.put(control, control.viewControl.value())
            if (ended) {
                _controlPointers.remove(id)
            }
        }
    }
    

    addStrokeSurface(layer, width, height, background, color) {
        if (((width <= 0) || (height <= 0))) {
            return
        }
        layer.strokeSurface = GDStrokeSurface.new(width, height)
        layer.strokeSurface.setColor(color)
        _strokeBackground = JR.or(0xff000000, background)
        if (!_strokeLayers.contains(layer)) {
            _strokeLayers.add(layer)
        }
    }
    

    renderStroke(source, target) {
        if (((source.strokeSurface.width() == 0) || (source == target))) {
            return false
        }
        var copy = source.strokeSurface.snapshot()
        target.strokeSurface = copy
        target.gdObject.setX(JR.i32(source.getXP() + source.strokeSurface.left()))
        target.gdObject.setY(JR.i32(source.getYP() + source.strokeSurface.top()))
        target.gdObject.updateSize(copy.width(), copy.height())
        target.updateSize()
        target.updatePosition()
        _strokeLayers.remove(target)
        _strokeLayers.add(target)
        return true
    }
    

    forgetStroke(layer) {
        if ((layer.strokeSurface != GDStrokeSurface.EMPTY)) {
            _strokeLayers.remove(layer)
        }
    }
    

    strokePixel(x, y) {
        var color = _strokeBackground
        var depth = Integer.MIN_VALUE
        if (true) {
            var i = JR.i32(_strokeLayers.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            var layer = _strokeLayers.get(i)
            if ((layer.isDestroyed() || (layer.strokeSurface == GDStrokeSurface.EMPTY))) {
                _strokeLayers.remove(i)
                continue
            }
            if (((!layer.isVisible() || !this.layerVisible(layer.gdObject.gdLayerName)) || (layer.getZP() <= depth))) {
                continue
            }
            var sample = layer.strokeSurface.pixel(JR.i32(x - layer.getXP()), JR.i32(y - layer.getYP()))
            if (((JR.ushr(sample, 24)) != 0)) {
                color = sample
                depth = layer.getZP()
            }
            }
        }
        return color
    }
    

    channel(function, x, y) {
        if (!_strokeLayers.isEmpty()) {
            var component = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)))
            return JR.and((JR.ushr(this.strokePixel(x, y), component)), 255)
        }
        if (_displayImageUnavailable) {
            return 0
        }
        if (((!_sampled || (_sampledX != x)) || (_sampledY != y))) {
            var frame = null
            var jerror0 = Fiber.new {
                var device = JR.classForName("org.microemu.device.DeviceFactory").getMethod("getDevice").invoke(null)
                var display = JR.className(device).getMethod("getDeviceDisplay").invoke(device)
                frame = JR.className(display).getMethod("getDisplayImage").invoke(display)
            }.try()
            if (jerror0 != null) {
                var jcaught0 = JR.caught(jerror0)
                if (JR.isA(jcaught0, "ClassNotFoundException")) {
                    var unavailable = jcaught0
                _displayImageUnavailable = true
                return 0
                } else if (JR.isA(jcaught0, "NoSuchMethodException")) {
                    var unavailable = jcaught0
                _displayImageUnavailable = true
                return 0
                } else {
                    Fiber.abort(jcaught0)
                }
            }
            var image = JR.className(frame).getField("image").get(frame)
            var data = JR.className(image).getMethod("getImageData").invoke(image)
            var type = JR.className(data)
            if (((((x < 0) || (y < 0)) || (x >= type.getField("width").getInt(data))) || (y >= type.getField("height").getInt(data)))) {
                return 0
            }
            var pixel = type.getMethod("getPixel", Integer.TYPE, Integer.TYPE).invoke(data, x, y)
            var palette = type.getField("palette").get(data)
            var rgb = JR.className(palette).getMethod("getRGB", Integer.TYPE).invoke(palette, pixel)
            var alpha = type.getMethod("getAlpha", Integer.TYPE, Integer.TYPE).invoke(data, x, y)
            _sampledColor = JR.or(JR.or(JR.or((JR.shl(alpha, 24)), (JR.shl(JR.className(rgb).getField("red").getInt(rgb), 16))), (JR.shl(JR.className(rgb).getField("green").getInt(rgb), 8))), JR.className(rgb).getField("blue").getInt(rgb))
            _sampledX = x
            _sampledY = y
            _sampled = true
        }
        var shift = (function.endsWith("Alpha") ? 24 : (function.endsWith("Red") ? 16 : (function.endsWith("Green") ? 8 : 0)))
        return JR.and((JR.ushr(_sampledColor, shift)), 255)
    }
    

    addFieldPath(layer, width, height, minimumLength) {
        _fieldPaths.put(layer, GDFieldPath.new(width, height, minimumLength))
    }
    

    noise2d(generator, x, y) {
        var frequency = _noiseFrequencies.getOrDefault(generator, 1.0)
        var persistence = _noisePersistence.getOrDefault(generator, 0.5)
        var lacunarity = _noiseLacunarity.getOrDefault(generator, 2.0)
        var octaves = _noiseOctaves.getOrDefault(generator, 1)
        var amplitude = 1
        var weights = 0
        var total = 0
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < octaves))) break
            total = (total + (amplitude * _noise.value((x * frequency), (y * frequency))))
            weights = (weights + (amplitude).abs)
            amplitude = (amplitude * persistence)
            frequency = (frequency * lacunarity)
            }
        }
        return ((weights == 0) ? 0 : (total / weights))
    }
    

    setViewRay(x, y, z, dx, dy, dz) {
        var length = ((((dx * dx) + (dy * dy)) + (dz * dz))).sqrt
        if ((!((length > 0)) || !Double.isFinite(length))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid view direction"))
        }
        _rayX = x
        _rayY = y
        _rayZ = z
        _rayDX = (dx / length)
        _rayDY = (dy / length)
        _rayDZ = (dz / length)
        _hasViewRay = true
    }
    

    listenForOrientation(enabled) {
        _orientationListening = enabled
        if (!enabled) {
            _orientationAvailable = false
            _orientationFromDevice = false
            _alpha = 0
            _beta = 0
            _gamma = 0
        }
    }
    

    orientationActive() {
        return (_orientationListening && _orientationAvailable)
    }
    

    orientationSample(heading, pitch, roll) {
        if ((((!_orientationListening || !Double.isFinite(heading)) || !Double.isFinite(pitch)) || !Double.isFinite(roll))) {
            return
        }
        _orientationFromDevice = true
        _alpha = (((((heading % 360)) + 360)) % 360)
        _beta = pitch
        _gamma = roll
        _orientationAvailable = true
    }
    

    keyboardOrientation(elapsed) {
        if ((!_orientationListening || _orientationFromDevice)) {
            return
        }
        var spin = JR.i32(((this.held("E") ? 1 : 0)) - ((this.held("Q") ? 1 : 0)))
        var roll = JR.i32(((this.held("Right") ? 1 : 0)) - ((this.held("Left") ? 1 : 0)))
        var pitch = JR.i32(((this.held("Down") ? 1 : 0)) - ((this.held("Up") ? 1 : 0)))
        if ((((spin != 0) || (roll != 0)) || (pitch != 0))) {
            _orientationAvailable = true
        }
        _alpha = ((((_alpha + 360) + (JR.lmul(spin, (100).min(elapsed)) * 0.12))) % 360)
        _beta = JR.imul(20, pitch)
        _gamma = JR.imul(20, roll)
    }
    

    orientationAlpha() {
        return _alpha
    }
    

    orientationBeta() {
        return _beta
    }
    

    orientationGamma() {
        return _gamma
    }
    

    objectTimer(layer, name) {
        if (!_objectTimers.containsKey(layer.gdObject)) {
            _objectTimers.put(layer.gdObject, HashMap.new())
        }
        var clocks = _objectTimers.get(layer.gdObject)
        if (!clocks.containsKey(name)) {
            clocks.put(name, GDInstructionState_ObjectTimer.new(_sceneMillis))
        }
        return clocks.get(name)
    }
    

    resetObjectTimer(layer, name) {
        var clock = this.objectTimer(layer, name)
        clock.start = _sceneMillis
        if ((clock.pausedAt >= 0)) {
            clock.pausedAt = clock.start
        }
    }
    

    pauseObjectTimer(layer, name, paused) {
        var clock = this.objectTimer(layer, name)
        if ((paused && (clock.pausedAt < 0))) {
            clock.pausedAt = _sceneMillis
        } else if ((!paused && (clock.pausedAt >= 0))) {
            clock.start = (clock.start + (_sceneMillis - clock.pausedAt))
            clock.pausedAt = -1
        }
    }
    

    hasObjectTimer(layer, name) {
        return (_objectTimers.containsKey(layer.gdObject) && _objectTimers.get(layer.gdObject).containsKey(name))
    }
    

    objectTimerPaused(layer, name) {
        return (this.hasObjectTimer(layer, name) && (_objectTimers.get(layer.gdObject).get(name).pausedAt >= 0))
    }
    

    objectTimerReached(layer, name, seconds) {
        if (!this.hasObjectTimer(layer, name)) {
            this.resetObjectTimer(layer, name)
            return false
        }
        return (this.objectSeconds(layer, name) >= seconds)
    }
    

    readObjectTimer(layer, name) {
        return (this.hasObjectTimer(layer, name) ? this.objectSeconds(layer, name) : 0)
    }
    

    removeObjectTimer(layer, name) {
        if (_objectTimers.containsKey(layer.gdObject)) {
            _objectTimers.get(layer.gdObject).remove(name)
        }
    }
    

    objectSeconds(layer, name) {
        return (this.objectTimer(layer, name).elapsed(_sceneMillis) * 0.001)
    }
    

    sceneTime() {
        return _sceneMillis
    }
    

    cursorMoving(x, y) {
        if ((_cursorSampleFrame != _frameIndex)) {
            _cursorSampleFrame = _frameIndex
            _movedCursor = ((_cursorX != x) || (_cursorY != y))
            _cursorX = x
            _cursorY = y
            if (_movedCursor) {
                _lastCursorMotion = _sceneMillis
            }
        }
        return _movedCursor
    }
    

    cursorStill(x, y, seconds) {
        return (!this.cursorMoving(x, y) && (JR.i64(_sceneMillis - _lastCursorMotion) >= (seconds * 1000)))
    }
    

    afterSeconds(jp1, jp2) {
        if ((jp1 is Num) && (JR.matchesType(jp2, "Runnable"))) return this.afterSeconds_jo1(jp1, jp2)
        return this.afterSeconds_jo2(jp1, jp2)
    }

    afterSeconds_jo1(seconds, action) {
        _deferred.add(GDInstructionState_DeferredCall.new(JR.i64(_sceneMillis + (0).max(JR.round((seconds * 1000)))), action))
    }
    

    afterSeconds_jo2(seconds, action) {
        this.afterSeconds(seconds, GDInstructionState_GDInstructionState_Anon_afterSeconds_1.new(action))
    }
    

    resumeDueCalls() {
        var ready = null
        if (true) {
            if (_deferred.isEmpty()) {
                return
            }
            ready = ArrayList.new()
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((i < _deferred.size()))) break
                if ((_deferred.get(i).due <= _sceneMillis)) {
                    ready.add(_deferred.remove(i))
                } else {
                    i = JR.i32(i + 1)
                }
                }
            }
        }
        for (call in JR.iterable(ready)) {
            call.action.run()
        }
    }
    

    removeTimer(timer) {
        _timerStarts.remove(timer)
        _pausedTimers.remove(timer)
    }
    

    timerPaused(timer) {
        return _pausedTimers.containsKey(timer)
    }
    

    pauseTimer(timer, paused) {
        if (paused) {
            _pausedTimers.putIfAbsent(timer, _sceneMillis)
        } else if (_pausedTimers.containsKey(timer)) {
            var duration = (_sceneMillis - _pausedTimers.remove(timer))
            _timerStarts.put(timer, (_timerStarts.getOrDefault(timer, 0) + duration))
        }
    }
    

    resetTimer(timer) {
        _pausedTimers.remove(timer)
        _timerStarts.put(timer, _sceneMillis)
    }
    

    repeatEvery(timer, interval) {
        _timerStarts.putIfAbsent(timer, _sceneMillis)
        if ((this.timerSeconds(timer) < interval)) {
            return false
        }
        this.resetTimer(timer)
        return true
    }
    

    timerSeconds(timer) {
        return (((_pausedTimers.getOrDefault(timer, _sceneMillis) - _timerStarts.getOrDefault(timer, 0))) * 0.001)
    }
    

    recordFrame(now) {
        if ((!_frameTimes.isEmpty() && (now < _frameTimes.getLast()))) {
            _frameTimes.clear()
        }
        var duration = (_frameTimes.isEmpty() ? 0 : (now - _frameTimes.getFirst()))
        if ((duration > 0)) {
            _framesPerSecond = ((_frameTimes.size() * 1000.0) / duration)
        }
        while ((!_frameTimes.isEmpty() && (_frameTimes.getFirst() < JR.i64(now - 1000)))) {
            _frameTimes.removeFirst()
        }
        _frameTimes.addLast(now)
    }
    

    frameRate() {
        return _framesPerSecond
    }
    

    showFrameRate(labels, prefix, decimals) {
        var factor = (10).pow((0).max(decimals))
        var rounded = (JR.round((_framesPerSecond * factor)) / factor)
        var value = ((decimals <= 0) ? JR.lstr(JR.d2l(rounded)) : JR.float(rounded))
        if (((decimals > 0) && (JR.indexOf(value, ".".bytes[0]) >= 0))) {
            while ((JR.i32(JR.i32(JR.length(value) - JR.indexOf(value, ".".bytes[0])) - 1) < decimals)) {
                value = JR.str(value) + JR.str("0")
            }
        }
        var text = JR.str(prefix) + JR.str(value)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < labels.size()))) break
            var label = labels.get(i)
            if (!JR.objectEquals(text, label.Text())) {
                label.setText(text)
            }
            }
        }
    }
    

    frameIndex() {
        return _frameIndex
    }
    

    beginFrame(elapsed) {
        return this.beginFrame(elapsed, 0)
    }
    

    beginFrame(elapsed, minimumFPS) {
        _frameIndex = JR.i64(_frameIndex + 1)
        _dialogueDelta = ((0).max((elapsed).min(100)) / 1000.0)
        for (control in JR.iterable(_viewControls)) {
            control.viewControl.beginFrame()
        }
        _sampled = false
        _layerDeltas.clear()
        var bounded = ((minimumFPS > 0) ? JR.dmin(elapsed, (1000.0 / minimumFPS)) : elapsed)
        var scaled = ((bounded * _timeScale) + _sceneRemainder)
        var delta = JR.d2l(scaled)
        _sceneRemainder = (scaled - delta)
        _sceneMillis = JR.i64(_sceneMillis + delta)
        _vibration.advance(elapsed)
        GDInstructionState.orientationSource.update(this, _orientationListening)
        this.keyboardOrientation(elapsed)
        return delta
    }
    

    layerDelta(layer, elapsed) {
        if (!_layerTimeScale.containsKey(layer)) {
            return elapsed
        }
        if (!_layerDeltas.containsKey(layer)) {
            var scaled = ((elapsed * _layerTimeScale.get(layer)) + _layerRemainders.getOrDefault(layer, 0.0))
            var delta = JR.d2l(scaled)
            _layerRemainders.put(layer, (scaled - delta))
            _layerDeltas.put(layer, delta)
        }
        return _layerDeltas.get(layer)
    }
    

    open() {
        GDPointer.getInstance().watchButtons()
        _sceneStarted = !_opened
        _resumed = _opened
        _opened = true
    }
    

    flash(layer, behavior, kind, period) {
        if (!_flashes.containsKey(layer)) {
            _flashes.put(layer, HashMap.new())
        }
        var group = _flashes.get(layer)
        if (!group.containsKey(behavior)) {
            group.put(behavior, GDFlash.new(kind, period))
        }
        return group.get(behavior)
    }
    

    updateFlash(layer, behavior, kind, period, delta) {
        this.flash(layer, behavior, kind, period).step(layer, this, delta)
    }
    

    childKeys(scene, path) {
        return _variables.childKeys(scene, path)
    }
    

    bindNestedChild(scene, path, key, keyVariable, valueVariable) {
        return this.bindChild(scene, _variables.get(scene, path), key, keyVariable, valueVariable)
    }
    

    structureKeys(structure, declared) {
        return _variables.structureKeys(structure, declared)
    }
    

    childCount(scene, name) {
        return _variables.count(scene, name)
    }
    

    bindArrayChild(scene, name, index, keyVariable, valueVariable) {
        var children = _variables.get(scene, name)
        var key = JR.str(index)
        if (!_variables.has(children, key)) {
            return false
        }
        if (!keyVariable.isEmpty) {
            _variables.set(scene, keyVariable, index)
        }
        if (!valueVariable.isEmpty) {
            _variables.set(scene, valueVariable, _variables.get(children, key))
        }
        return true
    }
    

    bindChild(scene, structure, key, keyVariable, valueVariable) {
        if (!_variables.has(structure, key)) {
            return false
        }
        _variables.set(scene, keyVariable, key)
        _variables.set(scene, valueVariable, _variables.get(structure, key))
        return true
    }
    

    hasPhysics() {
        return !_worlds.isEmpty()
    }
    

    jointConnector(marker) {
        if (!_jointConnectors.containsKey(marker)) {
            _jointConnectors.put(marker, GDJointConnector.new())
        }
        return _jointConnectors.get(marker)
    }
    

    placeExternalLayout(scene, game, layout, x, y) {
        var priorX = _externalX
        var priorY = _externalY
        var jerror1 = Fiber.new {
            _externalX = JR.i32(JR.round(this.readDecimal(scene, game, x)))
            _externalY = JR.i32(JR.round(this.readDecimal(scene, game, y)))
            layout.process()
        }.try()
        if (true) {
            _externalX = priorX
            _externalY = priorY
        }
        if (jerror1 != null) Fiber.abort(jerror1)
    }
    

    offsetExternalObject(anyType) {
        anyType.setX(JR.i32(anyType.X() + _externalX))
        anyType.setY(JR.i32(anyType.Y() + _externalY))
    }
    

    physics() {
        if (_worlds.isEmpty()) {
            _worlds.add(GDPhysicsWorld.new())
        }
        return _worlds.get(0)
    }
    

    physicsCoordinate(layer, point, horizontal) {
        var pixel = (horizontal ? point.getX() : point.getY())
        var origin = (horizontal ? layer.viewOriginX : layer.viewOriginY)
        if ((layer.viewZoom == 1.0)) {
            return JR.i32(origin + pixel)
        }
        var util = GDUtil.getInstance()
        var center = (((horizontal ? util.SceneWindowWidth() : util.SceneWindowHeight())) * 0.5)
        return ((origin + center) + (((pixel - center)) / layer.viewZoom))
    }
    

    physicsPress(layer) {
        for (id in JR.iterable(_touchStarts)) {
            if (!_touchPoints.containsKey(id)) {
                continue
            }
            var start = _pressedPoints.get(id)
            var x = JR.i32(JR.round(this.physicsCoordinate(layer, start, true)))
            var y = JR.i32(JR.round(this.physicsCoordinate(layer, start, false)))
            if (this.inside(layer, x, y)) {
                return id
            }
        }
        return GDInstructionState.NO_PHYSICS_POINTER
    }
    

    physicsHeld(id) {
        return _touchPoints.containsKey(id)
    }
    

    physicsPointer(layer, id, start, horizontal) {
        return this.physicsCoordinate(layer, (start ? _pressedPoints.get(id) : _touchPoints.get(id)), horizontal)
    }
    

    pointerReleased(button) {
        var code = (JR.equalsIgnoreCase("Right", button) ? 3 : (JR.equalsIgnoreCase("Middle", button) ? 2 : 1))
        return (this.hasTouchEnded() && (_pressedButton == code))
    }
    

    static followAxis(current, desired, rate, elapsed) {
        var speed = JR.dmax(0, JR.dmin(1, rate))
        return (desired + (((current - desired)) * ((1 - speed)).pow((elapsed * 0.001))))
    }
    

    worldImage(resource) {
        if (!_worldImages.containsKey(resource)) {
            _worldImages.put(resource, [GDWorldImage.new(resource)])
        }
        return _worldImages.get(resource)
    }
    

    spriteEffect(layer, resource, name, type, size, color) {
        var base = this.worldImage(resource)
        if (!(this.effects(layer).getOrDefault(name, "false") == "true")) {
            layer.worldImage = base
            return
        }
        var key = JR.str(JR.str(JR.str(JR.str(JR.str(JR.str(resource) + "/") + JR.str(type)) + "/") + JR.float(size)) + "/") + JR.str(color)
        if (!_worldImages.containsKey(key)) {
            _worldImages.put(key, [base[0].filter(type, JR.i32(JR.round(size)), GDInstruction.tintColor(color))])
        }
        layer.worldImage = _worldImages.get(key)
    }
    

    limitFollow(layer, left, top, right, bottom, width, height) {
        if (!_followLimits.containsKey(layer)) {
            _followLimits.put(layer, List.filled(7, 0))
        }
        var limits = _followLimits.get(layer)
        limits[0] = left
        limits[1] = top
        limits[2] = right
        limits[3] = bottom
        limits[4] = width
        limits[5] = height
        limits[6] = JR.i32(_frameIndex)
    }
    

    projectedOrigin(layer, horizontal) {
        if (!_followedViews.containsKey(layer)) {
            return 0
        }
        return (horizontal ? this.cameraLeft(layer) : this.cameraTop(layer))
    }
    

    follow(layers, halfWidth, halfHeight, elapsed, horizontal, vertical, offsetX, offsetY, left, right, up, down) {
        if ((layers.size() == 0)) {
            return
        }
        var target = layers.get(0)
        var name = target.gdObject.gdLayerName
        var x = (horizontal ? ((target.gdObject.CenterX() + offsetX) - halfWidth) : 0)
        var y = (vertical ? ((target.gdObject.CenterY() + offsetY) - halfHeight) : 0)
        if (!_followedViews.containsKey(name)) {
            _followedViews.put(name, [x, y])
        }
        var view = _followedViews.get(name)
        view[0] = GDInstructionState.followAxis(view[0], x, ((view[0] > x) ? left : right), elapsed)
        view[1] = GDInstructionState.followAxis(view[1], y, ((view[1] > y) ? up : down), elapsed)
        if ((_followLimits.containsKey(name) && (_followLimits.get(name)[6] == JR.i32(_frameIndex)))) {
            var limits = _followLimits.get(name)
            view[0] = GDInstruction.clamp(JR.i32(JR.round(view[0])), limits[0], limits[2], limits[4])
            view[1] = GDInstruction.clamp(JR.i32(JR.round(view[1])), limits[1], limits[3], limits[5])
        }
        this.projectView(name, JR.i32(JR.round(view[0])), JR.i32(JR.round(view[1])))
    }
    

    easeView(name, left, top, targetZoom, ratio) {
        _groupCamera = true
        if (!_followedViews.containsKey(name)) {
            _followedViews.put(name, [this.cameraLeft(name), this.cameraTop(name)])
        }
        var view = _followedViews.get(name)
        view[0] = (view[0] + (((left - view[0])) * ratio))
        view[1] = (view[1] + (((top - view[1])) * ratio))
        this.projectView(name, JR.i32(JR.round(view[0])), JR.i32(JR.round(view[1])))
        var zoom = this.cameraZoom(name)
        this.setCameraZoom(name, (zoom + (((targetZoom - zoom)) * ratio)))
    }
    

    centerWorldView(name, x, y) {
        if (!_followedViews.containsKey(name)) {
            _followedViews.put(name, List.filled(2, 0.0))
        }
        var view = _followedViews.get(name)
        view[0] = x
        view[1] = y
        this.projectView(name, x, y)
    }
    

    projectView(name, originX, originY) {
        _cameraX.put(name, originX)
        _cameraY.put(name, originY)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _layerManager.getSize()))) break
            if ((_layerManager.getLayerAt(index) is GDGameLayer)) {
                var item = _layerManager.getLayerAt(index)
                if (JR.objectEquals(name, item.gdObject.gdLayerName)) {
                    item.viewOriginX = originX
                    item.viewOriginY = originY
                    if (_dungeonLayers.contains(name)) {
                        item.viewZoom = this.cameraZoom(name)
                    }
                }
            }
            }
        }
    }
    

    reset() {
        _frameIndex = JR.i64(_frameIndex + 1)
        _touchSticks.clear()
        _initialDepthChecked = false
        _initialDepthPending = false
        _selectorStart = -1
        _quests.reset()
        _orbits.clear()
        _sceneFractions.clear()
        _attachments.clear()
        _oscillations.clear()
        _objectSwipe.enabled = false
        _objectSwipe.active = false
        _objectSwipe.endFrame = -1
        _attracted.clear()
        _swipe.enabled = false
        _swipe.active = false
        _swipe.endFrame = -1
        _swipe.start = 0
        _swipe.end = 0
        _swipe.x = Fn.new {
var jto = _swipe
jto.lastX = 0
return jto.lastX
}.call()
        _swipe.y = Fn.new {
var jto = _swipe
jto.lastY = 0
return jto.lastY
}.call()
        _swipe.layer = ""
        _groupCamera = false
        _followedViews.clear()
        _followLimits.clear()
        _worldImages.clear()
        _noise.setSeed(0)
        _noiseFrequencies.clear()
        _noiseOctaves.clear()
        _fieldPaths.clear()
        _strokeLayers.clear()
        _noisePersistence.clear()
        _noiseLacunarity.clear()
        _cameraPitch = 0
        _cameraYaw = 0
        _hasViewRay = false
        _switches.clear()
        _previousSwitches.clear()
        _selectedTool = "None"
        _shadows.clear()
        _panelControls.reset()
        _joystickPads.clear()
        _stickAngles.clear()
        _eventForces.reset()
        _sliderValues.clear()
        _sliderMaximum.clear()
        _controlPointers.clear()
        _viewControls.clear()
        _sampled = false
        _disabledBehaviors.clear()
        _lights.reset()
        _topDown.reset()
        _roomCamera.reset()
        _unitSelection.reset()
        _sliderNumbers.clear()
        _paths.clear()
        _navigation.clear()
        _spritePoints.clear()
        _reflections.clear()
        _releasedGroups.clear()
        _stacks.clear()
        _dialogs.clear()
        _bombCandidates.clear()
        _flipNames.clear()
        _flashes.clear()
        _platforms.reset()
        _hedgehog.reset()
        _worlds.clear()
        _generation = JR.i32(_generation + 1)
        _opened = false
        _resumed = false
        _touchStarted = false
        _touchStarts.clear()
        _touchEnds.clear()
        _dropped.clear()
        _eventNumbers.clear()
        _clickStarts.clear()
        _clickEnds.clear()
        _clickedObject = ""
        _timeScale = 1
        _drags.clear()
        _dragOrigins.clear()
        _dragReturns.clear()
        _cancelledDrags.clear()
        _touchPoints.clear()
        _relativePointer.reset()
        _down.clear()
        _heldEvents.clear()
        _pressed.clear()
        _released.clear()
        _releasedControllers.clear()
        _controllerPresses.clear()
        _controllerReleases.clear()
        _heldButtons.clear()
        _controllerDown.clear()
        _sceneStarted = false
        for (layer in JR.iterable(_originalColors.keySet())) {
            layer.gdObject.basicColor = _originalColors.get(layer)
            layer.setBasicColor(layer.gdObject.basicColor)
        }
        _originalColors.clear()
        _effects.clear()
        _cameraZooms.clear()
        _dungeonLayers.clear()
        _layersVisible.clear()
        _spawners.clear()
        _linkMotion.clear()
        _cameraAngles.clear()
        _cameraX.clear()
        _cameraY.clear()
        _tweens.clear()
        _layerTimeScale.clear()
        _layerDeltas.clear()
        _layerRemainders.clear()
        _sceneRemainder = 0
        this.listenForOrientation(false)
        _saves.clear()
        _flock.clear()
        _titleClicks.clear()
        _vibration.stop()
        _sceneMillis = 0
        _jointConnectors.clear()
        _cursorSampleFrame = -1
        _lastCursorMotion = 0
        _cursorX = 0
        _cursorY = 0
        _frameTimes.clear()
        _framesPerSecond = 0
        if (true) {
            _deferred.clear()
        }
        _timerStarts.clear()
        _pausedTimers.clear()
        _pressedPoints.clear()
        _objectTimers.clear()
        _storage.clear()
        _fades.clear()
        _responses.clear()
        _variables.reset()
    }
    

    polledLetterMask() {
        return _polledLetters
    }
    

    lastPressedKey() {
        _polledLetters = JR.i32((JR.shl(1, 26)) - 1)
        if (!_keySeen) {
            return ""
        }
        if ((_lastPressedCode == Canvas.UP)) {
            return "Up"
        }
        if ((_lastPressedCode == Canvas.DOWN)) {
            return "Down"
        }
        if ((_lastPressedCode == Canvas.LEFT)) {
            return "Left"
        }
        if ((_lastPressedCode == Canvas.RIGHT)) {
            return "Right"
        }
        if ((_lastPressedCode == 32)) {
            return "Space"
        }
        if ((ABToGBUtil.getInstance().abCanvas != null)) {
            var jerror2 = Fiber.new {
                return JR.methodReturn(ABToGBUtil.getInstance().abCanvas.getKeyName(_lastPressedCode))
            }.try()
            if (jerror2 != null && !JR.isMethodReturn(jerror2)) {
                var jcaught2 = JR.caught(jerror2)
                if (JR.isA(jcaught2, "Exception")) {
                    var unmapped = jcaught2
                } else {
                    Fiber.abort(jcaught2)
                }
            }
            if (JR.isMethodReturn(jerror2)) return jerror2.value
        }
        return JR.chr(JR.char(_lastPressedCode))
    }
    

    gamepadButtonState(player, controller, layout, button, id, held) {
        if (held) {
            this.gamepadButton(player, controller, layout, button, id)
        } else if ((_controllerDown.containsKey(player) && _controllerDown.get(player).remove(id))) {
            _releasedControllers.add(player)
            _heldButtons.get(player).remove(button)
            if (!_controllerReleases.containsKey(player)) {
                _controllerReleases.put(player, HashSet.new())
            }
            _controllerReleases.get(player).add(button)
        }
    }
    

    gamepadCount() {
        return _controllerNames.size()
    }
    

    buttonHeld(player, button) {
        return (_heldButtons.containsKey(player) && ((button.isEmpty ? !_heldButtons.get(player).isEmpty() : _heldButtons.get(player).contains(button))))
    }
    

    buttonReleased(player, button) {
        return (_controllerReleases.containsKey(player) && _controllerReleases.get(player).contains(button))
    }
    

    stick(player, name, angle) {
        var x = this.axisValue(player, name, "Horizontal")
        var y = this.axisValue(player, name, "Vertical")
        return (angle ? (((y).atan(x)) * 180 / Num.pi) : JR.dmin(1, (((x * x) + (y * y))).sqrt))
    }
    

    anyGamepadButtonReleased(player) {
        return _releasedControllers.contains(player)
    }
    

    gamepadJustPressed(player, button) {
        return (_controllerPresses.containsKey(player) && _controllerPresses.get(player).contains(button))
    }
    

    gamepadButton(player, controller, layout, button, id) {
        this.gamepadButton(player, controller, layout, button)
        _lastButtonIds.put(player, id)
        if (!_controllerDown.containsKey(player)) {
            _controllerDown.put(player, HashSet.new())
        }
        if (_controllerDown.get(player).add(id)) {
            if (!_heldButtons.containsKey(player)) {
                _heldButtons.put(player, HashSet.new())
            }
            _heldButtons.get(player).add(button)
            if (!_controllerPresses.containsKey(player)) {
                _controllerPresses.put(player, HashSet.new())
            }
            _controllerPresses.get(player).add(button)
        }
    }
    

    lastButtonId(player) {
        return _lastButtonIds.getOrDefault(player, -1)
    }
    

    gamepadStick(player, controller, right, x, y) {
        _controllerNames.put(player, controller)
        if (!_stickPositions.containsKey(player)) {
            _stickPositions.put(player, List.filled(4, 0.0))
        }
        var axes = _stickPositions.get(player)
        var index = (right ? 2 : 0)
        axes[index] = JR.dmax(-1, JR.dmin(1, x))
        axes[JR.i32(index + 1)] = JR.dmax(-1, JR.dmin(1, y))
    }
    

    axisValue(player, stick, direction) {
        if (!_stickPositions.containsKey(player)) {
            return 0
        }
        var axes = _stickPositions.get(player)
        var index = (JR.equalsIgnoreCase("right", stick) ? 2 : 0)
        if (JR.equalsIgnoreCase("horizontal", direction)) {
            return axes[index]
        }
        if (JR.equalsIgnoreCase("vertical", direction)) {
            return axes[JR.i32(index + 1)]
        }
        if (JR.equalsIgnoreCase("left", direction)) {
            return JR.dmax(0, -axes[index])
        }
        if (JR.equalsIgnoreCase("right", direction)) {
            return JR.dmax(0, axes[index])
        }
        if (JR.equalsIgnoreCase("up", direction)) {
            return JR.dmax(0, -axes[JR.i32(index + 1)])
        }
        if (JR.equalsIgnoreCase("down", direction)) {
            return JR.dmax(0, axes[JR.i32(index + 1)])
        }
        return 0
    }
    

    gamepadButton(player, controller, layout, button) {
        _controllerNames.put(player, controller)
        if (!_controllerButtons.containsKey(player)) {
            _controllerButtons.put(player, HashMap.new())
        }
        _controllerButtons.get(player).put(layout, button)
    }
    

    disconnectGamepad(player) {
        _lastButtonIds.remove(player)
        _controllerDown.remove(player)
        _controllerPresses.remove(player)
        _controllerReleases.remove(player)
        _heldButtons.remove(player)
        _releasedControllers.remove(player)
        _stickPositions.remove(player)
        _controllerNames.remove(player)
        _controllerButtons.remove(player)
    }
    

    gamepadType(player) {
        return _controllerNames.getOrDefault(player, "")
    }
    

    lastGamepadButton(player, layout) {
        if (!_controllerButtons.containsKey(player)) {
            return ""
        }
        return _controllerButtons.get(player).getOrDefault(layout, "")
    }
    

    updateTextEntries(entries) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < entries.size()))) break
            var entry = entries.get(index)
            if (!entry.textEntryActive) {
                entry.textEntryActive = true
                entry.textEntryValue = ""
                continue
            }
            for (code in JR.iterable(_pressed)) {
                if (((code == 8) && !entry.textEntryValue.isEmpty)) {
                    entry.textEntryValue = JR.substring(entry.textEntryValue, 0, JR.i32(JR.length(entry.textEntryValue) - 1))
                } else if (((code >= 32) && (code <= 126))) {
                    entry.textEntryValue = JR.str(entry.textEntryValue) + JR.chr(JR.char(code))
                }
            }
            }
        }
    }
    

    key(code, held) {
        if (held) {
            if (_down.add(code)) {
                _pressed.add(code)
                _lastPressedCode = code
                _keySeen = true
            }
        } else {
            if (_down.remove(code)) {
                _released.add(code)
            }
        }
    }
    

    justPressed(name) {
        return this.hasKey(_pressed, name)
    }
    

    held(name) {
        return this.hasKey(_down, name)
    }
    

    anyKeyPressed() {
        return !_down.isEmpty()
    }
    

    anyKeyReleased() {
        return !_released.isEmpty()
    }
    

    justReleased(name) {
        return this.hasKey(_released, name)
    }
    

    pollsPhysicalKey(code) {
        return ((((code == 32) && _pollsSpace)) || (((code == 17) && _pollsControl)))
    }
    

    hasKey(keys, name) {
        if ((JR.length(name) == 1)) {
            var letter = Character.toUpperCase(JR.charAt(name, 0))
            if (((letter >= "A".bytes[0]) && (letter <= "Z".bytes[0]))) {
                _polledLetters = JR.or(_polledLetters, JR.shl(1, (JR.i32(letter - "A".bytes[0]))))
            }
        }
        if (JR.equalsIgnoreCase("Add", name)) {
            return (keys.contains(107) || keys.contains(43))
        }
        if (JR.equalsIgnoreCase("Subtract", name)) {
            return (keys.contains(109) || keys.contains(45))
        }
        if ((JR.equalsIgnoreCase("LShift", name) || JR.equalsIgnoreCase("RShift", name))) {
            return keys.contains(16)
        }
        if (JR.equalsIgnoreCase("LControl", name)) {
            _pollsControl = true
            return keys.contains(17)
        }
        if ((JR.equalsIgnoreCase("Back", name) || JR.equalsIgnoreCase("Backspace", name))) {
            return keys.contains(8)
        }
        if ((((JR.length(name) == 4) && name.startsWith("Num")) && Character.isDigit(JR.charAt(name, 3)))) {
            return keys.contains(JR.i32(JR.charAt(name, 3)))
        }
        if ((((JR.length(name) == 7) && name.startsWith("Numpad")) && Character.isDigit(JR.charAt(name, 6)))) {
            return keys.contains(JR.i32(JR.charAt(name, 6)))
        }
        if (JR.equalsIgnoreCase("Escape", name)) {
            return keys.contains(27)
        }
        if (JR.equalsIgnoreCase("Delete", name)) {
            return keys.contains(127)
        }
        if (JR.equalsIgnoreCase("Space", name)) {
            _pollsSpace = true
            return keys.contains(32)
        }
        if (JR.equalsIgnoreCase("Up", name)) {
            return keys.contains(Canvas.UP)
        }
        if (JR.equalsIgnoreCase("Down", name)) {
            return keys.contains(Canvas.DOWN)
        }
        if (JR.equalsIgnoreCase("Left", name)) {
            return keys.contains(Canvas.LEFT)
        }
        if (JR.equalsIgnoreCase("Right", name)) {
            return keys.contains(Canvas.RIGHT)
        }
        if (((JR.equalsIgnoreCase("Return", name) || JR.equalsIgnoreCase("NumpadReturn", name)) || JR.equalsIgnoreCase("Fire", name))) {
            return keys.contains(Canvas.KEY_NUM0)
        }
        for (code in JR.iterable(keys)) {
            if (((JR.length(name) == 1) && (Character.toLowerCase(JR.char(JR.intValue(code))) == Character.toLowerCase(JR.charAt(name, 0))))) {
                return true
            }
            if ((((JR.length(name) == 1) && (code >= 32)) && (code <= 126))) {
                continue
            }
            var jerror3 = Fiber.new {
                if (((ABToGBUtil.getInstance().abCanvas != null) && JR.equalsIgnoreCase(name, ABToGBUtil.getInstance().abCanvas.getKeyName(code)))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror3 != null && !JR.isMethodReturn(jerror3)) {
                var jcaught3 = JR.caught(jerror3)
                if (JR.isA(jcaught3, "Exception")) {
                    var unmapped = jcaught3
                } else {
                    Fiber.abort(jcaught3)
                }
            }
            if (JR.isMethodReturn(jerror3)) return jerror3.value
        }
        return false
    }
    

    beginLinkedPress(scene, sourceName, targetName, pointerId, slots, sourceSlot, targetSlot) {
        if ((!_pressedPoints.containsKey(pointerId) || !_touchPoints.containsKey(pointerId))) {
            return false
        }
        var sources = ArrayList.new()
        _variables.collect(scene, sourceName, sources)
        var targets = ArrayList.new()
        _variables.collect(scene, targetName, targets)
        if (true) {
            var index = JR.i32(sources.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var source = sources.get(index)
            if (((((source.isDestroyed() || !source.isVisible()) || !source.sceneLayerVisible) || !this.inside(source, _pressedPoints.get(pointerId))) || !this.inside(source, _touchPoints.get(pointerId)))) {
                continue
            }
            for (target in JR.iterable(targets)) {
                if ((target.isDestroyed() || !((source.linkedGDGameLayerList.contains(target) || target.linkedGDGameLayerList.contains(source))))) {
                    continue
                }
                _linkedPresses.push(GDInstructionState_LinkedPress.new(slots, sourceSlot, targetSlot, _releasedGroups))
                _releasedGroups.put(sourceName, source)
                _releasedGroups.put(targetName, target)
                slots[sourceSlot] = source
                slots[targetSlot] = target
                return true
            }
            return false
            }
        }
        return false
    }
    

    endLinkedPress() {
        var saved = _linkedPresses.pop()
        saved.slots[saved.sourceSlot] = saved.previousSource
        saved.slots[saved.targetSlot] = saved.previousTarget
        _releasedGroups.clear()
        _releasedGroups.putAll(saved.previousPicks)
    }
    

    pickPressedGroup(scene, game, group, button) {
        if (!this.pointerDown(button)) {
            return false
        }
        for (start in JR.iterable(_pressedPoints.values())) {
            if (this.pickGroupAt(scene, game, group, start.getX(), start.getY())) {
                return true
            }
        }
        return false
    }
    

    pickGroupAt(scene, game, group, x, y) {
        var objects = ArrayList.new()
        _variables.collect(scene, group, objects)
        if (objects.isEmpty()) {
            _variables.collect(game, group, objects)
        }
        var rectangles = RectangleCollisionUtil.getInstance()
        if (true) {
            var index = JR.i32(objects.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index - 1)
                }
                jfirst = false
                if (!((index >= 0))) break
            var anyType = objects.get(index)
            if ((((!anyType.isDestroyed() && this.layerVisible(anyType.gdObject.gdLayerName)) && rectangles.isInside(anyType.getXP(), anyType.getYP(), anyType.getX2(), anyType.getY2(), this.groupCoordinate(anyType, x, true), this.groupCoordinate(anyType, y, false))) && ((!_releasedGroups.containsKey(group) || (_releasedGroups.get(group).getZP() < anyType.getZP()))))) {
                _releasedGroups.put(group, anyType)
            }
            }
        }
        return _releasedGroups.containsKey(group)
    }
    

    groupPick(group) {
        return _releasedGroups.get(group)
    }
    

    endGroupPick(group) {
        _releasedGroups.remove(group)
    }
    

    deleteGroupPick(group) {
        if (!_releasedGroups.containsKey(group)) {
            return false
        }
        var picked = _releasedGroups.get(group)
        if (!picked.isDestroyed()) {
            picked.setDestroyed(true)
        }
        return true
    }
    

    pickAt(layers, x, y) {
        var rectangles = RectangleCollisionUtil.getInstance()
        var selected = -1
        var top = Integer.MIN_VALUE
        if (true) {
            var i = JR.i32(layers.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            var layer = layers.get(i)
            if ((((this.layerVisible(layer.gdObject.gdLayerName) && (((selected < 0) || (layer.getZP() > top)))) && !layer.isDestroyed()) && rectangles.isInside(layer.getXP(), layer.hitTop(), layer.getX2(), layer.hitBottom(), this.groupCoordinate(layer, x, true), this.groupCoordinate(layer, y, false)))) {
                selected = i
                top = layer.getZP()
            }
            }
        }
        return selected
    }
    

    selectedLayers(scene, name, node) {
        var layers = ArrayList.new()
        _variables.collect(scene, name, layers)
        this.picks(node).restrict(layers)
        return layers.toArray(List.filled(0, null))
    }
    

    picks(node) {
        if (!_instancePicks.containsKey(node)) {
            _instancePicks.put(node, GDInstanceSelection.new())
        }
        return _instancePicks.get(node)
    }
    

    isPicked(node, layer) {
        return this.picks(node).includes(layer)
    }
    

    pickedLayer(scene, name, node) {
        var candidates = ArrayList.new()
        _variables.collect(scene, name, candidates)
        for (layer in JR.iterable(candidates)) {
            if (this.isPicked(node, layer)) {
                return layer
            }
        }
        Fiber.abort(JR.exception("IllegalStateException", "No selected instance of " + JR.str(name)))
    }
    

    finishFrame() {
        _cancelledDrags.clear()
        _relativePointer.finishFrame()
        _nearestByNode.clear()
        for (selection in JR.iterable(_instancePicks.values())) {
            selection.reset()
        }
        _touchStarted = false
        _touchStarts.clear()
        _touchEnds.clear()
        _dropped.clear()
        _eventNumbers.clear()
        _clickStarts.clear()
        _clickEnds.clear()
        _clickedObject = ""
        _resumed = false
        _pressed.clear()
        _released.clear()
        _releasedControllers.clear()
        _controllerPresses.clear()
        _controllerReleases.clear()
        _sceneStarted = false
    }
    

    setLoopIndex(key, index) {
        _eventNumbers.put(key, index)
    }
    

    eventNumber(key) {
        return JR.intValue(_eventNumbers.getOrDefault(key, 0.0))
    }
    

    structureNumber(array, index, key) {
        var path = JR.str(JR.str(JR.str(JR.str(array) + "[") + JR.str(this.eventNumber(index))) + "].") + JR.str(key)
        return JR.d2i(JR.parseDouble(_structureStrings.getOrDefault(path, "0")))
    }
    

    readText(scene, game, expression) {
        return GDInstructionOperands.new(scene, game).text(expression)
    }
    

    readColor(scene, game, expression) {
        return JR.or(0xff000000, GDRichText.rgb(this.readText(scene, game, expression)))
    }
    

    readNumber(scene, game, expression) {
        return JR.d2i(this.readDecimal(scene, game, expression))
    }
    

    readDecimal(scene, game, expression) {
        return GDInstructionOperands.new(scene, game).number(expression)
    }
    

    repeatExtensionCount(scene, game, expression, argument) {
        var operands = GDInstructionOperands.new(scene, game)
        var args = (argument.isEmpty ? List.filled(1, null) : ["", operands.number(argument)])
        expression.processExtensionParams(args, List.filled(args.count, 0), List.filled(args.count, 0), List.filled(args.count, 0.0))
        return JR.intValue((expression.getReturnValue()))
    }
    

    repeatCount(scene, game, expression) {
        return JR.d2i(GDInstructionOperands.new(scene, game).number(expression))
    }
    

    sineMotion(layers, behavior, x, y, horizontal, vertical, speedX, speedY, phaseX, phaseY, elapsed) {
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
            if ((layer.isDestroyed() || !this.enabled(layer, behavior))) {
                continue
            }
            if (!_oscillations.containsKey(layer)) {
                var initial = ((x == 0) && (y == 0))
                _oscillations.put(layer, [(initial ? layer.gdObject.X() : x), (initial ? layer.gdObject.Y() : y), phaseX, phaseY])
            }
            var location = _oscillations.get(layer)
            var left = ((horizontal == 0) ? layer.gdObject.X() : JR.i32(JR.round((location[0] + ((((location[2]) * Num.pi / 180)).cos * horizontal)))))
            var top = ((vertical == 0) ? layer.gdObject.Y() : JR.i32(JR.round((location[1] + ((((location[3]) * Num.pi / 180)).sin * vertical)))))
            layer.setPosition(left, top, layer.getZP())
            layer.updateGDObject(0)
            location[2] = (((location[2] + ((speedX * elapsed) * 0.001))) % 360)
            location[3] = (((location[3] + ((speedY * elapsed) * 0.001))) % 360)
            }
        }
    }
    

    attached(child, base) {
        return ((_attachments.containsKey(child) && (_attachments.get(child).base == base)) && !base.isDestroyed())
    }
    

    stick(child, base) {
        if ((child != base)) {
            _attachments.put(child, GDInstructionState_Attachment.new(child, base))
        }
    }
    

    unstick(child) {
        _attachments.remove(child)
    }
    

    updateAttachments() {
        if (!_attachments.isEmpty()) {
            for (child in JR.iterable(_attachments.keySet())) {
                var attachment = _attachments.get(child)
                if ((!child.isDestroyed() && !attachment.base.isDestroyed())) {
                    attachment.apply(child)
                }
            }
        }
    }
    

    registerPlacementDepth(anyType, logicalDepth, zeroDefault) {
        var layer = anyType.gdLayerName
        var offset = JR.i32(anyType.zOrder - logicalDepth)
        anyType.placementDepthBase = offset
        _depthOffsets.put(layer, offset)
        var next = (zeroDefault ? offset : ((anyType.zOrder == Integer.MAX_VALUE) ? Integer.MAX_VALUE : JR.i32(anyType.zOrder + 1)))
        if ((!_creationDepths.containsKey(layer) || (next > _creationDepths.get(layer)))) {
            _creationDepths.put(layer, next)
        }
    }
    

    layerDepthOffset(layer) {
        return _depthOffsets.getOrDefault(layer, (layer.isEmpty ? 200 : 0))
    }
    

    creationDepth(layer) {
        return _creationDepths.getOrDefault(layer, this.layerDepthOffset(layer))
    }
    

    sortByY(layer) {
        var depth = JR.i32(layer.gdObject.placementDepthBase + layer.getYP())
        if ((depth != layer.getZP())) {
            layer.gdObject.zOrder = depth
            layer.setPosition(layer.getXP(), layer.getYP(), depth)
            this.updateDepth(layer)
        }
    }
    

    updateDepth(layer) {
        if (!_initialDepthChecked) {
            _initialDepthPending = true
        }
        _layerManager.update(layer)
    }
    

    initializeDepthOrder() {
        var count = _layerManager.getSize()
        if ((count == 0)) {
            return
        }
        var previous = Integer.MAX_VALUE
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < count))) break
            if ((_layerManager.getLayerAt(i) is AllBinaryLayer)) {
                var item = _layerManager.getLayerAt(i)
                if ((item.getZP() > previous)) {
                    _layerManager.update(item)
                } else {
                    previous = item.getZP()
                }
            }
            }
        }
        _initialDepthChecked = true
        _initialDepthPending = false
    }
    

    update(scene) {
        if (!_shadows.isEmpty()) {
            var trails = _shadows.values().iterator()
            while (trails.hasNext()) {
                if (trails.next().expired()) {
                    trails.remove()
                }
            }
        }
        if (_initialDepthPending) {
            this.initializeDepthOrder()
        }
        this.resumeDueCalls()
        _tweens.update(_sceneMillis)
        this.finishDragReturns()
        var now = JR.currentTimeMillis()
        if (true) {
            var i = JR.i32(_fades.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            if (_fades.get(i).step(now)) {
                _fades.remove(i)
            }
            }
        }
        var response = null
        while (((Fn.new {
response = _responses.poll()
return response
}.call()) != null)) {
            if ((response.generation == _generation)) {
                _variables.set(scene, response.destination, response.body)
                for (action in JR.iterable(response.continuation)) {
                    action.process()
                }
            }
        }
    }
    

    channel(game, index, action, volume, seconds) {
        if ((JR.objectEquals("FadeMusicVolume", action) || JR.objectEquals("FadeSoundVolume", action))) {
            var channels = (JR.objectEquals("FadeSoundVolume", action) ? game.soundChannels : game.musicChannels)
            if (!channels.containsKey(index)) {
                return
            }
            if (true) {
                var j = JR.i32(_fades.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        j = JR.i32(j - 1)
                    }
                    jfirst = false
                    if (!((j >= 0))) break
                var current = _fades.get(j)
                if (((current.channels == channels) && (current.index == index))) {
                    _fades.remove(j)
                }
                }
            }
            var fade = GDInstructionState_Fade.new(channels, index, volume, JR.d2l(((seconds * 1000))))
            if (!fade.step(JR.currentTimeMillis())) {
                _fades.add(fade)
            }
            return
        }
        var music = (JR.objectEquals("PauseMusicChannel", action) || JR.objectEquals("ResumeMusicChannel", action))
        var sound = ((music ? game.musicChannels : game.soundChannels)).get(index)
        if ((sound == null)) {
            return
        }
        if ((JR.objectEquals("PauseSoundCanal", action) || JR.objectEquals("PauseMusicChannel", action))) {
            if (!sound.paused) {
                sound.player.stop()
                sound.paused = true
            }
        } else if (sound.paused) {
            var pausedAt = sound.player.getMediaTime()
            if ((pausedAt > 0)) {
                sound.player.setMediaTime(pausedAt)
                sound.player.getPlayerP().start()
            } else {
                sound.player.start()
            }
            sound.paused = false
        }
    }
    

    effects(layer) {
        if (!_effects.containsKey(layer)) {
            _effects.put(layer, HashMap.new())
        }
        return _effects.get(layer)
    }
    

    deleteStorage(name, client) {
        var storageFile = JSONPersistance.new(name)
        storageFile.loadAll(client)
        storageFile.deleteAll(client)
        this.unloadStorage(name)
    }
    

    unloadStorage(name) {
        _storage.remove(name)
    }
    

    storeValue(name, record, path, value, client) {
        var parent = record
        var begin = 0
        var slash = JR.indexOf(path, "/".bytes[0])
        while ((slash >= 0)) {
            var key = JR.substring(path, begin, slash)
            if (!parent.has(key)) {
                parent.put(key, JSONObject.new())
            }
            parent = parent.getJSONObject(key)
            begin = JR.i32(slash + 1)
            slash = JR.indexOf(path, "/".bytes[0], begin)
        }
        var key = JR.substring(path, begin)
        if ((parent.has(key) && !((parent.get(key) is JSONObject)))) {
            parent.put(key, value)
        } else {
            if (!parent.has(key)) {
                parent.put(key, JSONObject.new())
            }
            parent.getJSONObject(key).put("value", value)
        }
        JSONPersistance.new(name).save(client, JR.objectString(record))
        this.refreshStorage(name, record)
    }
    

    refreshStorage(name, record) {
        if (_storage.containsKey(name)) {
            _storage.put(name, record)
        }
    }
    

    load(name, client, cache) {
        if ((!cache && _storage.containsKey(name))) {
            return _storage.get(name)
        }
        var persistence = JSONPersistance.new(name)
        persistence.loadAll(client)
        var json = persistence.getJSONAsString()
        var result = (json.isEmpty ? JSONObject.new() : JSONTokener.new(json).nextValue())
        if (cache) {
            _storage.put(name, result)
        }
        return result
    }
    

    request(url, body, method, contentType, result, error, continuation) {
        var token = _generation
        var worker = Thread.new(GDInstructionState_GDInstructionState_Anon_request_1.new(url, method, contentType, body, token, result, continuation, error, this), "GD request")
        worker.setDaemon(true)
        worker.start()
    }
}

import "../../../../java/io/ByteArrayOutputStream" for ByteArrayOutputStream
import "../../../../java/net/URL" for URL
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/ArrayDeque" for ArrayDeque
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/HashSet" for HashSet
import "../../../../java/util/Random" for Random
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../java/util/concurrent/ConcurrentLinkedQueue" for ConcurrentLinkedQueue
import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/game/configuration/persistance/JSONPersistance" for JSONPersistance
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/game/layer/GDStrokeSurface" for GDStrokeSurface
import "../../../../org/allbinary/game/layer/GDLightMap" for GDLightMap
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText
import "../../../../org/allbinary/layer/AllBinaryLayer" for AllBinaryLayer
import "../../../../org/allbinary/game/layer/GDViewControl" for GDViewControl
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/layer/GDWorldImage" for GDWorldImage
import "../../../../org/allbinary/game/layer/GDButtonEffect" for GDButtonEffect
import "../../../../org/allbinary/game/layer/GDBitmapText" for GDBitmapText
import "../../../../org/allbinary/game/layout/GDPointer" for GDPointer
import "../../../../org/allbinary/graphics/GPoint" for GPoint
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" for AllBinaryGameLayerManager
import "../../../../org/json/me/JSONObject" for JSONObject
import "../../../../org/json/me/JSONTokener" for JSONTokener
import "../../../../java/lang/Integer" for Integer
import "../../../../java/lang/Character" for Character
import "../../../../java/lang/Double" for Double
import "../../../../java/lang/Thread" for Thread
import "../../../../java/lang/Runnable" for Runnable
import "./GDDialogueTree" for GDDialogueTree
import "./GDInstructionVariables" for GDInstructionVariables
import "./GDQuestUI" for GDQuestUI
import "./GDVoiceRecognition" for GDVoiceRecognition
import "./GDCurvePath" for GDCurvePath
import "./GDPanelControls" for GDPanelControls
import "./GDEventForces" for GDEventForces
import "./GDTextInputFocus" for GDTextInputFocus
import "./GDSettingsDialog" for GDSettingsDialog_Values
import "./GDObjectSpawner" for GDObjectSpawner
import "./GDNoise2D" for GDNoise2D
import "./GDFieldPath" for GDFieldPath
import "./GDRelativePointer" for GDRelativePointer
import "./GDSceneSave" for GDSceneSave
import "./GDFlock" for GDFlock
import "./GDDeviceVibration" for GDDeviceVibration
import "./GDPositionTweens" for GDPositionTweens
import "./GDTopDownMotion" for GDTopDownMotion
import "./GDRoomCamera" for GDRoomCamera
import "./GDRtsSelection" for GDRtsSelection
import "./GDPathMotion" for GDPathMotion
import "./GDFlash" for GDFlash
import "./GDPlatformMotion" for GDPlatformMotion
import "./GDHedgehogMotion" for GDHedgehogMotion
import "./GDPhysicsWorld" for GDPhysicsWorld
import "./GDJointConnector" for GDJointConnector
import "./GDInstruction" for GDInstruction
import "./ABToGBUtil" for ABToGBUtil
import "./GDInstanceSelection" for GDInstanceSelection
import "./GDInstructionOperands" for GDInstructionOperands

// The SwipeGesture extension tracks a single left button or touch in scene time.
class GDInstructionState_Swipe is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Swipe" }

  enabled { _enabled }
  enabled=(value) { _enabled = value }
  active { _active }
  active=(value) { _active = value }
  pointer { _pointer }
  pointer=(value) { _pointer = value }
  start { _start }
  start=(value) { _start = value }
  end { _end }
  end=(value) { _end = value }
  endFrame { _endFrame }
  endFrame=(value) { _endFrame = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  lastX { _lastX }
  lastX=(value) { _lastX = value }
  lastY { _lastY }
  lastY=(value) { _lastY = value }
  layer { _layer }
  layer=(value) { _layer = value }

  initZeroes_GDInstructionState_Swipe() {
    _enabled = false
    _active = false
    _pointer = 0
    _start = 0
    _end = 0
    _endFrame = 0
    _x = 0
    _y = 0
    _lastX = 0
    _lastY = 0
    _layer = null
  }
  initFields_GDInstructionState_Swipe() {
            
            
            
            
            
            _endFrame = -1
            
            
            
            
            _layer = ""
  }

  construct new() {
    initZeroes_GDInstructionState_Swipe()
    super()
    initFields_GDInstructionState_Swipe()
  }
        

        begin(pointer, point, now) {
            if ((!_enabled || _active)) {
                return
            }
            _active = true
            _pointer = pointer
            _start = now
            _x = point.getX()
            _y = point.getY()
            _lastX = _x
            _lastY = _y
        }
        

        move(pointer, point, ended, now, frame) {
            if ((!_active || (pointer != _pointer))) {
                return
            }
            _lastX = point.getX()
            _lastY = point.getY()
            if (ended) {
                _active = false
                _end = now
                _endFrame = frame
            }
        }
        

        measure(expression) {
            var dx = (_lastX - _x)
            var dy = (_lastY - _y)
            var length = (JR.hypot(dx, dy)).ceil
            var jswitch0 = JR.replace(JR.replace(JR.substring(expression, JR.i32(JR.lastIndexOf(expression, ":".bytes[0]) + 1)), "this.gdUtil.", ""), "()", "")
            if (jswitch0 == "StartPointX") {
                    return _x
            } else if (jswitch0 == "StartPointY") {
                    return _y
            } else if (jswitch0 == "EndPointX") {
                    return _lastX
            } else if (jswitch0 == "EndPointY") {
                    return _lastY
            } else if (jswitch0 == "DirectionX") {
                    return dx
            } else if (jswitch0 == "DirectionY") {
                    return dy
            } else if (jswitch0 == "DirectionNormX") {
                    return ((length == 0) ? 0 : (dx / length))
            } else if (jswitch0 == "DirectionNormY") {
                    return ((length == 0) ? 0 : (dy / length))
            } else if (jswitch0 == "Length") {
                    return length
            } else if (jswitch0 == "Angle") {
                    return (((dy).atan(dx)) * 180 / Num.pi)
            } else {
                    Fiber.abort(JR.exception("IllegalArgumentException", expression))
            }
        }
        

        average(diagonal) {
            var index = JR.floorMod(JR.d2i((((this.measure("Angle") / ((diagonal ? 45 : 90))) + 0.5)).floor), (diagonal ? 8 : 4))
            return (diagonal ? ["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"][index] : ["RIGHT", "DOWN", "LEFT", "UP"][index])
        }
        

        value(function, now) {
            var dx = (_lastX - _x)
            var dy = (_lastY - _y)
            var jswitch1 = JR.replace(JR.substring(function, JR.i32(JR.lastIndexOf(function, ":".bytes[0]) + 1)), "this.gdUtil.", "")
            if (jswitch1 == "StartX") {
                    return _x
            } else if (jswitch1 == "StartY") {
                    return _y
            } else if (jswitch1 == "EndX") {
                    return (_active ? 0 : _lastX)
            } else if (jswitch1 == "EndY") {
                    return (_active ? 0 : _lastY)
            } else if (jswitch1 == "DistanceX") {
                    return JR.i32((dx).abs)
            } else if (jswitch1 == "DistanceY") {
                    return JR.i32((dy).abs)
            } else if (jswitch1 == "Distance") {
                    return (((dx * dx) + (dy * dy))).sqrt
            } else if (jswitch1 == "Angle") {
                    return (((dy).atan(dx)) * 180 / Num.pi)
            } else if (jswitch1 == "Duration") {
                    return (((((_active ? now : _end)) - _start)) * 0.001)
            } else {
                    Fiber.abort(JR.exception("IllegalArgumentException", function))
            }
        }
        

        direction(expected) {
            var dx = (_lastX - _x)
            var dy = (_lastY - _y)
            return JR.objectEquals(expected, ((JR.i32((dx).abs) > JR.i32((dy).abs)) ? (((dx < 0) ? "Left" : "Right")) : (((dy < 0) ? "Up" : "Down"))))
        }
}

class GDInstructionState_Orbit is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Orbit" }

  quantity { _quantity }
  quantity=(value) { _quantity = value }
  speed { _speed }
  speed=(value) { _speed = value }
  radiusX { _radiusX }
  radiusX=(value) { _radiusX = value }
  radiusY { _radiusY }
  radiusY=(value) { _radiusY = value }
  spin { _spin }
  spin=(value) { _spin = value }
  angle { _angle }
  angle=(value) { _angle = value }
  depth { _depth }
  depth=(value) { _depth = value }
  fillGap { _fillGap }
  fillGap=(value) { _fillGap = value }
  offsets { _offsets }
  offsets=(value) { _offsets = value }

  initZeroes_GDInstructionState_Orbit() {
    _quantity = 0.0
    _speed = 0.0
    _radiusX = 0.0
    _radiusY = 0.0
    _spin = 0.0
    _angle = 0.0
    _depth = 0
    _fillGap = false
    _offsets = null
  }
  initFields_GDInstructionState_Orbit() {
            
            
            
            
            
            
            
            
            _offsets = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDInstructionState_Orbit()
    super()
    initFields_GDInstructionState_Orbit()
  }
        

        animate(state, center, factory, seconds) {
            var children = ArrayList.new()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < factory.instances.size()))) break
                var child = factory.instances.get(index)
                if ((!child.isDestroyed() && center.linkedGDGameLayerList.contains(child))) {
                    children.add(child)
                }
                }
            }
            var count = (0).max(JR.d2i(_quantity))
            var changed = (count != children.size())
            while ((children.size() > count)) {
                var removed = children.remove(JR.i32(children.size() - 1))
                center.linkedGDGameLayerList.remove(removed)
                removed.linkedGDGameLayerList.remove(center)
                _offsets.remove(removed)
                removed.setDestroyed(true)
            }
            while ((children.size() < count)) {
                var child = factory.create(state, center.getXP(), center.getYP(), center.gdObject.gdLayerName)
                center.linkedGDGameLayerList.add(child)
                child.linkedGDGameLayerList.add(center)
                children.add(child)
            }
            _angle = (((_angle + (_speed * seconds))) % 360)
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < count))) break
                var child = children.get(index)
                if ((!_offsets.containsKey(child) || ((changed && _fillGap)))) {
                    _offsets.put(child, ((360.0 * (JR.i32(index + 1))) / count))
                }
                var radians = (((_angle + _offsets.get(child))) * Num.pi / 180)
                var x = JR.i32(center.getXP() + JR.i32(JR.round((((JR.i32(center.gdObject.width - child.gdObject.width)) * 0.5) + (_radiusX * (radians).cos)))))
                var y = JR.i32(center.getYP() + JR.i32(JR.round((((JR.i32(center.gdObject.height - child.gdObject.height)) * 0.5) + (_radiusY * (radians).sin)))))
                var z = JR.i32(center.getZP() + _depth)
                var reorder = (child.getZP() != z)
                child.setPosition(x, y, z)
                child.gdObject.zOrder = z
                child.updateGDObject(0)
                if (reorder) {
                    state.updateDepth(child)
                }
                if ((_spin != 0)) {
                    state.eventForces.rotate(child, (_spin * seconds))
                }
                }
            }
        }
}

class GDInstructionState_Drag is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Drag" }

  layer { _layer }
  layer=(value) { _layer = value }
  behavior { _behavior }
  behavior=(value) { _behavior = value }
  offsetX { _offsetX }
  offsetX=(value) { _offsetX = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }

  initZeroes_GDInstructionState_Drag() {
    _layer = null
    _behavior = null
    _offsetX = 0
    _offsetY = 0
  }
  initFields_GDInstructionState_Drag() {
            
            
            
            
  }
        
        construct new(layer, behavior, x, y) {
    initZeroes_GDInstructionState_Drag()
        super()
        initFields_GDInstructionState_Drag()
            _layer = layer
            _behavior = behavior
            _offsetX = JR.i32(x - layer.getXP())
            _offsetY = JR.i32(y - layer.getYP())
        }
}

class GDInstructionState_DragOrigin is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_DragOrigin" }

  anyType { _anyType }
  anyType=(value) { _anyType = value }
  behavior { _behavior }
  behavior=(value) { _behavior = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }

  initZeroes_GDInstructionState_DragOrigin() {
    _anyType = null
    _behavior = null
    _x = 0
    _y = 0
  }
  initFields_GDInstructionState_DragOrigin() {
            
            
            
            
  }
        
        construct new(layer, behavior) {
    initZeroes_GDInstructionState_DragOrigin()
        super()
        initFields_GDInstructionState_DragOrigin()
            _anyType = layer.gdObject
            _behavior = behavior
            _x = layer.getXP()
            _y = layer.getYP()
        }
}

class GDInstructionState_OrientationSource is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_OrientationSource" }


  initZeroes_GDInstructionState_OrientationSource() {
  }
  initFields_GDInstructionState_OrientationSource() {
  }

  construct new() {
    initZeroes_GDInstructionState_OrientationSource()
    super()
    initFields_GDInstructionState_OrientationSource()
  }
        

        update(state, listening) {
        }
}

class GDInstructionState_ObjectTimer is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_ObjectTimer" }

  start { _start }
  start=(value) { _start = value }
  pausedAt { _pausedAt }
  pausedAt=(value) { _pausedAt = value }

  initZeroes_GDInstructionState_ObjectTimer() {
    _start = 0
    _pausedAt = 0
  }
  initFields_GDInstructionState_ObjectTimer() {
            
            _pausedAt = -1
  }
        
        construct new(now) {
    initZeroes_GDInstructionState_ObjectTimer()
        super()
        initFields_GDInstructionState_ObjectTimer()
            _start = now
        }
        

        elapsed(now) {
            return ((((_pausedAt < 0) ? now : _pausedAt)) - _start)
        }
}

class GDInstructionState_DeferredCall is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_DeferredCall" }

  due { _due }
  due=(value) { _due = value }
  action { _action }
  action=(value) { _action = value }

  initZeroes_GDInstructionState_DeferredCall() {
    _due = 0
    _action = null
  }
  initFields_GDInstructionState_DeferredCall() {
            
            
  }
        
        construct new(due, action) {
    initZeroes_GDInstructionState_DeferredCall()
        super()
        initFields_GDInstructionState_DeferredCall()
            _due = due
            _action = action
        }
}

class GDInstructionState_LinkedPress is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_LinkedPress" }

  slots { _slots }
  slots=(value) { _slots = value }
  sourceSlot { _sourceSlot }
  sourceSlot=(value) { _sourceSlot = value }
  targetSlot { _targetSlot }
  targetSlot=(value) { _targetSlot = value }
  previousSource { _previousSource }
  previousSource=(value) { _previousSource = value }
  previousTarget { _previousTarget }
  previousTarget=(value) { _previousTarget = value }
  previousPicks { _previousPicks }
  previousPicks=(value) { _previousPicks = value }

  initZeroes_GDInstructionState_LinkedPress() {
    _slots = null
    _sourceSlot = 0
    _targetSlot = 0
    _previousSource = null
    _previousTarget = null
    _previousPicks = null
  }
  initFields_GDInstructionState_LinkedPress() {
            
            
            
            
            
            
  }
        
        construct new(slots, sourceSlot, targetSlot, picks) {
    initZeroes_GDInstructionState_LinkedPress()
        super()
        initFields_GDInstructionState_LinkedPress()
            _slots = slots
            _sourceSlot = sourceSlot
            _targetSlot = targetSlot
            _previousSource = slots[sourceSlot]
            _previousTarget = slots[targetSlot]
            _previousPicks = HashMap.new(picks)
        }
}

class GDInstructionState_Attachment is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Attachment" }

  base { _base }
  base=(value) { _base = value }
  dx { _dx }
  dx=(value) { _dx = value }
  dy { _dy }
  dy=(value) { _dy = value }
  start { _start }
  start=(value) { _start = value }
  offset { _offset }
  offset=(value) { _offset = value }
  baseX { _baseX }
  baseX=(value) { _baseX = value }
  baseY { _baseY }
  baseY=(value) { _baseY = value }
  lastX { _lastX }
  lastX=(value) { _lastX = value }
  lastY { _lastY }
  lastY=(value) { _lastY = value }

  initZeroes_GDInstructionState_Attachment() {
    _base = null
    _dx = 0
    _dy = 0
    _start = 0
    _offset = 0
    _baseX = 0.0
    _baseY = 0.0
    _lastX = 0.0
    _lastY = 0.0
  }
  initFields_GDInstructionState_Attachment() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(child, base) {
    initZeroes_GDInstructionState_Attachment()
        super()
        initFields_GDInstructionState_Attachment()
            _base = base
            _start = base.gdObject.Angle()
            _baseX = JR.dmax(0.0001, (base.gdObject.scaleX).abs)
            _baseY = JR.dmax(0.0001, (base.gdObject.scaleY).abs)
            _lastX = _baseX
            _lastY = _baseY
            _offset = (child.gdObject.Angle() - _start)
            _dx = JR.i32(child.gdObject.CenterX() - base.gdObject.CenterX())
            _dy = JR.i32(child.gdObject.CenterY() - base.gdObject.CenterY())
        }
        

        apply(child) {
            var angle = JR.i32(_base.gdObject.Angle())
            var radians = (((angle - _start)) * Num.pi / 180)
            var cos = (radians).cos
            var sin = (radians).sin
            var sx = JR.dmax(0.0001, (_base.gdObject.scaleX).abs)
            var sy = JR.dmax(0.0001, (_base.gdObject.scaleY).abs)
            var dx = ((_dx * sx) / _baseX)
            var dy = ((_dy * sy) / _baseY)
            if (((sx != _lastX) || (sy != _lastY))) {
                child.gdObject.scaleX = (child.gdObject.scaleX * (sx / _lastX))
                child.gdObject.scaleY = (child.gdObject.scaleY * (sy / _lastY))
                child.updateSize()
                _lastX = sx
                _lastY = sy
            }
            child.setPosition(JR.i32(JR.i32(_base.gdObject.CenterX() + JR.i32(JR.round(((dx * cos) - (dy * sin))))) - JR.idiv(child.gdObject.width, 2)), JR.i32(JR.i32(_base.gdObject.CenterY() + JR.i32(JR.round(((dx * sin) + (dy * cos))))) - JR.idiv(child.gdObject.height, 2)), child.getZP())
            child.gdObject.setAngle(JR.i16((JR.i32(angle + _offset))), child)
            child.updateGDObject(0)
        }
}

class GDInstructionState_Fade is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Fade" }

  channels { _channels }
  channels=(value) { _channels = value }
  index { _index }
  index=(value) { _index = value }
  channel { _channel }
  channel=(value) { _channel = value }
  initial { _initial }
  initial=(value) { _initial = value }
  target { _target }
  target=(value) { _target = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }

  initZeroes_GDInstructionState_Fade() {
    _channels = null
    _index = 0
    _channel = null
    _initial = 0
    _target = 0
    _start = 0
    _duration = 0
  }
  initFields_GDInstructionState_Fade() {
            
            
            
            
            
            _start = JR.currentTimeMillis()
            
  }
        
        construct new(channels, index, target, duration) {
    initZeroes_GDInstructionState_Fade()
        super()
        initFields_GDInstructionState_Fade()
            _channels = channels
            _index = index
            _channel = channels.get(index)
            _initial = JR.d2i(_channel.volume)
            _target = (0).max((100).min(target))
            _duration = duration
        }
        

        step(now) {
            if ((_channels.get(_index) != _channel)) {
                return true
            }
            var ratio = ((_duration <= 0) ? 1 : (1).min(((0).max((now - _start)) / _duration)))
            var volume = JR.i32(JR.round((_initial + ((JR.i32(_target - _initial)) * ratio))))
            _channel.setVolume(volume)
            _channel.volumeFraction = 0
            return (ratio >= 1)
        }
}

class GDInstructionState_Response is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_Response" }

  generation { _generation }
  generation=(value) { _generation = value }
  destination { _destination }
  destination=(value) { _destination = value }
  body { _body }
  body=(value) { _body = value }
  continuation { _continuation }
  continuation=(value) { _continuation = value }

  initZeroes_GDInstructionState_Response() {
    _generation = 0
    _destination = null
    _body = null
    _continuation = null
  }
  initFields_GDInstructionState_Response() {
            
            
            
            
  }
        
        construct new(generation, destination, body, continuation) {
    initZeroes_GDInstructionState_Response()
        super()
        initFields_GDInstructionState_Response()
            _continuation = continuation
            _generation = generation
            _destination = destination
            _body = body
        }
}

class GDInstructionState_GDInstructionState_Anon_afterSeconds_1 is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_GDInstructionState_Anon_afterSeconds_1" }

  action { _action }
  action=(value) { _action = value }

  initZeroes_GDInstructionState_GDInstructionState_An57rSeconds_1() {
    _action = null
  }
  initFields_GDInstructionState_GDInstructionState_An57rSeconds_1() {
            
  }
        
        construct new(action) {
    initZeroes_GDInstructionState_GDInstructionState_An57rSeconds_1()
        super()
        initFields_GDInstructionState_GDInstructionState_An57rSeconds_1()
            _action = action
        }
        

        run() {
            var jerror4 = Fiber.new {
                _action.process()
            }.try()
            if (jerror4 != null) {
                var jcaught4 = JR.caught(jerror4)
                if (JR.isA(jcaught4, "Exception")) {
                    var failure = jcaught4
                Fiber.abort(JR.exception("IllegalStateException", failure))
                } else {
                    Fiber.abort(jcaught4)
                }
            }
        }
}

class GDInstructionState_GDInstructionState_Anon_request_1 is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstructionState_GDInstructionState_Anon_request_1" }

  url { _url }
  url=(value) { _url = value }
  method { _method }
  method=(value) { _method = value }
  contentType { _contentType }
  contentType=(value) { _contentType = value }
  body { _body }
  body=(value) { _body = value }
  token { _token }
  token=(value) { _token = value }
  result { _result }
  result=(value) { _result = value }
  continuation { _continuation }
  continuation=(value) { _continuation = value }
  error { _error }
  error=(value) { _error = value }
  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GDInstructionState_GDInstructionState_Anon_request_1() {
    _url = null
    _method = null
    _contentType = null
    _body = null
    _token = 0
    _result = null
    _continuation = null
    _error = null
    _jouter = null
  }
  initFields_GDInstructionState_GDInstructionState_Anon_request_1() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(url, method, contentType, body, token, result, continuation, error, jouter) {
    initZeroes_GDInstructionState_GDInstructionState_Anon_request_1()
        super()
        initFields_GDInstructionState_GDInstructionState_Anon_request_1()
            _url = url
            _method = method
            _contentType = contentType
            _body = body
            _token = token
            _result = result
            _continuation = continuation
            _error = error
            _jouter = jouter
        }
        

        run() {
            var jerror5 = Fiber.new {
                var connection = URL.new(_url).openConnection()
                var jerror6 = Fiber.new {
                    connection.setConnectTimeout(10000)
                    connection.setReadTimeout(15000)
                    connection.setRequestMethod(((JR.length(_method) == 0) ? "GET" : _method))
                    connection.setRequestProperty("Content-Type", ((JR.length(_contentType) == 0) ? "application/x-www-form-urlencoded" : _contentType))
                    if (((JR.length(_body) != 0) && !JR.equalsIgnoreCase("GET", connection.getRequestMethod()))) {
                        connection.setDoOutput(true)
                        var output = connection.getOutputStream()
                        var jerror7 = Fiber.new {
                            output.write(JR.getBytes(_body, "UTF-8"))
                        }.try()
                        if (true) {
                            output.close()
                        }
                        if (jerror7 != null) Fiber.abort(jerror7)
                    }
                    var input = connection.getInputStream()
                    var jerror8 = Fiber.new {
                        var data = ByteArrayOutputStream.new()
                        var buffer = List.filled(4096, 0)
                        var length = 0
                        while (((Fn.new {
length = input.read(buffer)
return length
}.call()) != -1)) {
                            data.write(buffer, 0, length)
                        }
                        _jouter.responses.add(GDInstructionState_Response.new(_token, _result, data.toString("UTF-8"), _continuation))
                    }.try()
                    if (true) {
                        input.close()
                    }
                    if (jerror8 != null) Fiber.abort(jerror8)
                }.try()
                if (true) {
                    connection.disconnect()
                }
                if (jerror6 != null) Fiber.abort(jerror6)
            }.try()
            if (jerror5 != null) {
                var jcaught5 = JR.caught(jerror5)
                if (JR.isA(jcaught5, "Exception")) {
                    var problem = jcaught5
                _jouter.responses.add(GDInstructionState_Response.new(_token, _error, JR.objectString(problem), _continuation))
                } else {
                    Fiber.abort(jcaught5)
                }
            }
        }
}

