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

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException

class GDObject is JObject {
  javaClassName { "org.allbinary.game.layout.GDObject" }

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
  animation { _animation }
  animation=(value) { _animation = value }
  timeScale { _timeScale }
  timeScale=(value) { _timeScale = value }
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
    _rotationP = 0.0
    _rotationZP = 0.0
    _angleP = 0
    _movement_angle = 0
    _scaleX = 0.0
    _scaleY = 0.0
    _initScaleX = 0.0
    _initScaleY = 0.0
    _customScale = 0.0
    _animation = 0
    _timeScale = 0.0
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
        
        
        
        
        
        
        
        
        _scaleX = 1.0
        _scaleY = 1.0
        _initScaleX = 1.0
        _initScaleY = 1.0
        _customScale = 1.0
        
        _timeScale = 1.0
        _opacity = 255
        _basicColor = BasicColorFactory.getInstance().NULL_COLOR
        
        
        
        
        
        
        
        _forceAngle = 0
        _offsetX = GDConfig.getInstance().getInverseScale()
        _offsetY = 1.00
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
    

    set(unknown, x, y, zOrder) {
        _xP = x
        _yP = y
        _zOrder = zOrder
    }
    

    updateScale(scaleX, scaleY) {
        _initScaleX = scaleX
        _initScaleY = scaleY
        this.updateSize(JR.i32(JR.d2i(((_width * scaleX)))), JR.i32(JR.d2i(((_height * scaleY)))))
    }
    

    updateSize(width, height) {
        _width = width
        _height = height
        _halfWidth = JR.idiv(width, 2)
        _halfHeight = JR.idiv(height, 2)
    }
    

    ForceAngle() {
        return _forceAngle
    }
    

    getAnimationFromIndex(index) {
        return StringUtil.getInstance().EMPTY_STRING
    }
    

    getAnimation(animationName) {
        Fiber.abort(JR.exception("RuntimeException", ""))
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
    

    setX(jp1) {
        if ((jp1 is Num)) return this.setX_jo1(jp1)
        return this.setX_jo2(jp1)
    }

    setX_jo1(x) {
        this.setX(JR.i32(JR.d2i(x)))
    }
    

    setX_jo2(x) {
        _xP = x
    }
    

    setY(jp1) {
        if ((jp1 is Num)) return this.setY_jo1(jp1)
        return this.setY_jo2(jp1)
    }

    setY_jo1(y) {
        this.setY(JR.i32(JR.d2i(y)))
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
        var x = JR.idiv(JR.i32(((_noDecimalTrigTable.cos(adjustedAngle) * (((point.getX() - _halfWidth) - (JR.idiv(_halfWidth, 2))))))), _noDecimalTrigTable.SCALE)
        return JR.i32((((_xP + ((x * _offsetX))) + _offsetBehavior.PointX(_halfWidth))))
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
            var y = JR.idiv(JR.i32(((_noDecimalTrigTable.sin(adjustedAngle) * ((point.getY() - (JR.idiv(_halfHeight, 2))))))), _noDecimalTrigTable.SCALE)
            return JR.i32((((_yP + ((y * _offsetY))) + _offsetBehavior.PointY(_halfHeight))))
        } else {
            var y = JR.idiv(JR.i32(((_noDecimalTrigTable.sin(adjustedAngle) * -((point.getY() - (JR.idiv(_halfHeight, 2))))))), _noDecimalTrigTable.SCALE)
            return JR.i32((((_yP + ((y * _offsetY))) + _offsetBehavior.PointY(_halfHeight))))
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
        _angleP = adjustedAngle
        gameLayer.setRotation(adjustedAngle)
    }
    

    Angle(gameLayer) {
        return _angleP
    }
    

    Angle() {
        return _angleP
    }
    

    Variable(jp1) {
        if ((jp1 is Num)) return this.Variable_jo1(jp1)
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
import "./GDInitialVariables" for GDInitialVariables
import "./BaseOffsetBehavior" for BaseOffsetBehavior
import "./OffsetBehavior" for OffsetBehavior
import "./GDConfig" for GDConfig
import "./GDObjectStrings" for GDObjectStrings

