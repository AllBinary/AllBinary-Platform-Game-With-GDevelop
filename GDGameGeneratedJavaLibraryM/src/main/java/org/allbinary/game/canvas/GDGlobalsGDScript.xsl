<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameGlobals
extends GDGlobals

const jinterfaces_GDGameGlobals = " "
const jclassname_GDGameGlobals = "org.allbinary.game.canvas.GDGameGlobals"
var logUtil = null
var stringUtil_pGDGameGlobals = null
var basicColorUtil_pGDGameGlobals = null
var smallBasicColorCacheFactory_pGDGameGlobals = null
var gameLayerStrings_pGDGameGlobals = null
var highScoresHelper = null
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>var </xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> = </xsl:text><xsl:value-of select="position()-1"/><xsl:text>
</xsl:text></xsl:for-each>
<xsl:text>var MAX_NODES_pGDGameGlobals = </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>
var nodeArray = null
var channelSoundArray = null
var SPRITE = "Sprite"
var TEXTOBJECT__TEXT = "TextObject::Text"
var eventListenerInterfaceLastPoint = null
var scoreLong = 0
var difficultyNominator = 1000
var defaultDenominator = 1000
var controlsTimeoutTime = J.jint(-1)
var player_hold_num0_key = null
var player_turnright_key = null
var player_turnleft_key = null
var tempGameLayerArray = null
var creationIndex = null
var layerManagerEventListener_pGDGameGlobals = null
static var instance = null
static func jget_instance():
    jclinit_GDGameGlobals()
    return instance
static func jset_instance(value):
    jclinit_GDGameGlobals()
    instance = value
    return value

static var jclinitstate_GDGameGlobals = false
static func jclinit_GDGameGlobals():
    if jclinitstate_GDGameGlobals:
        return
    jclinitstate_GDGameGlobals = true
    instance = GDGameGlobals.new().jinit_GDGameGlobals_0()

func jfields_GDGameGlobals():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil_pGDGameGlobals = StringUtil.getInstance_0()
    self.basicColorUtil_pGDGameGlobals = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGDGameGlobals = SmallBasicColorCacheFactory.getInstance_0()
    self.gameLayerStrings_pGDGameGlobals = GDGameLayerStrings.getInstance_0()
    self.highScoresHelper = HighScoresHelper2.new().jinit_HighScoresHelper2_0()
    self.nodeArray = J.jnewarray(self.MAX_NODES_pGDGameGlobals, null)
    self.channelSoundArray = J.jnewarray(16, null)
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.jget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    self.player_hold_num0_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.player_turnright_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.player_turnleft_key = self.stringUtil_pGDGameGlobals.EMPTY_STRING
    self.tempGameLayerArray = J.jnewarray(51, null)
    self.creationIndex = J.jnewarray(26, 0)
    return self

static func getInstance_0():
    jclinit_GDGameGlobals()
    return GDGameGlobals.instance

func jinit_GDGameGlobals_0():
    jclinit_GDGameGlobals()
    super.jinit_GDGlobals_0()
    self.jfields_GDGameGlobals()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(self.channelSoundArray)
    if true:
        var index = 0
        while (index &lt; size):
            self.channelSoundArray[index] = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var layerManagerEventHandler = LayerManagerEventHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.layerManagerEventListener_pGDGameGlobals = GlobalsLayerManagerEventListener.jnew(self).jinit_GlobalsLayerManagerEventListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    layerManagerEventHandler.addListener_1(self.layerManagerEventListener_pGDGameGlobals)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func layerManagerEventListenerRemove_1(layerInterface):
    pass

func reset_0():
    pass

func VariableString_1(string):
    return string

class GlobalsLayerManagerEventListener extends LayerManagerEventListener:
    const jinterfaces_GlobalsLayerManagerEventListener = " "
    const jclassname_GlobalsLayerManagerEventListener = "org.allbinary.game.canvas.GlobalsLayerManagerEventListener"
    var jouter = null
    static func jnew(o):
        var r = GlobalsLayerManagerEventListener.new()
        r.jouter = o
        return r
    var gdGameGlobals_pGlobalsLayerManagerEventListener = null
    
    func jfields_GlobalsLayerManagerEventListener():
        return self
    
    func jinit_GlobalsLayerManagerEventListener_1(gdGameGlobals):
        super.jinit_LayerManagerEventListener_0()
        self.jfields_GlobalsLayerManagerEventListener()
        self.gdGameGlobals_pGlobalsLayerManagerEventListener = gdGameGlobals
        return self
    
    func onDeleteLayerManagerEvent_1(layerManagerEvent):
        var layerInterface = layerManagerEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gdGameGlobals_pGlobalsLayerManagerEventListener.layerManagerEventListenerRemove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
