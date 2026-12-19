/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDFlagLayerInterfaceFactory is JObject {
  javaClassName { "org.allbinary.game.layer.GDFlagLayerInterfaceFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDFlagLayerInterfaceFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static NAME { "GDFlagLayerInterfaceFactory" }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  index { _index }
  index=(value) { _index = value }

  initZeroes_GDFlagLayerInterfaceFactory() {
    _logUtil = null
    _index = 0
  }
  initFields_GDFlagLayerInterfaceFactory() {
        _logUtil = LogUtil.getInstance()
        _index = 0
  }
    

    static getInstance() {
        return GDFlagLayerInterfaceFactory.instance
    }
    
    construct new() {
    initZeroes_GDFlagLayerInterfaceFactory()
        super()
        initFields_GDFlagLayerInterfaceFactory()
    }
    

    getNextInstance(hashtable, x, y, z) {
        var gameLayerList = BasicArrayListD.new()
        var gameLayerDestroyedList = BasicArrayListD.new()
        var behaviorList = BasicArrayListD.new()
        var groupInterface = []
        var animationInterfaceFactoryInterfaceArray = [NullRotationAnimationFactory.getFactoryInstance()]
        var proceduralAnimationInterfaceFactoryInterfaceArray = [NullRotationAnimationFactory.getFactoryInstance()]
        var layerInfo = RectangleFactory.SINGLETON
        var rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS
        var gameLayerFactory = GDGameLayerFactory.new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false)
        var gdObject = GDObject.new(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING)
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        var layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions.new())
        layer.setAllBinaryGameLayerManager(hashtable.get(AllBinaryGameLayerManager.ID))
        return layer
    }
}

import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" for GDConditionWithGroupActions
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./GDGameLayerFactory" for GDGameLayerFactory
import "./GDRotationBehaviorFactory" for GDRotationBehaviorFactory
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager

