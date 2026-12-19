<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDSpecialAnimation" for GDSpecialAnimation

//Game name=Mini Space invaders
class GDGlobalsSpecialAnimation is GDSpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDGlobalsSpecialAnimation" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGlobalsSpecialAnimation.new()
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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }

  initZeroes_GDGlobalsSpecialAnimation() {
    _nullUtil = null
    _arrayUtil = null
    _pointFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
  }
  initFields_GDGlobalsSpecialAnimation() {
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
  }
    

    static getInstance() {
        return GDGlobalsSpecialAnimation.instance
    }
    
    construct new() {
    initZeroes_GDGlobalsSpecialAnimation()
        super()
        initFields_GDGlobalsSpecialAnimation()
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
    }
    

    process(timeDelta) {
        var jerror0 = Fiber.new {
            var size = 0
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
        }
    }
    

    paint(graphics, x, y) {
        var basicColorUtil = BasicColorSetUtil.getInstance()
        basicColorUtil.setBasicColorP3(graphics, BasicColorFactory.getInstance().RED, JR.intValue(BasicColorFactory.getInstance().RED))
    }
}

import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/graphics/color/BasicColorSetUtil" for BasicColorSetUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "./GDGameGlobals" for GDGameGlobals

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
