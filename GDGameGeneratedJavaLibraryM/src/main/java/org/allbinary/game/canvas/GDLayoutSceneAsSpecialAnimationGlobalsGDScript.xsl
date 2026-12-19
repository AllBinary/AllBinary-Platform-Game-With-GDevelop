<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
extends GDSceneGlobals

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
var logUtil = null
var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var PROCESS_RELEASE = "processReleased"
var highscoreSubmissionComplete = false
var LandscapeBasesGDNode = null
var PortraitBasesGDNode = null
var graphics = null
var ENEMY_OBJECT_GROUPS_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList = null
var </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = null
var INVADER = "Invader"
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = null
var SHIP = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = null
var destroyOutsideBehavior = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = null
var INVADER1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
var INVADER2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
var INVADER3_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
var SHIP_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
var BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
var BULLET_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
var LEFT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
var RIGHT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
var FIRE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
var SCORETEXT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
var SCORENUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
var BOMB_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
var COUNT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
var BOMBTEXTNUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
var BASE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var SPRITE = null
var TEXTOBJECT__TEXT = null
var </xsl:text><xsl:value-of select="$name17"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name18"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name19"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name20"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name21"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name22"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name23"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name24"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name25"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name26"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name27"/><xsl:text> = 0
var </xsl:text><xsl:value-of select="$name28"/><xsl:text> = 0
var InvaderTimerTimeDelayHelper = null
var mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper = null
var eventListenerInterfaceLastPoint = null
var lastPointGDNode = null
var inUseMotionEventListIndex = 0
var processingMotionEventListIndex = 0
var motionEventListOfList = null
var inUseScrollingMotionEventListIndex = 0
var processingScrollingMotionEventListIndex = 0
var scrollingMotionEventListOfList = null
var lastMotionGestureInput = null
var lastScrollingMotionGestureInput = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = null
var layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = CommonStrings.getInstance_0()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.EMPTY_STRING
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = ArrayUtil.getInstance_0()
    self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GroupFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = SmallIntegerSingletonFactory.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = PointFactory.getInstance_0()
    self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDNodeUtil.getInstance_0()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = TouchMotionGestureFactory.getInstance_0()
    self.LandscapeBasesGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.PortraitBasesGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.graphics = Graphics.new().jinit_Graphics_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.ENEMY_OBJECT_GROUPS_NAME)
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.destroyOutsideBehavior = DestroyOutsideBehavior.new().jinit_DestroyOutsideBehavior_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDExtensionGDNodes.getInstance_0()
    self.SPRITE = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.SPRITE
    self.TEXTOBJECT__TEXT = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.TEXTOBJECT__TEXT
    self.InvaderTimerTimeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(J.jd2i((((1000 * self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.Variable_1_int(self.</xsl:text><xsl:value-of select="$name19"/><xsl:text>)) / self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GlobalVariable_1_int(self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.defaultDenominator)))))
    self.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1((J.jint(1000 * 15)))
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.jget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    self.lastPointGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.motionEventListOfList = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.scrollingMotionEventListOfList = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.lastScrollingMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance

func reset_0():
    self.</xsl:text><xsl:value-of select="$name17"/><xsl:text> = </xsl:text><xsl:value-of select="$name29"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name18"/><xsl:text> = </xsl:text><xsl:value-of select="$name30"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name19"/><xsl:text> = </xsl:text><xsl:value-of select="$name31"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name20"/><xsl:text> = </xsl:text><xsl:value-of select="$name32"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name21"/><xsl:text> = </xsl:text><xsl:value-of select="$name33"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name22"/><xsl:text> = </xsl:text><xsl:value-of select="$name34"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name23"/><xsl:text> = </xsl:text><xsl:value-of select="$name35"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name24"/><xsl:text> = </xsl:text><xsl:value-of select="$name36"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name25"/><xsl:text> = </xsl:text><xsl:value-of select="$name37"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name26"/><xsl:text> = </xsl:text><xsl:value-of select="$name38"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name27"/><xsl:text> = </xsl:text><xsl:value-of select="$name39"/><xsl:text>
    self.</xsl:text><xsl:value-of select="$name28"/><xsl:text> = </xsl:text><xsl:value-of select="$name40"/><xsl:text>

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    super.jinit_GDSceneGlobals_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = 1.0
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INVADER1_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INVADER2_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INVADER3_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.SHIP_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BACKGROUND_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BULLET_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.LEFT_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.RIGHT_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.FIRE_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.SCORETEXT_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.SCORENUM_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BOMB_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.COUNT_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BOMBTEXTNUM_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BASE_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add_1(self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var layerManagerEventHandler = LayerManagerEventHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = LayoutSceneLayerManagerEventListener.jnew(self).jinit_LayoutSceneLayerManagerEventListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    layerManagerEventHandler.addListener_1(self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func layerManagerEventListenerRemove_1(layerInterface):
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener:
    const jinterfaces_LayoutSceneLayerManagerEventListener = " "
    const jclassname_LayoutSceneLayerManagerEventListener = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener"
    var jouter = null
    static func jnew(o):
        var r = LayoutSceneLayerManagerEventListener.new()
        r.jouter = o
        return r
    var gdGameGlobals_pLayoutSceneLayerManagerEventListener = null
    
    func jfields_LayoutSceneLayerManagerEventListener():
        return self
    
    func jinit_LayoutSceneLayerManagerEventListener_1(gdGameGlobals):
        super.jinit_LayerManagerEventListener_0()
        self.jfields_LayoutSceneLayerManagerEventListener()
        self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = gdGameGlobals
        return self
    
    func onDeleteLayerManagerEvent_1(layerManagerEvent):
        var layerInterface = layerManagerEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gdGameGlobals_pLayoutSceneLayerManagerEventListener.layerManagerEventListenerRemove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
extends GDSceneGlobals

const jinterfaces_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = " "
const jclassname_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"
var logUtil = null
var commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var PROCESS_RELEASE = "processReleased"
var highscoreSubmissionComplete = false
var graphics = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = null
var BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
var TITLE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
var INSTRUCTION1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
var INSTRUCTION2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
var INSTRUCTION1B_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
var gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
var SPRITE = null
var TEXTOBJECT__TEXT = null
var mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = null
var eventListenerInterfaceLastPoint = null
var lastPointGDNode = null
var inUseMotionEventListIndex = 0
var processingMotionEventListIndex = 0
var motionEventListOfList = null
var inUseScrollingMotionEventListIndex = 0
var processingScrollingMotionEventListIndex = 0
var scrollingMotionEventListOfList = null
var lastMotionGestureInput = null
var lastScrollingMotionGestureInput = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = null
var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = null
var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = null
var layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = false
static func jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = CommonStrings.getInstance_0()
    self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = StringUtil.getInstance_0()
    self.EMPTY_STRING_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = self.stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.EMPTY_STRING
    self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = NullUtil.getInstance_0()
    self.arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = ArrayUtil.getInstance_0()
    self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GroupFactory.getInstance_0()
    self.gameTickDisplayInfoSingleton_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GameTickDisplayInfoSingleton.getInstance_0()
    self.smallIntegerSingletonFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = SmallIntegerSingletonFactory.getInstance_0()
    self.pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = PointFactory.getInstance_0()
    self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDNodeUtil.getInstance_0()
    self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = TouchMotionGestureFactory.getInstance_0()
    self.graphics = Graphics.new().jinit_Graphics_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDUtil.getInstance_0()
    self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDGameGlobals.getInstance_0()
    self.gdExtensionGDNodes_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GDExtensionGDNodes.getInstance_0()
    self.SPRITE = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.SPRITE
    self.TEXTOBJECT__TEXT = self.gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.TEXTOBJECT__TEXT
    self.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.eventListenerInterfaceLastPoint = GDMotionGestureEventListener.jget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER()
    self.lastPointGDNode = self.gdNodeUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_GDNODE
    self.motionEventListOfList = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.scrollingMotionEventListOfList = [BasicArrayListD.new().jinit_BasicArrayListD_0(), BasicArrayListD.new().jinit_BasicArrayListD_0()]
    self.lastMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.lastScrollingMotionGestureInput = self.touchMotionGestureFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NO_MOTION
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new().jinit_BasicArrayList_1(self.nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.NULL_OBJECT_ARRAY)
    return self

static func getInstanceOrCreate_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    if J.jsame(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new().jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance

func reset_0():
    pass

func jinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_0():
    jclinit_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    super.jinit_GDSceneGlobals_0()
    self.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
    var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scaleLayout = 1
    var scaleTouchButtons = GDConfig.getInstance_0().getGameScale_3(1.0, 1.0, 1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.BACKGROUND_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.TITLE_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INSTRUCTION1_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INSTRUCTION2_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = self.groupFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getNextGroupByName_1(self.INSTRUCTION1B_OBJECT_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var layerManagerEventHandler = LayerManagerEventHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = LayoutSceneLayerManagerEventListener.jnew(self).jinit_LayoutSceneLayerManagerEventListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    layerManagerEventHandler.addListener_1(self.layerManagerEventListener_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func layerManagerEventListenerRemove_1(layerInterface):
    if self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains_1(layerInterface):
        self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains_1(layerInterface)):
            self.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class LayoutSceneLayerManagerEventListener extends LayerManagerEventListener:
    const jinterfaces_LayoutSceneLayerManagerEventListener = " "
    const jclassname_LayoutSceneLayerManagerEventListener = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener"
    var jouter = null
    static func jnew(o):
        var r = LayoutSceneLayerManagerEventListener.new()
        r.jouter = o
        return r
    var gdGameGlobals_pLayoutSceneLayerManagerEventListener = null
    
    func jfields_LayoutSceneLayerManagerEventListener():
        return self
    
    func jinit_LayoutSceneLayerManagerEventListener_1(gdGameGlobals):
        super.jinit_LayerManagerEventListener_0()
        self.jfields_LayoutSceneLayerManagerEventListener()
        self.gdGameGlobals_pLayoutSceneLayerManagerEventListener = gdGameGlobals
        return self
    
    func onDeleteLayerManagerEvent_1(layerManagerEvent):
        var layerInterface = layerManagerEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gdGameGlobals_pLayoutSceneLayerManagerEventListener.layerManagerEventListenerRemove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return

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
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[2]/name"/>
<xsl:variable name="name19" select="$scene/variables[3]/name"/>
<xsl:variable name="name20" select="$scene/variables[4]/name"/>
<xsl:variable name="name21" select="$scene/variables[5]/name"/>
<xsl:variable name="name22" select="$scene/variables[6]/name"/>
<xsl:variable name="name23" select="$scene/variables[7]/name"/>
<xsl:variable name="name24" select="$scene/variables[8]/name"/>
<xsl:variable name="name25" select="$scene/variables[9]/name"/>
<xsl:variable name="name26" select="$scene/variables[10]/name"/>
<xsl:variable name="name27" select="$scene/variables[11]/name"/>
<xsl:variable name="name28" select="$scene/variables[12]/name"/>
<xsl:variable name="name29" select="$scene/variables[1]/value"/>
<xsl:variable name="name30" select="$scene/variables[2]/value"/>
<xsl:variable name="name31" select="$scene/variables[3]/value"/>
<xsl:variable name="name32" select="$scene/variables[4]/value"/>
<xsl:variable name="name33" select="$scene/variables[5]/value"/>
<xsl:variable name="name34" select="$scene/variables[6]/value"/>
<xsl:variable name="name35" select="$scene/variables[7]/value"/>
<xsl:variable name="name36" select="$scene/variables[8]/value"/>
<xsl:variable name="name37" select="$scene/variables[9]/value"/>
<xsl:variable name="name38" select="$scene/variables[10]/value"/>
<xsl:variable name="name39" select="$scene/variables[11]/value"/>
<xsl:variable name="name40" select="$scene/variables[12]/value"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
