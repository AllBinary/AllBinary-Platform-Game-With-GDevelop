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

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGameLayerFactory is JObject {
  javaClassName { "org.allbinary.game.layer.GDGameLayerFactory" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  behaviorList { _behaviorList }
  behaviorList=(value) { _behaviorList = value }
  groupInterface { _groupInterface }
  groupInterface=(value) { _groupInterface = value }
  animationInterfaceFactoryInterfaceArray { _animationInterfaceFactoryInterfaceArray }
  animationInterfaceFactoryInterfaceArray=(value) { _animationInterfaceFactoryInterfaceArray = value }
  proceduralAnimationInterfaceFactoryInterfaceArray { _proceduralAnimationInterfaceFactoryInterfaceArray }
  proceduralAnimationInterfaceFactoryInterfaceArray=(value) { _proceduralAnimationInterfaceFactoryInterfaceArray = value }
  layerInfo { _layerInfo }
  layerInfo=(value) { _layerInfo = value }
  rectangleArrayOfArrays { _rectangleArrayOfArrays }
  rectangleArrayOfArrays=(value) { _rectangleArrayOfArrays = value }
  animationBehaviorFactory { _animationBehaviorFactory }
  animationBehaviorFactory=(value) { _animationBehaviorFactory = value }
  gameLayerList { _gameLayerList }
  gameLayerList=(value) { _gameLayerList = value }
  gameLayerDestroyedList { _gameLayerDestroyedList }
  gameLayerDestroyedList=(value) { _gameLayerDestroyedList = value }
  resetAnimationBehavior { _resetAnimationBehavior }
  resetAnimationBehavior=(value) { _resetAnimationBehavior = value }

  initZeroes_GDGameLayerFactory() {
    _logUtil = null
    _behaviorList = null
    _groupInterface = null
    _animationInterfaceFactoryInterfaceArray = null
    _proceduralAnimationInterfaceFactoryInterfaceArray = null
    _layerInfo = null
    _rectangleArrayOfArrays = null
    _animationBehaviorFactory = null
    _gameLayerList = null
    _gameLayerDestroyedList = null
    _resetAnimationBehavior = false
  }
  initFields_GDGameLayerFactory() {
        _logUtil = LogUtil.getInstance()
        
        
        
        
        
        
        
        
        
        
  }
    
    construct new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior) {
    initZeroes_GDGameLayerFactory()
        super()
        initFields_GDGameLayerFactory()
        _groupInterface = groupInterface
        _behaviorList = behaviorList
        _animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        _proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        _layerInfo = layerInfo
        _rectangleArrayOfArrays = rectangleArrayOfArrays
        _animationBehaviorFactory = animationBehaviorFactory
        _gameLayerList = gameLayerList
        _gameLayerDestroyedList = gameLayerDestroyedList
        _resetAnimationBehavior = resetAnimationBehavior
    }
    

    create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior) {
        if (!name.startsWith(gdObject.name)) {
            var animationName = ((_animationInterfaceFactoryInterfaceArray.count > 0) ? JR.objectString(_animationInterfaceFactoryInterfaceArray[0]) : "empty")
            _logUtil.put(JR.objectString(StringMaker.new().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(_animationInterfaceFactoryInterfaceArray.count).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName)), this, "create", JR.exception("Exception", ""))
        }
        var rectangle = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, JR.i32(((_layerInfo.getWidth() * scaleX))), JR.i32(((_layerInfo.getHeight() * scaleY))))
        gdObject.updateScale(scaleX, scaleY)
        var gameLayer = GDGameLayer.new(NullAnimationFactory.getFactoryInstance().getInstance(0), _gameLayerList, _gameLayerDestroyedList, _behaviorList, VelocityProperties.new(9600, 9600), RemoteInfo.REMOTE_INFO, _groupInterface, name, _animationInterfaceFactoryInterfaceArray, _proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, _rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, _animationBehaviorFactory.create(), _resetAnimationBehavior)
        return gameLayer
    }
}

import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/view/ViewPosition" for ViewPosition
import "./GDGameLayer" for GDGameLayer

