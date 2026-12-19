<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

//CreateInstance name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance is JObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance" }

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
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() {
    _logUtil = null
    _commonStrings = null
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gdUtil = null
    _gameGlobals = null
    _globals = null
    _gdObjectsFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance()
  }
    

    static getInstance() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()
    }
    

    init(imageResources, resources) {
        var jerror0 = Fiber.new {
            var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise>1.0</xsl:otherwise></xsl:choose><xsl:text>
            var baseLayerScale = scale
            var abToGBUtil = ABToGBUtil.getInstance()
            var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if (true) {
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                var width = </xsl:text><xsl:value-of select="width"/><xsl:text>
                var height = </xsl:text><xsl:value-of select="height"/><xsl:text>
</xsl:text></xsl:when><xsl:otherwise><xsl:text>                var width = JR.i32(imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getWidth())
                var height = JR.i32(imageResources.</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle.getHeight())
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                var customScale = 1.0
                var tempX = (</xsl:text><xsl:value-of select="x"/><xsl:text> * baseLayerScale)
                var tempY = (</xsl:text><xsl:value-of select="y"/><xsl:text> * baseLayerScale)
                var </xsl:text><xsl:value-of select="name"/><xsl:text>X = JR.i32(JR.d2i(tempX))
                var </xsl:text><xsl:value-of select="name"/><xsl:text>Y = JR.i32(JR.d2i(tempY))
                if ((_globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.objectArray == _nullUtil.NULL_OBJECT_ARRAY)) {
                    _globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.ensureCapacity(1)
                }
                var </xsl:text><xsl:value-of select="name"/><xsl:text> = _gdObjectsFactory.</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory.get(width, height, _globals.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME)
                </xsl:text><xsl:value-of select="name"/><xsl:text>.set(StringUtil.getInstance().EMPTY_STRING, </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>)
                </xsl:text><xsl:value-of select="name"/><xsl:text>.customScale = customScale
                var index = _globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.size()
                var stringBuilder = StringMaker.new()
                var </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer = resources.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory.create(</xsl:text><xsl:value-of select="$index"/><xsl:text>, JR.objectString(stringBuilder.append(_globals.</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), </xsl:text><xsl:value-of select="name"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                _globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                _globals.</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer.updateGDObject(_gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer)
            }
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
        }
    }
}

</xsl:text><xsl:if test="$index=1"><xsl:text>import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
</xsl:text></xsl:if><xsl:text>import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions" for GDConditionWithGroupActions
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import "./ABToGBUtil" for ABToGBUtil

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
