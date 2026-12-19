<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
class GDExtensionGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDExtensionGDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDExtensionGDNodes.new()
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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdNodeStatsFactory { _gdNodeStatsFactory }
  gdNodeStatsFactory=(value) { _gdNodeStatsFactory = value }

  initZeroes_GDExtensionGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdNodeStatsFactory = null
  }
  initFields_GDExtensionGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdNodeStatsFactory = GDNodeStatsFactory.getInstance()
  }
    

    static getInstance() {
        return GDExtensionGDNodes.instance
    }
    
    construct new() {
    initZeroes_GDExtensionGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GDExtensionGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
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
    

    GetArgumentAsNumber(value) {
        return value
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/layout/GDNodeStatsFactory" for GDNodeStatsFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "./GDGameGlobals" for GDGameGlobals

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
