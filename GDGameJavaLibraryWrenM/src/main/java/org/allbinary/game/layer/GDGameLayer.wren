/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer" for MultiPlayerGameLayer

class GDGameLayer is MultiPlayerGameLayer {
  javaClassName { "org.allbinary.game.layer.GDGameLayer" }

    static HACK_ANIMATION_NAME { "ttack" }
    static NO_TILE_SURFACES {
    if (__NO_TILE_SURFACES_set == null) {
      __NO_TILE_SURFACES_set = true
      __NO_TILE_SURFACES = List.filled(0, 0)
    }
    return __NO_TILE_SURFACES
  }
  static NO_TILE_SURFACES=(value) {
    __NO_TILE_SURFACES_set = true
    __NO_TILE_SURFACES = value
  }
    static NO_WORLD_IMAGE {
    if (__NO_WORLD_IMAGE_set == null) {
      __NO_WORLD_IMAGE_set = true
      __NO_WORLD_IMAGE = List.filled(0, null)
    }
    return __NO_WORLD_IMAGE
  }
  static NO_WORLD_IMAGE=(value) {
    __NO_WORLD_IMAGE_set = true
    __NO_WORLD_IMAGE = value
  }
    static SHARED_FRAME_FACTORY {
    if (__SHARED_FRAME_FACTORY_set == null) {
      __SHARED_FRAME_FACTORY_set = true
      __SHARED_FRAME_FACTORY = [NullRotationAnimationFactory.getFactoryInstance()]
    }
    return __SHARED_FRAME_FACTORY
  }
  static SHARED_FRAME_FACTORY=(value) {
    __SHARED_FRAME_FACTORY_set = true
    __SHARED_FRAME_FACTORY = value
  }
    static NO_EMITTERS {
    if (__NO_EMITTERS_set == null) {
      __NO_EMITTERS_set = true
      __NO_EMITTERS = List.filled(0, null)
    }
    return __NO_EMITTERS
  }
  static NO_EMITTERS=(value) {
    __NO_EMITTERS_set = true
    __NO_EMITTERS = value
  }
    static MAX_ANDROID_SPRITE_EDGE { 2048 }
  static widthOfWorld { MultiPlayerGameLayer.widthOfWorld }
  static widthOfWorld=(v) { MultiPlayerGameLayer.widthOfWorld = v }
  static heightOfWorld { MultiPlayerGameLayer.heightOfWorld }
  static heightOfWorld=(v) { MultiPlayerGameLayer.heightOfWorld = v }
  static xMaxD { MultiPlayerGameLayer.xMaxD }
  static xMaxD=(v) { MultiPlayerGameLayer.xMaxD = v }
  static yMaxD { MultiPlayerGameLayer.yMaxD }
  static yMaxD=(v) { MultiPlayerGameLayer.yMaxD = v }
  static NULL_MULTI_PLAYER_GAME_LAYER { MultiPlayerGameLayer.NULL_MULTI_PLAYER_GAME_LAYER }
  static NULL_MULTI_PLAYER_GAME_LAYER=(v) { MultiPlayerGameLayer.NULL_MULTI_PLAYER_GAME_LAYER = v }
  static NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER { MultiPlayerGameLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER }
  static NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER=(v) { MultiPlayerGameLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = v }
  static READYFOREXPLOSION { MultiPlayerGameLayer.READYFOREXPLOSION }
  static READYFOREXPLOSION=(v) { MultiPlayerGameLayer.READYFOREXPLOSION = v }
  static NULL_COLLIDABLE_COMPOSITE_LAYER { MultiPlayerGameLayer.NULL_COLLIDABLE_COMPOSITE_LAYER }
  static NULL_COLLIDABLE_COMPOSITE_LAYER=(v) { MultiPlayerGameLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = v }
  static NULL_ALLBINARY_LAYER { MultiPlayerGameLayer.NULL_ALLBINARY_LAYER }
  static NULL_ALLBINARY_LAYER=(v) { MultiPlayerGameLayer.NULL_ALLBINARY_LAYER = v }
  static TYPE { MultiPlayerGameLayer.TYPE }
  static TYPE=(v) { MultiPlayerGameLayer.TYPE = v }
  static ID { MultiPlayerGameLayer.ID }
  static ID=(v) { MultiPlayerGameLayer.ID = v }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  frameUtil { _frameUtil }
  frameUtil=(value) { _frameUtil = value }
  scaleFactorFactory { _scaleFactorFactory }
  scaleFactorFactory=(value) { _scaleFactorFactory = value }
  SCALE_FACTOR { _SCALE_FACTOR }
  SCALE_FACTOR=(value) { _SCALE_FACTOR = value }
  SCALE_FACTOR2 { _SCALE_FACTOR2 }
  SCALE_FACTOR2=(value) { _SCALE_FACTOR2 = value }
  quarterWidth { _quarterWidth }
  quarterWidth=(value) { _quarterWidth = value }
  quarterHeight { _quarterHeight }
  quarterHeight=(value) { _quarterHeight = value }
  combatBaseBehaviorP { _combatBaseBehaviorP }
  combatBaseBehaviorP=(value) { _combatBaseBehaviorP = value }
  initIndexedAnimationInterfaceArrayP { _initIndexedAnimationInterfaceArrayP }
  initIndexedAnimationInterfaceArrayP=(value) { _initIndexedAnimationInterfaceArrayP = value }
  indexedAnimationInterfaceArrayP { _indexedAnimationInterfaceArrayP }
  indexedAnimationInterfaceArrayP=(value) { _indexedAnimationInterfaceArrayP = value }
  resetAnimationBehavior { _resetAnimationBehavior }
  resetAnimationBehavior=(value) { _resetAnimationBehavior = value }
  velocityInterface { _velocityInterface }
  velocityInterface=(value) { _velocityInterface = value }
  realX { _realX }
  realX=(value) { _realX = value }
  realY { _realY }
  realY=(value) { _realY = value }
  dimensionalBehavior { _dimensionalBehavior }
  dimensionalBehavior=(value) { _dimensionalBehavior = value }
  gameLayerList { _gameLayerList }
  gameLayerList=(value) { _gameLayerList = value }
  gameLayerDestroyedList { _gameLayerDestroyedList }
  gameLayerDestroyedList=(value) { _gameLayerDestroyedList = value }
  behaviorList { _behaviorList }
  behaviorList=(value) { _behaviorList = value }
  rectangleArrayOfArrays { _rectangleArrayOfArrays }
  rectangleArrayOfArrays=(value) { _rectangleArrayOfArrays = value }
  linkedGDGameLayerList { _linkedGDGameLayerList }
  linkedGDGameLayerList=(value) { _linkedGDGameLayerList = value }
  tileSurfaces { _tileSurfaces }
  tileSurfaces=(value) { _tileSurfaces = value }
  spriteMask { _spriteMask }
  spriteMask=(value) { _spriteMask = value }
  maskSource { _maskSource }
  maskSource=(value) { _maskSource = value }
  assignment { _assignment }
  assignment=(value) { _assignment = value }
  maskAssignment { _maskAssignment }
  maskAssignment=(value) { _maskAssignment = value }
  bitmapText { _bitmapText }
  bitmapText=(value) { _bitmapText = value }
  rectanglePath { _rectanglePath }
  rectanglePath=(value) { _rectanglePath = value }
  strokeSurface { _strokeSurface }
  strokeSurface=(value) { _strokeSurface = value }
  abilities { _abilities }
  abilities=(value) { _abilities = value }
  score { _score }
  score=(value) { _score = value }
  viewControl { _viewControl }
  viewControl=(value) { _viewControl = value }
  field { _field }
  field=(value) { _field = value }
  fieldMask { _fieldMask }
  fieldMask=(value) { _fieldMask = value }
  barMaximum { _barMaximum }
  barMaximum=(value) { _barMaximum = value }
  barValue { _barValue }
  barValue=(value) { _barValue = value }
  scrollView { _scrollView }
  scrollView=(value) { _scrollView = value }
  buttonEffect { _buttonEffect }
  buttonEffect=(value) { _buttonEffect = value }
  styledText { _styledText }
  styledText=(value) { _styledText = value }
  pathOverlay { _pathOverlay }
  pathOverlay=(value) { _pathOverlay = value }
  emitters { _emitters }
  emitters=(value) { _emitters = value }
  tiledImage { _tiledImage }
  tiledImage=(value) { _tiledImage = value }
  mirrored { _mirrored }
  mirrored=(value) { _mirrored = value }
  unitWidth { _unitWidth }
  unitWidth=(value) { _unitWidth = value }
  fullWidth { _fullWidth }
  fullWidth=(value) { _fullWidth = value }
  panelMargins { _panelMargins }
  panelMargins=(value) { _panelMargins = value }
  panelTiled { _panelTiled }
  panelTiled=(value) { _panelTiled = value }
  textureOffsetX { _textureOffsetX }
  textureOffsetX=(value) { _textureOffsetX = value }
  textureOffsetY { _textureOffsetY }
  textureOffsetY=(value) { _textureOffsetY = value }
  worldImage { _worldImage }
  worldImage=(value) { _worldImage = value }
  recolorizer { _recolorizer }
  recolorizer=(value) { _recolorizer = value }
  skeleton { _skeleton }
  skeleton=(value) { _skeleton = value }
  tiledScene { _tiledScene }
  tiledScene=(value) { _tiledScene = value }
  grid { _grid }
  grid=(value) { _grid = value }
  pathFrame { _pathFrame }
  pathFrame=(value) { _pathFrame = value }
  pathOriginX { _pathOriginX }
  pathOriginX=(value) { _pathOriginX = value }
  pathOriginY { _pathOriginY }
  pathOriginY=(value) { _pathOriginY = value }
  hasPathBox { _hasPathBox }
  hasPathBox=(value) { _hasPathBox = value }
  pathLeft { _pathLeft }
  pathLeft=(value) { _pathLeft = value }
  pathTop { _pathTop }
  pathTop=(value) { _pathTop = value }
  pathRight { _pathRight }
  pathRight=(value) { _pathRight = value }
  pathBottom { _pathBottom }
  pathBottom=(value) { _pathBottom = value }
  sliderAngle { _sliderAngle }
  sliderAngle=(value) { _sliderAngle = value }
  viewOriginX { _viewOriginX }
  viewOriginX=(value) { _viewOriginX = value }
  renderView { _renderView }
  renderView=(value) { _renderView = value }
  lightMap { _lightMap }
  lightMap=(value) { _lightMap = value }
  selector { _selector }
  selector=(value) { _selector = value }
  minimap { _minimap }
  minimap=(value) { _minimap = value }
  chatBubble { _chatBubble }
  chatBubble=(value) { _chatBubble = value }
  viewOriginY { _viewOriginY }
  viewOriginY=(value) { _viewOriginY = value }
  viewZoom { _viewZoom }
  viewZoom=(value) { _viewZoom = value }
  spriteRasterWidth { _spriteRasterWidth }
  spriteRasterWidth=(value) { _spriteRasterWidth = value }
  spriteRasterHeight { _spriteRasterHeight }
  spriteRasterHeight=(value) { _spriteRasterHeight = value }
  projectWidth { _projectWidth }
  projectWidth=(value) { _projectWidth = value }
  titleMenu { _titleMenu }
  titleMenu=(value) { _titleMenu = value }
  upgradePicker { _upgradePicker }
  upgradePicker=(value) { _upgradePicker = value }
  gamepadTester { _gamepadTester }
  gamepadTester=(value) { _gamepadTester = value }
  weaponHud { _weaponHud }
  weaponHud=(value) { _weaponHud = value }
  characterSelector { _characterSelector }
  characterSelector=(value) { _characterSelector = value }
  questPanel { _questPanel }
  questPanel=(value) { _questPanel = value }
  gameOverDialog { _gameOverDialog }
  gameOverDialog=(value) { _gameOverDialog = value }
  dialogueBox { _dialogueBox }
  dialogueBox=(value) { _dialogueBox = value }
  transition { _transition }
  transition=(value) { _transition = value }
  dialog { _dialog }
  dialog=(value) { _dialog = value }
  shop { _shop }
  shop=(value) { _shop = value }
  floatingLabel { _floatingLabel }
  floatingLabel=(value) { _floatingLabel = value }
  sceneLayerVisible { _sceneLayerVisible }
  sceneLayerVisible=(value) { _sceneLayerVisible = value }
  gdObject { _gdObject }
  gdObject=(value) { _gdObject = value }
  primitiveDrawing { _primitiveDrawing }
  primitiveDrawing=(value) { _primitiveDrawing = value }
  scalableProcessor { _scalableProcessor }
  scalableProcessor=(value) { _scalableProcessor = value }
  moveProcessor { _moveProcessor }
  moveProcessor=(value) { _moveProcessor = value }
  processor { _processor }
  processor=(value) { _processor = value }
  velocityBehavior { _velocityBehavior }
  velocityBehavior=(value) { _velocityBehavior = value }
  centeredTextBox { _centeredTextBox }
  centeredTextBox=(value) { _centeredTextBox = value }
  textChangeListener { _textChangeListener }
  textChangeListener=(value) { _textChangeListener = value }
  placementX { _placementX }
  placementX=(value) { _placementX = value }
  placementY { _placementY }
  placementY=(value) { _placementY = value }
  hasPlacement { _hasPlacement }
  hasPlacement=(value) { _hasPlacement = value }
  timedAnimation { _timedAnimation }
  timedAnimation=(value) { _timedAnimation = value }
  animationPaused { _animationPaused }
  animationPaused=(value) { _animationPaused = value }
  pausedFrame { _pausedFrame }
  pausedFrame=(value) { _pausedFrame = value }
  singleFrameElapsed { _singleFrameElapsed }
  singleFrameElapsed=(value) { _singleFrameElapsed = value }
  singleFrameDuration { _singleFrameDuration }
  singleFrameDuration=(value) { _singleFrameDuration = value }
  textEntryActive { _textEntryActive }
  textEntryActive=(value) { _textEntryActive = value }
  textEntryValue { _textEntryValue }
  textEntryValue=(value) { _textEntryValue = value }

  initZeroes_GDGameLayer() {
    _stringUtil = null
    _frameUtil = null
    _scaleFactorFactory = null
    _SCALE_FACTOR = 0
    _SCALE_FACTOR2 = 0
    _quarterWidth = 0
    _quarterHeight = 0
    _combatBaseBehaviorP = null
    _initIndexedAnimationInterfaceArrayP = null
    _indexedAnimationInterfaceArrayP = null
    _resetAnimationBehavior = null
    _velocityInterface = null
    _realX = 0
    _realY = 0
    _dimensionalBehavior = null
    _gameLayerList = null
    _gameLayerDestroyedList = null
    _behaviorList = null
    _rectangleArrayOfArrays = null
    _linkedGDGameLayerList = null
    _tileSurfaces = null
    _spriteMask = null
    _maskSource = false
    _assignment = 0
    _maskAssignment = 0
    _bitmapText = null
    _rectanglePath = null
    _strokeSurface = null
    _abilities = null
    _score = 0.0
    _viewControl = null
    _field = null
    _fieldMask = null
    _barMaximum = 0
    _barValue = 0.0
    _scrollView = null
    _buttonEffect = null
    _styledText = null
    _pathOverlay = null
    _emitters = null
    _tiledImage = false
    _mirrored = false
    _unitWidth = 0
    _fullWidth = 0
    _panelMargins = null
    _panelTiled = false
    _textureOffsetX = 0.0
    _textureOffsetY = 0.0
    _worldImage = null
    _recolorizer = null
    _skeleton = null
    _tiledScene = null
    _grid = null
    _pathFrame = false
    _pathOriginX = 0.0
    _pathOriginY = 0.0
    _hasPathBox = false
    _pathLeft = 0.0
    _pathTop = 0.0
    _pathRight = 0.0
    _pathBottom = 0.0
    _sliderAngle = 0
    _viewOriginX = 0
    _renderView = null
    _lightMap = null
    _selector = null
    _minimap = null
    _chatBubble = null
    _viewOriginY = 0
    _viewZoom = 0.0
    _spriteRasterWidth = 0
    _spriteRasterHeight = 0
    _projectWidth = false
    _titleMenu = null
    _upgradePicker = null
    _gamepadTester = null
    _weaponHud = null
    _characterSelector = null
    _questPanel = null
    _gameOverDialog = null
    _dialogueBox = null
    _transition = null
    _dialog = null
    _shop = null
    _floatingLabel = null
    _sceneLayerVisible = false
    _gdObject = null
    _primitiveDrawing = null
    _scalableProcessor = null
    _moveProcessor = null
    _processor = null
    _velocityBehavior = null
    _centeredTextBox = false
    _textChangeListener = null
    _placementX = 0
    _placementY = 0
    _hasPlacement = false
    _timedAnimation = 0
    _animationPaused = false
    _pausedFrame = 0
    _singleFrameElapsed = 0
    _singleFrameDuration = 0
    _textEntryActive = false
    _textEntryValue = null
  }
  initFields_GDGameLayer() {
        _stringUtil = StringUtil.getInstance()
        _frameUtil = FrameUtil.getInstance()
        _scaleFactorFactory = ScaleFactorFactory.getInstance()
        _SCALE_FACTOR = _scaleFactorFactory.DEFAULT_SCALE_FACTOR
        _SCALE_FACTOR2 = JR.imul(_SCALE_FACTOR, 2)
        _quarterWidth = JR.i32((JR.shr(this.getHalfWidth(), 1)) - 1)
        _quarterHeight = JR.i32((JR.shr(this.getHalfHeight(), 1)) - 1)
        
        
        _indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        
        
        
        
        
        
        
        
        
        _linkedGDGameLayerList = BasicArrayListD.new()
        _tileSurfaces = GDGameLayer.NO_TILE_SURFACES
        _spriteMask = this
        
        
        
        _bitmapText = GDBitmapText.EMPTY
        _rectanglePath = GDRectanglePath.EMPTY
        _strokeSurface = GDStrokeSurface.EMPTY
        _abilities = GDAbilityBar.EMPTY
        
        _viewControl = GDViewControl.EMPTY
        _field = GDMarchingField.EMPTY
        _fieldMask = GDMarchingField.EMPTY
        
        
        _scrollView = GDScrollView.EMPTY
        _buttonEffect = GDButtonEffect.EMPTY
        _styledText = GDRichText.NONE
        _pathOverlay = GDPathMotion.EMPTY
        _emitters = GDGameLayer.NO_EMITTERS
        
        
        
        
        _panelMargins = List.filled(0, 0)
        
        
        
        _worldImage = GDGameLayer.NO_WORLD_IMAGE
        _recolorizer = GDRecolorizer.EMPTY
        _skeleton = GDSkeletalSprite.EMPTY
        _tiledScene = GDTiledScene.EMPTY
        _grid = GDMutableGrid.EMPTY
        
        
        
        
        
        
        
        
        
        
        _renderView = GDRenderView.EMPTY
        _lightMap = GDLightMap.NONE
        _selector = GDLevelSelector.NONE
        _minimap = GDMinimap.NONE
        _chatBubble = GDChatBubble.NONE
        
        _viewZoom = 1.0
        
        
        
        _titleMenu = GDTitleMenu.EMPTY
        _upgradePicker = GDUpgradePicker.EMPTY
        _gamepadTester = GDGamepadTester.NONE
        _weaponHud = GDWeaponHud.EMPTY
        _characterSelector = GDCharacterSelector.EMPTY
        _questPanel = GDQuestUI.Panel.EMPTY
        _gameOverDialog = GDGameOverDialog.EMPTY
        _dialogueBox = GDDialogueBox.EMPTY
        _transition = GDFlashTransition.NONE
        _dialog = GDSettingsDialog.EMPTY
        _shop = GDShopDialog.EMPTY
        _floatingLabel = ""
        _sceneLayerVisible = true
        
        
        _scalableProcessor = ScalableBaseProcessor.getInstance()
        _moveProcessor = GDGameLayer_MoveProcessor.new(this, this)
        _processor = _moveProcessor
        _velocityBehavior = DragVelocityBehavior.instance
        
        _textChangeListener = GDGameLayer_GDTextChangeListener.new(this, this)
        
        
        
        _timedAnimation = -1
        
        
        
        
        
        _textEntryValue = ""
  }
    

    clipToSprite(source, anchorX, anchorY) {
        if ((source == this)) {
            return
        }
        _spriteMask = source
        _maskAssignment = source.assignment
        source.maskSource = true
        source.gdObject.maskAnchorX = anchorX
        source.gdObject.maskAnchorY = anchorY
    }
    

    initPathDrawing(absolute, fill, outline, thickness) {
        this.initPathDrawing(absolute, fill, outline, thickness, true)
    }
    

    initPathDrawing(absolute, fill, outline, thickness, clearBetweenFrames) {
        var drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = clearBetweenFrames
        drawing.absolute = absolute
        drawing.color(true, fill)
        drawing.color(false, outline)
        drawing.outlineSize = thickness
        _primitiveDrawing = drawing
    }
    

    initRectanglePath(width, height, horizontal, vertical, clockwise, corner, easing) {
        _rectanglePath = GDRectanglePath.new(this, width, height, horizontal, vertical, clockwise, corner, easing)
    }
    

    static rectangleCoordinate(owners, property) {
        if ((owners.size() == 0)) {
            return 0
        }
        var owner = owners.get(0)
        return JR.i32(JR.round(owner.rectanglePath.value(property)))
    }
    

    initAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
        _abilities = GDAbilityBar.new(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        _gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }
    

    control() {
        if ((_viewControl == GDViewControl.EMPTY)) {
            _viewControl = GDViewControl.new()
        }
        return _viewControl
    }
    

    initField(width, height, cellWidth, cellHeight) {
        _field = GDMarchingField.new(width, height, cellWidth, cellHeight)
    }
    

    initResourceBar(maximum, value) {
        _barMaximum = maximum
        this.setBarValue(value)
    }
    

    barValue() {
        return _barValue
    }
    

    setBarValue(value) {
        _barValue = JR.dmax(0, JR.dmin(value, _barMaximum))
        var frame = JR.i32(JR.round(_barValue))
        if (_gdObject.setAnimationByIndex(frame)) {
            this.resetAnimation()
        }
    }
    

    score() {
        return _score
    }
    

    setScore(value) {
        _score = value
        _bitmapText.setText("@" + JR.str((((value == JR.d2l(value)) ? JR.lstr(JR.d2l(value)) : JR.float(value)))))
    }
    

    initScore(asset, metrics, width, height, rgb, value) {
        this.initBitmapText(asset, metrics, 1.0, 0, 0xffffff, "")
        _bitmapText.colorGlyphs("0123456789-.", rgb)
        _gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
        this.setScore(value)
    }
    

    initScrollView(asset, width, height, track, thumb) {
        _scrollView = GDScrollView.new(asset, width, height, track, thumb)
        _gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }
    

    textStyle() {
        if ((_styledText == GDRichText.NONE)) {
            _styledText = GDRichText.new()
        }
        return _styledText
    }
    

    setTextGeometry(width, height) {
        _gdObject.updateSize(width, height)
        this.setWidth(width)
        this.setHeight(height)
    }
    

    initBitmapText(image, metrics, scale, wrap, tint, initial) {
        if ((_bitmapText == GDBitmapText.EMPTY)) {
            _bitmapText = GDBitmapText.new(image, metrics, scale, wrap, tint, initial)
        }
    }
    

    reflect(source, x, y, opacity) {
        _mirrored = true
        var original = source.gdObject
        _gdObject.zOrder = JR.i32(original.zOrder - 1)
        this.setPosition(x, y, _gdObject.zOrder)
        _gdObject.opacity = (0).max((255).min(opacity))
        _gdObject.scaleX = original.scaleX
        if ((original.animation < _initIndexedAnimationInterfaceArrayP.count)) {
            _gdObject.animation = original.animation
            _initIndexedAnimationInterfaceArrayP[original.animation].setFrame(source.initIndexedAnimationInterfaceArrayP[original.animation].getFrame())
        }
        _gdObject.setAngle(JR.i16(-original.Angle()), this)
        this.updateGDObject(0)
    }
    

    configureUnits(unitWidth, width, height) {
        if ((_unitWidth == 0)) {
            _unitWidth = unitWidth
            _fullWidth = width
            _gdObject.updateSize(width, height)
        }
    }
    

    setUnits(value) {
        if ((_unitWidth > 0)) {
            _gdObject.updateSize(JR.d2i(JR.dmax(0, JR.dmin(_fullWidth, (value * _unitWidth)))), _gdObject.height)
        }
    }
    

    configurePanel(left, top, right, bottom, tiled) {
        if ((_panelMargins.count == 0)) {
            _panelMargins = [left, top, right, bottom]
            _panelTiled = tiled
        }
    }
    

    initGrid(image, atlas, columns, rows, size, cells, solid) {
        _worldImage = [GDWorldImage.new(image)]
        _grid = GDMutableGrid.new(this, atlas, columns, rows, size, cells, solid)
    }
    

    initTiledScene(image, map, mode, index, fps, speed) {
        _worldImage = [GDWorldImage.new(image)]
        _tiledScene = GDTiledScene.new(map, mode, index, fps, speed)
    }
    

    pathBox(x1, y1, x2, y2) {
        var sx = (_gdObject.scaleX).abs
        var sy = (_gdObject.scaleY).abs
        _pathLeft = ((((x1).min(x2) - _pathOriginX)) * sx)
        _pathTop = ((((y1).min(y2) - _pathOriginY)) * sy)
        _pathRight = ((((x1).max(x2) - _pathOriginX)) * sx)
        _pathBottom = ((((y1).max(y2) - _pathOriginY)) * sy)
        _hasPathBox = true
    }
    

    hasPathBox() {
        return (_hasPathBox && (JR.i32(_gdObject.Angle()) == 0))
    }
    

    pathContact(other) {
        return (((((this.getXP() + _pathRight) >= (other.getXP() + other.pathLeft)) && ((other.getXP() + other.pathRight) >= (this.getXP() + _pathLeft))) && ((this.getYP() + _pathBottom) >= (other.getYP() + other.pathTop))) && ((other.getYP() + other.pathBottom) >= (this.getYP() + _pathTop)))
    }
    

    hasPathOrigin() {
        return (_pathFrame && (((_pathOriginX != 0) || (_pathOriginY != 0))))
    }
    

    spriteOriginX() {
        return JR.i32(JR.round((_pathOriginX * (_gdObject.scaleX).abs)))
    }
    

    spriteOriginY() {
        return JR.i32(JR.round((_pathOriginY * (_gdObject.scaleY).abs)))
    }
    

    pathContains(x, y) {
        var sx = (_gdObject.scaleX).abs
        var sy = (_gdObject.scaleY).abs
        var dx = (JR.i32(x - this.getXP()) + (_pathOriginX * sx))
        var dy = (JR.i32(y - this.getYP()) + (_pathOriginY * sy))
        return ((((dx >= 0) && (dx < (_gdObject.width * sx))) && (dy >= 0)) && (dy < (_gdObject.height * sy)))
    }
    

    pathFrame(frame, originX, originY) {
        _hasPathBox = false
        _worldImage = frame
        _pathFrame = true
        _pathOriginX = originX
        _pathOriginY = originY
    }
    

    setSliderAngle(angle) {
        _sliderAngle = (GDCameraProjection.getInstance().supportsSliderRotation() ? angle : 0)
    }
    

    sliderCoordinate(x, y, horizontal) {
        if ((_sliderAngle == 0)) {
            return (horizontal ? x : y)
        }
        var centerX = ((JR.i32(this.getXP() + this.getX2())) * 0.5)
        var centerY = ((JR.i32(this.getYP() + this.getY2())) * 0.5)
        var angle = ((_sliderAngle) * Num.pi / 180)
        var dx = (x - centerX)
        var dy = (y - centerY)
        return JR.i32(JR.round((horizontal ? ((centerX + (dx * (angle).cos)) + (dy * (angle).sin)) : ((centerY - (dx * (angle).sin)) + (dy * (angle).cos)))))
    }
    

    initSelector(resource, total, unlocked, showStars, positions) {
        if ((_selector == GDLevelSelector.NONE)) {
            _selector = GDLevelSelector.new(resource, total, unlocked, showStars, positions)
        }
    }
    

    beginMap(follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        if ((_minimap == GDMinimap.NONE)) {
            _minimap = GDMinimap.new()
        }
        _minimap.begin(this, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
    }
    

    configureCharacterSelector(labels, bounds, animations) {
        _gdObject.updateSize(bounds[0], bounds[1])
        this.updateSize()
        _characterSelector = GDCharacterSelector.new(labels, bounds, animations)
    }
    

    configureWeaponHud(width, height, hotkeys) {
        _gdObject.width = width
        _gdObject.height = height
        _weaponHud = GDWeaponHud.new(width, height, hotkeys)
    }
    

    configureUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
        _upgradePicker = GDUpgradePicker.new(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    }
    

    configureCenteredText(width, height) {
        _centeredTextBox = true
        _gdObject.width = width
        _gdObject.height = height
        this.updateSize()
    }
    

    hitTop() {
        return JR.i32(this.getYP() - ((_centeredTextBox ? JR.idiv(_gdObject.height, 2) : 0)))
    }
    

    hitBottom() {
        return JR.i32(this.getY2() - ((_centeredTextBox ? JR.idiv(_gdObject.height, 2) : 0)))
    }
    

    configureTextBackdrop(resource) {
        GDCameraProjection.getInstance().textBackdrop(this, resource)
    }
    
    construct new(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, velocityInterface, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, viewPosition, gdObject, animationBehavior, rotationAdjustment) {
    initZeroes_GDGameLayer()
        super(remoteInfo, groupInterface, gdName, layerInfo, viewPosition)
        initFields_GDGameLayer()
        _primitiveDrawing = primitiveDrawing
        _gameLayerList = gameLayerList
        _gameLayerDestroyedList = gameLayerDestroyedList
        _behaviorList = behaviorList
        _gdObject = gdObject
        _animationPaused = false
        _projectWidth = false
        _velocityInterface = velocityInterface
        this.initPositionXYZ(_gdObject.xP, _gdObject.yP, _gdObject.zOrder)
        this.initPosition()
        _worldImage = gdObject.sharedFrame
        var factories = ((_worldImage.count == 0) ? animationInterfaceFactoryInterfaceArray : GDGameLayer.SHARED_FRAME_FACTORY)
        var size = factories.count
        var spriteProjection = GDCameraProjection.getInstance()
        var rasterLimit = (AndroidUtil.isAndroid() ? GDGameLayer.MAX_ANDROID_SPRITE_EDGE : Integer.MAX_VALUE)
        var targetWidth = _gdObject.Width(NullGraphics.NULL_GRAPHICS)
        var targetHeight = _gdObject.Height(NullGraphics.NULL_GRAPHICS)
        var longestSide = (targetWidth).max(targetHeight)
        if ((((longestSide > rasterLimit) && (targetWidth > 0)) && (targetHeight > 0))) {
            _spriteRasterWidth = (1).max(JR.i32((JR.ldiv(JR.lmul(targetWidth, rasterLimit), longestSide))))
            _spriteRasterHeight = (1).max(JR.i32((JR.ldiv(JR.lmul(targetHeight, rasterLimit), longestSide))))
        } else {
            _spriteRasterWidth = 0
            _spriteRasterHeight = 0
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var animationName = _gdObject.getAnimationFromIndex(index)
            var scaleProperties = ScaleProperties.new()
            scaleProperties.scaleX = (_gdObject.initScaleX * _gdObject.customScale)
            scaleProperties.scaleY = (_gdObject.initScaleY * _gdObject.customScale)
            scaleProperties.scaleWidth = ((_spriteRasterWidth > 0) ? _spriteRasterWidth : targetWidth)
            scaleProperties.scaleHeight = ((_spriteRasterHeight > 0) ? _spriteRasterHeight : targetHeight)
            if ((((_spriteRasterWidth == 0) && (animationName != StringUtil.getInstance().EMPTY_STRING)) && (JR.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0))) {
                scaleProperties.shouldScale = true
            }
            if (!((factories[index] is CustomTextBoxIndexedAnimationFactory))) {
                factories[index].setInitialScale(scaleProperties)
            }
            }
        }
        _initIndexedAnimationInterfaceArrayP = animationBehavior.init(_gdObject, factories)
        for (animation in JR.iterable(_initIndexedAnimationInterfaceArrayP)) {
            spriteProjection.prepareSprite(animation)
        }
        this.setIndexedAnimationInterfaceArray(_initIndexedAnimationInterfaceArrayP)
        if (((_initIndexedAnimationInterfaceArrayP[0].getSize() >= 90) && rotationAdjustment)) {
            _resetAnimationBehavior = ResetRotationAnimationBehavior.getInstance()
        } else {
            _resetAnimationBehavior = ResetAnimationBehavior.getInstance()
        }
        animationBehavior.add(this)
        var dimensionalBehavior = null
        if (((_initIndexedAnimationInterfaceArrayP.count > 0) && _initIndexedAnimationInterfaceArrayP[0].isThreed())) {
            dimensionalBehavior = GDThreedBehavior.new(animationBehavior, _initIndexedAnimationInterfaceArrayP)
        } else {
            dimensionalBehavior = GDTwodBehavior.new(animationBehavior)
        }
        _dimensionalBehavior = dimensionalBehavior
        _combatBaseBehaviorP = CombatBaseBehavior.new(DamageableBaseBehavior.getInstance(), GDDestroyableSimpleBehavior.new(this))
        _dimensionalBehavior.reset(this, gdObject)
        _rectangleArrayOfArrays = rectangleArrayOfArrays
    }
    

    hasCollisionMask() {
        if ((((_rectangleArrayOfArrays != null) && (_rectangleArrayOfArrays.count > 0)) && (_rectangleArrayOfArrays[0].count > 0))) {
            return true
        } else {
            return false
        }
    }
    

    setGDObject(gdObject) {
        _assignment = JR.i32(_assignment + 1)
        _gamepadTester = GDGamepadTester.NONE
        _strokeSurface = GDStrokeSurface.EMPTY
        if ((_skeleton != GDSkeletalSprite.EMPTY)) {
            _skeleton = GDSkeletalSprite.EMPTY
            _worldImage = GDGameLayer.NO_WORLD_IMAGE
        }
        _spriteMask = this
        _maskSource = false
        var size = _initIndexedAnimationInterfaceArrayP.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            this.resetFrameTime(_initIndexedAnimationInterfaceArrayP[index])
            _initIndexedAnimationInterfaceArrayP[index].setFrame(_frameUtil.getFrameForAngle(JR.i16(0), 1))
            }
        }
        gdObject.angleP = _gdObject.angleP
        _dimensionalBehavior.getAnimationBehavior().setAnimationArray(_initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(_initIndexedAnimationInterfaceArrayP)
        _dimensionalBehavior.reset(this, gdObject)
        _gdObject = gdObject
        _animationPaused = false
        _projectWidth = false
        _recolorizer = GDRecolorizer.EMPTY
        _mirrored = false
        _emitters = GDGameLayer.NO_EMITTERS
        this.initPositionXYZ(_gdObject.xP, _gdObject.yP, _gdObject.zOrder)
        this.initPosition()
        this.setDestroyed(false)
    }
    

    set(gl) {
        var size = _initIndexedAnimationInterfaceArrayP.count
        var openGLSurfaceChangedInterface = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            openGLSurfaceChangedInterface = _initIndexedAnimationInterfaceArrayP[index]
            openGLSurfaceChangedInterface.set(gl)
            }
        }
    }
    

    getVelocityProperties() {
        return _velocityInterface
    }
    

    setRotation(angleAdjustment) {
        _dimensionalBehavior.getAnimationBehavior().setRotation(this, angleAdjustment)
    }
    

    getInitIndexedAnimationInterfaceArray() {
        return _initIndexedAnimationInterfaceArrayP
    }
    

    setIndexedAnimationInterfaceArray(animationInterface) {
        _indexedAnimationInterfaceArrayP = animationInterface
    }
    

    getIndexedAnimationInterfaceArray() {
        return _indexedAnimationInterfaceArrayP
    }
    

    getIndexedAnimationInterface() {
        return _indexedAnimationInterfaceArrayP[_gdObject.animation]
    }
    

    getCombatBaseBehavior() {
        return _combatBaseBehaviorP
    }
    

    damage(damage, damageType) {
        _combatBaseBehaviorP.getDamageableBaseBehavior().damage(damage, damageType)
    }
    

    getDamage(damageType) {
        return _combatBaseBehaviorP.getDamageableBaseBehavior().getDamage(damageType)
    }
    

    isDestroyed() {
        return _combatBaseBehaviorP.getDestroyableBaseBehavior().isDestroyed()
    }
    

    setDestroyed(destroyed) {
        _gameLayerList.remove(this)
        _gameLayerDestroyedList.add(this)
        _combatBaseBehaviorP.getDestroyableBaseBehavior().setDestroyed(destroyed)
    }
    

    move() {
        var velocityX = _velocityInterface.getVelocityXBasicDecimalP().getUnscaled()
        var velocityY = _velocityInterface.getVelocityYBasicDecimalP().getUnscaled()
        _realX = JR.i64(_realX + velocityX)
        _realY = JR.i64(_realY + velocityY)
        var scaleFactorValue = _scaleFactorFactory.DEFAULT_SCALE_VALUE
        var x = JR.i32((JR.ldiv(_realX, scaleFactorValue)))
        var y = JR.i32((JR.ldiv(_realY, scaleFactorValue)))
        super.setPosition(x, y, this.z)
    }
    

    isMovingX() {
        return (JR.idiv(_velocityInterface.getVelocityXBasicDecimalP().getScaled(), _SCALE_FACTOR))
    }
    

    isMovingY() {
        return (JR.idiv(_velocityInterface.getVelocityYBasicDecimalP().getScaled(), _SCALE_FACTOR))
    }
    

    setPosition(x, y, z) {
        super.setPosition(x, y, z)
        var scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        _realX = JR.imul(x, scaleFactorValue)
        _realY = JR.imul(y, scaleFactorValue)
    }
    

    AddForceUsingPolarCoordinates(jp1, jp2, jp3) {
        if ((jp1 is Num) && (jp2 is Num) && (jp3 is Num)) return this.AddForceUsingPolarCoordinates_jo1(jp1, jp2, jp3)
        return this.AddForceUsingPolarCoordinates_jo2(jp1, jp2, jp3)
    }

    AddForceUsingPolarCoordinates_jo1(angle, length, clearing) {
        this.AddForceUsingPolarCoordinates(angle, length, clearing)
    }
    

    AddForceUsingPolarCoordinates_jo2(angle, length, clearing) {
        var adjustedAngle = JR.i16(JR.d2i(angle))
        while ((JR.i32(adjustedAngle) > 359)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle - 360))
        }
        while ((JR.i32(adjustedAngle) < 0)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle + 360))
        }
        _gdObject.forceAngle = JR.i32(adjustedAngle)
        _velocityInterface.setVelocityi(JR.lmul(JR.d2l(length), _SCALE_FACTOR2), JR.i32(adjustedAngle), 0)
        if ((clearing == 1)) {
            if ((_processor == _moveProcessor)) {
                _processor = GDGameLayer_MoveAndUpdateProcessor.new(this, this)
            }
        }
    }
    

    linearVelocityAngle() {
        var vx = this.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled()
        var vy = this.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled()
        return JR.i32(JR.round((((vy).atan(vx)) * 180 / Num.pi)))
    }
    

    StopForce() {
        _velocityInterface.setVelocityi(0, 0, 0)
    }
    

    AddForce(jp1, jp2) {
        if ((jp1 is Num && jp1.isInteger) && (jp2 is Num && jp2.isInteger)) return this.AddForce_jo2(jp1, jp2)
        return this.AddForce_jo1(jp1, jp2)
    }

    AddForce_jo1(x, y) {
        this.AddForce(JR.i32(JR.round(x)), JR.i32(JR.round(y)))
    }
    

    AddForce_jo2(x, y) {
        _velocityInterface.getVelocityXBasicDecimalP().setint(JR.imul(x, _SCALE_FACTOR2))
        _velocityInterface.getVelocityYBasicDecimalP().setint(JR.imul(y, _SCALE_FACTOR2))
    }
    

    rememberPlacement() {
        _placementX = _gdObject.xP
        _placementY = _gdObject.yP
        _hasPlacement = true
    }
    

    restorePlacement() {
        if ((_titleMenu != GDTitleMenu.EMPTY)) {
            _titleMenu.reset(this)
        }
        if ((_upgradePicker != GDUpgradePicker.EMPTY)) {
            _upgradePicker.reset()
        }
        if ((_characterSelector != GDCharacterSelector.EMPTY)) {
            _characterSelector.reset()
        }
        if ((_gameOverDialog != GDGameOverDialog.EMPTY)) {
            _gameOverDialog.reset()
        }
        if ((_dialogueBox != GDDialogueBox.EMPTY)) {
            _dialogueBox.reset()
        }
        _transition = GDFlashTransition.NONE
        _textEntryActive = false
        _textEntryValue = ""
        if ((_dialog != GDSettingsDialog.EMPTY)) {
            _dialog.reset(this)
        }
        if ((_shop != GDShopDialog.EMPTY)) {
            _shop.reset(this)
        }
        _floatingLabel = ""
        if (_hasPlacement) {
            _gdObject.setX(_placementX)
            _gdObject.setY(_placementY)
            this.updatePosition()
        }
    }
    

    updatePosition() {
        this.setPosition(_gdObject.xP, _gdObject.yP, _gdObject.zOrder)
    }
    

    updateSize() {
        this.setWidth(_gdObject.width)
        this.setHeight(_gdObject.height)
    }
    

    process(timeDelta) {
        _processor.processt(timeDelta)
    }
    

    updateGDObject(timeDelta) {
        _gdObject.setX(this.x)
        _gdObject.setY(this.y)
        this.updateRotation(timeDelta)
        var opacity = JR.d2i(_gdObject.opacity)
        if ((opacity < 0)) {
            opacity = 0
        }
        var size = _initIndexedAnimationInterfaceArrayP.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            _initIndexedAnimationInterfaceArrayP[index].setAlpha(opacity)
            _scalableProcessor.process(this, _initIndexedAnimationInterfaceArrayP[index])
            if ((_gdObject.basicColor != BasicColorFactory.getInstance().NULL_COLOR)) {
                _initIndexedAnimationInterfaceArrayP[index].changeBasicColor(_gdObject.basicColor)
            }
            }
        }
    }
    

    hasAnimationEnded() {
        var current = _initIndexedAnimationInterfaceArrayP[_gdObject.animation]
        return GDIndividualAnimationBehavior.hasAnimationEnded(current)
    }
    

    resetFrameTime(animation) {
        if ((animation.getAnimationBehavior() is IndexedAnimationBehavior)) {
            var behavior = animation.getAnimationBehavior()
            behavior.elapsedTime = 0
        }
    }
    

    pauseAnimation() {
        _pausedFrame = this.getIndexedAnimationInterface().getFrame()
        _animationPaused = true
    }
    

    changeFrame(frame) {
        this.getIndexedAnimationInterface().setFrame(frame)
        _pausedFrame = frame
    }
    

    advanceSingleFrame(delta, duration) {
        if ((_timedAnimation != _gdObject.animation)) {
            _timedAnimation = _gdObject.animation
            _singleFrameElapsed = 0
        }
        _singleFrameDuration = duration
        if (((!_animationPaused && (duration >= 0)) && (_singleFrameElapsed < duration))) {
            _singleFrameElapsed = JR.i64(_singleFrameElapsed + JR.round((delta * (_gdObject.timeScale).abs)))
        }
    }
    

    singleFrameEnded() {
        if ((_timedAnimation != _gdObject.animation)) {
            return false
        }
        return ((_singleFrameDuration >= 0) && (_singleFrameElapsed >= _singleFrameDuration))
    }
    

    resetAnimation() {
        _pausedFrame = 0
        _timedAnimation = -1
        this.resetFrameTime(_initIndexedAnimationInterfaceArrayP[_gdObject.animation])
        _resetAnimationBehavior.resetAnimation(_indexedAnimationInterfaceArrayP, _gdObject.animation)
    }
    

    animate(timeDelta) {
        _velocityBehavior.reduce(_velocityInterface, 30, 100)
        if ((_gdObject.video != GDVideoTimeline.EMPTY)) {
            var clip = _gdObject.video
            clip.advance(timeDelta)
            _gdObject.animation = clip.strip()
            this.changeFrame(clip.offset())
        } else if (_animationPaused) {
            var current = this.getIndexedAnimationInterface()
            if ((((current.getFrame() != _pausedFrame) && (_pausedFrame >= 0)) && (_pausedFrame < current.getSize()))) {
                current.setFrame(_pausedFrame)
            }
        } else {
            _dimensionalBehavior.getAnimationBehavior().animate(_gdObject, _initIndexedAnimationInterfaceArrayP, timeDelta)
        }
        _primitiveDrawing.nextFrame()
    }
    

    updateRotation(timeDelta) {
        _dimensionalBehavior.updateRotation(this, timeDelta)
    }
    

    setScaleWidth(value) {
        _gdObject.scaleX = value
        _projectWidth = (GDCameraProjection.getInstance().supportsWidthScale() && (_scalableProcessor == ScalableBaseProcessor.getInstance()))
        if (!_projectWidth) {
            this.setScalable()
            this.updateGDObject(0)
        }
        this.updateSize()
    }
    

    setScalable() {
        _projectWidth = false
        if ((_scalableProcessor == ScalableBaseProcessor.getInstance())) {
            var size = _initIndexedAnimationInterfaceArrayP.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                _initIndexedAnimationInterfaceArrayP[index].setMaxScale(5.0, 5.0)
                }
            }
        }
        _scalableProcessor = ScalableProcessor.getInstance()
    }
    

    isDestination(gdGameLayer) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    AnimationFrameCount() {
        return this.getIndexedAnimationInterface().getSize()
    }
    

    paint(graphics) {
        this.paintView(graphics, _viewOriginX, _viewOriginY, false)
    }
    

    paintView(graphics, originX, originY, captured) {
        if (_maskSource) {
            return
        }
        var source = _spriteMask
        if ((((source == this) || !source.maskSource) || (source.assignment != _maskAssignment))) {
            this.paintContents(graphics, originX, originY, captured)
            return
        }
        var mask = source.gdObject
        var width = JR.roundf((mask.width * (mask.scaleX).abs))
        var height = JR.roundf((mask.height * (mask.scaleY).abs))
        if (((width <= 0) || (height <= 0))) {
            return
        }
        var x = JR.i32(JR.i32(source.getXP() - ((captured ? originX : source.viewOriginX))) - JR.i32(JR.round((width * mask.maskAnchorX))))
        var y = JR.i32(JR.i32(source.getYP() - ((captured ? originY : source.viewOriginY))) - JR.i32(JR.round((height * mask.maskAnchorY))))
        var clipX = graphics.getClipX()
        var clipY = graphics.getClipY()
        var clipWidth = graphics.getClipWidth()
        var clipHeight = graphics.getClipHeight()
        var projection = GDCameraProjection.getInstance()
        var saved = projection.clipViewport(graphics, x, y, width, height)
        var jerror0 = Fiber.new {
            this.paintContents(graphics, originX, originY, captured)
        }.try()
        if (true) {
            projection.restoreViewport(graphics, saved, clipX, clipY, clipWidth, clipHeight)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
    

    paintContents(graphics, originX, originY, captured) {
        if (!_sceneLayerVisible) {
            return
        }
        if ((_transition.count != 0)) {
            _transition[0].paint(graphics)
            return
        }
        if ((_lightMap != GDLightMap.NONE)) {
            _lightMap.paint(graphics)
            return
        }
        if ((_chatBubble != GDChatBubble.NONE)) {
            _chatBubble.paint(graphics, this)
            return
        }
        var jerror1 = Fiber.new {
            super.paintFirst(graphics)
            var viewPosition = this.getViewPosition()
            var x = JR.i32(viewPosition.getX() - originX)
            var y = JR.i32(viewPosition.getY() - originY)
            if ((_strokeSurface != GDStrokeSurface.EMPTY)) {
                _strokeSurface.paint(graphics, x, y)
                return JR.methodReturn(null)
            }
            if (((!captured && (_renderView != GDRenderView.EMPTY)) && _renderView.paint(graphics, x, y, _gdObject.width, _gdObject.height))) {
                return JR.methodReturn(null)
            }
            var zoom = (captured ? 1.0 : _viewZoom)
            var projection = GDCameraProjection.getInstance()
            var widthScale = (_projectWidth ? (_gdObject.scaleX).abs : 1.0)
            if ((widthScale == 0)) {
                return JR.methodReturn(null)
            }
            var spriteGraphics = ((widthScale == 1.0) ? graphics : projection.scaleWidth(graphics, widthScale, x))
            if (_mirrored) {
                projection.reflect(graphics, zoom, y, _gdObject.height)
            } else if ((zoom != 1.0)) {
                projection.transform(graphics, zoom)
            }
            if ((_sliderAngle != 0)) {
                projection.rotateSlider(graphics, zoom, _sliderAngle, JR.i32(x + JR.idiv((JR.i32(this.getX2() - this.getXP())), 2)), JR.i32(y + JR.idiv((JR.i32(this.getY2() - this.getYP())), 2)))
            }
            var palette = _recolorizer
            var fade = ((_gdObject.opacity < 255) && (((palette == GDRecolorizer.EMPTY) ? (_worldImage.count == 0) : (_tiledImage || (_panelMargins.count > 0)))))
            var previousAlpha = (fade ? projection.beginOpacity(graphics, JR.dmax(0, (_gdObject.opacity / 255))) : 1)
            var jerror2 = Fiber.new {
                if ((_field != GDMarchingField.EMPTY)) {
                    _field.paintFill(graphics)
                }
                if (((_fieldMask != GDMarchingField.EMPTY) && (_worldImage.count > 0))) {
                    _fieldMask.paint(spriteGraphics, _worldImage[0], x, y)
                    return JR.methodReturn(null)
                }
                if ((_emitters.count != 0)) {
                    _emitters[0].paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if ((_pathOverlay != GDPathMotion.EMPTY)) {
                    _pathOverlay.paint(this, graphics, x, y)
                }
                if ((_viewControl != GDViewControl.EMPTY)) {
                    _viewControl.paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if ((_dialogueBox != GDDialogueBox.EMPTY)) {
                    _dialogueBox.paint(graphics, x, y, _gdObject.width, _gdObject.height)
                    return JR.methodReturn(null)
                }
                if ((_gameOverDialog != GDGameOverDialog.EMPTY)) {
                    _gameOverDialog.paint(graphics, x, y, _gdObject.width, _gdObject.height)
                    return JR.methodReturn(null)
                }
                if ((_questPanel != GDQuestUI.Panel.EMPTY)) {
                    _questPanel.paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if ((_characterSelector != GDCharacterSelector.EMPTY)) {
                    _characterSelector.paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if ((_weaponHud != GDWeaponHud.EMPTY)) {
                    _weaponHud.paint(graphics, x, y, JR.currentTimeMillis())
                    return JR.methodReturn(null)
                }
                if ((_gamepadTester.count > 0)) {
                    _gamepadTester[0].paint(graphics, this, x, y)
                    return JR.methodReturn(null)
                }
                if ((_upgradePicker != GDUpgradePicker.EMPTY)) {
                    _upgradePicker.paint(graphics, x, y, _gdObject.width, _gdObject.height)
                    return JR.methodReturn(null)
                }
                if ((_abilities != GDAbilityBar.EMPTY)) {
                    _abilities.paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if (((_buttonEffect != GDButtonEffect.EMPTY) && _buttonEffect.paint(graphics, x, y))) {
                    return JR.methodReturn(null)
                }
                if ((_scrollView != GDScrollView.EMPTY)) {
                    _scrollView.paint(graphics, x, y)
                    return JR.methodReturn(null)
                }
                if (((_styledText != GDRichText.NONE) && _styledText.paint(graphics, this, x, y))) {
                    _primitiveDrawing.paintXY(graphics, x, y)
                } else if (((_worldImage.count > 0) || (palette != GDRecolorizer.EMPTY))) {
                    var image = ((palette == GDRecolorizer.EMPTY) ? _worldImage[0] : palette.frame(_gdObject.animation, this.getIndexedAnimationInterface().getFrame()))
                    if (_pathFrame) {
                        var sx = (_gdObject.scaleX).abs
                        var sy = (_gdObject.scaleY).abs
                        image.draw(graphics, JR.i32(x - JR.i32(JR.round((_pathOriginX * sx)))), JR.i32(y - JR.i32(JR.round((_pathOriginY * sy)))), _gdObject.Angle(), JR.roundf((_gdObject.width * sx)), JR.roundf((_gdObject.height * sy)))
                    } else if ((_panelMargins.count > 0)) {
                        image.panel(graphics, x, y, _gdObject.width, _gdObject.height, _panelMargins, _panelTiled)
                    } else if (_tiledImage) {
                        image.tile(graphics, x, y, _gdObject.width, _gdObject.height, JR.d2i((_textureOffsetX).floor), JR.d2i((_textureOffsetY).floor), JR.d2i(_gdObject.opacity))
                    } else {
                        var rgb = ((_gdObject.basicColor == BasicColorFactory.getInstance().NULL_COLOR) ? 0xffffff : JR.and(JR.intValue(_gdObject.basicColor), 0xffffff))
                        var opacity = (0).max((255).min(JR.d2i(_gdObject.opacity)))
                        if (((((((((_worldImage == _gdObject.sharedFrame) && (_worldImage.count > 0)) && (palette == GDRecolorizer.EMPTY)) && (rgb == 0xffffff)) && (opacity == 255)) && (JR.i32(_gdObject.Angle()) == 0)) && (_gdObject.width == image.getSource().getWidth())) && (_gdObject.height == image.getSource().getHeight()))) {
                            graphics.drawImage(image.getSource(), x, y, JR.or(Graphics.LEFT, Graphics.TOP))
                        } else {
                            image.draw(graphics, JR.i32(x - _skeleton.offsetX(_gdObject.width)), JR.i32(y - _skeleton.offsetY(_gdObject.height)), _gdObject.Angle(), _gdObject.width, _gdObject.height, JR.or(JR.shl(opacity, 24), rgb))
                        }
                    }
                } else if ((_bitmapText == GDBitmapText.EMPTY)) {
                    if (_centeredTextBox) {
                        var text = _initIndexedAnimationInterfaceArrayP[0]
                        var textX = JR.i32(x + JR.idiv((JR.i32(_gdObject.width - text.getWidth())), 2))
                        var textY = JR.i32(y - JR.idiv(text.getFontHeight(), 2))
                        _indexedAnimationInterfaceArrayP[_gdObject.animation].paintXY(spriteGraphics, textX, textY)
                    } else if ((_spriteRasterWidth > 0)) {
                        var width = _gdObject.width
                        var height = _gdObject.height
                        var left = spriteGraphics.getClipX()
                        var top = spriteGraphics.getClipY()
                        var clipWidth = spriteGraphics.getClipWidth()
                        var clipHeight = spriteGraphics.getClipHeight()
                        var saved = projection.clipViewport(spriteGraphics, x, y, width, height)
                        var jerror3 = Fiber.new {
                            var transformed = projection.viewport(spriteGraphics, x, y, (width / _spriteRasterWidth), (height / _spriteRasterHeight))
                            _indexedAnimationInterfaceArrayP[_gdObject.animation].paintXY(spriteGraphics, (transformed ? 0 : x), (transformed ? 0 : y))
                        }.try()
                        if (true) {
                            projection.restoreViewport(spriteGraphics, saved, left, top, clipWidth, clipHeight)
                        }
                        if (jerror3 != null) Fiber.abort(jerror3)
                    } else {
                        _indexedAnimationInterfaceArrayP[_gdObject.animation].paintXY(spriteGraphics, x, y)
                    }
                    _primitiveDrawing.paintXY(graphics, x, y)
                } else if ((_gdObject.opacity > 0)) {
                    _bitmapText.paint(graphics, x, y)
                }
            }.try()
            if (true) {
                if (fade) {
                    projection.endOpacity(graphics, previousAlpha)
                }
                if ((((_sliderAngle != 0) || _mirrored) || (zoom != 1.0))) {
                    projection.transform(graphics, 1.0)
                }
            }
            if (jerror2 != null && !JR.isMethodReturn(jerror2)) Fiber.abort(jerror2)
            if (JR.isMethodReturn(jerror2)) return jerror2
            if ((_titleMenu != GDTitleMenu.EMPTY)) {
                _titleMenu.paint(graphics, x, y)
            }
            if ((_dialog != GDSettingsDialog.EMPTY)) {
                _dialog.paint(graphics, x, y)
            }
            if ((_shop != GDShopDialog.EMPTY)) {
                _shop.paint(graphics, x, y)
            }
            if (!_floatingLabel.isEmpty) {
                GDShopDialog.paintNotice(graphics, x, y, _floatingLabel)
            }
            if ((_selector != GDLevelSelector.NONE)) {
                _selector.paint(graphics, x, y)
            }
            if ((_minimap != GDMinimap.NONE)) {
                _minimap.paint(graphics, x, y)
            }
            if ((((!captured && !AndroidUtil.isAndroid()) && (_bitmapText == GDBitmapText.EMPTY)) && (_worldImage.count == 0))) {
                this.paintDebug(graphics)
            }
        }.try()
        if (jerror1 != null && !JR.isMethodReturn(jerror1)) {
            var jcaught1 = JR.caught(jerror1)
            if (JR.isA(jcaught1, "Exception")) {
                var e = jcaught1
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
            } else {
                Fiber.abort(jcaught1)
            }
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
    }
    

    paintThreed(graphics) {
        if (!_sceneLayerVisible) {
            return
        }
        var jerror4 = Fiber.new {
            var viewPosition = this.getViewPosition()
            var x = JR.i32(viewPosition.getX() - _viewOriginX)
            var y = JR.i32(viewPosition.getY() - _viewOriginY)
            var z = viewPosition.getZ()
            _indexedAnimationInterfaceArrayP[_gdObject.animation].paintThreedXYZ(graphics, x, y, z)
            _primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        }.try()
        if (jerror4 != null) {
            var jcaught4 = JR.caught(jerror4)
            if (JR.isA(jcaught4, "Exception")) {
                var e = jcaught4
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
            } else {
                Fiber.abort(jcaught4)
            }
        }
    }
    

    paintPoints(graphics) {
    }
    

    paintAngle(angle, graphics) {
        var adjustedAngle = JR.i32(angle)
    }
    

    paintDebug(graphics) {
        if (!_sceneLayerVisible) {
            return
        }
        super.paintDebug(graphics)
        this.getCollidableInferface().paint(this, graphics)
    }
    

    setBasicColor(basicColor) {
        _initIndexedAnimationInterfaceArrayP[0].setBasicColorP(basicColor)
    }
    

    setBackgroundBasicColor(basicColor) {
        _initIndexedAnimationInterfaceArrayP[0].setBackgroundBasicColorP(basicColor)
    }
    

    setText(jp1) {
        if (((jp1 == null || jp1 is String))) return this.setText_jo2(jp1)
        return this.setText_jo1(jp1)
    }

    setText_jo1(value) {
        this.setText(JR.str(value))
    }
    

    setText_jo2(text) {
        var textInterface = (_initIndexedAnimationInterfaceArrayP[0])
        if ((text == null)) {
            textInterface.setTextWithOnMeasure(_stringUtil.EMPTY_STRING, _textChangeListener)
        } else {
            textInterface.setTextWithOnMeasure(text, _textChangeListener)
        }
    }
    

    onMeasure() {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    Text() {
        if (_textEntryActive) {
            return _textEntryValue
        }
        var textInterface = (_initIndexedAnimationInterfaceArrayP[0])
        return textInterface.getText()
    }
    

    getDimensionalBehavior() {
        return _dimensionalBehavior
    }
    

    setValue(value) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    Value() {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    toStringAppend(stringBuffer) {
        super.toStringAppend(stringBuffer)
        if ((_dimensionalBehavior != null)) {
            _dimensionalBehavior.getAnimationBehavior().toString(_gdObject, stringBuffer)
        }
        stringBuffer.append(JR.objectString(_gdObject))
    }
    

    toString() {
        var stringBuffer = StringMaker.new()
        this.toStringAppend(stringBuffer)
        return JR.objectString(stringBuffer)
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/AndroidUtil" for AndroidUtil
import "../../../../org/allbinary/game/canvas/GDPathMotion" for GDPathMotion
import "../../../../org/allbinary/game/canvas/GDTitleMenu" for GDTitleMenu
import "../../../../org/allbinary/game/canvas/GDUpgradePicker" for GDUpgradePicker
import "../../../../org/allbinary/game/canvas/GDGamepadTester" for GDGamepadTester
import "../../../../org/allbinary/game/canvas/GDWeaponHud" for GDWeaponHud
import "../../../../org/allbinary/game/canvas/GDCharacterSelector" for GDCharacterSelector
import "../../../../org/allbinary/game/canvas/GDQuestUI" for GDQuestUI
import "../../../../org/allbinary/game/canvas/GDGameOverDialog" for GDGameOverDialog
import "../../../../org/allbinary/game/canvas/GDDialogueBox" for GDDialogueBox
import "../../../../org/allbinary/game/canvas/GDFlashTransition" for GDFlashTransition
import "../../../../org/allbinary/game/canvas/GDRecolorizer" for GDRecolorizer
import "../../../../org/allbinary/game/canvas/GDSettingsDialog" for GDSettingsDialog
import "../../../../org/allbinary/game/canvas/GDShopDialog" for GDShopDialog
import "../../../../javax/microedition/lcdui/NullGraphics" for NullGraphics
import "../../../../org/allbinary/animation/IndexedAnimationBehavior" for IndexedAnimationBehavior
import "../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory" for CustomTextBoxIndexedAnimationFactory
import "../../../../org/allbinary/animation/text/TextChangeListener" for TextChangeListener
import "../../../../org/allbinary/canvas/Processor" for Processor
import "../../../../org/allbinary/game/combat/CombatBaseBehavior" for CombatBaseBehavior
import "../../../../org/allbinary/game/combat/damage/DamageableBaseBehavior" for DamageableBaseBehavior
import "../../../../org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior" for GDDestroyableSimpleBehavior
import "../../../../org/allbinary/game/layout/GDVideoTimeline" for GDVideoTimeline
import "../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior" for DragVelocityBehavior
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/math/ScaleFactorFactory" for ScaleFactorFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/FrameUtil" for FrameUtil
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../java/lang/Integer" for Integer
import "./ResetAnimationBehavior" for ResetAnimationBehavior
import "./GDTwodBehavior" for GDTwodBehavior
import "./GDBitmapText" for GDBitmapText
import "./GDRectanglePath" for GDRectanglePath
import "./GDStrokeSurface" for GDStrokeSurface
import "./GDPrimitiveDrawing" for GDPrimitiveDrawing
import "./GDAbilityBar" for GDAbilityBar
import "./GDViewControl" for GDViewControl
import "./GDMarchingField" for GDMarchingField
import "./GDScrollView" for GDScrollView
import "./GDButtonEffect" for GDButtonEffect
import "./GDRichText" for GDRichText
import "./GDWorldImage" for GDWorldImage
import "./GDSkeletalSprite" for GDSkeletalSprite
import "./GDTiledScene" for GDTiledScene
import "./GDMutableGrid" for GDMutableGrid
import "./GDCameraProjection" for GDCameraProjection
import "./GDRenderView" for GDRenderView
import "./GDLightMap" for GDLightMap
import "./GDLevelSelector" for GDLevelSelector
import "./GDMinimap" for GDMinimap
import "./GDChatBubble" for GDChatBubble
import "./ScalableBaseProcessor" for ScalableBaseProcessor
import "./ResetRotationAnimationBehavior" for ResetRotationAnimationBehavior
import "./GDThreedBehavior" for GDThreedBehavior
import "./GDIndividualAnimationBehavior" for GDIndividualAnimationBehavior
import "./ScalableProcessor" for ScalableProcessor

class GDGameLayer_MoveProcessor is Processor {
  javaClassName { "org.allbinary.game.layer.GDGameLayer_MoveProcessor" }

  static SINGLETON { Processor.SINGLETON }
  static SINGLETON=(v) { Processor.SINGLETON = v }
  jouter { _jouter }
  jouter=(value) { _jouter = value }
  gameLayer { _gameLayer }
  gameLayer=(value) { _gameLayer = value }

  initZeroes_GDGameLayer_MoveProcessor() {
    _jouter = null
    _gameLayer = null
  }
  initFields_GDGameLayer_MoveProcessor() {
            
            
  }
        
        construct new(jouter, gameLayer) {
    initZeroes_GDGameLayer_MoveProcessor()
        super()
        initFields_GDGameLayer_MoveProcessor()
            _jouter = jouter
            _gameLayer = gameLayer
        }
        

        processt(timeDelta) {
            _gameLayer.move()
        }
}

class GDGameLayer_MoveAndUpdateProcessor is Processor {
  javaClassName { "org.allbinary.game.layer.GDGameLayer_MoveAndUpdateProcessor" }

  static SINGLETON { Processor.SINGLETON }
  static SINGLETON=(v) { Processor.SINGLETON = v }
  jouter { _jouter }
  jouter=(value) { _jouter = value }
  gameLayer { _gameLayer }
  gameLayer=(value) { _gameLayer = value }

  initZeroes_GDGameLayer_MoveAndUpdateProcessor() {
    _jouter = null
    _gameLayer = null
  }
  initFields_GDGameLayer_MoveAndUpdateProcessor() {
            
            
  }
        
        construct new(jouter, gameLayer) {
    initZeroes_GDGameLayer_MoveAndUpdateProcessor()
        super()
        initFields_GDGameLayer_MoveAndUpdateProcessor()
            _jouter = jouter
            _gameLayer = gameLayer
        }
        

        processt(timeDelta) {
            _gameLayer.move()
            _gameLayer.updateGDObject(timeDelta)
        }
}

class GDGameLayer_GDTextChangeListener is TextChangeListener {
  javaClassName { "org.allbinary.game.layer.GDGameLayer_GDTextChangeListener" }

  static instance { TextChangeListener.instance }
  static instance=(v) { TextChangeListener.instance = v }
  jouter { _jouter }
  jouter=(value) { _jouter = value }
  gameLayer { _gameLayer }
  gameLayer=(value) { _gameLayer = value }

  initZeroes_GDGameLayer_GDTextChangeListener() {
    _jouter = null
    _gameLayer = null
  }
  initFields_GDGameLayer_GDTextChangeListener() {
            
            
  }
        
        construct new(jouter, gameLayer) {
    initZeroes_GDGameLayer_GDTextChangeListener()
        super()
        initFields_GDGameLayer_GDTextChangeListener()
            _jouter = jouter
            _gameLayer = gameLayer
        }
        

        onMeasure() {
            if (!_gameLayer.centeredTextBox) {
                _gameLayer.onMeasure()
            }
        }
}

