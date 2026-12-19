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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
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

//LayoutOtherEvent name=Phase1
class GD0SpecialAnimationOtherEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes" }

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
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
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

  initZeroes_GD0SpecialAnimationOtherEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _objectStrings = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD0SpecialAnimationOtherEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        _imageResources = GD0SpecialAnimationImageResources.getInstance()
        _resources = GD0SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD0SpecialAnimationOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0SpecialAnimationOtherEventGDNodes.instance = GD0SpecialAnimationOtherEventGDNodes.new()
        }
        return GD0SpecialAnimationOtherEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD0SpecialAnimationOtherEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD0SpecialAnimationOtherEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var scale = GD0LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = 1.0
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id51"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id54"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id57"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id66"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id74"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id75"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id76"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes" for GD0BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes" for GD0BuiltIn1GDNodes
import "./GDGameGlobals" for GDGameGlobals
import "./GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals
import "./GD0GDObjectsFactory" for GD0GDObjectsFactory
import "./GD0SpecialAnimationImageResources" for GD0SpecialAnimationImageResources
import "./GD0SpecialAnimationGDResources" for GD0SpecialAnimationGDResources
import "./GD0LayoutUtil" for GD0LayoutUtil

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

//LayoutOtherEvent name=Title
class GD1SpecialAnimationOtherEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes" }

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
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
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

  initZeroes_GD1SpecialAnimationOtherEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _objectStrings = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD1SpecialAnimationOtherEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        _imageResources = GD1SpecialAnimationImageResources.getInstance()
        _resources = GD1SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD1SpecialAnimationOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1SpecialAnimationOtherEventGDNodes.instance = GD1SpecialAnimationOtherEventGDNodes.new()
        }
        return GD1SpecialAnimationOtherEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD1SpecialAnimationOtherEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD1SpecialAnimationOtherEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var scale = GD1LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>] = GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id77"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>] = GD1BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>
            if ((_gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] != null)) {
                Fiber.abort(JR.exception("RuntimeException", "</xsl:text><xsl:value-of select="$id78"/><xsl:text>"))
            }
            _gameGlobals.nodeArray[_gameGlobals.NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>] = GD1BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes" for GD1BuiltIn0GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes" for GD1BuiltIn1GDNodes
import "../../../../org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes" for GD1BuiltIn0GDNodes
import "./GDGameGlobals" for GDGameGlobals
import "./GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals
import "./GD1GDObjectsFactory" for GD1GDObjectsFactory
import "./GD1SpecialAnimationImageResources" for GD1SpecialAnimationImageResources
import "./GD1SpecialAnimationGDResources" for GD1SpecialAnimationGDResources
import "./GD1LayoutUtil" for GD1LayoutUtil

</xsl:text>
</xsl:template>
</xsl:stylesheet>
