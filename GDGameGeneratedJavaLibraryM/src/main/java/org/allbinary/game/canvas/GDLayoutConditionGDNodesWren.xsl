<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutCondition name=Phase1
class GD0SpecialAnimationConditionGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes" }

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
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  touchScreenFactory { _touchScreenFactory }
  touchScreenFactory=(value) { _touchScreenFactory = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdNodes { _gdNodes }
  gdNodes=(value) { _gdNodes = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes() {
    _nullUtil = null
    _arrayUtil = null
    _stringUtil = null
    _EMPTY_STRING = null
    _touchScreenFactory = null
    _touchMotionGestureFactory = null
    _rectangleCollisionUtil = null
    _smallIntegerSingletonFactory = null
    _groupLayerManagerListener = null
    _gameGlobalsFactory = null
    _gdNodes = null
    _objectStrings = null
    _gdNodeStatsFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _touchScreenFactory = TouchScreenFactory.getInstance()
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0)
        _objectStrings = GDObjectStrings.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        _imageResources = GD0SpecialAnimationImageResources.getInstance()
        _resources = GD0SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD0SpecialAnimationConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0SpecialAnimationConditionGDNodes.instance = GD0SpecialAnimationConditionGDNodes.new()
        }
        return GD0SpecialAnimationConditionGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD0SpecialAnimationConditionGDNodes()
        var jerror0 = Fiber.new {
            _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
            var scale = GD0LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = 1.0
            var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a5non_init_1.new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a6non_init_2.new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a7non_init_3.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a8non_init_4.new(</xsl:text><xsl:value-of select="$id3"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a9non_init_5.new(</xsl:text><xsl:value-of select="$id4"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089aanon_init_6.new(</xsl:text><xsl:value-of select="$id5"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089abnon_init_7.new(</xsl:text><xsl:value-of select="$id6"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089acnon_init_8.new(</xsl:text><xsl:value-of select="$id7"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089adnon_init_9.new(</xsl:text><xsl:value-of select="$id8"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2bon_init_10.new(</xsl:text><xsl:value-of select="$id9"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2con_init_11.new(</xsl:text><xsl:value-of select="$id10"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2don_init_12.new(</xsl:text><xsl:value-of select="$id11"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2eon_init_13.new(</xsl:text><xsl:value-of select="$id12"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2fon_init_14.new(</xsl:text><xsl:value-of select="$id13"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab30on_init_15.new(</xsl:text><xsl:value-of select="$id14"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab31on_init_16.new(</xsl:text><xsl:value-of select="$id15"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab32on_init_17.new(</xsl:text><xsl:value-of select="$id16"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab33on_init_18.new(</xsl:text><xsl:value-of select="$id17"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab34on_init_19.new(</xsl:text><xsl:value-of select="$id18"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4aon_init_20.new(</xsl:text><xsl:value-of select="$id19"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4bon_init_21.new(</xsl:text><xsl:value-of select="$id20"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4con_init_22.new(</xsl:text><xsl:value-of select="$id21"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4don_init_23.new(</xsl:text><xsl:value-of select="$id22"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4eon_init_24.new(</xsl:text><xsl:value-of select="$id23"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4fon_init_25.new(</xsl:text><xsl:value-of select="$id24"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab50on_init_26.new(</xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            _gdNodes.runnableList.add(_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>])
            var NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab51on_init_27.new(</xsl:text><xsl:value-of select="$id26"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab52on_init_28.new(</xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            _gdNodes.runnableList.add(_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>])
            var NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab53on_init_29.new(</xsl:text><xsl:value-of select="$id28"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab69on_init_30.new(</xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            _gdNodes.runnableList.add(_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>])
            var NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6aon_init_31.new(</xsl:text><xsl:value-of select="$id30"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6bon_init_32.new(</xsl:text><xsl:value-of select="$id31"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6con_init_33.new(</xsl:text><xsl:value-of select="$id32"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6don_init_34.new(</xsl:text><xsl:value-of select="$id33"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6eon_init_35.new(</xsl:text><xsl:value-of select="$id34"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6fon_init_36.new(</xsl:text><xsl:value-of select="$id35"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab70on_init_37.new(</xsl:text><xsl:value-of select="$id36"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab71on_init_38.new(</xsl:text><xsl:value-of select="$id37"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab72on_init_39.new(</xsl:text><xsl:value-of select="$id38"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab88on_init_40.new(</xsl:text><xsl:value-of select="$id39"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab89on_init_41.new(</xsl:text><xsl:value-of select="$id40"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8aon_init_42.new(</xsl:text><xsl:value-of select="$id41"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8bon_init_43.new(</xsl:text><xsl:value-of select="$id42"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8con_init_44.new(</xsl:text><xsl:value-of select="$id43"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8don_init_45.new(</xsl:text><xsl:value-of select="$id44"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8eon_init_46.new(</xsl:text><xsl:value-of select="$id45"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8fon_init_47.new(</xsl:text><xsl:value-of select="$id46"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab90on_init_48.new(</xsl:text><xsl:value-of select="$id47"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab91on_init_49.new(</xsl:text><xsl:value-of select="$id48"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba7on_init_50.new(</xsl:text><xsl:value-of select="$id49"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba8on_init_51.new(</xsl:text><xsl:value-of select="$id50"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            _logUtil.putF(_commonStrings.END, this, _commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../javax/microedition/lcdui/Canvas" for Canvas
import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/input/GDRGameInputProcessor" for GDRGameInputProcessor
import "../../../../org/allbinary/game/input/GameInputProcessor" for GameInputProcessor
import "../../../../org/allbinary/game/input/InputFactory" for InputFactory
import "../../../../org/allbinary/game/layout/GDNode" for GDNode
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/input/motion/button/TouchScreenFactory" for TouchScreenFactory
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/thread/NullRunnable" for NullRunnable
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/thread/ABRunnable" for ABRunnable
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../java/lang/Runnable" for Runnable
import "./GDGameGlobals" for GDGameGlobals
import "./GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals
import "./GD0GDObjectsFactory" for GD0GDObjectsFactory
import "./GD0SpecialAnimationImageResources" for GD0SpecialAnimationImageResources
import "./GD0SpecialAnimationGDResources" for GD0SpecialAnimationGDResources
import "./GD0LayoutUtil" for GD0LayoutUtil

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a5non_init_1 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a5non_init_1" }

  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1() {
    _gameGlobalsFactory = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1() {
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1()
            _gameGlobalsFactory = GameGlobalsFactory.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
        }
        

        process() {
            super.processStats()
            if (_gameGlobalsFactory.newCanvas) {
                _logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, this, _commonStrings.PROCESS)
                return true
            }
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror1 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
                var e = JR.caught(jerror1)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror1)) return jerror1.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a6non_init_2 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a6non_init_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_2() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_2() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_2()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_2()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.invader1Count &lt; 9)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror2 = Fiber.new {
                if ((_globals.invader1Count &lt; 9)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror2 != null &amp;&amp; !JR.isMethodReturn(jerror2)) {
                var e = JR.caught(jerror2)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror2)) return jerror2.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a7non_init_3 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a7non_init_3" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_3() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_3() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_3()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_3()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.invader1Count &lt; 9)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror3 = Fiber.new {
                if ((_globals.invader1Count &lt; 9)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror3 != null &amp;&amp; !JR.isMethodReturn(jerror3)) {
                var e = JR.caught(jerror3)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror3)) return jerror3.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a8non_init_4 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a8non_init_4" }

  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_4() {
    _gameTickTimeDelayHelper = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_4() {
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_4()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_4()
            _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
        }
        

        process() {
            super.processStats()
            var result = false
            if ((_gameGlobals.controlsTimeoutTime == -1)) {
                result = true
            } else {
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index) {
            super.processIndexStats(index)
            return this.process()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror4 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror4 != null &amp;&amp; !JR.isMethodReturn(jerror4)) {
                var e = JR.caught(jerror4)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror4)) return jerror4.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a9non_init_5 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089a9non_init_5" }

  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_5() {
    _gameTickTimeDelayHelper = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_5() {
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_5()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_5()
            _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
        }
        

        process() {
            super.processStats()
            var result = false
            if ((_gameGlobals.controlsTimeoutTime &lt; (_gameTickTimeDelayHelper.startTime - 3000))) {
                result = true
            } else {
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index) {
            super.processIndexStats(index)
            return this.process()
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror5 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror5 != null &amp;&amp; !JR.isMethodReturn(jerror5)) {
                var e = JR.caught(jerror5)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror5)) return jerror5.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089aanon_init_6 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089aanon_init_6" }

  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  resources { _resources }
  resources=(value) { _resources = value }
  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> }
  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text>=(value) { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_6() {
    _gameTickTimeDelayHelper = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _resources = null
    _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_6() {
            
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_6()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_6()
            _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _resources = GD0SpecialAnimationGDResources.getInstance()
            _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable="
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
        }
        

        process() {
            super.processStats()
            _globals.InvaderTimerTimeDelayHelper.delay = JR.i32((((1000 * _gdUtil.Variable(_globals.delayNominator)) / _gdUtil.GlobalVariable(_gameGlobals.defaultDenominator))))
            if (_globals.InvaderTimerTimeDelayHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
                return true
            } else {
                return false
            }
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror6 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror6 != null &amp;&amp; !JR.isMethodReturn(jerror6)) {
                var e = JR.caught(jerror6)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror6)) return jerror6.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089abnon_init_7 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089abnon_init_7" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_7() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_7() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_7()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_7()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
        }
        

        process() {
            super.processStats()
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].process()) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].process()) {
                result = false
            }
            if (result) {
                this.processSub()
            }
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
            }
            return result
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (result) {
                this.processArraySub(gameLayerArray)
            }
            return result
        }
        

        processSub() {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        }
        

        processMotionSub(motionGestureEvent, lastMotionGestureInput) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        }
        

        processArraySub(gameLayerArray) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processGD(_gameGlobals.tempGameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>].processGD(gameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>].processEnd()
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089acnon_init_8 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089acnon_init_8" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_8() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_8() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_8()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_8()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror7 = Fiber.new {
                var Invader1GDGameLayer = gameLayerArray[4]
                var Invader1 = Invader1GDGameLayer.gdObject
                if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror7 != null &amp;&amp; !JR.isMethodReturn(jerror7)) {
                var e = JR.caught(jerror7)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror7)) return jerror7.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089adnon_init_9 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S83x1fc089adnon_init_9" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_9() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_9() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_9()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_9()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror8 = Fiber.new {
                var Invader1GDGameLayer = gameLayerArray[4]
                var Invader1 = Invader1GDGameLayer.gdObject
                if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror8 != null &amp;&amp; !JR.isMethodReturn(jerror8)) {
                var e = JR.caught(jerror8)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror8)) return jerror8.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2bon_init_10 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2bon_init_10" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_10() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_10() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_10()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_10()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
        }
        

        process() {
            super.processStats()
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].process()) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].process()) {
                result = false
            }
            if (result) {
                this.processSub()
            }
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
            }
            return result
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (result) {
                this.processArraySub(gameLayerArray)
            }
            return result
        }
        

        processSub() {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        }
        

        processMotionSub(motionGestureEvent, lastMotionGestureInput) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        }
        

        processArraySub(gameLayerArray) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processGD(_gameGlobals.tempGameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>].processGD(gameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>].processEnd()
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2con_init_11 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2con_init_11" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_11() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_11() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_11()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_11()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror9 = Fiber.new {
                var Invader2GDGameLayer = gameLayerArray[5]
                var Invader2 = Invader2GDGameLayer.gdObject
                if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror9 != null &amp;&amp; !JR.isMethodReturn(jerror9)) {
                var e = JR.caught(jerror9)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror9)) return jerror9.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2don_init_12 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2don_init_12" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_12() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_12() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_12()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_12()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror10 = Fiber.new {
                var Invader2GDGameLayer = gameLayerArray[5]
                var Invader2 = Invader2GDGameLayer.gdObject
                if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror10 != null &amp;&amp; !JR.isMethodReturn(jerror10)) {
                var e = JR.caught(jerror10)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror10)) return jerror10.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2eon_init_13 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2eon_init_13" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_13() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_13() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_13()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_13()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters="
        }
        

        process() {
            super.processStats()
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].process()) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].process()) {
                result = false
            }
            if (result) {
                this.processSub()
            }
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                result = false
            }
            if (result) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
            }
            return result
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var result = true
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (!_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>].processGD(gameLayerArray)) {
                result = false
            }
            if (result) {
                this.processArraySub(gameLayerArray)
            }
            return result
        }
        

        processSub() {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        }
        

        processMotionSub(motionGestureEvent, lastMotionGestureInput) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processCreate()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        }
        

        processArraySub(gameLayerArray) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processGD(_gameGlobals.tempGameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>].processGD(gameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>].processGD(gameLayerArray)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>].processEnd()
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2fon_init_14 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab2fon_init_14" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_14() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_14() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_14()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_14()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror11 = Fiber.new {
                var Invader3GDGameLayer = gameLayerArray[6]
                var Invader3 = Invader3GDGameLayer.gdObject
                if ((_globals.bombCount &lt; _gdUtil.Variable(_globals.BOMB_MAX))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror11 != null &amp;&amp; !JR.isMethodReturn(jerror11)) {
                var e = JR.caught(jerror11)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror11)) return jerror11.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab30on_init_15 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab30on_init_15" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_15() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_15() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_15()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_15()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
        }
        

        process() {
            super.processStats()
            if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror12 = Fiber.new {
                var Invader3GDGameLayer = gameLayerArray[6]
                var Invader3 = Invader3GDGameLayer.gdObject
                if ((_globals.randomValue &lt; _gdUtil.Variable(_globals.bombFrequency))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror12 != null &amp;&amp; !JR.isMethodReturn(jerror12)) {
                var e = JR.caught(jerror12)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror12)) return jerror12.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab31on_init_16 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab31on_init_16" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_16() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_16() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_16()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_16()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,"
        }
        

        process() {
            super.processStats()
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror13 = Fiber.new {
                var EnemyGDGameLayer = gameLayerArray[0]
                var Enemy = EnemyGDGameLayer.gdObject
                if ((EnemyGDGameLayer.getXP() &lt; 60)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror13 != null &amp;&amp; !JR.isMethodReturn(jerror13)) {
                var e = JR.caught(jerror13)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror13)) return jerror13.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab32on_init_17 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab32on_init_17" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_17() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_17() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_17()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_17()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.delayNominator &gt; 0.1)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror14 = Fiber.new {
                var EnemyGDGameLayer = gameLayerArray[0]
                var Enemy = EnemyGDGameLayer.gdObject
                if ((_globals.delayNominator &gt; 0.1)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror14 != null &amp;&amp; !JR.isMethodReturn(jerror14)) {
                var e = JR.caught(jerror14)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror14)) return jerror14.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab33on_init_18 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab33on_init_18" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_18() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_18() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_18()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_18()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
        }
        

        process() {
            super.processStats()
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror15 = Fiber.new {
                var EnemyGDGameLayer = gameLayerArray[0]
                var Enemy = EnemyGDGameLayer.gdObject
                if ((EnemyGDGameLayer.getXP() &gt; _gdUtil.SceneWindowWidth())) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror15 != null &amp;&amp; !JR.isMethodReturn(jerror15)) {
                var e = JR.caught(jerror15)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror15)) return jerror15.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab34on_init_19 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab34on_init_19" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_19() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_19() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_19()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_19()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var EnemySize2 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex2 = JR.i32(EnemyIndex2 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex2 &lt; EnemySize2))) break
                var gdGameLayerList2 = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex2))
                var gdGameLayerList = _globals.BaseGDGameLayerList
                var index2 = 0
                while ((index2 &lt; gdGameLayerList2.size())) {
                    var initialSize2 = gdGameLayerList2.size()
                    var gameLayer2 = gdGameLayerList2.get(index2)
                    var index = 0
                    while ((index &lt; gdGameLayerList.size())) {
                        var initialSize = gdGameLayerList.size()
                        var gameLayer = gdGameLayerList.get(index)
                        if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed()) {
                                _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                                return result
                            }
                            _gameGlobals.tempGameLayerArray[0] = gameLayer2
                            _gameGlobals.tempGameLayerArray[1] = gameLayer
                            _gameGlobals.tempGameLayerArray[0] = gameLayer2
                            _gameGlobals.tempGameLayerArray[44] = gameLayer
                            result = true
                        }
                        if ((initialSize &gt; gdGameLayerList.size())) {
                            index = JR.i32(index - 1)
                        }
                        index = JR.i32(index + 1)
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size())) {
                        index2 = JR.i32(index2 - 1)
                    }
                    index2 = JR.i32(index2 + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var EnemySize2 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex2 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex2 = JR.i32(EnemyIndex2 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex2 &lt; EnemySize2))) break
                var gdGameLayerList2 = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex2))
                var gdGameLayerList = _globals.BaseGDGameLayerList
                var gameLayer2 = gdGameLayerList2.get(index3)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[44] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror16 = Fiber.new {
                var BaseGDGameLayerList = _globals.BaseGDGameLayerList
                if ((BaseGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BaseGDGameLayer25 = BaseGDGameLayerList.get(0)
                var Base25 = BaseGDGameLayer25.gdObject
                var sizeG = _globals.EnemyGDGameLayerListOfList.size()
                if (true) {
                    var indexG = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            indexG = JR.i32(indexG + 1)
                        }
                        jfirst = false
                        if (!((indexG &lt; sizeG))) break
                    var EnemyGDGameLayerList = _globals.EnemyGDGameLayerListOfList.get(indexG)
                    if ((EnemyGDGameLayerList.size() == 0)) {
                        return JR.methodReturn(false)
                    }
                    var EnemyGDGameLayer = EnemyGDGameLayerList.get(0)
                    var Enemy = EnemyGDGameLayer.gdObject
                    if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, EnemyGDGameLayer)) {
                        if (BaseGDGameLayer25.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return JR.methodReturn(result)
                        }
                        gameLayerArray[0] = EnemyGDGameLayer
                        gameLayerArray[44] = BaseGDGameLayer25
                        result = true
                    }
                    }
                }
            }.try()
            if (jerror16 != null &amp;&amp; !JR.isMethodReturn(jerror16)) {
                var e = JR.caught(jerror16)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror16)) return jerror16.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4aon_init_20 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4aon_init_20" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_20() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_20() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_20()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_20()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.enemyCount &lt; 3)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror17 = Fiber.new {
                if ((_globals.enemyCount &lt; 3)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror17 != null &amp;&amp; !JR.isMethodReturn(jerror17)) {
                var e = JR.caught(jerror17)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror17)) return jerror17.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4bon_init_21 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4bon_init_21" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_21() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_21() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_21()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_21()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.enemyCount &lt; 7)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror18 = Fiber.new {
                if ((_globals.enemyCount &lt; 7)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror18 != null &amp;&amp; !JR.isMethodReturn(jerror18)) {
                var e = JR.caught(jerror18)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror18)) return jerror18.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4con_init_22 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4con_init_22" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_22() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_22() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_22()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_22()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.enemyCount &lt; 12)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror19 = Fiber.new {
                if ((_globals.enemyCount &lt; 12)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror19 != null &amp;&amp; !JR.isMethodReturn(jerror19)) {
                var e = JR.caught(jerror19)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror19)) return jerror19.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4don_init_23 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4don_init_23" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_23() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_23() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_23()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_23()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.enemyCount &lt; 18)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror20 = Fiber.new {
                if ((_globals.enemyCount &lt; 18)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror20 != null &amp;&amp; !JR.isMethodReturn(jerror20)) {
                var e = JR.caught(jerror20)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror20)) return jerror20.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4eon_init_24 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4eon_init_24" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_24() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_24() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_24()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_24()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: "
        }
        

        process() {
            super.processStats()
            if ((_globals.enemyCount &lt; 23)) {
                super.processStatsE()
                return true
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror21 = Fiber.new {
                if ((_globals.enemyCount &lt; 23)) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror21 != null &amp;&amp; !JR.isMethodReturn(jerror21)) {
                var e = JR.caught(jerror21)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror21)) return jerror21.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4fon_init_25 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab4fon_init_25" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = value }
  released { _released }
  released=(value) { _released = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_25() {
    _touchMotionGestureFactory = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = null
    _released = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_25() {
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_25()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_25()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,"
            _released = true
        }
        

        process() {
            super.processStats()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].process()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].process()
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            if ((motionGestureEvent.getMotionGesture() == _touchMotionGestureFactory.RELEASED)) {
                _released = true
                return false
            }
            if ((motionGestureEvent.getMotionGesture() == _touchMotionGestureFactory.PRESSED)) {
                _released = false
            }
            if (_released) {
                return false
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        }
        

        processReleased() {
            this.processReleasedStats()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>].processReleased()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>].processReleased()
            return true
        }
        

        processGD(gameLayerArray) {
            var jerror22 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror22 != null &amp;&amp; !JR.isMethodReturn(jerror22)) {
                var e = JR.caught(jerror22)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror22)) return jerror22.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab50on_init_26 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab50on_init_26" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = value }
  runnable { _runnable }
  runnable=(value) { _runnable = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_26() {
    _touchMotionGestureFactory = null
    _rectangleCollisionUtil = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = null
    _runnable = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_26() {
            
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_26()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_26()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,"
            _runnable = GD0SpecialAnimationConditionGDNodes_GD0S145x481d28adnon_init_1.new()
        }
        

        process() {
            super.processStats()
            this.currentRunnable = _runnable
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var size = _globals.LeftGDGameLayerList.size()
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
                gameLayer = _globals.LeftGDGameLayerList.get(index)
                var point = motionGestureEvent.getCurrentPoint()
                if (_rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY())) {
                    if ((lastMotionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                        return this.process()
                    } else if ((lastMotionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                        this.processReleased()
                    }
                } else {
                    this.processReleased()
                }
                }
            }
            return false
        }
        

        processReleased() {
            super.processReleasedStats()
            if ((this.currentRunnable != NullRunnable.getInstance())) {
                this.currentRunnable = NullRunnable.getInstance()
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].processReleased()
            } else {
            }
            return true
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror23 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror23 != null &amp;&amp; !JR.isMethodReturn(jerror23)) {
                var e = JR.caught(jerror23)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror23)) return jerror23.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S145x481d28adnon_init_1 is ABRunnable {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S145x481d28adnon_init_1" }

  globals { _globals }
  globals=(value) { _globals = value }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1() {
    _globals = null
    _logUtil = null
    _commonStrings = null
    _gdNodeStatsFactory = null
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1() {
                
                
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _logUtil = LogUtil.getInstance()
                _commonStrings = CommonStrings.getInstance()
                _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
            }
            

            run() {
                var jerror24 = Fiber.new {
                    _gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
                    _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>].process()
                    _gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
                }.try()
                if (jerror24 != null) {
                    var e = JR.caught(jerror24)
                    _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + "Runnable", this, _commonStrings.RUN, e)
                }
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab51on_init_27 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab51on_init_27" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_27() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_27() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_27()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_27()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
        }
        

        process() {
            super.processStats()
            var size = _globals.ShipGDGameLayerList.size()
            var ShipGDGameLayer = null
            var Ship = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                ShipGDGameLayer = _globals.ShipGDGameLayerList.get(index)
                Ship = ShipGDGameLayer.gdObject
                if ((ShipGDGameLayer.getXP() &gt; 50)) {
                    return true
                }
                }
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror25 = Fiber.new {
                if (true) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
            }.try()
            if (jerror25 != null) {
                var e = JR.caught(jerror25)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab52on_init_28 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab52on_init_28" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = value }
  runnable { _runnable }
  runnable=(value) { _runnable = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_28() {
    _touchMotionGestureFactory = null
    _rectangleCollisionUtil = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = null
    _runnable = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_28() {
            
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_28()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_28()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,"
            _runnable = GD0SpecialAnimationConditionGDNodes_GD0S145x4da014ednon_init_1.new()
        }
        

        process() {
            super.processStats()
            this.currentRunnable = _runnable
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var size = _globals.RightGDGameLayerList.size()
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
                gameLayer = _globals.RightGDGameLayerList.get(index)
                var point = motionGestureEvent.getCurrentPoint()
                if (_rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY())) {
                    if ((lastMotionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                        return this.process()
                    } else if ((lastMotionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                        this.processReleased()
                    }
                } else {
                    this.processReleased()
                }
                }
            }
            return false
        }
        

        processReleased() {
            super.processReleasedStats()
            if ((this.currentRunnable != NullRunnable.getInstance())) {
                this.currentRunnable = NullRunnable.getInstance()
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].processReleased()
            } else {
            }
            return true
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror26 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror26 != null &amp;&amp; !JR.isMethodReturn(jerror26)) {
                var e = JR.caught(jerror26)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror26)) return jerror26.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S145x4da014ednon_init_1 is ABRunnable {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S145x4da014ednon_init_1" }

  globals { _globals }
  globals=(value) { _globals = value }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1() {
    _globals = null
    _logUtil = null
    _commonStrings = null
    _gdNodeStatsFactory = null
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1() {
                
                
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62non_init_1()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _logUtil = LogUtil.getInstance()
                _commonStrings = CommonStrings.getInstance()
                _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
            }
            

            run() {
                var jerror27 = Fiber.new {
                    _gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
                    _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>].process()
                    _gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
                }.try()
                if (jerror27 != null) {
                    var e = JR.caught(jerror27)
                    _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + "Runnable", this, _commonStrings.RUN, e)
                }
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab53on_init_29 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab53on_init_29" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_29() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_29() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_29()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_29()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
        }
        

        process() {
            super.processStats()
            var size = _globals.ShipGDGameLayerList.size()
            var ShipGDGameLayer = null
            var Ship = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                ShipGDGameLayer = _globals.ShipGDGameLayerList.get(index)
                Ship = ShipGDGameLayer.gdObject
                if ((ShipGDGameLayer.getXP() &lt; _gdUtil.SceneWindowWidth())) {
                    return true
                }
                }
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror28 = Fiber.new {
                if (true) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
            }.try()
            if (jerror28 != null) {
                var e = JR.caught(jerror28)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab69on_init_30 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab69on_init_30" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = value }
  runnable { _runnable }
  runnable=(value) { _runnable = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_30() {
    _touchMotionGestureFactory = null
    _rectangleCollisionUtil = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = null
    _runnable = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_30() {
            
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_30()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_30()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,"
            _runnable = GD0SpecialAnimationConditionGDNodes_GD0S145xd01b1cdnon_init_1.new()
        }
        

        process() {
            super.processStats()
            this.currentRunnable = _runnable
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            var size = _globals.FireGDGameLayerList.size()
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
                gameLayer = _globals.FireGDGameLayerList.get(index)
                var point = motionGestureEvent.getCurrentPoint()
                if (_rectangleCollisionUtil.isInside(gameLayer.getXP(), (gameLayer.getYP() - 2), gameLayer.getX2(), (gameLayer.getY2() + 2), point.getX(), point.getY())) {
                    if ((lastMotionGestureInput == _touchMotionGestureFactory.PRESSED)) {
                        return this.process()
                    } else if ((lastMotionGestureInput == _touchMotionGestureFactory.RELEASED)) {
                        this.processReleased()
                    }
                } else {
                    this.processReleased()
                }
                }
            }
            return false
        }
        

        processReleased() {
            super.processReleasedStats()
            if ((this.currentRunnable != NullRunnable.getInstance())) {
                this.currentRunnable = NullRunnable.getInstance()
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].processReleased()
            } else {
            }
            return true
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror29 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror29 != null &amp;&amp; !JR.isMethodReturn(jerror29)) {
                var e = JR.caught(jerror29)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror29)) return jerror29.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S145xd01b1cdnon_init_1 is ABRunnable {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S145xd01b1cdnon_init_1" }

  globals { _globals }
  globals=(value) { _globals = value }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1() {
    _globals = null
    _logUtil = null
    _commonStrings = null
    _gdNodeStatsFactory = null
    _gdUtil = null
    _gameGlobals = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1() {
                
                
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S61non_init_1()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _logUtil = LogUtil.getInstance()
                _commonStrings = CommonStrings.getInstance()
                _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
            }
            

            run() {
                var jerror30 = Fiber.new {
                    _gdNodeStatsFactory.push(0, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
                    _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>].process()
                    _gdNodeStatsFactory.push(1, </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
                }.try()
                if (jerror30 != null) {
                    var e = JR.caught(jerror30)
                    _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + "Runnable", this, _commonStrings.RUN, e)
                }
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6aon_init_31 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6aon_init_31" }

  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_31() {
    _groupLayerManagerListener = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_31() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_31()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_31()
            _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
        }
        

        process() {
            super.processStats()
            var result = this.processC()
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror31 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror31 != null &amp;&amp; !JR.isMethodReturn(jerror31)) {
                var e = JR.caught(jerror31)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror31)) return jerror31.value
            return true
        }
        

        processC() {
            var size = _groupLayerManagerListener.getGroupSize(_globals.BulletGroupInterface)
            if ((size &lt; 1)) {
                return true
            } else {
                return false
            }
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6bon_init_32 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6bon_init_32" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_32() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_32() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_32()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_32()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
        }
        

        process() {
            super.processStats()
            _logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>, this, _commonStrings.PROCESS)
            _globals.inputProcessorArray[Canvas.LEFT] = GD0SpecialAnimationConditionGDNodes_GD0S148x450f9136_process_1.new()
            var size = InputFactory.getInstance().MAX
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((index != Canvas.LEFT)) {
                    _globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes_GD0S148x450f9137_process_2.new()
                }
                }
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = GDNode.new(</xsl:text><xsl:value-of select="$id31"/><xsl:text>)
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror32 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror32 != null &amp;&amp; !JR.isMethodReturn(jerror32)) {
                var e = JR.caught(jerror32)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror32)) return jerror32.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x450f9136_process_1 is GDRGameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x450f9136_process_1" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1() {
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].process()
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>].processReleased()
                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x450f9137_process_2 is GameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x450f9137_process_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2() {
    _gdUtil = null
    _gameGlobals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2() {
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            process(allbinaryLayerManager, keyAsInteger) {
            }
            

            processReleased(allbinaryLayerManager, keyAsInteger) {
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6con_init_33 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6con_init_33" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_33() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_33() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_33()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_33()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,"
        }
        

        process() {
            super.processStats()
            var size = _globals.ShipGDGameLayerList.size()
            var ShipGDGameLayer = null
            var Ship = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                ShipGDGameLayer = _globals.ShipGDGameLayerList.get(index)
                Ship = ShipGDGameLayer.gdObject
                if ((ShipGDGameLayer.getXP() &gt; 50)) {
                    return true
                }
                }
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror33 = Fiber.new {
                if (true) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
            }.try()
            if (jerror33 != null) {
                var e = JR.caught(jerror33)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6don_init_34 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6don_init_34" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_34() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_34() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_34()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_34()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
        }
        

        process() {
            super.processStats()
            _logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>, this, _commonStrings.PROCESS)
            _globals.inputProcessorArray[Canvas.RIGHT] = GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf6_process_1.new()
            var size = InputFactory.getInstance().MAX
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((index != Canvas.RIGHT)) {
                    _globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf7_process_2.new()
                }
                }
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = GDNode.new(</xsl:text><xsl:value-of select="$id33"/><xsl:text>)
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror34 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror34 != null &amp;&amp; !JR.isMethodReturn(jerror34)) {
                var e = JR.caught(jerror34)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror34)) return jerror34.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf6_process_1 is GDRGameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf6_process_1" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1() {
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_1()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].process()
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>].processReleased()
                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf7_process_2 is GameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x23b23cf7_process_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2() {
    _gdUtil = null
    _gameGlobals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2() {
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S62_process_2()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            process(allbinaryLayerManager, keyAsInteger) {
            }
            

            processReleased(allbinaryLayerManager, keyAsInteger) {
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6eon_init_35 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6eon_init_35" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_35() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_35() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_35()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_35()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
        }
        

        process() {
            super.processStats()
            var size = _globals.ShipGDGameLayerList.size()
            var ShipGDGameLayer = null
            var Ship = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                ShipGDGameLayer = _globals.ShipGDGameLayerList.get(index)
                Ship = ShipGDGameLayer.gdObject
                if ((ShipGDGameLayer.getXP() &lt; (_gdUtil.SceneWindowWidth() - 50))) {
                    return true
                }
                }
            }
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror35 = Fiber.new {
                if (true) {
                    Fiber.abort(JR.exception("RuntimeException", ""))
                }
            }.try()
            if (jerror35 != null) {
                var e = JR.caught(jerror35)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6fon_init_36 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab6fon_init_36" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_36() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_36() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_36()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_36()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
        }
        

        process() {
            super.processStats()
            _logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>, this, _commonStrings.PROCESS)
            _globals.inputProcessorArray[Canvas.KEY_NUM0] = GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b6_process_1.new()
            var size = InputFactory.getInstance().MAX
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((index != Canvas.KEY_NUM0)) {
                    _globals.unmappedInputProcessorArray[index] = GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b7_process_2.new()
                }
                }
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = GDNode.new(</xsl:text><xsl:value-of select="$id35"/><xsl:text>)
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror36 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror36 != null &amp;&amp; !JR.isMethodReturn(jerror36)) {
                var e = JR.caught(jerror36)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror36)) return jerror36.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b6_process_1 is GDRGameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b6_process_1" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61_process_1() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61_process_1() {
                
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61_process_1()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S61_process_1()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _globals = GD0SpecialAnimationGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
                this.releasedGameInputProcessor.processEvent(allbinaryLayerManager, gameKeyEvent)
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].process()
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>].processReleased()
                this.releasedGameInputProcessor.processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b7_process_2 is GameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S148x254e8b7_process_2" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  hasPressed { _hasPressed }
  hasPressed=(value) { _hasPressed = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61_process_2() {
    _gdUtil = null
    _gameGlobals = null
    _hasPressed = false
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61_process_2() {
                
                
                
  }
            
            construct new() {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61_process_2()
                super()
                initFields_GD0SpecialAnimationConditionGDNodes_GD0S61_process_2()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _hasPressed = false
            }
            

            processEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            processReleasedEvent(allbinaryLayerManager, gameKeyEvent) {
            }
            

            process(allbinaryLayerManager, keyAsInteger) {
            }
            

            processReleased(allbinaryLayerManager, keyAsInteger) {
            }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab70on_init_37 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab70on_init_37" }

  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_37() {
    _groupLayerManagerListener = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_37() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_37()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_37()
            _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,"
        }
        

        process() {
            super.processStats()
            var result = this.processC()
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror37 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror37 != null &amp;&amp; !JR.isMethodReturn(jerror37)) {
                var e = JR.caught(jerror37)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror37)) return jerror37.value
            return true
        }
        

        processC() {
            var size = _groupLayerManagerListener.getGroupSize(_globals.BulletGroupInterface)
            if ((size &lt; 1)) {
                return true
            } else {
                return false
            }
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab71on_init_38 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab71on_init_38" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_38() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_38() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_38()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_38()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var EnemySize3 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex3 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex3 = JR.i32(EnemyIndex3 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex3 &lt; EnemySize3))) break
                var gdGameLayerList = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                var index2 = 0
                while ((index2 &lt; gdGameLayerList2.size())) {
                    var initialSize2 = gdGameLayerList2.size()
                    var gameLayer2 = gdGameLayerList2.get(index2)
                    var index = 0
                    while ((index &lt; gdGameLayerList.size())) {
                        var initialSize = gdGameLayerList.size()
                        var gameLayer = gdGameLayerList.get(index)
                        if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed()) {
                                _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                                return result
                            }
                            _gameGlobals.tempGameLayerArray[0] = gameLayer2
                            _gameGlobals.tempGameLayerArray[1] = gameLayer
                            _gameGlobals.tempGameLayerArray[9] = gameLayer2
                            _gameGlobals.tempGameLayerArray[25] = gameLayer
                            result = true
                        }
                        if ((initialSize &gt; gdGameLayerList.size())) {
                            index = JR.i32(index - 1)
                        }
                        index = JR.i32(index + 1)
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size())) {
                        index2 = JR.i32(index2 - 1)
                    }
                    index2 = JR.i32(index2 + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var EnemySize3 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex3 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex3 = JR.i32(EnemyIndex3 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex3 &lt; EnemySize3))) break
                var gdGameLayerList = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                var gameLayer2 = gdGameLayerList2.get(index3)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[9] = gameLayer2
                        _gameGlobals.tempGameLayerArray[25] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror38 = Fiber.new {
                var BulletGDGameLayerList = _globals.BulletGDGameLayerList
                if ((BulletGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BulletGDGameLayer = BulletGDGameLayerList.get(0)
                var Bullet = BulletGDGameLayer.gdObject
                var sizeG25 = _globals.EnemyGDGameLayerListOfList.size()
                if (true) {
                    var indexG25 = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            indexG25 = JR.i32(indexG25 + 1)
                        }
                        jfirst = false
                        if (!((indexG25 &lt; sizeG25))) break
                    var EnemyGDGameLayerList25 = _globals.EnemyGDGameLayerListOfList.get(indexG25)
                    if ((EnemyGDGameLayerList25.size() == 0)) {
                        return JR.methodReturn(false)
                    }
                    var EnemyGDGameLayer25 = EnemyGDGameLayerList25.get(0)
                    var Enemy25 = EnemyGDGameLayer25.gdObject
                    if (EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, BulletGDGameLayer)) {
                        if (EnemyGDGameLayer25.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return JR.methodReturn(result)
                        }
                        gameLayerArray[9] = BulletGDGameLayer
                        gameLayerArray[25] = EnemyGDGameLayer25
                        result = true
                    }
                    }
                }
            }.try()
            if (jerror38 != null &amp;&amp; !JR.isMethodReturn(jerror38)) {
                var e = JR.caught(jerror38)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror38)) return jerror38.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab72on_init_39 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab72on_init_39" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_39() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_39() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_39()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_39()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var gdGameLayerList = _globals.BombGDGameLayerList
            var index2 = 0
            while ((index2 &lt; gdGameLayerList2.size())) {
                var initialSize2 = gdGameLayerList2.size()
                var gameLayer2 = gdGameLayerList2.get(index2)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[9] = gameLayer2
                        _gameGlobals.tempGameLayerArray[41] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                if ((initialSize2 &gt; gdGameLayerList2.size())) {
                    index2 = JR.i32(index2 - 1)
                }
                index2 = JR.i32(index2 + 1)
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var gdGameLayerList = _globals.BombGDGameLayerList
            var gameLayer2 = gdGameLayerList2.get(index3)
            var index = 0
            while ((index &lt; gdGameLayerList.size())) {
                var initialSize = gdGameLayerList.size()
                var gameLayer = gdGameLayerList.get(index)
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return result
                    }
                    _gameGlobals.tempGameLayerArray[0] = gameLayer2
                    _gameGlobals.tempGameLayerArray[1] = gameLayer
                    _gameGlobals.tempGameLayerArray[9] = gameLayer2
                    _gameGlobals.tempGameLayerArray[41] = gameLayer
                    result = true
                }
                if ((initialSize &gt; gdGameLayerList.size())) {
                    index = JR.i32(index - 1)
                }
                index = JR.i32(index + 1)
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror39 = Fiber.new {
                var BulletGDGameLayerList = _globals.BulletGDGameLayerList
                if ((BulletGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BulletGDGameLayer = BulletGDGameLayerList.get(0)
                var Bullet = BulletGDGameLayer.gdObject
                var BombGDGameLayerList = _globals.BombGDGameLayerList
                if ((BombGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BombGDGameLayer25 = BombGDGameLayerList.get(0)
                var Bomb25 = BombGDGameLayer25.gdObject
                if (BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, BulletGDGameLayer)) {
                    if (BombGDGameLayer25.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return JR.methodReturn(result)
                    }
                    gameLayerArray[9] = BulletGDGameLayer
                    gameLayerArray[41] = BombGDGameLayer25
                    result = true
                }
            }.try()
            if (jerror39 != null &amp;&amp; !JR.isMethodReturn(jerror39)) {
                var e = JR.caught(jerror39)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror39)) return jerror39.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab88on_init_40 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab88on_init_40" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_40() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_40() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_40()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_40()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var gdGameLayerList = _globals.BaseGDGameLayerList
            var index2 = 0
            while ((index2 &lt; gdGameLayerList2.size())) {
                var initialSize2 = gdGameLayerList2.size()
                var gameLayer2 = gdGameLayerList2.get(index2)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[9] = gameLayer2
                        _gameGlobals.tempGameLayerArray[44] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                if ((initialSize2 &gt; gdGameLayerList2.size())) {
                    index2 = JR.i32(index2 - 1)
                }
                index2 = JR.i32(index2 + 1)
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BulletGDGameLayerList
            var gdGameLayerList = _globals.BaseGDGameLayerList
            var gameLayer2 = gdGameLayerList2.get(index3)
            var index = 0
            while ((index &lt; gdGameLayerList.size())) {
                var initialSize = gdGameLayerList.size()
                var gameLayer = gdGameLayerList.get(index)
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return result
                    }
                    _gameGlobals.tempGameLayerArray[0] = gameLayer2
                    _gameGlobals.tempGameLayerArray[1] = gameLayer
                    _gameGlobals.tempGameLayerArray[9] = gameLayer2
                    _gameGlobals.tempGameLayerArray[44] = gameLayer
                    result = true
                }
                if ((initialSize &gt; gdGameLayerList.size())) {
                    index = JR.i32(index - 1)
                }
                index = JR.i32(index + 1)
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror40 = Fiber.new {
                var BulletGDGameLayerList = _globals.BulletGDGameLayerList
                if ((BulletGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BulletGDGameLayer = BulletGDGameLayerList.get(0)
                var Bullet = BulletGDGameLayer.gdObject
                var BaseGDGameLayerList = _globals.BaseGDGameLayerList
                if ((BaseGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BaseGDGameLayer25 = BaseGDGameLayerList.get(0)
                var Base25 = BaseGDGameLayer25.gdObject
                if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BulletGDGameLayer)) {
                    if (BaseGDGameLayer25.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return JR.methodReturn(result)
                    }
                    gameLayerArray[9] = BulletGDGameLayer
                    gameLayerArray[44] = BaseGDGameLayer25
                    result = true
                }
            }.try()
            if (jerror40 != null &amp;&amp; !JR.isMethodReturn(jerror40)) {
                var e = JR.caught(jerror40)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror40)) return jerror40.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab89on_init_41 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab89on_init_41" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_41() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_41() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_41()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_41()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
        }
        

        process() {
            super.processStats()
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror41 = Fiber.new {
                var BulletGDGameLayer = gameLayerArray[9]
                var Bullet = BulletGDGameLayer.gdObject
                if ((BulletGDGameLayer.getYP() &lt; -Bullet.Height(null))) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror41 != null &amp;&amp; !JR.isMethodReturn(jerror41)) {
                var e = JR.caught(jerror41)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror41)) return jerror41.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8aon_init_42 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8aon_init_42" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_42() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_42() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_42()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_42()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
        }
        

        process() {
            super.processStats()
            super.processStatsE()
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror42 = Fiber.new {
                var BombGDGameLayer = gameLayerArray[16]
                var Bomb = BombGDGameLayer.gdObject
                if ((BombGDGameLayer.getYP() &gt; _gdUtil.SceneWindowHeight())) {
                    return JR.methodReturn(true)
                }
            }.try()
            if (jerror42 != null &amp;&amp; !JR.isMethodReturn(jerror42)) {
                var e = JR.caught(jerror42)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror42)) return jerror42.value
            return false
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8bon_init_43 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8bon_init_43" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_43() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_43() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_43()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_43()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BombGDGameLayerList
            var gdGameLayerList = _globals.BaseGDGameLayerList
            var index2 = 0
            while ((index2 &lt; gdGameLayerList2.size())) {
                var initialSize2 = gdGameLayerList2.size()
                var gameLayer2 = gdGameLayerList2.get(index2)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[16] = gameLayer2
                        _gameGlobals.tempGameLayerArray[44] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                if ((initialSize2 &gt; gdGameLayerList2.size())) {
                    index2 = JR.i32(index2 - 1)
                }
                index2 = JR.i32(index2 + 1)
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.BombGDGameLayerList
            var gdGameLayerList = _globals.BaseGDGameLayerList
            var gameLayer2 = gdGameLayerList2.get(index3)
            var index = 0
            while ((index &lt; gdGameLayerList.size())) {
                var initialSize = gdGameLayerList.size()
                var gameLayer = gdGameLayerList.get(index)
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return result
                    }
                    _gameGlobals.tempGameLayerArray[0] = gameLayer2
                    _gameGlobals.tempGameLayerArray[1] = gameLayer
                    _gameGlobals.tempGameLayerArray[16] = gameLayer2
                    _gameGlobals.tempGameLayerArray[44] = gameLayer
                    result = true
                }
                if ((initialSize &gt; gdGameLayerList.size())) {
                    index = JR.i32(index - 1)
                }
                index = JR.i32(index + 1)
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror43 = Fiber.new {
                var BombGDGameLayerList = _globals.BombGDGameLayerList
                if ((BombGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BombGDGameLayer = BombGDGameLayerList.get(0)
                var Bomb = BombGDGameLayer.gdObject
                var BaseGDGameLayerList = _globals.BaseGDGameLayerList
                if ((BaseGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BaseGDGameLayer25 = BaseGDGameLayerList.get(0)
                var Base25 = BaseGDGameLayer25.gdObject
                if (BaseGDGameLayer25.getCollidableInferface().isCollision(BaseGDGameLayer25, BombGDGameLayer)) {
                    if (BaseGDGameLayer25.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return JR.methodReturn(result)
                    }
                    gameLayerArray[16] = BombGDGameLayer
                    gameLayerArray[44] = BaseGDGameLayer25
                    result = true
                }
            }.try()
            if (jerror43 != null &amp;&amp; !JR.isMethodReturn(jerror43)) {
                var e = JR.caught(jerror43)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror43)) return jerror43.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8con_init_44 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8con_init_44" }

  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  resources { _resources }
  resources=(value) { _resources = value }
  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> }
  EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text>=(value) { _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_44() {
    _gameTickTimeDelayHelper = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _resources = null
    _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_44() {
            
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_44()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_44()
            _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _resources = GD0SpecialAnimationGDResources.getInstance()
            _EVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> = "Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable="
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,"
        }
        

        process() {
            super.processStats()
            _globals.UFOTimerTimeDelayHelper.delay = (JR.i32(1000 * 15))
            if (_globals.UFOTimerTimeDelayHelper.isTime(_gameTickTimeDelayHelper.startTime)) {
                return true
            } else {
                return false
            }
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror44 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror44 != null &amp;&amp; !JR.isMethodReturn(jerror44)) {
                var e = JR.caught(jerror44)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror44)) return jerror44.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8don_init_45 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8don_init_45" }

  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_45() {
    _groupLayerManagerListener = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_45() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_45()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_45()
            _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,"
        }
        

        process() {
            super.processStats()
            var result = this.processC()
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror45 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror45 != null &amp;&amp; !JR.isMethodReturn(jerror45)) {
                var e = JR.caught(jerror45)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror45)) return jerror45.value
            return true
        }
        

        processC() {
            var size = _groupLayerManagerListener.getGroupSize(_globals.UFOGroupInterface)
            if ((size &lt; 1)) {
                return true
            } else {
                return false
            }
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8eon_init_46 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8eon_init_46" }

  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_46() {
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_46() {
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_46()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_46()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,"
        }
        

        process() {
            super.processStats()
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror46 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror46 != null &amp;&amp; !JR.isMethodReturn(jerror46)) {
                var e = JR.caught(jerror46)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror46)) return jerror46.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8fon_init_47 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab8fon_init_47" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_47() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_47() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_47()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_47()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.UFOGDGameLayerList
            var gdGameLayerList = _globals.BulletGDGameLayerList
            var index2 = 0
            while ((index2 &lt; gdGameLayerList2.size())) {
                var initialSize2 = gdGameLayerList2.size()
                var gameLayer2 = gdGameLayerList2.get(index2)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[15] = gameLayer2
                        _gameGlobals.tempGameLayerArray[34] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                if ((initialSize2 &gt; gdGameLayerList2.size())) {
                    index2 = JR.i32(index2 - 1)
                }
                index2 = JR.i32(index2 + 1)
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.UFOGDGameLayerList
            var gdGameLayerList = _globals.BulletGDGameLayerList
            var gameLayer2 = gdGameLayerList2.get(index3)
            var index = 0
            while ((index &lt; gdGameLayerList.size())) {
                var initialSize = gdGameLayerList.size()
                var gameLayer = gdGameLayerList.get(index)
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return result
                    }
                    _gameGlobals.tempGameLayerArray[0] = gameLayer2
                    _gameGlobals.tempGameLayerArray[1] = gameLayer
                    _gameGlobals.tempGameLayerArray[15] = gameLayer2
                    _gameGlobals.tempGameLayerArray[34] = gameLayer
                    result = true
                }
                if ((initialSize &gt; gdGameLayerList.size())) {
                    index = JR.i32(index - 1)
                }
                index = JR.i32(index + 1)
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror47 = Fiber.new {
                var BulletGDGameLayerList = _globals.BulletGDGameLayerList
                if ((BulletGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BulletGDGameLayer25 = BulletGDGameLayerList.get(0)
                var Bullet25 = BulletGDGameLayer25.gdObject
                var UFOGDGameLayerList = _globals.UFOGDGameLayerList
                if ((UFOGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var UFOGDGameLayer = UFOGDGameLayerList.get(0)
                var UFO = UFOGDGameLayer.gdObject
                if (BulletGDGameLayer25.getCollidableInferface().isCollision(BulletGDGameLayer25, UFOGDGameLayer)) {
                    if (BulletGDGameLayer25.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return JR.methodReturn(result)
                    }
                    gameLayerArray[15] = UFOGDGameLayer
                    gameLayerArray[34] = BulletGDGameLayer25
                    result = true
                }
            }.try()
            if (jerror47 != null &amp;&amp; !JR.isMethodReturn(jerror47)) {
                var e = JR.caught(jerror47)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror47)) return jerror47.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab90on_init_48 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab90on_init_48" }

  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_48() {
    _groupLayerManagerListener = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_48() {
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_48()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_48()
            _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,"
        }
        

        process() {
            super.processStats()
            var result = this.processC()
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror48 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror48 != null &amp;&amp; !JR.isMethodReturn(jerror48)) {
                var e = JR.caught(jerror48)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror48)) return jerror48.value
            return true
        }
        

        processC() {
            var size = _groupLayerManagerListener.getGroupSize(_globals.EnemyGroupInterface)
            if ((size == 0)) {
                return true
            } else {
                return false
            }
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab91on_init_49 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850ab91on_init_49" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_49() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_49() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_49()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_49()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters="
        }
        

        process() {
            super.processStats()
            var result = false
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].process()) {
                result = true
            }
            if (result) {
                this.processSub()
                return result
            }
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].process()) {
                result = true
            }
            if (result) {
                this.processSub()
                return result
            }
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                return true
            }
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
                this.processMotionSub(motionGestureEvent, lastMotionGestureInput)
                return true
            }
            return false
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>].processGD(gameLayerArray)) {
                this.processArraySub(gameLayerArray)
                return true
            }
            if (_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>].processGD(gameLayerArray)) {
                this.processArraySub(gameLayerArray)
                return true
            }
            return false
        }
        

        processSub() {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].process()
        }
        

        processMotionSub(motionGestureEvent, lastMotionGestureInput) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
        }
        

        processArraySub(gameLayerArray) {
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>].processGD(gameLayerArray)
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba7on_init_50 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba7on_init_50" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_50() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_50() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_50()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_50()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.ShipGDGameLayerList
            var EnemySize3 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex3 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex3 = JR.i32(EnemyIndex3 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex3 &lt; EnemySize3))) break
                var gdGameLayerList = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                var index2 = 0
                while ((index2 &lt; gdGameLayerList2.size())) {
                    var initialSize2 = gdGameLayerList2.size()
                    var gameLayer2 = gdGameLayerList2.get(index2)
                    var index = 0
                    while ((index &lt; gdGameLayerList.size())) {
                        var initialSize = gdGameLayerList.size()
                        var gameLayer = gdGameLayerList.get(index)
                        if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                            if (gameLayer2.isDestroyed()) {
                                _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                                return result
                            }
                            _gameGlobals.tempGameLayerArray[0] = gameLayer2
                            _gameGlobals.tempGameLayerArray[1] = gameLayer
                            _gameGlobals.tempGameLayerArray[7] = gameLayer2
                            _gameGlobals.tempGameLayerArray[25] = gameLayer
                            result = true
                        }
                        if ((initialSize &gt; gdGameLayerList.size())) {
                            index = JR.i32(index - 1)
                        }
                        index = JR.i32(index + 1)
                    }
                    if ((initialSize2 &gt; gdGameLayerList2.size())) {
                        index2 = JR.i32(index2 - 1)
                    }
                    index2 = JR.i32(index2 + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.ShipGDGameLayerList
            var EnemySize3 = _globals.EnemyGDGameLayerListOfList.size()
            if (true) {
                var EnemyIndex3 = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        EnemyIndex3 = JR.i32(EnemyIndex3 + 1)
                    }
                    jfirst = false
                    if (!((EnemyIndex3 &lt; EnemySize3))) break
                var gdGameLayerList = (_globals.EnemyGDGameLayerListOfList.get(EnemyIndex3))
                var gameLayer2 = gdGameLayerList2.get(index3)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[7] = gameLayer2
                        _gameGlobals.tempGameLayerArray[25] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                }
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror49 = Fiber.new {
                var ShipGDGameLayerList = _globals.ShipGDGameLayerList
                if ((ShipGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var ShipGDGameLayer = ShipGDGameLayerList.get(0)
                var Ship = ShipGDGameLayer.gdObject
                var sizeG25 = _globals.EnemyGDGameLayerListOfList.size()
                if (true) {
                    var indexG25 = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            indexG25 = JR.i32(indexG25 + 1)
                        }
                        jfirst = false
                        if (!((indexG25 &lt; sizeG25))) break
                    var EnemyGDGameLayerList25 = _globals.EnemyGDGameLayerListOfList.get(indexG25)
                    if ((EnemyGDGameLayerList25.size() == 0)) {
                        return JR.methodReturn(false)
                    }
                    var EnemyGDGameLayer25 = EnemyGDGameLayerList25.get(0)
                    var Enemy25 = EnemyGDGameLayer25.gdObject
                    if (EnemyGDGameLayer25.getCollidableInferface().isCollision(EnemyGDGameLayer25, ShipGDGameLayer)) {
                        if (EnemyGDGameLayer25.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return JR.methodReturn(result)
                        }
                        gameLayerArray[7] = ShipGDGameLayer
                        gameLayerArray[25] = EnemyGDGameLayer25
                        result = true
                    }
                    }
                }
            }.try()
            if (jerror49 != null &amp;&amp; !JR.isMethodReturn(jerror49)) {
                var e = JR.caught(jerror49)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror49)) return jerror49.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba8on_init_51 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes_GD0S84x5850aba8on_init_51" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = value }

  initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_51() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = null
  }
  initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_51() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_51()
            super(jarg0)
            initFields_GD0SpecialAnimationConditionGDNodes_GD0S61on_init_51()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD0SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,"
        }
        

        process() {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.ShipGDGameLayerList
            var gdGameLayerList = _globals.BombGDGameLayerList
            var index2 = 0
            while ((index2 &lt; gdGameLayerList2.size())) {
                var initialSize2 = gdGameLayerList2.size()
                var gameLayer2 = gdGameLayerList2.get(index2)
                var index = 0
                while ((index &lt; gdGameLayerList.size())) {
                    var initialSize = gdGameLayerList.size()
                    var gameLayer = gdGameLayerList.get(index)
                    if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                        if (gameLayer2.isDestroyed()) {
                            _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                            return result
                        }
                        _gameGlobals.tempGameLayerArray[0] = gameLayer2
                        _gameGlobals.tempGameLayerArray[1] = gameLayer
                        _gameGlobals.tempGameLayerArray[7] = gameLayer2
                        _gameGlobals.tempGameLayerArray[41] = gameLayer
                        result = true
                    }
                    if ((initialSize &gt; gdGameLayerList.size())) {
                        index = JR.i32(index - 1)
                    }
                    index = JR.i32(index + 1)
                }
                if ((initialSize2 &gt; gdGameLayerList2.size())) {
                    index2 = JR.i32(index2 - 1)
                }
                index2 = JR.i32(index2 + 1)
            }
            super.processStatsE()
            return result
        }
        

        processIndex(index3) {
            super.processStats()
            var result = false
            var gdGameLayerList2 = _globals.ShipGDGameLayerList
            var gdGameLayerList = _globals.BombGDGameLayerList
            var gameLayer2 = gdGameLayerList2.get(index3)
            var index = 0
            while ((index &lt; gdGameLayerList.size())) {
                var initialSize = gdGameLayerList.size()
                var gameLayer = gdGameLayerList.get(index)
                if (gameLayer2.getCollidableInferface().isCollision(gameLayer2, gameLayer)) {
                    if (gameLayer2.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + " Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return result
                    }
                    _gameGlobals.tempGameLayerArray[0] = gameLayer2
                    _gameGlobals.tempGameLayerArray[1] = gameLayer
                    _gameGlobals.tempGameLayerArray[7] = gameLayer2
                    _gameGlobals.tempGameLayerArray[41] = gameLayer
                    result = true
                }
                if ((initialSize &gt; gdGameLayerList.size())) {
                    index = JR.i32(index - 1)
                }
                index = JR.i32(index + 1)
            }
            super.processStatsE()
            return result
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            var result = false
            var jerror50 = Fiber.new {
                var ShipGDGameLayerList = _globals.ShipGDGameLayerList
                if ((ShipGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var ShipGDGameLayer = ShipGDGameLayerList.get(0)
                var Ship = ShipGDGameLayer.gdObject
                var BombGDGameLayerList = _globals.BombGDGameLayerList
                if ((BombGDGameLayerList.size() == 0)) {
                    return JR.methodReturn(false)
                }
                var BombGDGameLayer25 = BombGDGameLayerList.get(0)
                var Bomb25 = BombGDGameLayer25.gdObject
                if (BombGDGameLayer25.getCollidableInferface().isCollision(BombGDGameLayer25, ShipGDGameLayer)) {
                    if (BombGDGameLayer25.isDestroyed()) {
                        _logUtil.putF(JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) + " GD Collision not allowed is already destroyed", this, _commonStrings.PROCESS)
                        return JR.methodReturn(result)
                    }
                    gameLayerArray[7] = ShipGDGameLayer
                    gameLayerArray[41] = BombGDGameLayer25
                    result = true
                }
            }.try()
            if (jerror50 != null &amp;&amp; !JR.isMethodReturn(jerror50)) {
                var e = JR.caught(jerror50)
                _logUtil.put(JR.str(_commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>), this, _commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror50)) return jerror50.value
            return result
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutCondition name=Title
class GD1SpecialAnimationConditionGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes" }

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
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  touchScreenFactory { _touchScreenFactory }
  touchScreenFactory=(value) { _touchScreenFactory = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  groupLayerManagerListener { _groupLayerManagerListener }
  groupLayerManagerListener=(value) { _groupLayerManagerListener = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdNodes { _gdNodes }
  gdNodes=(value) { _gdNodes = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }

  initZeroes_GD1SpecialAnimationConditionGDNodes() {
    _nullUtil = null
    _arrayUtil = null
    _stringUtil = null
    _EMPTY_STRING = null
    _touchScreenFactory = null
    _touchMotionGestureFactory = null
    _rectangleCollisionUtil = null
    _smallIntegerSingletonFactory = null
    _groupLayerManagerListener = null
    _gameGlobalsFactory = null
    _gdNodes = null
    _objectStrings = null
    _gdNodeStatsFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD1SpecialAnimationConditionGDNodes() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _touchScreenFactory = TouchScreenFactory.getInstance()
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _groupLayerManagerListener = GroupLayerManagerListener.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1)
        _objectStrings = GDObjectStrings.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        _imageResources = GD1SpecialAnimationImageResources.getInstance()
        _resources = GD1SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD1SpecialAnimationConditionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1SpecialAnimationConditionGDNodes.instance = GD1SpecialAnimationConditionGDNodes.new()
        }
        return GD1SpecialAnimationConditionGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD1SpecialAnimationConditionGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD1SpecialAnimationConditionGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var scale = GD1LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            var NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa227non_init_1.new(</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa228non_init_2.new(</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            var NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa229non_init_3.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/input/GDRGameInputProcessor" for GDRGameInputProcessor
import "../../../../org/allbinary/game/layout/GDNode" for GDNode
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" for GroupLayerManagerListener
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/input/motion/button/TouchScreenFactory" for TouchScreenFactory
import "../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals
import "./GD1GDObjectsFactory" for GD1GDObjectsFactory
import "./GD1SpecialAnimationImageResources" for GD1SpecialAnimationImageResources
import "./GD1SpecialAnimationGDResources" for GD1SpecialAnimationGDResources
import "./GD1LayoutUtil" for GD1LayoutUtil

class GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa227non_init_1 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa227non_init_1" }

  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = value }

  initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_1() {
    _gameGlobalsFactory = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = null
  }
  initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_1() {
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_1()
            super(jarg0)
            initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_1()
            _gameGlobalsFactory = GameGlobalsFactory.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,"
        }
        

        process() {
            super.processStats()
            if (_gameGlobalsFactory.newCanvas) {
                this.logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>, this, this.commonStrings.PROCESS)
                return true
            }
            return false
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror1 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror1 != null &amp;&amp; !JR.isMethodReturn(jerror1)) {
                var e = JR.caught(jerror1)
                this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>), this, this.commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror1)) return jerror1.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa228non_init_2 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa228non_init_2" }

  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = value }
  released { _released }
  released=(value) { _released = value }

  initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_2() {
    _touchMotionGestureFactory = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = null
    _released = false
  }
  initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_2() {
            
            
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_2()
            super(jarg0)
            initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_2()
            _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD1SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,"
            _released = true
        }
        

        process() {
            super.processStats()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].process()
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            if ((motionGestureEvent.getMotionGesture() == _touchMotionGestureFactory.RELEASED)) {
                _released = true
                return false
            }
            if ((motionGestureEvent.getMotionGesture() == _touchMotionGestureFactory.PRESSED)) {
                _released = false
            }
            if (_released) {
                return false
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)
            return true
        }
        

        processReleased() {
            this.processReleasedStats()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>].processReleased()
            return true
        }
        

        processGD(gameLayerArray) {
            var jerror2 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror2 != null &amp;&amp; !JR.isMethodReturn(jerror2)) {
                var e = JR.caught(jerror2)
                this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>), this, this.commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror2)) return jerror2.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa229non_init_3 is GDNode {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_GD1S83x1adaa229non_init_3" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> }
  CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>=(value) { _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = value }

  initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_3() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = null
  }
  initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_3() {
            
            
            
            
  }
        
        construct new(jarg0) {
    initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_3()
            super(jarg0)
            initFields_GD1SpecialAnimationConditionGDNodes_GD1S61non_init_3()
            _gdUtil = GDUtil.getInstance()
            _gameGlobals = GDGameGlobals.getInstance()
            _globals = GD1SpecialAnimationGlobals.getInstance()
            _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> = "Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,"
        }
        

        process() {
            super.processStats()
            this.logUtil.putF(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>, this, this.commonStrings.PROCESS)
            _globals.anyKeyProcessorArray[0] = GD1SpecialAnimationConditionGDNodes_GD1S146x2c5a9bb3_process_1.new()
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = GDNode.new(</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            return true
        }
        

        processMotion(motionGestureEvent, lastMotionGestureInput) {
            super.processMotionStats(motionGestureEvent)
            return this.process()
        }
        

        processGD(gameLayerArray) {
            super.processGDStats(gameLayerArray)
            var jerror3 = Fiber.new {
                return JR.methodReturn(this.process())
            }.try()
            if (jerror3 != null &amp;&amp; !JR.isMethodReturn(jerror3)) {
                var e = JR.caught(jerror3)
                this.logUtil.put(JR.str(this.commonStrings.EXCEPTION_LABEL) + JR.str(_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>), this, this.commonStrings.PROCESS, e)
            }
            if (JR.isMethodReturn(jerror3)) return jerror3.value
            return true
        }
        

        processGDGameLayer(gameLayer, x, y) {
            var gdObject = gameLayer.gdObject
            this.processGDObject(gdObject, x, y)
        }
        

        processGDObject(gdObject, x, y) {
            Fiber.abort(JR.exception("RuntimeException", ""))
        }
}

class GD1SpecialAnimationConditionGDNodes_GD1S146x2c5a9bb3_process_1 is GDRGameInputProcessor {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes_GD1S146x2c5a9bb3_process_1" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }

  initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S62_process_1() {
    _gdUtil = null
    _gameGlobals = null
    _globals = null
  }
  initFields_GD1SpecialAnimationConditionGDNodes_GD1S62_process_1() {
                
                
                
  }
            
            construct new() {
    initZeroes_GD1SpecialAnimationConditionGDNodes_GD1S62_process_1()
                super()
                initFields_GD1SpecialAnimationConditionGDNodes_GD1S62_process_1()
                _gdUtil = GDUtil.getInstance()
                _gameGlobals = GDGameGlobals.getInstance()
                _globals = GD1SpecialAnimationGlobals.getInstance()
            }
            

            process(allbinaryLayerManager, keyAsInteger) {
                this.releasedGameInputProcessor.process(allbinaryLayerManager, keyAsInteger)
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].process()
            }
            

            processReleased(allbinaryLayerManager, keyAsInteger) {
                _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>].processReleased()
                this.releasedGameInputProcessor.processReleased(allbinaryLayerManager, keyAsInteger)
            }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
