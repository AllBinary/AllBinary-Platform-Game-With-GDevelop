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
  adaptResolution { _adaptResolution }
  adaptResolution=(value) { _adaptResolution = value }
  resizeMode { _resizeMode }
  resizeMode=(value) { _resizeMode = value }
  resolutionWidth { _resolutionWidth }
  resolutionWidth=(value) { _resolutionWidth = value }
  resolutionHeight { _resolutionHeight }
  resolutionHeight=(value) { _resolutionHeight = value }
  currentSceneName { _currentSceneName }
  currentSceneName=(value) { _currentSceneName = value }
  fStringMaker { _fStringMaker }
  fStringMaker=(value) { _fStringMaker = value }

  initZeroes_GDUtil() {
    _commonSeps = null
    _smallIntegerSingletonFactory = null
    _randomFactory = null
    _gameGlobalsFactory = null
    _gameTickDisplayInfoSingleton = null
    _globalsGameTickTimeDelayHelper = null
    _adaptResolution = false
    _resizeMode = null
    _resolutionWidth = 0
    _resolutionHeight = 0
    _currentSceneName = null
    _fStringMaker = null
  }
  initFields_GDUtil() {
        _commonSeps = CommonSeps.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _randomFactory = MyRandomFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper.new(JR.currentTimeMillis())
        
        _resizeMode = ""
        
        
        _currentSceneName = ""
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
    

    setAdaptResolution(enabled, projectWidth, projectHeight) {
        if ((enabled && (_resolutionWidth == 0))) {
            this.setResolution(projectWidth, projectHeight)
        }
        _adaptResolution = enabled
    }
    

    setResizeMode(mode) {
        _resizeMode = mode
    }
    

    mouseInsideCanvas() {
        var x = this.MouseX()
        var y = this.MouseY()
        return ((((x >= 0) && (y >= 0)) && (x < this.ScreenWidth())) && (y < _gameTickDisplayInfoSingleton.getLastHeight()))
    }
    

    setResolution(width, height) {
        if (((width > 0) && (height > 0))) {
            _resolutionWidth = width
            _resolutionHeight = height
        }
    }
    

    resetResolution() {
        _adaptResolution = false
        _resizeMode = ""
        _resolutionWidth = 0
        _resolutionHeight = 0
    }
    

    ScreenWidth() {
        return _gameTickDisplayInfoSingleton.getLastWidth()
    }
    

    setCurrentSceneName(name) {
        _currentSceneName = name
    }
    

    CurrentSceneName() {
        return _currentSceneName
    }
    

    SceneWindowWidth() {
        var physical = _gameTickDisplayInfoSingleton.getLastWidth()
        var other = _gameTickDisplayInfoSingleton.getLastHeight()
        if (((((_adaptResolution && (_resolutionHeight > 0)) && (physical > 0)) && (other > 0)) && ((JR.objectEquals("adaptWidth", _resizeMode) || ((JR.objectEquals("scaleOuter", _resizeMode) && (JR.lmul(physical, _resolutionHeight) > JR.lmul(other, _resolutionWidth)))))))) {
            return JR.i32((JR.ldiv(JR.lmul(_resolutionHeight, physical), other)))
        }
        return ((_resolutionWidth > 0) ? _resolutionWidth : physical)
    }
    

    getWindowHeightScale(designHeight) {
        var height = _gameTickDisplayInfoSingleton.getLastHeight()
        return ((height > 0) ? ((height) / designHeight) : 1.0)
    }
    

    SceneWindowHeight() {
        var physical = _gameTickDisplayInfoSingleton.getLastHeight()
        var other = _gameTickDisplayInfoSingleton.getLastWidth()
        if (((((_adaptResolution && (_resolutionWidth > 0)) && (physical > 0)) && (other > 0)) && ((JR.objectEquals("adaptHeight", _resizeMode) || ((JR.objectEquals("scaleOuter", _resizeMode) && (JR.lmul(physical, _resolutionWidth) > JR.lmul(other, _resolutionHeight)))))))) {
            return JR.i32((JR.ldiv(JR.lmul(_resolutionWidth, physical), other)))
        }
        return ((_resolutionHeight > 0) ? _resolutionHeight : physical)
    }
    

    createTint(argb) {
        return BasicColorFactory.getInstance().createInstanceA(JR.and(argb, 0xff000000), JR.and(argb, 0xffffff))
    }
    

    RandomInRange(a, b) {
        return ((a).min(b) + this.Random(JR.i32((JR.i32(b - a)).abs)))
    }
    

    CameraBorderLeft() {
        return JR.i32(this.CameraX("", 0) - JR.idiv(this.SceneWindowWidth(), 2))
    }
    

    CameraBorderLeft(layer) {
        return this.CameraBorderLeft(layer, 0)
    }
    

    CameraBorderTop(layer) {
        return this.CameraBorderTop(layer, 0)
    }
    

    CameraBorderBottom(layer) {
        return this.CameraBorderBottom(layer, 0)
    }
    

    CameraZoom(layer, camera) {
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
    }
    

    CameraBorderLeft(layer, camera) {
        return JR.i32(this.CameraX(layer, camera) - JR.idiv(this.SceneWindowWidth(), 2))
    }
    

    CameraBorderTop(layer, camera) {
        return JR.i32(this.CameraY(layer, camera) - JR.idiv(this.SceneWindowHeight(), 2))
    }
    

    CameraBorderRight(layer, camera) {
        return JR.i32(this.CameraBorderLeft(layer, camera) + this.SceneWindowWidth())
    }
    

    CameraBorderBottom(layer, camera) {
        return JR.i32(this.CameraBorderTop(layer, camera) + this.SceneWindowHeight())
    }
    

    CameraBorderTop() {
        return JR.i32(this.CameraY("", 0) - JR.idiv(this.SceneWindowHeight(), 2))
    }
    

    CameraBorderRight() {
        return JR.i32(this.CameraBorderLeft() + this.SceneWindowWidth())
    }
    

    CameraBorderRight(layer) {
        var width = this.SceneWindowWidth()
        return JR.i32(JR.i32(this.CameraX(layer, 0) - JR.idiv(width, 2)) + width)
    }
    

    CameraBorderBottom() {
        return JR.i32(this.CameraBorderTop() + this.SceneWindowHeight())
    }
    

    CursorX() {
        return JR.i32(this.MouseX() + this.CameraBorderLeft())
    }
    

    CursorY() {
        return JR.i32(this.MouseY() + this.CameraBorderTop())
    }
    

    CursorX(layer, camera) {
        return JR.i32(this.MouseX() + this.CameraBorderLeft(layer, camera))
    }
    

    CursorY(layer, camera) {
        return JR.i32(this.MouseY() + this.CameraBorderTop(layer, camera))
    }
    

    Random(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.Random_jo1(jp1)
        return this.Random_jo2(jp1)
    }

    Random_jo1(range) {
        return _randomFactory.getAbsoluteNextInt(JR.i32(range + 1))
    }
    

    DistanceBetweenPositions(x, y, otherX, otherY) {
        var dx = (otherX - x)
        var dy = (otherY - y)
        return (((dx * dx) + (dy * dy))).sqrt
    }
    

    lerp(start, end, fraction) {
        return JR.i32(JR.round((start + (((end - start)) * fraction))))
    }
    

    RandomWithStep(jp1, jp2, jp3) {
        if ((jp1 is Num && jp1.isInteger) && (jp2 is Num && jp2.isInteger) && (jp3 is Num && jp3.isInteger)) return this.RandomWithStep_jo2(jp1, jp2, jp3)
        return this.RandomWithStep_jo1(jp1, jp2, jp3)
    }

    RandomWithStep_jo1(min, max, step) {
        if (((max <= min) || (step <= 0))) {
            return min
        }
        var intervals = (((max - min)) / step)
        var choices = (((intervals + JR.ulp(intervals))).floor + 1)
        return JR.dmin(max, (min + (((JR.random() * choices)).floor * step)))
    }
    

    RandomWithStep_jo2(min, max, step) {
        if ((max <= min)) {
            return min
        }
        var stride = (1).max(step)
        var choices = JR.i64(JR.ldiv((JR.i64(max - min)), stride) + 1)
        if ((choices <= Integer.MAX_VALUE)) {
            return JR.toInt(((min + (this.Random(JR.i32(JR.i32(choices) - 1)) * stride))))
        }
        return JR.i32((JR.i64(min + JR.lmul(JR.d2l(((JR.random() * choices))), stride))))
    }
    

    RandomFloat(range) {
        if ((range <= 0)) {
            return 0
        }
        return this.Random(range)
    }
    

    Random_jo2(range) {
        return ((_randomFactory.getAbsoluteNextInt(JR.d2i(((range * 1000))))) / 1000)
    }
    

    RandomFloatInRange(jp1, jp2) {
        if ((jp1 is Num) && (jp2 is Num)) return this.RandomFloatInRange_jo1(jp1, jp2)
        return this.RandomFloatInRange_jo2(jp1, jp2)
    }

    RandomFloatInRange_jo1(min, max) {
        var next = ((max - min))
        var nextF = (next * 1000)
        var nextI = JR.roundf(nextF)
        var random = _randomFactory.getAbsoluteNextInt(nextI)
        var randomF = random
        var result = (min + ((randomF / 1000)))
        return result
    }
    

    RandomFloatInRange_jo2(min, max) {
        var nextF = (((max - min)) * 1000)
        var nextI = JR.roundf(nextF)
        var random = _randomFactory.getAbsoluteNextInt(nextI)
        var randomF = random
        var result = (min + ((randomF / 1000)))
        return result
    }
    

    Variable(jp1) {
        if (((jp1 == null || jp1 is String))) return this.Variable_jo4(jp1)
        if ((jp1 is Num && jp1.isInteger)) return this.Variable_jo1(jp1)
        if ((jp1 is Num)) return this.Variable_jo2(jp1)
        return this.Variable_jo3(jp1)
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
        if ((jp1 is Num && jp1.isInteger)) return this.GlobalVariable_jo3(jp1)
        if ((jp1 is Num && jp1.isInteger)) return this.GlobalVariable_jo4(jp1)
        return this.GlobalVariable_jo2(jp1)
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
    

    GlobalVariableString(jp1) {
        if (((jp1 == null || jp1 is String))) return this.GlobalVariableString_jo3(jp1)
        if ((jp1 is Num)) return this.GlobalVariableString_jo1(jp1)
        return this.GlobalVariableString_jo2(jp1)
    }

    GlobalVariableString_jo1(value) {
        return JR.str(value)
    }
    

    GlobalVariableString_jo2(value) {
        return JR.lstr(value)
    }
    

    GlobalVariableString_jo3(value) {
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
        return JR.lstr(value)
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
        return JR.lstr(value)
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
    

    MouseX(layer, camera) {
        var zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
        var offset = JR.i32(this.MouseX() - JR.idiv(this.SceneWindowWidth(), 2))
        return JR.i32(this.CameraX(layer, camera) + JR.i32(JR.round((offset / zoom))))
    }
    

    MouseY(layer, camera) {
        var zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0)
        var offset = JR.i32(this.MouseY() - JR.idiv(this.SceneWindowHeight(), 2))
        return JR.i32(this.CameraY(layer, camera) + JR.i32(JR.round((offset / zoom))))
    }
    

    CameraCenterX() {
        return this.CameraX("", 0)
    }
    

    CameraCenterY() {
        return this.CameraY("", 0)
    }
    

    CameraCenterX(layer) {
        return this.CameraX(layer, 0)
    }
    

    CameraCenterY(layer) {
        return this.CameraY(layer, 0)
    }
    

    CameraCenterX(layer, camera) {
        return this.CameraX(layer, camera)
    }
    

    CameraCenterY(layer, camera) {
        return this.CameraY(layer, camera)
    }
    

    CameraX() {
        return this.CameraX("", 0)
    }
    

    CameraX(layer, camera) {
        return JR.i32(((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + JR.idiv(this.SceneWindowWidth(), 2))
    }
    

    CameraY(layer, camera) {
        return JR.i32(((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + JR.idiv(this.SceneWindowHeight(), 2))
    }
    

    CameraWidth() {
        return this.CameraWidth("", 0)
    }
    

    CameraHeight() {
        return this.CameraHeight("", 0)
    }
    

    CameraWidth(layer, camera) {
        return this.SceneWindowWidth()
    }
    

    CameraHeight(layer, camera) {
        return this.SceneWindowHeight()
    }
    

    TimerElapsedTime(timeDelayHelper) {
        return JR.ldiv(timeDelayHelper.getElapsed(_globalsGameTickTimeDelayHelper.lastStartTime), 1000)
    }
    

    GetArgumentAsNumber(value) {
        return value
    }
    

    trunc(value) {
        return JR.d2i(value)
    }
    

    floor(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.floor_jo1(jp1)
        if ((jp1 is Num && jp1.isInteger)) return this.floor_jo2(jp1)
        if ((jp1 is Num)) return this.floor_jo3(jp1)
        return this.floor_jo4(jp1)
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
    

    floor_jo4(value) {
        return JR.d2i((value).floor)
    }
    

    mod(jp1, jp2) {
        if ((jp1 is Num && jp1.isInteger) && (jp2 is Num && jp2.isInteger)) return this.mod_jo2(jp1, jp2)
        return this.mod_jo1(jp1, jp2)
    }

    mod_jo1(value, mod) {
        return ((value % mod))
    }
    

    mod_jo2(value, mod) {
        return JR.irem(value, mod)
    }
    

    XFromAngleAndDistance(degrees, distance) {
        return (distance * (((degrees) * Num.pi / 180)).cos)
    }
    

    YFromAngleAndDistance(degrees, distance) {
        return (distance * (((degrees) * Num.pi / 180)).sin)
    }
    

    AngleDifference(first, second) {
        return JR.IEEEremainder((first - second), 360.0)
    }
    

    AngleBetweenPositions(x1, y1, x2, y2) {
        return ((((y2 - y1)).atan((x2 - x1))) * 180 / Num.pi)
    }
    

    clamp(value, minimum, maximum) {
        return (maximum).min((minimum).max(value))
    }
    

    round(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.round_jo1(jp1)
        if ((jp1 is Num && jp1.isInteger)) return this.round_jo2(jp1)
        if ((jp1 is Num)) return this.round_jo3(jp1)
        return this.round_jo4(jp1)
    }

    round_jo1(value) {
        return value
    }
    

    round_jo2(value) {
        return value
    }
    

    round_jo3(value) {
        return JR.round(value)
    }
    

    round_jo4(value) {
        return JR.roundf(value)
    }
    

    abs(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.abs_jo1(jp1)
        if ((jp1 is Num)) return this.abs_jo2(jp1)
        return this.abs_jo3(jp1)
    }

    abs_jo1(value) {
        return JR.i32((value).abs)
    }
    

    abs_jo2(value) {
        return (value).abs
    }
    

    abs_jo3(value) {
        return (value).abs
    }
    

    log2(value) {
        return (value).log
    }
    

    sqrt(value) {
        return (value).sqrt
    }
    

    sin(angle) {
        return (angle).sin
    }
    

    cos(angle) {
        return (angle).cos
    }
    

    min(jp1, jp2) {
        if ((jp1 is Num && jp1.isInteger) && (jp2 is Num && jp2.isInteger)) return this.min_jo2(jp1, jp2)
        return this.min_jo1(jp1, jp2)
    }

    min_jo1(first, second) {
        return JR.dmin(first, second)
    }
    

    max(jp1, jp2) {
        if ((jp1 is Num && jp1.isInteger) && (jp2 is Num && jp2.isInteger)) return this.max_jo2(jp1, jp2)
        return this.max_jo1(jp1, jp2)
    }

    max_jo1(first, second) {
        return JR.dmax(first, second)
    }
    

    min_jo2(min, max) {
        return (min).min(max)
    }
    

    max_jo2(min, max) {
        return (min).max(max)
    }
    

    ceil(value) {
        return JR.d2i((value).ceil)
    }
    

    ToRad(angdeg) {
        return angdeg
    }
    

    Time(field) {
        var now = Date.new()
        var jswitch0 = field
        if (jswitch0 == "timestamp") {
                return now.getTime()
        } else if (jswitch0 == "hour") {
                return now.getHours()
        } else if (jswitch0 == "min") {
                return now.getMinutes()
        } else if (jswitch0 == "sec") {
                return now.getSeconds()
        } else if (jswitch0 == "mday") {
                return now.getDate()
        } else if (jswitch0 == "mon") {
                return now.getMonth()
        } else if (jswitch0 == "year") {
                return now.getYear()
        } else if (jswitch0 == "wday") {
                return now.getDay()
        } else if (jswitch0 == "yday") {
                return JR.ldiv((JR.i64(now.getTime() - Date.new(now.getYear(), 0, 0).getTime())), 86400000)
        } else {
                return 0
        }
    }
    

    TimeFromStart() {
        return JR.ldiv(_globalsGameTickTimeDelayHelper.getTimeFromStart(), 100)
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
    

    StartedTouchCount() {
        return GDSceneGlobals.current().instructions.startedTouches()
    }
    

    StartedTouchId(index) {
        return GDSceneGlobals.current().instructions.startedId(index)
    }
    

    TouchX(touchId) {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true)
    }
    

    TouchY(touchId) {
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false)
    }
    

    TouchX(touchId, name, unknown) {
        return JR.i32(this.TouchX(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name))
    }
    

    TouchY(touchId, name, unknown) {
        return JR.i32(this.TouchY(touchId) + GDSceneGlobals.current().instructions.cameraTop(name))
    }
    

    ToNumber(string) {
        return JR.parseDouble(string)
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
        if ((jp1 is Num && jp1.isInteger)) return this.ToString_jo2(jp1)
        if ((jp1 is Num && jp1.isInteger)) return this.ToString_jo3(jp1)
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
        return JR.lstr(value)
    }
    

    LargeNumberToString(jp1) {
        if ((jp1 is Num && jp1.isInteger)) return this.LargeNumberToString_jo1(jp1)
        return this.LargeNumberToString_jo2(jp1)
    }

    LargeNumberToString_jo1(value) {
        return JR.lstr(value)
    }
    

    LargeNumberToString_jo2(value) {
        return JR.lstr(JR.d2l(value))
    }
    

    ToString_jo4(value) {
        _fStringMaker.delete(0, JR.length(_fStringMaker))
        return JR.objectString(_fStringMaker.appendfloat(value))
    }
    

    ToNotString(value) {
        return value
    }
}

import "../../../../java/util/Date" for Date
import "../../../../org/allbinary/game/canvas/GDSceneGlobals" for GDSceneGlobals
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/game/rand/MyRandomFactory" for MyRandomFactory
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/time/GameTickTimeDelayHelper" for GameTickTimeDelayHelper
import "../../../../java/lang/Integer" for Integer

