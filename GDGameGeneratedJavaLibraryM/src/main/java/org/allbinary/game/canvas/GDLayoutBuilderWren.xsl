<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutBuilder name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" }

  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdGlobalsObjectsFactory { _gdGlobalsObjectsFactory }
  gdGlobalsObjectsFactory=(value) { _gdGlobalsObjectsFactory = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() {
    _nullUtil = null
    _arrayUtil = null
    _pointFactory = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _objectStrings = null
    _gdNodeStatsFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdGlobalsObjectsFactory = null
    _gdObjectsFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        _gdObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
  }
    

    createSpecialAnimationImageResources() {
        var jerror0 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        return null
    }
    

    createSpecialAnimationTouchImageResources() {
        var jerror1 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate())
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
        return null
    }
    

    createSpecialAnimationGDResources() {
        var jerror2 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate())
        }.try()
        if (jerror2 != null &amp;&amp; !JR.isMethodReturn(jerror2)) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror2)) return jerror2.value
        return null
    }
    

    createGlobalSpecialAnimationImageResources() {
        var jerror3 = Fiber.new {
            return JR.methodReturn(GDGlobalSpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror3 != null &amp;&amp; !JR.isMethodReturn(jerror3)) {
            var e = JR.caught(jerror3)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GDGlobalSpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror3)) return jerror3.value
        return null
    }
    

    createGlobalsSpecialAnimationGDResources() {
        var jerror4 = Fiber.new {
            return JR.methodReturn(GDGlobalsGDResources.getInstanceOrCreate())
        }.try()
        if (jerror4 != null &amp;&amp; !JR.isMethodReturn(jerror4)) {
            var e = JR.caught(jerror4)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror4)) return jerror4.value
        return null
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat(scale)), this, this.commonStrings.CONSTRUCTOR)
        
        _globals.eventListenerInterfaceLastPoint = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.new()
        _globals.lastPointGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb5non_init_1.new(-14489)
        _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb6non_init_2.new(-19564)
        var externalEventNodes = null
        var externalLayoutNodes = null
        var externalActionNodes = null
        var externalConditionNodes = null
        var externalOtherEventNodes = null
        var externalObjectEventNodes = null
        var actionNodes = null
        var conditionNodes = null
        var otherEventNodes = null
        var objectEventNodes = null
        var nodeArray = _gameGlobals.nodeArray
        var size = nodeArray.count
        var globalImageResources = this.createGlobalSpecialAnimationImageResources()
        var imageResources = this.createSpecialAnimationImageResources()
        var touchImageResources = this.createSpecialAnimationTouchImageResources()
        var globalResources = this.createGlobalsSpecialAnimationGDResources()
        var resources = this.createSpecialAnimationGDResources()
        externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        var jerror6 = Fiber.new {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance().init(imageResources, resources)
        }.try()
        if (jerror6 != null) {
            var e = JR.caught(jerror6)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        this.build()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
    

    build() {
        var jerror7 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
            var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = 1.0
            var tempGameLayerUtil = TempGameLayerUtil.getInstance()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>].process()
            var nodeList19171 = BasicArrayListD.new()
            var nodeList20149 = BasicArrayListD.new()
            var nodeList20263 = BasicArrayListD.new()
            var nodeList20359 = BasicArrayListD.new()
            var nodeList20608 = BasicArrayListD.new()
            var nodeList20882 = BasicArrayListD.new()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>].process()
            if ((_globals.anyKeyProcessorArray[0] == null)) {
                _globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance()
            }
            GameInputProcessorUtil.init(_globals.inputProcessorArray)
            GameInputProcessorUtil.init(_globals.unmappedInputProcessorArray)
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS)
            _gameGlobalsFactory.newCanvas = false
            _globals.eventListenerInterfaceLastPoint.initialized = true
        }.try()
        if (jerror7 != null) {
            var e = JR.caught(jerror7)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS)
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/input/GameInputProcessorUtil" for GameInputProcessorUtil
import "../../../../org/allbinary/game/input/GameInputProcessor" for GameInputProcessor
import "../../../../org/allbinary/game/layout/GDNode" for GDNode
import "../../../../org/allbinary/game/layer/special/TempGameLayerUtil" for TempGameLayerUtil
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" for GDMotionGestureEventListener
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GDGlobalsGDObjectsFactory" for GDGlobalsGDObjectsFactory
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
import "./GDGlobalSpecialAnimationImageResources" for GDGlobalSpecialAnimationImageResources
import "./GDGlobalsGDResources" for GDGlobalsGDResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener is GDMotionGestureEventListener {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" }

  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  globals { _globals }
  globals=(value) { _globals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener() {
    _gameGlobalsFactory = null
    _globals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener() {
                _gameGlobalsFactory = GameGlobalsFactory.getInstance()
                _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
  }

  construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener()
    super()
    initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener()
  }
            

            onMotionGestureEvent(motionGestureEvent) {
                var jerror5 = Fiber.new {
                    if (!this.initialized) {
                        return JR.methodReturn(null)
                    }
                    _gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint()
                    _globals.motionEventListOfList[_globals.inUseMotionEventListIndex].add(motionGestureEvent)
                }.try()
                if (jerror5 != null &amp;&amp; !JR.isMethodReturn(jerror5)) {
                    var e = JR.caught(jerror5)
                    var logUtil = LogUtil.getInstance()
                    var commonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
                }
                if (JR.isMethodReturn(jerror5)) return jerror5.value
            }
            

            onScrolledMotionGestureEvent(motionGestureEvent) {
                _globals.scrollingMotionEventListOfList[_globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
            }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb5non_init_1 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb5non_init_1" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_1() {
    _touchMotionGestureFactory = null
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_1() {
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_1()
            super(jarg0)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_1()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            return true
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb6non_init_2 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x8345eb6non_init_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_2() {
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_2() {
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_2()
            super(jarg0)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni60non_init_2()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            return _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
        }
        

        processReleased() {
            return _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>].processReleased()
        }
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutBuilder name=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" }

  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdGlobalsObjectsFactory { _gdGlobalsObjectsFactory }
  gdGlobalsObjectsFactory=(value) { _gdGlobalsObjectsFactory = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() {
    _nullUtil = null
    _arrayUtil = null
    _pointFactory = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _objectStrings = null
    _gdNodeStatsFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdGlobalsObjectsFactory = null
    _gdObjectsFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance()
        _gdObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
  }
    

    createSpecialAnimationImageResources() {
        var jerror0 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror0 != null &amp;&amp; !JR.isMethodReturn(jerror0)) {
            var e = JR.caught(jerror0)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror0)) return jerror0.value
        return null
    }
    

    createSpecialAnimationTouchImageResources() {
        var jerror1 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate())
        }.try()
        if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
            var e = JR.caught(jerror1)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror1)) return jerror1.value
        return null
    }
    

    createSpecialAnimationGDResources() {
        var jerror2 = Fiber.new {
            return JR.methodReturn(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate())
        }.try()
        if (jerror2 != null &amp;&amp; !JR.isMethodReturn(jerror2)) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror2)) return jerror2.value
        return null
    }
    

    createGlobalSpecialAnimationImageResources() {
        var jerror3 = Fiber.new {
            return JR.methodReturn(GDGlobalSpecialAnimationImageResources.getInstanceOrCreate())
        }.try()
        if (jerror3 != null &amp;&amp; !JR.isMethodReturn(jerror3)) {
            var e = JR.caught(jerror3)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + "GDGlobalSpecialAnimationImageResources", this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror3)) return jerror3.value
        return null
    }
    

    createGlobalsSpecialAnimationGDResources() {
        var jerror4 = Fiber.new {
            return JR.methodReturn(GDGlobalsGDResources.getInstanceOrCreate())
        }.try()
        if (jerror4 != null &amp;&amp; !JR.isMethodReturn(jerror4)) {
            var e = JR.caught(jerror4)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        if (JR.isMethodReturn(jerror4)) return jerror4.value
        return null
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        this.logUtil.putF(JR.objectString(StringMaker.new().append(this.commonStrings.START).append(":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: ").appendfloat(scale)), this, this.commonStrings.CONSTRUCTOR)
        
        _globals.eventListenerInterfaceLastPoint = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.new()
        _globals.lastPointGDNode = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b55non_init_1.new(-21310)
        _globals.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b56non_init_2.new(-22392)
        var externalEventNodes = null
        var externalLayoutNodes = null
        var externalActionNodes = null
        var externalConditionNodes = null
        var externalOtherEventNodes = null
        var externalObjectEventNodes = null
        var actionNodes = null
        var conditionNodes = null
        var otherEventNodes = null
        var objectEventNodes = null
        var nodeArray = _gameGlobals.nodeArray
        var size = nodeArray.count
        var globalImageResources = this.createGlobalSpecialAnimationImageResources()
        var imageResources = this.createSpecialAnimationImageResources()
        var touchImageResources = this.createSpecialAnimationTouchImageResources()
        var globalResources = this.createGlobalsSpecialAnimationGDResources()
        var resources = this.createSpecialAnimationGDResources()
        externalEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance()
        externalLayoutNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance()
        externalActionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance()
        externalConditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance()
        externalOtherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance()
        externalObjectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance()
        actionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance()
        conditionNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance()
        otherEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance()
        objectEventNodes = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance()
        var jerror6 = Fiber.new {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance().init(imageResources, resources)
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance().init(imageResources, resources)
        }.try()
        if (jerror6 != null) {
            var e = JR.caught(jerror6)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
        this.build()
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
    

    build() {
        var jerror7 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS)
            var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            var tempGameLayerUtil = TempGameLayerUtil.getInstance()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>].process()
            if ((_globals.anyKeyProcessorArray[0] == null)) {
                _globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance()
            }
            GameInputProcessorUtil.init(_globals.inputProcessorArray)
            GameInputProcessorUtil.init(_globals.unmappedInputProcessorArray)
            this.logUtil.putF("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS)
            _gameGlobalsFactory.newCanvas = false
            _globals.eventListenerInterfaceLastPoint.initialized = true
        }.try()
        if (jerror7 != null) {
            var e = JR.caught(jerror7)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.PROCESS)
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/input/GameInputProcessorUtil" for GameInputProcessorUtil
import "../../../../org/allbinary/game/input/GameInputProcessor" for GameInputProcessor
import "../../../../org/allbinary/game/layout/GDNode" for GDNode
import "../../../../org/allbinary/game/layer/special/TempGameLayerUtil" for TempGameLayerUtil
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" for GDMotionGestureEventListener
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GDGlobalsGDObjectsFactory" for GDGlobalsGDObjectsFactory
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
import "./GDGlobalSpecialAnimationImageResources" for GDGlobalSpecialAnimationImageResources
import "./GDGlobalsGDResources" for GDGlobalsGDResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener is GDMotionGestureEventListener {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" }

  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  globals { _globals }
  globals=(value) { _globals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener() {
    _gameGlobalsFactory = null
    _globals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener() {
                _gameGlobalsFactory = GameGlobalsFactory.getInstance()
                _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
  }

  construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener()
    super()
    initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_MouseBaseMoti62ntListener()
  }
            

            onMotionGestureEvent(motionGestureEvent) {
                var jerror5 = Fiber.new {
                    if (!this.initialized) {
                        return JR.methodReturn(null)
                    }
                    _gameGlobalsFactory.point = motionGestureEvent.getCurrentPoint()
                    _globals.motionEventListOfList[_globals.inUseMotionEventListIndex].add(motionGestureEvent)
                }.try()
                if (jerror5 != null &amp;&amp; !JR.isMethodReturn(jerror5)) {
                    var e = JR.caught(jerror5)
                    var logUtil = LogUtil.getInstance()
                    var commonStrings = CommonStrings.getInstance()
                    logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
                }
                if (JR.isMethodReturn(jerror5)) return jerror5.value
            }
            

            onScrolledMotionGestureEvent(motionGestureEvent) {
                _globals.scrollingMotionEventListOfList[_globals.inUseScrollingMotionEventListIndex].add(motionGestureEvent)
            }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b55non_init_1 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b55non_init_1" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_1() {
    _touchMotionGestureFactory = null
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_1() {
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_1()
            super(jarg0)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_1()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            return true
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b56non_init_2 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni65x70031b56non_init_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_2() {
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_2() {
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_2()
            super(jarg0)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAni61non_init_2()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            return _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
        }
        

        processReleased() {
            return _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>].processReleased()
        }
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
