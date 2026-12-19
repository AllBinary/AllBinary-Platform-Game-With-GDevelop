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

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException

//LayoutGDObjects name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory is JObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" }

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
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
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
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() {
    _logUtil = null
    _commonStrings = null
    _stringUtil = null
    _pointFactory = null
    _basicColorUtil = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList = BasicArrayListD.new()
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
        _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory)
        _logUtil.putF(_commonStrings.END, this, _commonStrings.CONSTRUCTOR)
    }
    

    getEnemyIndex(name) {
        if ((name == _globals.INVADER1_OBJECT_NAME)) {
            return 0
        } else if ((name == _globals.INVADER2_OBJECT_NAME)) {
            return 1
        } else if ((name == _globals.INVADER3_OBJECT_NAME)) {
            return 2
        }
        Fiber.abort(JR.exception("RuntimeException", "Missing index for Name: " + JR.str(name)))
    }
    

    getEnemyName(name) {
        if ((name == _globals.INVADER1_OBJECT_NAME)) {
            return _globals.INVADER1_OBJECT_NAME
        } else if ((name == _globals.INVADER2_OBJECT_NAME)) {
            return _globals.INVADER2_OBJECT_NAME
        } else if ((name == _globals.INVADER3_OBJECT_NAME)) {
            return _globals.INVADER3_OBJECT_NAME
        } else if (JR.objectEquals(name, _globals.INVADER1_OBJECT_NAME)) {
            return _globals.INVADER1_OBJECT_NAME
        } else if (JR.objectEquals(name, _globals.INVADER2_OBJECT_NAME)) {
            return _globals.INVADER2_OBJECT_NAME
        } else if (JR.objectEquals(name, _globals.INVADER3_OBJECT_NAME)) {
            return _globals.INVADER3_OBJECT_NAME
        }
        Fiber.abort(JR.exception("RuntimeException", "Missing Name: " + JR.str(name)))
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../org/allbinary/game/layout/GDObjectFactory" for GDObjectFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

//ObjectsGroups - GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text>() {
    _jouter = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text>() {
            
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        
        construct new(jouter, width, height, name, type) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text>()
            super(width, height, name, type)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text>()
            _jouter = jouter
        }
        

        reset() {
            this.initialVariables.reset()
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClas56ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClas56ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClas56ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClas56ectFactory()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClas56ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClas56ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClas56ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClas56ectFactory()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClas56ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClas56ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClas56ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClas56ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = [_globals.SHIP]
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _ANIMATION_NAMES[index]
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectCl58ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectCl58ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectCl58ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectCl58ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassG54ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassG54ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassG54ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassG54ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectCla57ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectCla57ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectCla57ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectCla57ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClas56ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClas56ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClas56ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClas56ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectC59ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectC59ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectC59ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectC59ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text> is GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text> {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = [_globals.INVADER]
  }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
            super(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _ANIMATION_NAMES[index]
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text> is GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text> {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
            super(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text> is GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name0"/><xsl:text> {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
            super(jouter, width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException

//LayoutGDObjects name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory is JObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" }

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
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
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
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() {
    _logUtil = null
    _commonStrings = null
    _stringUtil = null
    _pointFactory = null
    _basicColorUtil = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new(this)
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory()
        _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
        _logUtil.putF(_commonStrings.END, this, _commonStrings.CONSTRUCTOR)
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/layout/GDObject" for GDObject
import "../../../../org/allbinary/game/layout/GDObjectFactory" for GDObjectFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/TsUtil" for TsUtil
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals

//ObjectsGroups - GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy() {
    _jouter = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy() {
            
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        
        construct new(jouter, width, height, name, type) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy()
            super(width, height, name, type)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_Enemy()
            _jouter = jouter
        }
        

        reset() {
            this.initialVariables.reset()
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }
  ANIMATION_NAMES { _ANIMATION_NAMES }
  ANIMATION_NAMES=(value) { _ANIMATION_NAMES = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
    _ANIMATION_NAMES = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
            _ANIMATION_NAMES = []
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
            super(width, height, name, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance().SPRITE)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>()
            _jouter = jouter
        }
        

        getAnimationFromIndex(index) {
            return _stringUtil.EMPTY_STRING
        }
        

        getAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    return _ANIMATION_NAMES[index]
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
                    if (!((index &lt; size))) break
                if ((_tsUtil.compareTo(_ANIMATION_NAMES[index], animationName) == 0)) {
                    return _ANIMATION_NAMES[index]
                }
                }
            }
            Fiber.abort(JR.exception("RuntimeException", animationName))
        }
        

        setAnimation(animationName) {
            var size = _ANIMATION_NAMES.count
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                if ((_ANIMATION_NAMES[index] == animationName)) {
                    if ((this.animation != index)) {
                        this.animation = index
                        return true
                    } else if ((_ANIMATION_NAMES.count == 1)) {
                        return true
                    } else {
                        return false
                    }
                }
                }
            }
            return false
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectCl58ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectCl58ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectCl58ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectCl58ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObject60ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObject60ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObject60ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObject60ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObject60ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObject60ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObject60ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObject60ectFactory()
            _jouter = jouter
        }
}

//Generic GDObject
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text> is GDObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }
  globals { _globals }
  globals=(value) { _globals = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  tsUtil { _tsUtil }
  tsUtil=(value) { _tsUtil = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() {
    _jouter = null
    _globals = null
    _stringUtil = null
    _tsUtil = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>() {
            
            _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
            _stringUtil = StringUtil.getInstance()
            _tsUtil = TsUtil.getInstance()
  }
        

        reset() {
            this.initialVariables.reset()
        }
        
        construct new(jouter, width, height, name) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
            super(width, height, name, StringUtil.getInstance().EMPTY_STRING)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>()
            _jouter = jouter
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory is GDObjectFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" }

  jouter { _jouter }
  jouter=(value) { _jouter = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjec61ectFactory() {
    _jouter = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjec61ectFactory() {
            
  }
        

        get(width, height, name) {
            return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>.new(_jouter, width, height, name)
        }
        
        construct new(jouter) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjec61ectFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjec61ectFactory()
            _jouter = jouter
        }
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
