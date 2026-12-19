<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *layoutName=Phase1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDSpecialAnimation" for GDSpecialAnimation

//Layout name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation is GDSpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  stringBuilder { _stringBuilder }
  stringBuilder=(value) { _stringBuilder = value }
  gdNodes { _gdNodes }
  gdNodes=(value) { _gdNodes = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  gdGlobalsSpecialAnimation { _gdGlobalsSpecialAnimation }
  gdGlobalsSpecialAnimation=(value) { _gdGlobalsSpecialAnimation = value }
  globals { _globals }
  globals=(value) { _globals = value }
  builder { _builder }
  builder=(value) { _builder = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  clear { _clear }
  clear=(value) { _clear = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() {
    _nullUtil = null
    _arrayUtil = null
    _pointFactory = null
    _rectangleCollisionUtil = null
    _gameTickTimeDelayHelper = null
    _gdNodeStatsFactory = null
    _stringBuilder = null
    _gdNodes = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _gdGlobalsSpecialAnimation = null
    _globals = null
    _builder = null
    _touchMotionGestureFactory = null
    _clear = false
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _stringBuilder = StringMaker.new()
        _gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0)
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        
        
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _clear = false
  }
    

    static getInstance(abCanvas, allBinaryGameLayerManager) {
        var abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new()
        } else {
            var myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
            myInstance.reinitInstances()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        _gdNodeStatsFactory.reset()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        _builder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new()
        _gdNodeStatsFactory.log(_stringBuilder, this)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
    

    processMotionEvents() {
        var motionEventList = _globals.motionEventListOfList[_globals.processingMotionEventListIndex]
        var motionEventSize = motionEventList.size()
        var motionGestureEvent = null
        var motionGestureInput = null
        var pressedAlready = false
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; motionEventSize))) break
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if ((motionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                _globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index
                    break
                }
                _globals.lastMotionGestureInput = motionGestureInput
            }
            _globals.lastPointGDNode.processMotion(motionGestureEvent, _globals.lastMotionGestureInput)
            _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processMotion(motionGestureEvent, _globals.lastMotionGestureInput)
            if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>.processReleased()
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
                if (!((index &lt; motionEventSize))) break
            motionEventList.removeAt(0)
            }
        }
        var scrollingMotionEventList = _globals.scrollingMotionEventListOfList[_globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = false
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; motionEventSize))) break
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if ((motionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                _globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index
                    break
                }
                _globals.lastScrollingMotionGestureInput = motionGestureInput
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
                if (!((index &lt; motionEventSize))) break
            scrollingMotionEventList.removeAt(0)
            }
        }
    }
    

    process() {
        var jerror0 = Fiber.new {
            _gdUtil.globalsGameTickTimeDelayHelper.loop()
            if ((_globals.processingMotionEventListIndex == 0)) {
                _globals.processingMotionEventListIndex = 1
                _globals.inUseMotionEventListIndex = 0
            } else {
                _globals.processingMotionEventListIndex = 0
                _globals.inUseMotionEventListIndex = 1
            }
            if ((_globals.processingScrollingMotionEventListIndex == 0)) {
                _globals.processingScrollingMotionEventListIndex = 1
                _globals.inUseScrollingMotionEventListIndex = 0
            } else {
                _globals.processingScrollingMotionEventListIndex = 0
                _globals.inUseScrollingMotionEventListIndex = 1
            }
            this.processMotionEvents()
            _gdNodes.process()
            _gdGlobalsSpecialAnimation.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>].process()
            var size = 0
            if ((_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                var removeList = BasicArrayListD.new()
                size = _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size()
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    if (_globals.destroyOutsideBehavior.process(_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, index, _globals.graphics)) {
                        removeList.add(_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get(index))
                    }
                    }
                }
                var gdGameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; removeList.size()))) break
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(true)
                    }
                }
                size = _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                var removeList = BasicArrayListD.new()
                size = _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.size()
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    if (_globals.destroyOutsideBehavior.process(_globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, index, _globals.graphics)) {
                        removeList.add(_globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get(index))
                    }
                    }
                }
                var gdGameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; removeList.size()))) break
                    gdGameLayer = removeList.get(index)
                    gdGameLayer.setDestroyed(true)
                    }
                }
                size = _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            _gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = _gameTickTimeDelayHelper.startTime
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
    }
    

    paint(graphics, x, y) {
        var basicColorUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, JR.intValue(BasicColorFactory.getInstance().RED))
        this.textObjectText5(x, y)
        this.textObjectText6(x, y)
        this.textObjectText7(x, y)
        this.textObjectText8(x, y)
    }
    

    textObjectText5(x, y) {
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name13"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name13"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name13"/><xsl:text>X, </xsl:text><xsl:value-of select="$name13"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText6(x, y) {
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name10"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name10"/><xsl:text>X, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText7(x, y) {
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name9"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name9"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name9"/><xsl:text>X, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText8(x, y) {
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name14"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name14"/><xsl:text>X, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle)
        }
    }
    

    open() {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open()
    }
    

    close() {
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        var motionEventListOfList = _globals.motionEventListOfList
        var size = motionEventListOfList.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            var motionEventList = motionEventListOfList[index]
            motionEventList.clear()
            }
        }
        _globals.lastMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
    }
    

    reinitInstances() {
        if (!_clear) {
            return
        }
        _globals.reset()
        var abToGBUtil = ABToGBUtil.getInstance()
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        var size = 0
        var gameLayer = null
        size = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList)
        _builder.build()
        this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS)
        _globals.highscoreSubmissionComplete = false
        _clear = false
    }
    

    reset() {
        _clear = true
        GDFormInputProcessor.getInstance().reset()
        _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList.clear()
        _gdNodes.clear()
    }
    

    getGlobals() {
        return _globals
    }
}

import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layer/form/GDFormInputProcessor" for GDFormInputProcessor
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/color/BasicColorSetUtil" for BasicColorSetUtil
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" for BasicMotionGesturesHandler
import "../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" for MovedMotionGesturesHandler
import "../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" for ScrolledMotionGesturesHandler
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./ABToGBUtil" for ABToGBUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GDGlobalsSpecialAnimation" for GDGlobalsSpecialAnimation
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *layoutName=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDSpecialAnimation" for GDSpecialAnimation

//Layout name=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation is GDSpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  stringBuilder { _stringBuilder }
  stringBuilder=(value) { _stringBuilder = value }
  gdNodes { _gdNodes }
  gdNodes=(value) { _gdNodes = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  gdGlobalsSpecialAnimation { _gdGlobalsSpecialAnimation }
  gdGlobalsSpecialAnimation=(value) { _gdGlobalsSpecialAnimation = value }
  globals { _globals }
  globals=(value) { _globals = value }
  builder { _builder }
  builder=(value) { _builder = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  clear { _clear }
  clear=(value) { _clear = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() {
    _nullUtil = null
    _arrayUtil = null
    _pointFactory = null
    _rectangleCollisionUtil = null
    _gameTickTimeDelayHelper = null
    _gdNodeStatsFactory = null
    _stringBuilder = null
    _gdNodes = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _gdGlobalsSpecialAnimation = null
    _globals = null
    _builder = null
    _touchMotionGestureFactory = null
    _clear = false
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _stringBuilder = StringMaker.new()
        _gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1)
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _gdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation.getInstance()
        
        
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _clear = false
  }
    

    static getInstance(abCanvas, allBinaryGameLayerManager) {
        var abToGBUtil = ABToGBUtil.getInstance()
        abToGBUtil.abCanvas = abCanvas
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.new()
        } else {
            var myInstance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
            myInstance.reinitInstances()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        _gdNodeStatsFactory.reset()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate()
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate()
        _builder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new()
        _gdNodeStatsFactory.log(_stringBuilder, this)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
    

    processMotionEvents() {
        var motionEventList = _globals.motionEventListOfList[_globals.processingMotionEventListIndex]
        var motionEventSize = motionEventList.size()
        var motionGestureEvent = null
        var motionGestureInput = null
        var pressedAlready = false
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; motionEventSize))) break
            motionGestureEvent = motionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if ((motionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                _globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index
                    break
                }
                _globals.lastMotionGestureInput = motionGestureInput
            }
            _globals.lastPointGDNode.processMotion(motionGestureEvent, _globals.lastMotionGestureInput)
            _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processMotion(motionGestureEvent, _globals.lastMotionGestureInput)
            if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>.processReleased()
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
                if (!((index &lt; motionEventSize))) break
            motionEventList.removeAt(0)
            }
        }
        var scrollingMotionEventList = _globals.scrollingMotionEventListOfList[_globals.processingMotionEventListIndex]
        motionEventSize = scrollingMotionEventList.size()
        pressedAlready = false
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; motionEventSize))) break
            motionGestureEvent = scrollingMotionEventList.get(index)
            motionGestureInput = motionGestureEvent.getMotionGesture()
            if ((motionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                _globals.lastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if ((motionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index
                    break
                }
                _globals.lastScrollingMotionGestureInput = motionGestureInput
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
                if (!((index &lt; motionEventSize))) break
            scrollingMotionEventList.removeAt(0)
            }
        }
    }
    

    process() {
        var jerror0 = Fiber.new {
            _gdUtil.globalsGameTickTimeDelayHelper.loop()
            if ((_globals.processingMotionEventListIndex == 0)) {
                _globals.processingMotionEventListIndex = 1
                _globals.inUseMotionEventListIndex = 0
            } else {
                _globals.processingMotionEventListIndex = 0
                _globals.inUseMotionEventListIndex = 1
            }
            if ((_globals.processingScrollingMotionEventListIndex == 0)) {
                _globals.processingScrollingMotionEventListIndex = 1
                _globals.inUseScrollingMotionEventListIndex = 0
            } else {
                _globals.processingScrollingMotionEventListIndex = 0
                _globals.inUseScrollingMotionEventListIndex = 1
            }
            this.processMotionEvents()
            _gdNodes.process()
            _gdGlobalsSpecialAnimation.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>].process()
            var size = 0
            if ((_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            if ((_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.objectArray != _nullUtil.NULL_OBJECT_ARRAY)) {
                size = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.size()
                var gameLayer = null
                if (true) {
                    var index = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index = JR.i32(index + 1)
                        }
                        jfirst = false
                        if (!((index &lt; size))) break
                    gameLayer = (_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(index))
                    gameLayer.process(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    gameLayer.animate(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                    }
                }
            }
            _gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = _gameTickTimeDelayHelper.startTime
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
    }
    

    paint(graphics, x, y) {
        var basicColorUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, JR.intValue(BasicColorFactory.getInstance().RED))
        this.textObjectText1(x, y)
        this.textObjectText2(x, y)
        this.textObjectText4(x, y)
        this.textObjectText5(x, y)
    }
    

    textObjectText1(x, y) {
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name1"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name1"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name1"/><xsl:text>X, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText2(x, y) {
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name3"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name3"/><xsl:text>X, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText4(x, y) {
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name2"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name2"/><xsl:text>X, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle)
        }
    }
    

    textObjectText5(x, y) {
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Size = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.size()
        if ((</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size != 0)) {
            var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.get(0)
            var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer.gdObject
            var </xsl:text><xsl:value-of select="$name4"/><xsl:text>X = (x + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.xP)
            var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y = (y + </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.yP)
            var </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle = Rectangle.new(_pointFactory.createXY(</xsl:text><xsl:value-of select="$name4"/><xsl:text>X, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Y), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Width(_globals.graphics), </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject.Height(_globals.graphics))
            _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.add(</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle)
        }
    }
    

    open() {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(_globals.eventListenerInterfaceLastPoint)
        GDFormInputProcessor.getInstance().open()
    }
    

    close() {
        GDFormInputProcessor.getInstance().close()
        MovedMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler.getInstance().removeListener(_globals.eventListenerInterfaceLastPoint)
        var motionEventListOfList = _globals.motionEventListOfList
        var size = motionEventListOfList.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            var motionEventList = motionEventListOfList[index]
            motionEventList.clear()
            }
        }
        _globals.lastMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
    }
    

    reinitInstances() {
        if (!_clear) {
            return
        }
        _globals.reset()
        var abToGBUtil = ABToGBUtil.getInstance()
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        var size = 0
        var gameLayer = null
        size = _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList)
        size = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            gameLayer = _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList.get(index)
            gameLayer.getDimensionalBehavior().getAnimationBehavior().add(gameLayer)
            gameLayer.gdObject.reset()
            gameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.insert(gameLayer)
            }
        }
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.addAllList(_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList)
        _builder.build()
        this.logUtil.putF("This layout should not be the highscore layout", this, this.commonStrings.PROCESS)
        _globals.highscoreSubmissionComplete = false
        _clear = false
    }
    

    reset() {
        _clear = true
        GDFormInputProcessor.getInstance().reset()
        _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList.clear()
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList.clear()
        _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.clear()
        _gdNodes.clear()
    }
    

    getGlobals() {
        return _globals
    }
}

import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layer/form/GDFormInputProcessor" for GDFormInputProcessor
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/color/BasicColorSetUtil" for BasicColorSetUtil
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" for BasicMotionGesturesHandler
import "../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" for MovedMotionGesturesHandler
import "../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" for ScrolledMotionGesturesHandler
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "./ABToGBUtil" for ABToGBUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GDGlobalsSpecialAnimation" for GDGlobalsSpecialAnimation
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:variable name="name2" select="$scene/objects[3]/name"/>
<xsl:variable name="name3" select="$scene/objects[4]/name"/>
<xsl:variable name="name4" select="$scene/objects[5]/name"/>
<xsl:variable name="name5" select="$scene/objects[6]/name"/>
<xsl:variable name="name6" select="$scene/objects[7]/name"/>
<xsl:variable name="name7" select="$scene/objects[8]/name"/>
<xsl:variable name="name8" select="$scene/objects[9]/name"/>
<xsl:variable name="name9" select="$scene/objects[10]/name"/>
<xsl:variable name="name10" select="$scene/objects[11]/name"/>
<xsl:variable name="name11" select="$scene/objects[12]/name"/>
<xsl:variable name="name12" select="$scene/objects[13]/name"/>
<xsl:variable name="name13" select="$scene/objects[14]/name"/>
<xsl:variable name="name14" select="$scene/objects[15]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
