<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDGlobals" for GDGlobals

//GameGlobals name=Mini Space invaders
class GDGameGlobals is GDGlobals {
  javaClassName { "org.allbinary.game.canvas.GDGameGlobals" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameGlobals.new()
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
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  gameLayerStrings { _gameLayerStrings }
  gameLayerStrings=(value) { _gameLayerStrings = value }
  highScoresHelper { _highScoresHelper }
  highScoresHelper=(value) { _highScoresHelper = value }
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>  </xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> { _</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> }
  </xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text>=(value) { _</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> = value }
</xsl:text></xsl:for-each>
<xsl:text>  MAX_NODES { _MAX_NODES }
  MAX_NODES=(value) { _MAX_NODES = value }
  nodeArray { _nodeArray }
  nodeArray=(value) { _nodeArray = value }
  channelSoundArray { _channelSoundArray }
  channelSoundArray=(value) { _channelSoundArray = value }
  SPRITE { _SPRITE }
  SPRITE=(value) { _SPRITE = value }
  TEXTOBJECT__TEXT { _TEXTOBJECT__TEXT }
  TEXTOBJECT__TEXT=(value) { _TEXTOBJECT__TEXT = value }
  eventListenerInterfaceLastPoint { _eventListenerInterfaceLastPoint }
  eventListenerInterfaceLastPoint=(value) { _eventListenerInterfaceLastPoint = value }
  scoreLong { _scoreLong }
  scoreLong=(value) { _scoreLong = value }
  difficultyNominator { _difficultyNominator }
  difficultyNominator=(value) { _difficultyNominator = value }
  defaultDenominator { _defaultDenominator }
  defaultDenominator=(value) { _defaultDenominator = value }
  controlsTimeoutTime { _controlsTimeoutTime }
  controlsTimeoutTime=(value) { _controlsTimeoutTime = value }
  player_hold_num0_key { _player_hold_num0_key }
  player_hold_num0_key=(value) { _player_hold_num0_key = value }
  player_turnright_key { _player_turnright_key }
  player_turnright_key=(value) { _player_turnright_key = value }
  player_turnleft_key { _player_turnleft_key }
  player_turnleft_key=(value) { _player_turnleft_key = value }
  tempGameLayerArray { _tempGameLayerArray }
  tempGameLayerArray=(value) { _tempGameLayerArray = value }
  creationIndex { _creationIndex }
  creationIndex=(value) { _creationIndex = value }
  layerManagerEventListener { _layerManagerEventListener }
  layerManagerEventListener=(value) { _layerManagerEventListener = value }

  initZeroes_GDGameGlobals() {
    _logUtil = null
    _stringUtil = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _gameLayerStrings = null
    _highScoresHelper = null
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    _</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> = 0
</xsl:text></xsl:for-each>
<xsl:text>    _MAX_NODES = 0
    _nodeArray = null
    _channelSoundArray = null
    _SPRITE = null
    _TEXTOBJECT__TEXT = null
    _eventListenerInterfaceLastPoint = null
    _scoreLong = 0
    _difficultyNominator = 0
    _defaultDenominator = 0
    _controlsTimeoutTime = 0
    _player_hold_num0_key = null
    _player_turnright_key = null
    _player_turnleft_key = null
    _tempGameLayerArray = null
    _creationIndex = null
    _layerManagerEventListener = null
  }
  initFields_GDGameGlobals() {
        _logUtil = LogUtil.getInstance()
        _stringUtil = StringUtil.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _gameLayerStrings = GDGameLayerStrings.getInstance()
        _highScoresHelper = HighScoresHelper2.new()
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>        _</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> = </xsl:text><xsl:value-of select="position()-1"/><xsl:text>
</xsl:text></xsl:for-each>
<xsl:text>        _MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>
        _nodeArray = List.filled(_MAX_NODES, null)
        _channelSoundArray = List.filled(16, null)
        _SPRITE = "Sprite"
        _TEXTOBJECT__TEXT = "TextObject::Text"
        _eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        _scoreLong = 0
        _difficultyNominator = 1000
        _defaultDenominator = 1000
        _controlsTimeoutTime = -1
        _player_hold_num0_key = _stringUtil.EMPTY_STRING
        _player_turnright_key = _stringUtil.EMPTY_STRING
        _player_turnleft_key = _stringUtil.EMPTY_STRING
        _tempGameLayerArray = List.filled(51, null)
        _creationIndex = List.filled(26, 0)
        
  }
    

    static getInstance() {
        return GDGameGlobals.instance
    }
    
    construct new() {
    initZeroes_GDGameGlobals()
        super()
        initFields_GDGameGlobals()
        _logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var size = _channelSoundArray.count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            _channelSoundArray[index] = BasicArrayListD.new()
            }
        }
        var layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        
        _layerManagerEventListener = GDGameGlobals_GlobalsLayerManagerEventListener.new(this)
        layerManagerEventHandler.addListener(_layerManagerEventListener)
        _logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
    

    layerManagerEventListenerRemove(layerInterface) {
    }
    

    reset() {
    }
    

    VariableString(string) {
        return string
    }
}

import "../../../../org/allbinary/game/layer/GDGameLayerStrings" for GDGameLayerStrings
import "../../../../org/allbinary/game/score/HighScoresHelper2" for HighScoresHelper2
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" for GDMotionGestureEventListener
import "../../../../org/allbinary/layer/event/LayerManagerEventHandler" for LayerManagerEventHandler
import "../../../../org/allbinary/layer/event/LayerManagerEventListener" for LayerManagerEventListener
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

class GDGameGlobals_GlobalsLayerManagerEventListener is LayerManagerEventListener {
  javaClassName { "org.allbinary.game.canvas.GDGameGlobals_GlobalsLayerManagerEventListener" }

  gdGameGlobals { _gdGameGlobals }
  gdGameGlobals=(value) { _gdGameGlobals = value }

  initZeroes_GDGameGlobals_GlobalsLayerManagerEventListener() {
    _gdGameGlobals = null
  }
  initFields_GDGameGlobals_GlobalsLayerManagerEventListener() {
                
  }
            
            construct new(gdGameGlobals) {
    initZeroes_GDGameGlobals_GlobalsLayerManagerEventListener()
        super()
        initFields_GDGameGlobals_GlobalsLayerManagerEventListener()
                _gdGameGlobals = gdGameGlobals
            }
            

            onDeleteLayerManagerEvent(layerManagerEvent) {
                var layerInterface = layerManagerEvent.getLayerInterface()
                _gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
            }
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
