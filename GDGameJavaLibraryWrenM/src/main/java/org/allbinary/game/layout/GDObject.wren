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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException, IllegalArgumentException

class GDObject is JObject {
  javaClassName { "org.allbinary.game.layout.GDObject" }

    static NO_SHARED_FRAME {
    if (__NO_SHARED_FRAME_set == null) {
      __NO_SHARED_FRAME_set = true
      __NO_SHARED_FRAME = List.filled(0, null)
    }
    return __NO_SHARED_FRAME
  }
  static NO_SHARED_FRAME=(value) {
    __NO_SHARED_FRAME_set = true
    __NO_SHARED_FRAME = value
  }
    static NO_TURRETS {
    if (__NO_TURRETS_set == null) {
      __NO_TURRETS_set = true
      __NO_TURRETS = List.filled(0, null)
    }
    return __NO_TURRETS
  }
  static NO_TURRETS=(value) {
    __NO_TURRETS_set = true
    __NO_TURRETS = value
  }
    static NO_PARTS {
    if (__NO_PARTS_set == null) {
      __NO_PARTS_set = true
      __NO_PARTS = List.filled(0, null)
    }
    return __NO_PARTS
  }
  static NO_PARTS=(value) {
    __NO_PARTS_set = true
    __NO_PARTS = value
  }
    static NO_ANIMATION_PARTS {
    if (__NO_ANIMATION_PARTS_set == null) {
      __NO_ANIMATION_PARTS_set = true
      __NO_ANIMATION_PARTS = List.filled(0, null)
    }
    return __NO_ANIMATION_PARTS
  }
  static NO_ANIMATION_PARTS=(value) {
    __NO_ANIMATION_PARTS_set = true
    __NO_ANIMATION_PARTS = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  noDecimalTrigTable { _noDecimalTrigTable }
  noDecimalTrigTable=(value) { _noDecimalTrigTable = value }
  initialVariables { _initialVariables }
  initialVariables=(value) { _initialVariables = value }
  name { _name }
  name=(value) { _name = value }
  type { _type }
  type=(value) { _type = value }
  behaviorArray { _behaviorArray }
  behaviorArray=(value) { _behaviorArray = value }
  isBehaviorEnabledArray { _isBehaviorEnabledArray }
  isBehaviorEnabledArray=(value) { _isBehaviorEnabledArray = value }
  hasBehaviorArray { _hasBehaviorArray }
  hasBehaviorArray=(value) { _hasBehaviorArray = value }
  offsetBehavior { _offsetBehavior }
  offsetBehavior=(value) { _offsetBehavior = value }
  xP { _xP }
  xP=(value) { _xP = value }
  yP { _yP }
  yP=(value) { _yP = value }
  zOrder { _zOrder }
  zOrder=(value) { _zOrder = value }
  placementDepthBase { _placementDepthBase }
  placementDepthBase=(value) { _placementDepthBase = value }
  gdLayerName { _gdLayerName }
  gdLayerName=(value) { _gdLayerName = value }
  sharedFrame { _sharedFrame }
  sharedFrame=(value) { _sharedFrame = value }
  rotationP { _rotationP }
  rotationP=(value) { _rotationP = value }
  rotationZP { _rotationZP }
  rotationZP=(value) { _rotationZP = value }
  angleP { _angleP }
  angleP=(value) { _angleP = value }
  movement_angle { _movement_angle }
  movement_angle=(value) { _movement_angle = value }
  scaleX { _scaleX }
  scaleX=(value) { _scaleX = value }
  scaleY { _scaleY }
  scaleY=(value) { _scaleY = value }
  initScaleX { _initScaleX }
  initScaleX=(value) { _initScaleX = value }
  initScaleY { _initScaleY }
  initScaleY=(value) { _initScaleY = value }
  customScale { _customScale }
  customScale=(value) { _customScale = value }
  maskAnchorX { _maskAnchorX }
  maskAnchorX=(value) { _maskAnchorX = value }
  maskAnchorY { _maskAnchorY }
  maskAnchorY=(value) { _maskAnchorY = value }
  animation { _animation }
  animation=(value) { _animation = value }
  video { _video }
  video=(value) { _video = value }
  turrets { _turrets }
  turrets=(value) { _turrets = value }
  timeScale { _timeScale }
  timeScale=(value) { _timeScale = value }
  animationMixingDuration { _animationMixingDuration }
  animationMixingDuration=(value) { _animationMixingDuration = value }
  opacity { _opacity }
  opacity=(value) { _opacity = value }
  basicColor { _basicColor }
  basicColor=(value) { _basicColor = value }
  widthAtInitialScale { _widthAtInitialScale }
  widthAtInitialScale=(value) { _widthAtInitialScale = value }
  heightAtInitialScale { _heightAtInitialScale }
  heightAtInitialScale=(value) { _heightAtInitialScale = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  halfWidth { _halfWidth }
  halfWidth=(value) { _halfWidth = value }
  halfHeight { _halfHeight }
  halfHeight=(value) { _halfHeight = value }
  updateSinceSetAngle { _updateSinceSetAngle }
  updateSinceSetAngle=(value) { _updateSinceSetAngle = value }
  forceAngle { _forceAngle }
  forceAngle=(value) { _forceAngle = value }
  remainderX { _remainderX }
  remainderX=(value) { _remainderX = value }
  remainderY { _remainderY }
  remainderY=(value) { _remainderY = value }
  centeredParts { _centeredParts }
  centeredParts=(value) { _centeredParts = value }
  animationParts { _animationParts }
  animationParts=(value) { _animationParts = value }
  orbitSurface { _orbitSurface }
  orbitSurface=(value) { _orbitSurface = value }
  boxOriginX { _boxOriginX }
  boxOriginX=(value) { _boxOriginX = value }
  boxOriginY { _boxOriginY }
  boxOriginY=(value) { _boxOriginY = value }
  centerAtOrigin { _centerAtOrigin }
  centerAtOrigin=(value) { _centerAtOrigin = value }
  offsetX { _offsetX }
  offsetX=(value) { _offsetX = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }

  initZeroes_GDObject() {
    _logUtil = null
    _noDecimalTrigTable = null
    _initialVariables = null
    _name = null
    _type = null
    _behaviorArray = null
    _isBehaviorEnabledArray = null
    _hasBehaviorArray = null
    _offsetBehavior = null
    _xP = 0
    _yP = 0
    _zOrder = 0
    _placementDepthBase = 0
    _gdLayerName = null
    _sharedFrame = null
    _rotationP = 0.0
    _rotationZP = 0.0
    _angleP = 0
    _movement_angle = 0
    _scaleX = 0.0
    _scaleY = 0.0
    _initScaleX = 0.0
    _initScaleY = 0.0
    _customScale = 0.0
    _maskAnchorX = 0.0
    _maskAnchorY = 0.0
    _animation = 0
    _video = null
    _turrets = null
    _timeScale = 0.0
    _animationMixingDuration = 0.0
    _opacity = 0.0
    _basicColor = null
    _widthAtInitialScale = 0
    _heightAtInitialScale = 0
    _width = 0
    _height = 0
    _halfWidth = 0
    _halfHeight = 0
    _updateSinceSetAngle = false
    _forceAngle = 0
    _remainderX = 0.0
    _remainderY = 0.0
    _centeredParts = null
    _animationParts = null
    _orbitSurface = false
    _boxOriginX = 0.0
    _boxOriginY = 0.0
    _centerAtOrigin = false
    _offsetX = 0.0
    _offsetY = 0.0
  }
  initFields_GDObject() {
        _logUtil = LogUtil.getInstance()
        _noDecimalTrigTable = NoDecimalTrigTable.getInstance()
        _initialVariables = GDInitialVariables.getInstance()
        
        
        _behaviorArray = List.filled(GDBehaviorUtil.getInstance().MAX, null)
        _isBehaviorEnabledArray = List.filled(10, false)
        _hasBehaviorArray = List.filled(10, false)
        
        
        
        
        
        _gdLayerName = ""
        _sharedFrame = GDObject.NO_SHARED_FRAME
        
        
        
        
        _scaleX = 1.0
        _scaleY = 1.0
        _initScaleX = 1.0
        _initScaleY = 1.0
        _customScale = 1.0
        
        
        
        _video = GDVideoTimeline.EMPTY
        _turrets = GDObject.NO_TURRETS
        _timeScale = 1.0
        
        _opacity = 255
        _basicColor = BasicColorFactory.getInstance().NULL_COLOR
        
        
        
        
        
        
        
        _forceAngle = 0
        
        
        _centeredParts = GDObject.NO_PARTS
        _animationParts = GDObject.NO_ANIMATION_PARTS
        
        
        
        
        _offsetX = GDConfig.getInstance().getInverseScale()
        _offsetY = 1.00
  }
    

    configureTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate) {
        var configured = List.filled(JR.i32(_turrets.count + 1), null)
        JR.arraycopy(_turrets, 0, configured, 0, _turrets.count)
        configured[_turrets.count] = GDTurret.new(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        _turrets = configured
    }
    

    turret(name) {
        for (turret in JR.iterable(_turrets)) {
            if (JR.objectEquals(turret.name, name)) {
                return turret
            }
        }
        Fiber.abort(JR.exception("IllegalArgumentException", "Unknown turret " + JR.str(name)))
    }
    

    configureClip(frames, strip, rate, loop, volume) {
        _video = GDVideoTimeline.new(frames, strip, rate, loop, volume)
    }
    
    construct new(width, height, name, type) {
    initZeroes_GDObject()
        super()
        initFields_GDObject()
        _name = name
        _type = type
        this.updateSize(width, height)
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            _offsetBehavior = BaseOffsetBehavior.getInstance()
        } else {
            _offsetBehavior = OffsetBehavior.getInstance()
        }
    }
    

    set(jp1, jp2, jp3, jp4) {
        if (((jp1 == null || jp1 is String)) && (jp2 is Num && jp2.isInteger) && (jp3 is Num && jp3.isInteger) && (jp4 is Num)) return this.set_jo2(jp1, jp2, jp3, jp4)
        return this.set_jo1(jp1, jp2, jp3, jp4)
    }

    set_jo1(unknown, x, y, zOrder) {
        this.set(unknown, JR.d2i(x), JR.d2i(y), zOrder)
    }
    

    set_jo2(unknown, x, y, zOrder) {
        _xP = x
        _yP = y
        _remainderX = 0
        _remainderY = 0
        _zOrder = zOrder
        _placementDepthBase = 0
    }
    

    updateScale(scaleX, scaleY) {
        _initScaleX = scaleX
        _initScaleY = scaleY
        this.updateSize(JR.d2i(((_width * scaleX))), JR.d2i(((_height * scaleY))))
    }
    

    updateSize(width, height) {
        _width = width
        _height = height
        _halfWidth = JR.idiv(width, 2)
        _halfHeight = JR.idiv(height, 2)
    }
    

    hasEffect(name) {
        return false
    }
    

    usesMultipleDirections() {
        return false
    }
    

    Direction() {
        return this.directionOrAngle()
    }
    

    Animation() {
        return _animation
    }
    

    directionOrAngle() {
        var angle = JR.i32(this.Angle())
        if (this.usesMultipleDirections()) {
            var normalized = JR.irem((JR.i32((JR.irem(angle, 360)) + 360)), 360)
            return JR.irem((JR.idiv((JR.i32(normalized + 22)), 45)), 8)
        }
        return angle
    }
    

    ForceAngle() {
        return _forceAngle
    }
    

    animationFrameCount() {
        return 0
    }
    

    setAnimationByIndex(index) {
        return this.setAnimation(this.getAnimationFromIndex(index))
    }
    

    getAnimationFromIndex(index) {
        return StringUtil.getInstance().EMPTY_STRING
    }
    

    getAnimation(animationName) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    setAnimation(animationName) {
        return false
    }
    

    Width(graphicsCanBeNull) {
        return _width
    }
    

    Height(graphicsCanBeNull) {
        return _height
    }
    

    addX(change) {
        _remainderX = (_remainderX + change)
        var delta = JR.i32(JR.round(_remainderX))
        _remainderX = (_remainderX - delta)
        _xP = JR.i32(_xP + delta)
    }
    

    setX(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.setX_jo2(jp1)
        return this.setX_jo1(jp1)
    }

    setX_jo1(x) {
        this.setX(JR.d2i(x))
    }
    

    setX_jo2(x) {
        _xP = x
    }
    

    addY(change) {
        _remainderY = (_remainderY + change)
        var delta = JR.i32(JR.round(_remainderY))
        _remainderY = (_remainderY - delta)
        _yP = JR.i32(_yP + delta)
    }
    

    setY(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.setY_jo2(jp1)
        return this.setY_jo1(jp1)
    }

    setY_jo1(y) {
        this.setY(JR.d2i(y))
    }
    

    setY_jo2(y) {
        _yP = y
    }
    

    X() {
        return _xP
    }
    

    Y() {
        return _yP
    }
    

    AngleToObject(other) {
        return this.AngleToPosition(other.CenterX(), other.CenterY())
    }
    

    AngleToPosition(x, y) {
        return JR.i32(JR.round((((JR.i32(y - this.CenterY())).atan(JR.i32(x - this.CenterX()))) * 180 / Num.pi)))
    }
    

    BoundingBoxLeft() {
        return this.X()
    }
    

    BoundingBoxBottom() {
        return this.Y2()
    }
    

    BoundingBoxTop() {
        return this.Y()
    }
    

    XFromAngleAndDistance(degrees, distance) {
        return (this.CenterX() + (distance * (((degrees) * Num.pi / 180)).cos))
    }
    

    YFromAngleAndDistance(degrees, distance) {
        return (this.CenterY() + (distance * (((degrees) * Num.pi / 180)).sin))
    }
    

    BoundingBoxCenterX() {
        return this.CenterX()
    }
    

    BoundingBoxCenterY() {
        return this.CenterY()
    }
    

    BoundingBoxRight() {
        return this.X2()
    }
    

    ScaleX() {
        return _scaleX
    }
    

    ScaleY() {
        return _scaleY
    }
    

    collisionParts() {
        return (((_animation >= 0) && (_animation < _animationParts.count)) ? _animationParts[_animation] : _centeredParts)
    }
    

    intersectsCenteredParts(box) {
        if (((_scaleX == 0) || (_scaleY == 0))) {
            return false
        }
        var cx = (((((box.X() + (box.width * 0.5)) - (box.boxOriginX * (box.scaleX).abs)) - this.X())) / _scaleX)
        var cy = (((((box.Y() + (box.height * 0.5)) - (box.boxOriginY * (box.scaleY).abs)) - this.Y())) / _scaleY)
        var halfWidth = (((box.width * 0.5) / _scaleX)).abs
        var halfHeight = (((box.height * 0.5) / _scaleY)).abs
        for (vertices in JR.iterable(this.collisionParts())) {
            var separated = false
            if (true) {
                var edge = -4
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        edge = JR.i32(edge + 2)
                    }
                    jfirst = false
                    if (!((edge < vertices.count))) break
                var next = ((JR.i32(edge + 2) == vertices.count) ? 0 : JR.i32(edge + 2))
                var nx = ((edge < 0) ? (((edge == -4) ? 1 : 0)) : (vertices[JR.i32(next + 1)] - vertices[JR.i32(edge + 1)]))
                var ny = ((edge < 0) ? (((edge == -2) ? 1 : 0)) : (vertices[edge] - vertices[next]))
                if (((nx == 0) && (ny == 0))) {
                    continue
                }
                var radius = ((halfWidth * (nx).abs) + (halfHeight * (ny).abs))
                var min = Double.POSITIVE_INFINITY
                var max = Double.NEGATIVE_INFINITY
                if (true) {
                    var point = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            point = JR.i32(point + 2)
                        }
                        jfirst = false
                        if (!((point < vertices.count))) break
                    var distance = ((((vertices[point] - cx)) * nx) + (((vertices[JR.i32(point + 1)] - cy)) * ny))
                    min = JR.dmin(min, distance)
                    max = JR.dmax(max, distance)
                    }
                }
                if (((min > radius) || (max < -radius))) {
                    separated = true
                    break
                }
                }
            }
            if (!separated) {
                return true
            }
        }
        return false
    }
    

    rotateAboutOrigin(originX, originY) {
        _centerAtOrigin = true
        var radians = ((this.Angle()) * Num.pi / 180)
        var cosine = (radians).cos
        var sine = (radians).sin
        var x = ((_width * 0.5) - originX)
        var y = ((_height * 0.5) - originY)
        _boxOriginX = ((_width * 0.5) - (((x * cosine) - (y * sine))))
        _boxOriginY = ((_height * 0.5) - (((x * sine) + (y * cosine))))
    }
    

    CenterX() {
        return (_centerAtOrigin ? this.X() : JR.i32(JR.i32(this.X() + JR.idiv(_width, 2)) - JR.d2i(((_width * _maskAnchorX)))))
    }
    

    CenterY() {
        return (_centerAtOrigin ? this.Y() : JR.i32(JR.i32(this.Y() + JR.idiv(_height, 2)) - JR.d2i(((_height * _maskAnchorY)))))
    }
    

    X2() {
        return JR.i32(_xP + _width)
    }
    

    Y2() {
        return JR.i32(_yP + _height)
    }
    

    PointX(point) {
        var adjustedAngle = JR.i32(_angleP)
        while ((adjustedAngle > 359)) {
            adjustedAngle = JR.i32(adjustedAngle - 360)
        }
        while ((adjustedAngle < 0)) {
            adjustedAngle = JR.i32(adjustedAngle + 360)
        }
        var x = JR.idiv(JR.i32((JR.lmul(_noDecimalTrigTable.cos(adjustedAngle), (JR.i32(JR.i32(point.getX() - _halfWidth) - (JR.idiv(_halfWidth, 2))))))), _noDecimalTrigTable.SCALE)
        return JR.d2i((((_xP + ((x * _offsetX))) + _offsetBehavior.PointX(_halfWidth))))
    }
    

    PointY(point) {
        var adjustedAngle = JR.i32(_angleP)
        while ((adjustedAngle > 359)) {
            adjustedAngle = JR.i32(adjustedAngle - 360)
        }
        while ((adjustedAngle < 0)) {
            adjustedAngle = JR.i32(adjustedAngle + 360)
        }
        if ((point.getX() > _halfWidth)) {
            var y = JR.idiv(JR.i32((JR.lmul(_noDecimalTrigTable.sin(adjustedAngle), (JR.i32(point.getY() - (JR.idiv(_halfHeight, 2))))))), _noDecimalTrigTable.SCALE)
            return JR.d2i((((_yP + ((y * _offsetY))) + _offsetBehavior.PointY(_halfHeight))))
        } else {
            var y = JR.idiv(JR.i32((JR.lmul(_noDecimalTrigTable.sin(adjustedAngle), JR.i32(-(JR.i32(point.getY() - (JR.idiv(_halfHeight, 2)))))))), _noDecimalTrigTable.SCALE)
            return JR.d2i((((_yP + ((y * _offsetY))) + _offsetBehavior.PointY(_halfHeight))))
        }
    }
    

    setAngle(angle) {
        _angleP = angle
    }
    

    setAngle(angle, gameLayer) {
        _updateSinceSetAngle = false
        var adjustedAngle = angle
        while ((JR.i32(adjustedAngle) > 359)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle - 360))
        }
        while ((JR.i32(adjustedAngle) < 0)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle + 360))
        }
        var change = JR.i16((JR.i32(adjustedAngle - _angleP)))
        _angleP = adjustedAngle
        gameLayer.setRotation(change)
    }
    

    Angle(gameLayer) {
        return _angleP
    }
    

    Angle() {
        return _angleP
    }
    

    Variable(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.Variable_jo1(jp1)
        return this.Variable_jo2(jp1)
    }

    Variable_jo1(value) {
        return value
    }
    

    Variable_jo2(value) {
        return value
    }
    

    VariableChildCount(jp1) {
        if (((jp1 == null || jp1 is List))) return this.VariableChildCount_jo1(jp1)
        return this.VariableChildCount_jo2(jp1)
    }

    VariableChildCount_jo1(array) {
        return array.count
    }
    

    VariableChildCount_jo2(array) {
        return array.count
    }
    

    ObjectName() {
        return _name
    }
    

    reset() {
    }
    

    getBehavior(index) {
        return _behaviorArray[index]
    }
    

    toShortString() {
        var commonSeps = CommonSeps.getInstance()
        var gdObjectStrings = GDObjectStrings.getInstance()
        var positionStrings = PositionStrings.getInstance()
        var commonLabels = CommonLabels.getInstance()
        var stringBuilder = StringMaker.new()
        return JR.objectString(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(_name).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(_xP).append(positionStrings.Y_LABEL).appendint(_yP).append(commonLabels.WIDTH_LABEL).appendint(_width).append(commonLabels.HEIGHT_LABEL).appendint(_height))
    }
    

    toString() {
        var commonSeps = CommonSeps.getInstance()
        var graphicsStrings = GraphicsStrings.getInstance()
        var positionStrings = PositionStrings.getInstance()
        var commonLabels = CommonLabels.getInstance()
        var gdObjectStrings = GDObjectStrings.getInstance()
        var stringBuilder = StringMaker.new()
        return JR.objectString(stringBuilder.append(gdObjectStrings.GDOBJECT).append(CommonSeps.getInstance().COLON).append(_name).appendint(JR.hashCode(this)).append(commonSeps.SPACE).append(positionStrings.X_LABEL).appendint(_xP).append(positionStrings.Y_LABEL).appendint(_yP).append(commonSeps.SPACE).append(positionStrings.Z_LABEL).appendint(_zOrder).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(_width).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(_height).append(commonSeps.SPACE).append(commonLabels.WIDTH_LABEL).appendint(_halfWidth).append(commonSeps.SPACE).append(commonLabels.HEIGHT_LABEL).appendint(_halfHeight).append(commonSeps.SPACE).append(graphicsStrings.ANIMATION).appendint(_animation).append(commonSeps.SPACE).append(graphicsStrings.ANGLE).append(commonSeps.COLON).appendint(JR.i32(_angleP)).append(commonSeps.SPACE).append(graphicsStrings.MOVEMENT_ANGLE).append(commonSeps.COLON).appendint(_movement_angle).append(commonSeps.SPACE).append(graphicsStrings.ROTATION).append(commonSeps.COLON).appendfloat(_rotationP).append(commonSeps.SPACE).append(graphicsStrings.OPACITY).append(commonSeps.COLON).appendfloat(_opacity))
    }
}

import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/graphics/GraphicsStrings" for GraphicsStrings
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/NoDecimalTrigTable" for NoDecimalTrigTable
import "../../../../org/allbinary/math/PositionStrings" for PositionStrings
import "../../../../org/allbinary/string/CommonLabels" for CommonLabels
import "../../../../java/lang/Double" for Double
import "./GDInitialVariables" for GDInitialVariables
import "./BaseOffsetBehavior" for BaseOffsetBehavior
import "./GDVideoTimeline" for GDVideoTimeline
import "./GDTurret" for GDTurret
import "./OffsetBehavior" for OffsetBehavior
import "./GDConfig" for GDConfig
import "./GDObjectStrings" for GDObjectStrings

