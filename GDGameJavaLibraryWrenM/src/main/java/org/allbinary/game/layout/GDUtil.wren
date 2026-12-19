/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

import "../../../../allbinary_java" for JObject, JException, JR

class GDUtil is JObject {
  javaClassName { "org.allbinary.game.layout.GDUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  randomFactory { _randomFactory }
  randomFactory=(value) { _randomFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  globalsGameTickTimeDelayHelper { _globalsGameTickTimeDelayHelper }
  globalsGameTickTimeDelayHelper=(value) { _globalsGameTickTimeDelayHelper = value }
  fStringMaker { _fStringMaker }
  fStringMaker=(value) { _fStringMaker = value }

  initZeroes_GDUtil() {
    _commonSeps = null
    _smallIntegerSingletonFactory = null
    _randomFactory = null
    _gameGlobalsFactory = null
    _gameTickDisplayInfoSingleton = null
    _globalsGameTickTimeDelayHelper = null
    _fStringMaker = null
  }
  initFields_GDUtil() {
        _commonSeps = CommonSeps.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _randomFactory = MyRandomFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper.new(JR.currentTimeMillis())
        _fStringMaker = StringMaker.new()
  }

  construct new() {
    initZeroes_GDUtil()
    super()
    initFields_GDUtil()
  }
    

    static getInstance() {
        return GDUtil.instance
    }
    

    TimeDelta() {
        return (_globalsGameTickTimeDelayHelper.timeDelta * 0.001)
    }
    

    SceneWindowWidth() {
        return _gameTickDisplayInfoSingleton.getLastWidth()
    }
    

    SceneWindowHeight() {
        return _gameTickDisplayInfoSingleton.getLastHeight()
    }
    

    Random(jp1) {
        if ((jp1 is Num)) return this.Random_jo1(jp1)
        return this.Random_jo2(jp1)
    }

    Random_jo1(range) {
        return _randomFactory.getAbsoluteNextInt(JR.i32(range + 1))
    }
    

    Random_jo2(range) {
        return ((_randomFactory.getAbsoluteNextInt(JR.i32(JR.d2i(((range * 1000)))))) / 1000)
    }
    

    RandomFloatInRange(jp1, jp2) {
        if ((jp1 is Num) && (jp2 is Num)) return this.RandomFloatInRange_jo1(jp1, jp2)
        return this.RandomFloatInRange_jo2(jp1, jp2)
    }

    RandomFloatInRange_jo1(min, max) {
        var next = ((max - min))
        var nextF = (next * 1000)
        var nextI = (nextF).round
        var random = _randomFactory.getAbsoluteNextInt(nextI)
        var randomF = random
        var result = (min + ((randomF / 1000)))
        return result
    }
    

    RandomFloatInRange_jo2(min, max) {
        var nextF = (((max - min)) * 1000)
        var nextI = (nextF).round
        var random = _randomFactory.getAbsoluteNextInt(nextI)
        var randomF = random
        var result = (min + ((randomF / 1000)))
        return result
    }
    

    Variable(jp1) {
        if ((jp1 is Num)) return this.Variable_jo1(jp1)
        if ((jp1 is Num)) return this.Variable_jo2(jp1)
        if ((jp1 is Num)) return this.Variable_jo3(jp1)
        return this.Variable_jo4(jp1)
    }

    Variable_jo1(value) {
        return value
    }
    

    Variable_jo2(value) {
        return value
    }
    

    Variable_jo3(value) {
        return value
    }
    

    Variable_jo4(value) {
        return value
    }
    

    VariableString(jp1) {
        if (((jp1 == null || jp1 is String))) return this.VariableString_jo1(jp1)
        if ((jp1 is Num)) return this.VariableString_jo3(jp1)
        return this.VariableString_jo2(jp1)
    }

    VariableString_jo1(string) {
        return string
    }
    

    VariableString_jo2(anyType) {
        return JR.objectString(anyType)
    }
    

    VariableString_jo3(value) {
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
    

    GlobalVariable(jp1) {
        if (((jp1 == null || jp1 is String))) return this.GlobalVariable_jo1(jp1)
        if ((jp1 is Num)) return this.GlobalVariable_jo2(jp1)
        if ((jp1 is Num)) return this.GlobalVariable_jo3(jp1)
        return this.GlobalVariable_jo4(jp1)
    }

    GlobalVariable_jo1(value) {
        return value
    }
    

    GlobalVariable_jo2(value) {
        return value
    }
    

    GlobalVariable_jo3(value) {
        return value
    }
    

    GlobalVariable_jo4(value) {
        return value
    }
    

    GlobalVariableString(value) {
        return value
    }
    

    GlobalVariableChildCount(jp1) {
        if (((jp1 == null || jp1 is List))) return this.GlobalVariableChildCount_jo1(jp1)
        if (((jp1 == null || jp1 is List))) return this.GlobalVariableChildCount_jo2(jp1)
        return this.GlobalVariableChildCount_jo3(jp1)
    }

    GlobalVariableChildCount_jo1(array) {
        return array.count
    }
    

    GlobalVariableChildCount_jo2(array) {
        return array.count
    }
    

    GlobalVariableChildCount_jo3(array) {
        return array.count
    }
    

    GlobalVarToJSON(jp1) {
        if (((jp1 == null || jp1 is String))) return this.GlobalVarToJSON_jo1(jp1)
        if ((jp1 is Num)) return this.GlobalVarToJSON_jo2(jp1)
        return this.GlobalVarToJSON_jo3(jp1)
    }

    GlobalVarToJSON_jo1(value) {
        return value
    }
    

    GlobalVarToJSON_jo2(value) {
        return JR.str(value)
    }
    

    GlobalVarToJSON_jo3(value) {
        return JR.str(value)
    }
    

    ToJSONType(value) {
        return value.getJSONType()
    }
    

    ToJSON(jp1) {
        if (((jp1 == null || jp1 is String))) return this.ToJSON_jo2(jp1)
        if ((jp1 is Num)) return this.ToJSON_jo3(jp1)
        if ((jp1 is Num)) return this.ToJSON_jo4(jp1)
        return this.ToJSON_jo1(jp1)
    }

    ToJSON_jo1(value) {
        return value.toJSONAsString()
    }
    

    ToJSON_jo2(value) {
        return value
    }
    

    ToJSON_jo3(value) {
        return JR.str(value)
    }
    

    ToJSON_jo4(value) {
        return JR.str(value)
    }
    

    SceneInstancesCount(size) {
        return size
    }
    

    MouseX() {
        return _gameGlobalsFactory.point.getX()
    }
    

    MouseY() {
        return _gameGlobalsFactory.point.getY()
    }
    

    MouseX(string, value) {
        return _gameGlobalsFactory.point.getX()
    }
    

    MouseY(string, value) {
        return _gameGlobalsFactory.point.getY()
    }
    

    CameraX(string, value) {
        return 0
    }
    

    CameraY(string, value) {
        return 0
    }
    

    CameraWidth(string, value) {
        return _gameTickDisplayInfoSingleton.getLastWidth()
    }
    

    TimerElapsedTime(timeDelayHelper) {
        return (timeDelayHelper.getElapsed(_globalsGameTickTimeDelayHelper.lastStartTime) / 1000)
    }
    

    floor(jp1) {
        if ((jp1 is Num)) return this.floor_jo1(jp1)
        if ((jp1 is Num)) return this.floor_jo2(jp1)
        return this.floor_jo3(jp1)
    }

    floor_jo1(value) {
        return value
    }
    

    floor_jo2(value) {
        return value
    }
    

    floor_jo3(value) {
        return (value).floor
    }
    

    mod(value, mod) {
        return (value % mod)
    }
    

    round(jp1) {
        if ((jp1 is Num)) return this.round_jo1(jp1)
        if ((jp1 is Num)) return this.round_jo2(jp1)
        return this.round_jo3(jp1)
    }

    round_jo1(value) {
        return value
    }
    

    round_jo2(value) {
        return value
    }
    

    round_jo3(value) {
        return (value).round
    }
    

    abs(jp1) {
        if ((jp1 is Num)) return this.abs_jo1(jp1)
        return this.abs_jo2(jp1)
    }

    abs_jo1(value) {
        return (value).abs
    }
    

    abs_jo2(value) {
        return (value).abs
    }
    

    log2(value) {
        return (value).log
    }
    

    sin(angle) {
        return (angle).sin
    }
    

    cos(angle) {
        return (angle).cos
    }
    

    min(min, max) {
        return (min).min(max)
    }
    

    max(min, max) {
        return (min).max(max)
    }
    

    ceil(value) {
        return JR.i32(JR.d2i((value).ceil))
    }
    

    ToRad(angdeg) {
        return angdeg
    }
    

    TimeFromStart() {
        return (_globalsGameTickTimeDelayHelper.getTimeFromStart() / 100)
    }
    

    NewLine() {
        return _commonSeps.NEW_LINE
    }
    

    LastTouchId() {
        return 0
    }
    

    LastEndedTouchId() {
        return 0
    }
    

    TouchX(touchId, name, unknown) {
        return 0
    }
    

    TouchY(touchId, name, unknown) {
        return 0
    }
    

    ToNumber(string) {
        return Num.fromString(string)
    }
    

    StrLength(string) {
        return JR.length(string)
    }
    

    StrFind(string, key) {
        return JR.indexOf(string, key)
    }
    

    StrReplaceAll(string, find, replace) {
        return JR.replace(string, find, replace)
    }
    

    SubStr(string, startIndex, endIndex) {
        return JR.substring(string, startIndex, endIndex)
    }
    

    ToString(jp1) {
        if (((jp1 == null || jp1 is String))) return this.ToString_jo1(jp1)
        if ((jp1 is Num)) return this.ToString_jo2(jp1)
        if ((jp1 is Num)) return this.ToString_jo3(jp1)
        return this.ToString_jo4(jp1)
    }

    ToString_jo1(value) {
        return value
    }
    

    ToString_jo2(value) {
        if ((this.abs(value) > 499)) {
            return JR.str(value)
        } else {
            return _smallIntegerSingletonFactory.getString(value)
        }
    }
    

    ToString_jo3(value) {
        return JR.str(value)
    }
    

    LargeNumberToString(jp1) {
        if ((jp1 is Num)) return this.LargeNumberToString_jo1(jp1)
        return this.LargeNumberToString_jo2(jp1)
    }

    LargeNumberToString_jo1(value) {
        return JR.str(value)
    }
    

    LargeNumberToString_jo2(value) {
        return JR.str((value).truncate)
    }
    

    ToString_jo4(value) {
        _fStringMaker.delete(0, JR.length(_fStringMaker))
        return JR.objectString(_fStringMaker.appendfloat(value))
    }
    

    ToNotString(value) {
        return value
    }
}

import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/time/GameTickTimeDelayHelper" for GameTickTimeDelayHelper

