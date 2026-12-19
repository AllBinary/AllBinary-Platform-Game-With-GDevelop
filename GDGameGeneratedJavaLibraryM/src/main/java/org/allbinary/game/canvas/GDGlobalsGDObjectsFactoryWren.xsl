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

import "../../../../allbinary_java" for JObject, JException, JR

class GDGlobalsGDObjectsFactory is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGlobalsGDObjectsFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }

  initZeroes_GDGlobalsGDObjectsFactory() {
    _logUtil = null
    _stringUtil = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
  }
  initFields_GDGlobalsGDObjectsFactory() {
        _logUtil = LogUtil.getInstance()
        _stringUtil = StringUtil.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
  }
    

    static getInstanceOrCreate() {
        return GDGlobalsGDObjectsFactory.instance
    }
    

    static getInstance() {
        return GDGlobalsGDObjectsFactory.instance
    }
    
    construct new() {
    initZeroes_GDGlobalsGDObjectsFactory()
        super()
        initFields_GDGlobalsGDObjectsFactory()
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/TsUtil" for TsUtil
import "./GDGameGlobals" for GDGameGlobals

//ObjectsGroups - GDObject
class GDGlobalsGDObjectsFactory_Enemy is GDObject {
  javaClassName { "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory_Enemy" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GDGlobalsGDObjectsFactory_Enemy() {
    _jouter = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GDGlobalsGDObjectsFactory_Enemy() {
            
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        
        construct new(jouter, width, height, name, type) {
    initZeroes_GDGlobalsGDObjectsFactory_Enemy()
            super(width, height, name, type)
            initFields_GDGlobalsGDObjectsFactory_Enemy()
            _jouter = jouter
        }
        

        reset() {
            this.initialVariables.reset()
        }
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
