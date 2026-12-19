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
  textChangeListener { _textChangeListener }
  textChangeListener=(value) { _textChangeListener = value }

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
    _gdObject = null
    _primitiveDrawing = null
    _scalableProcessor = null
    _moveProcessor = null
    _processor = null
    _velocityBehavior = null
    _textChangeListener = null
  }
  initFields_GDGameLayer() {
        _stringUtil = StringUtil.getInstance()
        _frameUtil = FrameUtil.getInstance()
        _scaleFactorFactory = ScaleFactorFactory.getInstance()
        _SCALE_FACTOR = _scaleFactorFactory.DEFAULT_SCALE_FACTOR
        _SCALE_FACTOR2 = JR.i32(_SCALE_FACTOR * 2)
        _quarterWidth = ((JR.shr(this.getHalfWidth(), 1)) - 1)
        _quarterHeight = ((JR.shr(this.getHalfHeight(), 1)) - 1)
        
        
        _indexedAnimationInterfaceArrayP = NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY
        
        
        
        
        
        
        
        
        
        _linkedGDGameLayerList = BasicArrayListD.new()
        
        
        _scalableProcessor = ScalableBaseProcessor.getInstance()
        _moveProcessor = GDGameLayer_MoveProcessor.new(this, this)
        _processor = _moveProcessor
        _velocityBehavior = DragVelocityBehavior.instance
        _textChangeListener = GDGameLayer_GDTextChangeListener.new(this, this)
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
        _velocityInterface = velocityInterface
        this.initPositionXYZ(_gdObject.xP, _gdObject.yP, _gdObject.zOrder)
        this.initPosition()
        var size = animationInterfaceFactoryInterfaceArray.count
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
            scaleProperties.scaleWidth = _gdObject.Width(NullGraphics.NULL_GRAPHICS)
            scaleProperties.scaleHeight = _gdObject.Height(NullGraphics.NULL_GRAPHICS)
            if (((animationName != StringUtil.getInstance().EMPTY_STRING) && (JR.indexOf(animationName, GDGameLayer.HACK_ANIMATION_NAME) >= 0))) {
                scaleProperties.shouldScale = true
            }
            animationInterfaceFactoryInterfaceArray[index].setInitialScale(scaleProperties)
            }
        }
        _initIndexedAnimationInterfaceArrayP = animationBehavior.init(_gdObject, animationInterfaceFactoryInterfaceArray)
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
            _initIndexedAnimationInterfaceArrayP[index].setFrame(_frameUtil.getFrameForAngle(JR.i16(0), 1))
            }
        }
        gdObject.angleP = _gdObject.angleP
        _dimensionalBehavior.getAnimationBehavior().setAnimationArray(_initIndexedAnimationInterfaceArrayP)
        this.setIndexedAnimationInterfaceArray(_initIndexedAnimationInterfaceArrayP)
        _dimensionalBehavior.reset(this, gdObject)
        _gdObject = gdObject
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
        _realX = JR.i32(_realX + velocityX)
        _realY = JR.i32(_realY + velocityY)
        var scaleFactorValue = _scaleFactorFactory.DEFAULT_SCALE_VALUE
        var x = JR.i32((JR.idiv(_realX, scaleFactorValue)))
        var y = JR.i32((JR.idiv(_realY, scaleFactorValue)))
        super.setPosition(x, y, this.z)
    }
    

    isMovingX() {
        return JR.i32(((_velocityInterface.getVelocityXBasicDecimalP().getScaled() / _SCALE_FACTOR)))
    }
    

    isMovingY() {
        return JR.i32(((_velocityInterface.getVelocityYBasicDecimalP().getScaled() / _SCALE_FACTOR)))
    }
    

    setPosition(x, y, z) {
        super.setPosition(x, y, z)
        var scaleFactorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
        _realX = JR.i32(x * scaleFactorValue)
        _realY = JR.i32(y * scaleFactorValue)
    }
    

    AddForceUsingPolarCoordinates(angle, length, clearing) {
        var adjustedAngle = JR.i16(JR.d2i(angle))
        while ((JR.i32(adjustedAngle) > 359)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle - 360))
        }
        while ((JR.i32(adjustedAngle) < 0)) {
            adjustedAngle = JR.i16(JR.i32(adjustedAngle + 360))
        }
        _gdObject.forceAngle = JR.i32(adjustedAngle)
        _velocityInterface.setVelocityi(JR.i32((length).truncate * _SCALE_FACTOR2), JR.i32(adjustedAngle), 0)
        if ((clearing == 1)) {
            if ((_processor == _moveProcessor)) {
                _processor = GDGameLayer_MoveAndUpdateProcessor.new(this, this)
            }
        }
    }
    

    StopForce() {
        _velocityInterface.setVelocityi(0, 0, 0)
    }
    

    AddForce(x, y) {
        _velocityInterface.getVelocityXBasicDecimalP().setint(JR.i32(x * _SCALE_FACTOR2))
        _velocityInterface.getVelocityYBasicDecimalP().setint(JR.i32(y * _SCALE_FACTOR2))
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
        var opacity = JR.i32(_gdObject.opacity)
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
    

    resetAnimation() {
        _resetAnimationBehavior.resetAnimation(_indexedAnimationInterfaceArrayP, _gdObject.animation)
    }
    

    animate(timeDelta) {
        _velocityBehavior.reduce(_velocityInterface, 30, 100)
        _dimensionalBehavior.getAnimationBehavior().animate(_gdObject, _initIndexedAnimationInterfaceArrayP, timeDelta)
        _primitiveDrawing.nextFrame()
    }
    

    updateRotation(timeDelta) {
        _dimensionalBehavior.updateRotation(this, timeDelta)
    }
    

    setScalable() {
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
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    AnimationFrameCount() {
        return this.getIndexedAnimationInterface().getSize()
    }
    

    paint(graphics) {
        var jerror0 = Fiber.new {
            super.paintFirst(graphics)
            var viewPosition = this.getViewPosition()
            var x = viewPosition.getX()
            var y = viewPosition.getY()
            _indexedAnimationInterfaceArrayP[_gdObject.animation].paintXY(graphics, x, y)
            _primitiveDrawing.paintXY(graphics, x, y)
            this.paintDebug(graphics)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paint", e)
        }
    }
    

    paintThreed(graphics) {
        var jerror1 = Fiber.new {
            var viewPosition = this.getViewPosition()
            var x = viewPosition.getX()
            var y = viewPosition.getY()
            var z = viewPosition.getZ()
            _indexedAnimationInterfaceArrayP[_gdObject.animation].paintThreedXYZ(graphics, x, y, z)
            _primitiveDrawing.paintThreedXYZ(graphics, x, y, z)
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "paintThreed", e)
        }
    }
    

    paintPoints(graphics) {
    }
    

    paintAngle(angle, graphics) {
        var adjustedAngle = JR.i32(angle)
    }
    

    paintDebug(graphics) {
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
        if ((jp1 is Num)) return this.setText_jo1(jp1)
        return this.setText_jo2(jp1)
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
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    Text() {
        var textInterface = (_initIndexedAnimationInterfaceArrayP[0])
        return textInterface.getText()
    }
    

    getDimensionalBehavior() {
        return _dimensionalBehavior
    }
    

    setValue(value) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
    

    Value() {
        Fiber.abort(JR.exception("RuntimeException", ""))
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

import "../../../../javax/microedition/lcdui/NullGraphics" for NullGraphics
import "../../../../org/allbinary/animation/NullIndexedAnimationFactory" for NullIndexedAnimationFactory
import "../../../../org/allbinary/animation/text/TextChangeListener" for TextChangeListener
import "../../../../org/allbinary/canvas/Processor" for Processor
import "../../../../org/allbinary/game/combat/CombatBaseBehavior" for CombatBaseBehavior
import "../../../../org/allbinary/game/combat/damage/DamageableBaseBehavior" for DamageableBaseBehavior
import "../../../../org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior" for GDDestroyableSimpleBehavior
import "../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior" for DragVelocityBehavior
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/math/ScaleFactorFactory" for ScaleFactorFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/math/FrameUtil" for FrameUtil
import "../../../../org/allbinary/media/ScaleProperties" for ScaleProperties
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "./ResetAnimationBehavior" for ResetAnimationBehavior
import "./GDTwodBehavior" for GDTwodBehavior
import "./ScalableBaseProcessor" for ScalableBaseProcessor
import "./ResetRotationAnimationBehavior" for ResetRotationAnimationBehavior
import "./GDThreedBehavior" for GDThreedBehavior
import "./ScalableProcessor" for ScalableProcessor

class GDGameLayer_MoveProcessor is Processor {
  javaClassName { "org.allbinary.game.layer.GDGameLayer_MoveProcessor" }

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

//    private float lastScaleY = 1;
class GDGameLayer_GDTextChangeListener is TextChangeListener {
  javaClassName { "org.allbinary.game.layer.GDGameLayer_GDTextChangeListener" }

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
            _gameLayer.onMeasure()
        }
}

