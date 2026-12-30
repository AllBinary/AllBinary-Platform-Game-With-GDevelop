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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.layer.event.LayerManagerEventListener import LayerManagerEventListener
from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals


#LayoutGlobals name=Phase1
@java_inherited_overloads
class GD0SpecialAnimationGlobals(GDSceneGlobals):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("commonStrings", None)
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("EMPTY_STRING", None)
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("groupFactory", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("gdNodeUtil", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("PROCESS_RELEASE", None)
        vars(self).setdefault("highscoreSubmissionComplete", False)
        vars(self).setdefault("LandscapeBasesGDNode", None)
        vars(self).setdefault("PortraitBasesGDNode", None)
        vars(self).setdefault("graphics", None)
        vars(self).setdefault("ENEMY_OBJECT_GROUPS_NAME", None)
        vars(self).setdefault("EnemyGroupInterface", None)
        vars(self).setdefault("EnemyGDGameLayerListOfList", None)
        vars(self).setdefault("EnemyGDGameLayerRemoveListOfList", None)
        vars(self).setdefault("EnemyCacheGDGameLayerListOfList", None)
        vars(self).setdefault("EnemyGDConditionWithGroupActionsList", None)
        vars(self).setdefault("Invader1GDGameLayerList", None)
        vars(self).setdefault("Invader1RemoveList", None)
        vars(self).setdefault("Invader1RectangleList", None)
        vars(self).setdefault("INVADER", None)
        vars(self).setdefault("Invader2GDGameLayerList", None)
        vars(self).setdefault("Invader2RemoveList", None)
        vars(self).setdefault("Invader2RectangleList", None)
        vars(self).setdefault("Invader3GDGameLayerList", None)
        vars(self).setdefault("Invader3RemoveList", None)
        vars(self).setdefault("Invader3RectangleList", None)
        vars(self).setdefault("ShipGDGameLayerList", None)
        vars(self).setdefault("ShipRemoveList", None)
        vars(self).setdefault("ShipRectangleList", None)
        vars(self).setdefault("SHIP", None)
        vars(self).setdefault("BackgroundGDGameLayerList", None)
        vars(self).setdefault("BackgroundRemoveList", None)
        vars(self).setdefault("BackgroundRectangleList", None)
        vars(self).setdefault("BulletGDGameLayerList", None)
        vars(self).setdefault("BulletRemoveList", None)
        vars(self).setdefault("BulletRectangleList", None)
        vars(self).setdefault("LeftGDGameLayerList", None)
        vars(self).setdefault("LeftRemoveList", None)
        vars(self).setdefault("LeftRectangleList", None)
        vars(self).setdefault("RightGDGameLayerList", None)
        vars(self).setdefault("RightRemoveList", None)
        vars(self).setdefault("RightRectangleList", None)
        vars(self).setdefault("FireGDGameLayerList", None)
        vars(self).setdefault("FireRemoveList", None)
        vars(self).setdefault("FireRectangleList", None)
        vars(self).setdefault("ScoreTEXTGDGameLayerList", None)
        vars(self).setdefault("ScoreTEXTRemoveList", None)
        vars(self).setdefault("ScoreTEXTRectangleList", None)
        vars(self).setdefault("ScoreNUMGDGameLayerList", None)
        vars(self).setdefault("ScoreNUMRemoveList", None)
        vars(self).setdefault("ScoreNUMRectangleList", None)
        vars(self).setdefault("UFOGDGameLayerList", None)
        vars(self).setdefault("UFORemoveList", None)
        vars(self).setdefault("UFORectangleList", None)
        vars(self).setdefault("BombGDGameLayerList", None)
        vars(self).setdefault("BombRemoveList", None)
        vars(self).setdefault("BombRectangleList", None)
        vars(self).setdefault("CountGDGameLayerList", None)
        vars(self).setdefault("CountRemoveList", None)
        vars(self).setdefault("CountRectangleList", None)
        vars(self).setdefault("BombTextNUMGDGameLayerList", None)
        vars(self).setdefault("BombTextNUMRemoveList", None)
        vars(self).setdefault("BombTextNUMRectangleList", None)
        vars(self).setdefault("BaseGDGameLayerList", None)
        vars(self).setdefault("BaseRemoveList", None)
        vars(self).setdefault("BaseRectangleList", None)
        vars(self).setdefault("ShipGDInstanceGDGameLayerList", None)
        vars(self).setdefault("BackgroundGDInstanceGDGameLayerList", None)
        vars(self).setdefault("LeftGDInstanceGDGameLayerList", None)
        vars(self).setdefault("RightGDInstanceGDGameLayerList", None)
        vars(self).setdefault("FireGDInstanceGDGameLayerList", None)
        vars(self).setdefault("ScoreTEXTGDInstanceGDGameLayerList", None)
        vars(self).setdefault("ScoreNUMGDInstanceGDGameLayerList", None)
        vars(self).setdefault("CountGDInstanceGDGameLayerList", None)
        vars(self).setdefault("BombTextNUMGDInstanceGDGameLayerList", None)
        vars(self).setdefault("BaseGDInstanceGDGameLayerList", None)
        vars(self).setdefault("destroyOutsideBehavior", None)
        vars(self).setdefault("Invader1CacheGDGameLayerList", None)
        vars(self).setdefault("Invader2CacheGDGameLayerList", None)
        vars(self).setdefault("Invader3CacheGDGameLayerList", None)
        vars(self).setdefault("ShipCacheGDGameLayerList", None)
        vars(self).setdefault("BackgroundCacheGDGameLayerList", None)
        vars(self).setdefault("BulletCacheGDGameLayerList", None)
        vars(self).setdefault("LeftCacheGDGameLayerList", None)
        vars(self).setdefault("RightCacheGDGameLayerList", None)
        vars(self).setdefault("FireCacheGDGameLayerList", None)
        vars(self).setdefault("ScoreTEXTCacheGDGameLayerList", None)
        vars(self).setdefault("ScoreNUMCacheGDGameLayerList", None)
        vars(self).setdefault("UFOCacheGDGameLayerList", None)
        vars(self).setdefault("BombCacheGDGameLayerList", None)
        vars(self).setdefault("CountCacheGDGameLayerList", None)
        vars(self).setdefault("BombTextNUMCacheGDGameLayerList", None)
        vars(self).setdefault("BaseCacheGDGameLayerList", None)
        vars(self).setdefault("INVADER1_OBJECT_NAME", None)
        vars(self).setdefault("INVADER2_OBJECT_NAME", None)
        vars(self).setdefault("INVADER3_OBJECT_NAME", None)
        vars(self).setdefault("SHIP_OBJECT_NAME", None)
        vars(self).setdefault("BACKGROUND_OBJECT_NAME", None)
        vars(self).setdefault("BULLET_OBJECT_NAME", None)
        vars(self).setdefault("LEFT_OBJECT_NAME", None)
        vars(self).setdefault("RIGHT_OBJECT_NAME", None)
        vars(self).setdefault("FIRE_OBJECT_NAME", None)
        vars(self).setdefault("SCORETEXT_OBJECT_NAME", None)
        vars(self).setdefault("SCORENUM_OBJECT_NAME", None)
        vars(self).setdefault("UFO_OBJECT_NAME", None)
        vars(self).setdefault("BOMB_OBJECT_NAME", None)
        vars(self).setdefault("COUNT_OBJECT_NAME", None)
        vars(self).setdefault("BOMBTEXTNUM_OBJECT_NAME", None)
        vars(self).setdefault("BASE_OBJECT_NAME", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("SPRITE", None)
        vars(self).setdefault("TEXTOBJECT__TEXT", None)
        vars(self).setdefault("enemyDirection", 0)
        vars(self).setdefault("enemyCount", 0)
        vars(self).setdefault("delayNominator", 0)
        vars(self).setdefault("enemyRow", 0)
        vars(self).setdefault("invader1Count", 0)
        vars(self).setdefault("invader2Count", 0)
        vars(self).setdefault("invader3Count", 0)
        vars(self).setdefault("UFOTime", 0)
        vars(self).setdefault("bombCount", 0)
        vars(self).setdefault("randomValue", 0)
        vars(self).setdefault("BOMB_MAX", 0)
        vars(self).setdefault("bombFrequency", 0)
        vars(self).setdefault("InvaderTimerTimeDelayHelper", None)
        vars(self).setdefault("mouseButtonGDNode_19564", None)
        vars(self).setdefault("UFOTimerTimeDelayHelper", None)
        vars(self).setdefault("eventListenerInterfaceLastPoint", None)
        vars(self).setdefault("lastPointGDNode", None)
        vars(self).setdefault("inUseMotionEventListIndex", 0)
        vars(self).setdefault("processingMotionEventListIndex", 0)
        vars(self).setdefault("motionEventListOfList", None)
        vars(self).setdefault("inUseScrollingMotionEventListIndex", 0)
        vars(self).setdefault("processingScrollingMotionEventListIndex", 0)
        vars(self).setdefault("scrollingMotionEventListOfList", None)
        vars(self).setdefault("lastMotionGestureInput", None)
        vars(self).setdefault("lastScrollingMotionGestureInput", None)
        vars(self).setdefault("Invader1GroupInterface", None)
        vars(self).setdefault("Invader2GroupInterface", None)
        vars(self).setdefault("Invader3GroupInterface", None)
        vars(self).setdefault("ShipGroupInterface", None)
        vars(self).setdefault("BackgroundGroupInterface", None)
        vars(self).setdefault("BulletGroupInterface", None)
        vars(self).setdefault("LeftGroupInterface", None)
        vars(self).setdefault("RightGroupInterface", None)
        vars(self).setdefault("FireGroupInterface", None)
        vars(self).setdefault("ScoreTEXTGroupInterface", None)
        vars(self).setdefault("ScoreNUMGroupInterface", None)
        vars(self).setdefault("UFOGroupInterface", None)
        vars(self).setdefault("BombGroupInterface", None)
        vars(self).setdefault("CountGroupInterface", None)
        vars(self).setdefault("BombTextNUMGroupInterface", None)
        vars(self).setdefault("BaseGroupInterface", None)
        vars(self).setdefault("Invader1GDGameLayerDestroyedList", None)
        vars(self).setdefault("Invader2GDGameLayerDestroyedList", None)
        vars(self).setdefault("Invader3GDGameLayerDestroyedList", None)
        vars(self).setdefault("ShipGDGameLayerDestroyedList", None)
        vars(self).setdefault("BackgroundGDGameLayerDestroyedList", None)
        vars(self).setdefault("BulletGDGameLayerDestroyedList", None)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        vars(self).setdefault("LeftGDGameLayerDestroyedList", None)
        vars(self).setdefault("RightGDGameLayerDestroyedList", None)
        vars(self).setdefault("FireGDGameLayerDestroyedList", None)
        vars(self).setdefault("ScoreTEXTGDGameLayerDestroyedList", None)
        vars(self).setdefault("ScoreNUMGDGameLayerDestroyedList", None)
        vars(self).setdefault("UFOGDGameLayerDestroyedList", None)
        vars(self).setdefault("BombGDGameLayerDestroyedList", None)
        vars(self).setdefault("CountGDGameLayerDestroyedList", None)
        vars(self).setdefault("BombTextNUMGDGameLayerDestroyedList", None)
        vars(self).setdefault("BaseGDGameLayerDestroyedList", None)
        vars(self).setdefault("layerManagerEventListener", None)

    def _init_fields(self) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.identification.GroupFactory import GroupFactory
        from org.allbinary.game.layer.behavior.DestroyOutsideBehavior import DestroyOutsideBehavior
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.groupFactory: GroupFactory = GroupFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gdNodeUtil: GDNodeUtil = GDNodeUtil.getInstance()
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.PROCESS_RELEASE: str = "processReleased"
        self.highscoreSubmissionComplete: bool = False
        self.LandscapeBasesGDNode: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.PortraitBasesGDNode: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.graphics: Graphics = Graphics()
        self.ENEMY_OBJECT_GROUPS_NAME: str = "Enemy"
        self.EnemyGroupInterface: Group = self.groupFactory.getNextGroupByName(self.ENEMY_OBJECT_GROUPS_NAME)
        self.EnemyGDGameLayerListOfList: BasicArrayList = BasicArrayListD()
        self.EnemyGDGameLayerRemoveListOfList: BasicArrayList = BasicArrayListD()
        self.EnemyCacheGDGameLayerListOfList: BasicArrayList = BasicArrayListD()
        self.EnemyGDConditionWithGroupActionsList: BasicArrayList = BasicArrayListD()
        self.Invader1GDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Invader1RemoveList: BasicArrayList = BasicArrayListD()
        self.Invader1RectangleList: BasicArrayList = BasicArrayListD()
        self.INVADER: str = "Invader"
        self.Invader2GDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Invader2RemoveList: BasicArrayList = BasicArrayListD()
        self.Invader2RectangleList: BasicArrayList = BasicArrayListD()
        self.Invader3GDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Invader3RemoveList: BasicArrayList = BasicArrayListD()
        self.Invader3RectangleList: BasicArrayList = BasicArrayListD()
        self.ShipGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.ShipRemoveList: BasicArrayList = BasicArrayListD()
        self.ShipRectangleList: BasicArrayList = BasicArrayListD()
        self.SHIP: str = "Ship"
        self.BackgroundGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BackgroundRemoveList: BasicArrayList = BasicArrayListD()
        self.BackgroundRectangleList: BasicArrayList = BasicArrayListD()
        self.BulletGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BulletRemoveList: BasicArrayList = BasicArrayListD()
        self.BulletRectangleList: BasicArrayList = BasicArrayListD()
        self.LeftGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.LeftRemoveList: BasicArrayList = BasicArrayListD()
        self.LeftRectangleList: BasicArrayList = BasicArrayListD()
        self.RightGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.RightRemoveList: BasicArrayList = BasicArrayListD()
        self.RightRectangleList: BasicArrayList = BasicArrayListD()
        self.FireGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.FireRemoveList: BasicArrayList = BasicArrayListD()
        self.FireRectangleList: BasicArrayList = BasicArrayListD()
        self.ScoreTEXTGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.ScoreTEXTRemoveList: BasicArrayList = BasicArrayListD()
        self.ScoreTEXTRectangleList: BasicArrayList = BasicArrayListD()
        self.ScoreNUMGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.ScoreNUMRemoveList: BasicArrayList = BasicArrayListD()
        self.ScoreNUMRectangleList: BasicArrayList = BasicArrayListD()
        self.UFOGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.UFORemoveList: BasicArrayList = BasicArrayListD()
        self.UFORectangleList: BasicArrayList = BasicArrayListD()
        self.BombGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BombRemoveList: BasicArrayList = BasicArrayListD()
        self.BombRectangleList: BasicArrayList = BasicArrayListD()
        self.CountGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.CountRemoveList: BasicArrayList = BasicArrayListD()
        self.CountRectangleList: BasicArrayList = BasicArrayListD()
        self.BombTextNUMGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BombTextNUMRemoveList: BasicArrayList = BasicArrayListD()
        self.BombTextNUMRectangleList: BasicArrayList = BasicArrayListD()
        self.BaseGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BaseRemoveList: BasicArrayList = BasicArrayListD()
        self.BaseRectangleList: BasicArrayList = BasicArrayListD()
        self.ShipGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BackgroundGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.LeftGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.RightGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.FireGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreTEXTGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreNUMGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.CountGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BombTextNUMGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BaseGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.destroyOutsideBehavior: GDBehavior = DestroyOutsideBehavior()
        self.Invader1CacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Invader2CacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Invader3CacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ShipCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BackgroundCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BulletCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.LeftCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.RightCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.FireCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreTEXTCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreNUMCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.UFOCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BombCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.CountCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BombTextNUMCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BaseCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.INVADER1_OBJECT_NAME: str = "Invader1"
        self.INVADER2_OBJECT_NAME: str = "Invader2"
        self.INVADER3_OBJECT_NAME: str = "Invader3"
        self.SHIP_OBJECT_NAME: str = "Ship"
        self.BACKGROUND_OBJECT_NAME: str = "Background"
        self.BULLET_OBJECT_NAME: str = "Bullet"
        self.LEFT_OBJECT_NAME: str = "Left"
        self.RIGHT_OBJECT_NAME: str = "Right"
        self.FIRE_OBJECT_NAME: str = "Fire"
        self.SCORETEXT_OBJECT_NAME: str = "ScoreTEXT"
        self.SCORENUM_OBJECT_NAME: str = "ScoreNUM"
        self.UFO_OBJECT_NAME: str = "UFO"
        self.BOMB_OBJECT_NAME: str = "Bomb"
        self.COUNT_OBJECT_NAME: str = "Count"
        self.BOMBTEXTNUM_OBJECT_NAME: str = "BombTextNUM"
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        self.BASE_OBJECT_NAME: str = "Base"
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.SPRITE: str = self.gameGlobals.SPRITE
        self.TEXTOBJECT__TEXT: str = self.gameGlobals.TEXTOBJECT__TEXT
        self.enemyDirection: int = 0
        self.enemyCount: int = 0
        self.delayNominator: int = 0
        self.enemyRow: int = 0
        self.invader1Count: int = 0
        self.invader2Count: int = 0
        self.invader3Count: int = 0
        self.UFOTime: int = 0
        self.bombCount: int = 0
        self.randomValue: int = 0
        self.BOMB_MAX: int = 0
        self.bombFrequency: int = 0
        self.InvaderTimerTimeDelayHelper: TimeDelayHelper = TimeDelayHelper(int((java_divide(1000 * self.gdUtil.Variable(self.delayNominator), self.gdUtil.GlobalVariable(self.gameGlobals.defaultDenominator)))))
        self.mouseButtonGDNode_19564: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.UFOTimerTimeDelayHelper: TimeDelayHelper = TimeDelayHelper((1000 * 15))
        self.eventListenerInterfaceLastPoint: GDMotionGestureEventListener = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        self.lastPointGDNode: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.inUseMotionEventListIndex: int = 0
        self.processingMotionEventListIndex: int = 0
        self.motionEventListOfList: list[BasicArrayList] = [BasicArrayListD(), BasicArrayListD()]
        self.inUseScrollingMotionEventListIndex: int = 0
        self.processingScrollingMotionEventListIndex: int = 0
        self.scrollingMotionEventListOfList: list[BasicArrayList] = [BasicArrayListD(), BasicArrayListD()]
        self.lastMotionGestureInput: MotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
        self.lastScrollingMotionGestureInput: MotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
        if "Invader1GroupInterface" not in vars(self): self.Invader1GroupInterface: Group = None
        if "Invader2GroupInterface" not in vars(self): self.Invader2GroupInterface: Group = None
        if "Invader3GroupInterface" not in vars(self): self.Invader3GroupInterface: Group = None
        if "ShipGroupInterface" not in vars(self): self.ShipGroupInterface: Group = None
        if "BackgroundGroupInterface" not in vars(self): self.BackgroundGroupInterface: Group = None
        if "BulletGroupInterface" not in vars(self): self.BulletGroupInterface: Group = None
        if "LeftGroupInterface" not in vars(self): self.LeftGroupInterface: Group = None
        if "RightGroupInterface" not in vars(self): self.RightGroupInterface: Group = None
        if "FireGroupInterface" not in vars(self): self.FireGroupInterface: Group = None
        if "ScoreTEXTGroupInterface" not in vars(self): self.ScoreTEXTGroupInterface: Group = None
        if "ScoreNUMGroupInterface" not in vars(self): self.ScoreNUMGroupInterface: Group = None
        if "UFOGroupInterface" not in vars(self): self.UFOGroupInterface: Group = None
        if "BombGroupInterface" not in vars(self): self.BombGroupInterface: Group = None
        if "CountGroupInterface" not in vars(self): self.CountGroupInterface: Group = None
        if "BombTextNUMGroupInterface" not in vars(self): self.BombTextNUMGroupInterface: Group = None
        if "BaseGroupInterface" not in vars(self): self.BaseGroupInterface: Group = None
        self.Invader1GDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Invader2GDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Invader3GDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ShipGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BackgroundGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BulletGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.LeftGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.RightGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.FireGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreTEXTGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.ScoreNUMGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.UFOGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BombGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.CountGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BombTextNUMGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BaseGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        if "layerManagerEventListener" not in vars(self): self.layerManagerEventListener: LayerManagerEventListener = None
    

    @staticmethod
    def getInstanceOrCreate() -&gt; GD0SpecialAnimationGlobals:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0SpecialAnimationGlobals.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0SpecialAnimationGlobals.instance = GD0SpecialAnimationGlobals()
        return GD0SpecialAnimationGlobals.instance
    

    @staticmethod
    def getInstance() -&gt; GD0SpecialAnimationGlobals:
        return GD0SpecialAnimationGlobals.instance
    

    def reset(self) -&gt; None:
        self.enemyDirection = 0
        self.enemyCount = 0
        self.delayNominator = 0
        self.enemyRow = 0
        self.invader1Count = 0
        self.invader2Count = 0
        self.invader3Count = 0
        self.UFOTime = 0
        self.bombCount = 0
        self.randomValue = 0
        self.BOMB_MAX = 0
        self.bombFrequency = 0
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
        from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
        super().__init__()
        __class__._init_fields(self)
        scale: float = GD0LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = 1.0
        self.Invader1GroupInterface = self.groupFactory.getNextGroupByName(self.INVADER1_OBJECT_NAME)
        self.Invader2GroupInterface = self.groupFactory.getNextGroupByName(self.INVADER2_OBJECT_NAME)
        self.Invader3GroupInterface = self.groupFactory.getNextGroupByName(self.INVADER3_OBJECT_NAME)
        self.ShipGroupInterface = self.groupFactory.getNextGroupByName(self.SHIP_OBJECT_NAME)
        self.BackgroundGroupInterface = self.groupFactory.getNextGroupByName(self.BACKGROUND_OBJECT_NAME)
        self.BulletGroupInterface = self.groupFactory.getNextGroupByName(self.BULLET_OBJECT_NAME)
        self.LeftGroupInterface = self.groupFactory.getNextGroupByName(self.LEFT_OBJECT_NAME)
        self.RightGroupInterface = self.groupFactory.getNextGroupByName(self.RIGHT_OBJECT_NAME)
        self.FireGroupInterface = self.groupFactory.getNextGroupByName(self.FIRE_OBJECT_NAME)
        self.ScoreTEXTGroupInterface = self.groupFactory.getNextGroupByName(self.SCORETEXT_OBJECT_NAME)
        self.ScoreNUMGroupInterface = self.groupFactory.getNextGroupByName(self.SCORENUM_OBJECT_NAME)
        self.UFOGroupInterface = self.groupFactory.getNextGroupByName(self.UFO_OBJECT_NAME)
        self.BombGroupInterface = self.groupFactory.getNextGroupByName(self.BOMB_OBJECT_NAME)
        self.CountGroupInterface = self.groupFactory.getNextGroupByName(self.COUNT_OBJECT_NAME)
        self.BombTextNUMGroupInterface = self.groupFactory.getNextGroupByName(self.BOMBTEXTNUM_OBJECT_NAME)
        self.BaseGroupInterface = self.groupFactory.getNextGroupByName(self.BASE_OBJECT_NAME)
        self.EnemyGDGameLayerListOfList.add(self.Invader1GDGameLayerList)
        self.EnemyGDGameLayerRemoveListOfList.add(self.Invader1RemoveList)
        self.EnemyCacheGDGameLayerListOfList.add(self.Invader1CacheGDGameLayerList)
        self.EnemyGDGameLayerListOfList.add(self.Invader2GDGameLayerList)
        self.EnemyGDGameLayerRemoveListOfList.add(self.Invader2RemoveList)
        self.EnemyCacheGDGameLayerListOfList.add(self.Invader2CacheGDGameLayerList)
        self.EnemyGDGameLayerListOfList.add(self.Invader3GDGameLayerList)
        self.EnemyGDGameLayerRemoveListOfList.add(self.Invader3RemoveList)
        self.EnemyCacheGDGameLayerListOfList.add(self.Invader3CacheGDGameLayerList)
        layerManagerEventHandler: LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        @java_inherited_overloads
        class LayoutSceneLayerManagerEventListener(LayerManagerEventListener):
            def _java_defaults(self):
                vars(self).setdefault("gdGameGlobals", None)

            def _init_fields(self) -&gt; None:
                if "gdGameGlobals" not in vars(self): self.gdGameGlobals: GD0SpecialAnimationGlobals = None
            

            def __init__(self, gdGameGlobals: GD0SpecialAnimationGlobals) -&gt; None:
                __class__._java_defaults(self)
                super().__init__()
                __class__._init_fields(self)
                self.gdGameGlobals = gdGameGlobals
            

            # throws Exception
            def onDeleteLayerManagerEvent(self, layerManagerEvent: LayerManagerEvent) -&gt; None:
                from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
                from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
                layerInterface: AllBinaryLayer = layerManagerEvent.getLayerInterface()
                self.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
        self.layerManagerEventListener = java_new_inner(self, LayoutSceneLayerManagerEventListener, self)
        layerManagerEventHandler.addListener(self.layerManagerEventListener)
    

    def layerManagerEventListenerRemove(self, layerInterface: AllBinaryLayer) -&gt; None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        if self.Invader1GDGameLayerDestroyedList.contains(layerInterface):
            self.Invader1GDGameLayerDestroyedList.remove(layerInterface)
            if not (self.Invader1CacheGDGameLayerList.contains(layerInterface)):
                self.Invader1CacheGDGameLayerList.add(layerInterface)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            else:
                pass
        if self.Invader2GDGameLayerDestroyedList.contains(layerInterface):
            self.Invader2GDGameLayerDestroyedList.remove(layerInterface)
            if not (self.Invader2CacheGDGameLayerList.contains(layerInterface)):
                self.Invader2CacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.Invader3GDGameLayerDestroyedList.contains(layerInterface):
            self.Invader3GDGameLayerDestroyedList.remove(layerInterface)
            if not (self.Invader3CacheGDGameLayerList.contains(layerInterface)):
                self.Invader3CacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.ShipGDGameLayerDestroyedList.contains(layerInterface):
            self.ShipGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.ShipCacheGDGameLayerList.contains(layerInterface)):
                self.ShipCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.BackgroundGDGameLayerDestroyedList.contains(layerInterface):
            self.BackgroundGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.BackgroundCacheGDGameLayerList.contains(layerInterface)):
                self.BackgroundCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.BulletGDGameLayerDestroyedList.contains(layerInterface):
            self.BulletGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.BulletCacheGDGameLayerList.contains(layerInterface)):
                self.BulletCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.LeftGDGameLayerDestroyedList.contains(layerInterface):
            self.LeftGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.LeftCacheGDGameLayerList.contains(layerInterface)):
                self.LeftCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.RightGDGameLayerDestroyedList.contains(layerInterface):
            self.RightGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.RightCacheGDGameLayerList.contains(layerInterface)):
                self.RightCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.FireGDGameLayerDestroyedList.contains(layerInterface):
            self.FireGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.FireCacheGDGameLayerList.contains(layerInterface)):
                self.FireCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.UFOGDGameLayerDestroyedList.contains(layerInterface):
            self.UFOGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.UFOCacheGDGameLayerList.contains(layerInterface)):
                self.UFOCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.BombGDGameLayerDestroyedList.contains(layerInterface):
            self.BombGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.BombCacheGDGameLayerList.contains(layerInterface)):
                self.BombCacheGDGameLayerList.add(layerInterface)
            else:
                pass
        if self.BaseGDGameLayerDestroyedList.contains(layerInterface):
            self.BaseGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.BaseCacheGDGameLayerList.contains(layerInterface)):
                self.BaseCacheGDGameLayerList.add(layerInterface)
            else:
                pass
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.text.CustomTextAnimation import CustomTextAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.layer.behavior.DestroyOutsideBehavior import DestroyOutsideBehavior
# from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.game.layer.GDGameLayerStrings import GDGameLayerStrings
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener
# from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
# from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals


def _GD0SpecialAnimationGlobals_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0SpecialAnimationGlobals, "instance", _GD0SpecialAnimationGlobals_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_new_inner
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.layer.event.LayerManagerEventListener import LayerManagerEventListener
from org.allbinary.game.canvas.GDSceneGlobals import GDSceneGlobals


#LayoutGlobals name=Title
@java_inherited_overloads
class GD1SpecialAnimationGlobals(GDSceneGlobals):
    instance: object = None
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("commonStrings", None)
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("EMPTY_STRING", None)
        vars(self).setdefault("nullUtil", None)
        vars(self).setdefault("arrayUtil", None)
        vars(self).setdefault("groupFactory", None)
        vars(self).setdefault("gameTickDisplayInfoSingleton", None)
        vars(self).setdefault("smallIntegerSingletonFactory", None)
        vars(self).setdefault("pointFactory", None)
        vars(self).setdefault("gdNodeUtil", None)
        vars(self).setdefault("touchMotionGestureFactory", None)
        vars(self).setdefault("PROCESS_RELEASE", None)
        vars(self).setdefault("highscoreSubmissionComplete", False)
        vars(self).setdefault("graphics", None)
        vars(self).setdefault("BackgroundGDGameLayerList", None)
        vars(self).setdefault("BackgroundRemoveList", None)
        vars(self).setdefault("BackgroundRectangleList", None)
        vars(self).setdefault("TitleGDGameLayerList", None)
        vars(self).setdefault("TitleRemoveList", None)
        vars(self).setdefault("TitleRectangleList", None)
        vars(self).setdefault("Instruction1GDGameLayerList", None)
        vars(self).setdefault("Instruction1RemoveList", None)
        vars(self).setdefault("Instruction1RectangleList", None)
        vars(self).setdefault("Instruction2GDGameLayerList", None)
        vars(self).setdefault("Instruction2RemoveList", None)
        vars(self).setdefault("Instruction2RectangleList", None)
        vars(self).setdefault("Instruction1bGDGameLayerList", None)
        vars(self).setdefault("Instruction1bRemoveList", None)
        vars(self).setdefault("Instruction1bRectangleList", None)
        vars(self).setdefault("BackgroundGDInstanceGDGameLayerList", None)
        vars(self).setdefault("TitleGDInstanceGDGameLayerList", None)
        vars(self).setdefault("Instruction1GDInstanceGDGameLayerList", None)
        vars(self).setdefault("Instruction2GDInstanceGDGameLayerList", None)
        vars(self).setdefault("Instruction1bGDInstanceGDGameLayerList", None)
        vars(self).setdefault("BackgroundCacheGDGameLayerList", None)
        vars(self).setdefault("TitleCacheGDGameLayerList", None)
        vars(self).setdefault("Instruction1CacheGDGameLayerList", None)
        vars(self).setdefault("Instruction2CacheGDGameLayerList", None)
        vars(self).setdefault("Instruction1bCacheGDGameLayerList", None)
        vars(self).setdefault("BACKGROUND_OBJECT_NAME", None)
        vars(self).setdefault("TITLE_OBJECT_NAME", None)
        vars(self).setdefault("INSTRUCTION1_OBJECT_NAME", None)
        vars(self).setdefault("INSTRUCTION2_OBJECT_NAME", None)
        vars(self).setdefault("INSTRUCTION1B_OBJECT_NAME", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("gdExtensionGDNodes", None)
        vars(self).setdefault("SPRITE", None)
        vars(self).setdefault("TEXTOBJECT__TEXT", None)
        vars(self).setdefault("mouseButtonGDNode_22392", None)
        vars(self).setdefault("eventListenerInterfaceLastPoint", None)
        vars(self).setdefault("lastPointGDNode", None)
        vars(self).setdefault("inUseMotionEventListIndex", 0)
        vars(self).setdefault("processingMotionEventListIndex", 0)
        vars(self).setdefault("motionEventListOfList", None)
        vars(self).setdefault("inUseScrollingMotionEventListIndex", 0)
        vars(self).setdefault("processingScrollingMotionEventListIndex", 0)
        vars(self).setdefault("scrollingMotionEventListOfList", None)
        vars(self).setdefault("lastMotionGestureInput", None)
        vars(self).setdefault("lastScrollingMotionGestureInput", None)
        vars(self).setdefault("BackgroundGroupInterface", None)
        vars(self).setdefault("TitleGroupInterface", None)
        vars(self).setdefault("Instruction1GroupInterface", None)
        vars(self).setdefault("Instruction2GroupInterface", None)
        vars(self).setdefault("Instruction1bGroupInterface", None)
        vars(self).setdefault("BackgroundGDGameLayerDestroyedList", None)
        vars(self).setdefault("TitleGDGameLayerDestroyedList", None)
        vars(self).setdefault("Instruction1GDGameLayerDestroyedList", None)
        vars(self).setdefault("Instruction2GDGameLayerDestroyedList", None)
        vars(self).setdefault("Instruction1bGDGameLayerDestroyedList", None)
        vars(self).setdefault("layerManagerEventListener", None)

    def _init_fields(self) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.identification.GroupFactory import GroupFactory
        from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
        from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.groupFactory: GroupFactory = GroupFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gdNodeUtil: GDNodeUtil = GDNodeUtil.getInstance()
        self.touchMotionGestureFactory: TouchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        self.PROCESS_RELEASE: str = "processReleased"
        self.highscoreSubmissionComplete: bool = False
        self.graphics: Graphics = Graphics()
        self.BackgroundGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.BackgroundRemoveList: BasicArrayList = BasicArrayListD()
        self.BackgroundRectangleList: BasicArrayList = BasicArrayListD()
        self.TitleGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.TitleRemoveList: BasicArrayList = BasicArrayListD()
        self.TitleRectangleList: BasicArrayList = BasicArrayListD()
        self.Instruction1GDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Instruction1RemoveList: BasicArrayList = BasicArrayListD()
        self.Instruction1RectangleList: BasicArrayList = BasicArrayListD()
        self.Instruction2GDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Instruction2RemoveList: BasicArrayList = BasicArrayListD()
        self.Instruction2RectangleList: BasicArrayList = BasicArrayListD()
        self.Instruction1bGDGameLayerList: BasicArrayList = BasicArrayListD()
        self.Instruction1bRemoveList: BasicArrayList = BasicArrayListD()
        self.Instruction1bRectangleList: BasicArrayList = BasicArrayListD()
        self.BackgroundGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.TitleGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1GDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction2GDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1bGDInstanceGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BackgroundCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.TitleCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1CacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction2CacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1bCacheGDGameLayerList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.BACKGROUND_OBJECT_NAME: str = "Background"
        self.TITLE_OBJECT_NAME: str = "Title"
        self.INSTRUCTION1_OBJECT_NAME: str = "Instruction1"
        self.INSTRUCTION2_OBJECT_NAME: str = "Instruction2"
        self.INSTRUCTION1B_OBJECT_NAME: str = "Instruction1b"
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.SPRITE: str = self.gameGlobals.SPRITE
        self.TEXTOBJECT__TEXT: str = self.gameGlobals.TEXTOBJECT__TEXT
        self.mouseButtonGDNode_22392: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.eventListenerInterfaceLastPoint: GDMotionGestureEventListener = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        self.lastPointGDNode: GDNode = self.gdNodeUtil.NULL_GDNODE
        self.inUseMotionEventListIndex: int = 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        self.processingMotionEventListIndex: int = 0
        self.motionEventListOfList: list[BasicArrayList] = [BasicArrayListD(), BasicArrayListD()]
        self.inUseScrollingMotionEventListIndex: int = 0
        self.processingScrollingMotionEventListIndex: int = 0
        self.scrollingMotionEventListOfList: list[BasicArrayList] = [BasicArrayListD(), BasicArrayListD()]
        self.lastMotionGestureInput: MotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
        self.lastScrollingMotionGestureInput: MotionGestureInput = self.touchMotionGestureFactory.NO_MOTION
        if "BackgroundGroupInterface" not in vars(self): self.BackgroundGroupInterface: Group = None
        if "TitleGroupInterface" not in vars(self): self.TitleGroupInterface: Group = None
        if "Instruction1GroupInterface" not in vars(self): self.Instruction1GroupInterface: Group = None
        if "Instruction2GroupInterface" not in vars(self): self.Instruction2GroupInterface: Group = None
        if "Instruction1bGroupInterface" not in vars(self): self.Instruction1bGroupInterface: Group = None
        self.BackgroundGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.TitleGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1GDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction2GDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        self.Instruction1bGDGameLayerDestroyedList: BasicArrayList = BasicArrayList(self.nullUtil.NULL_OBJECT_ARRAY)
        if "layerManagerEventListener" not in vars(self): self.layerManagerEventListener: LayerManagerEventListener = None
    

    @staticmethod
    def getInstanceOrCreate() -&gt; GD1SpecialAnimationGlobals:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1SpecialAnimationGlobals.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1SpecialAnimationGlobals.instance = GD1SpecialAnimationGlobals()
        return GD1SpecialAnimationGlobals.instance
    

    @staticmethod
    def getInstance() -&gt; GD1SpecialAnimationGlobals:
        return GD1SpecialAnimationGlobals.instance
    

    def reset(self) -&gt; None:
        pass
    

    def __init__(self) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
        from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
        super().__init__()
        __class__._init_fields(self)
        scale: float = GD1LayoutUtil.getInstance().scale
        scaleLayout: int = 1
        scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        self.BackgroundGroupInterface = self.groupFactory.getNextGroupByName(self.BACKGROUND_OBJECT_NAME)
        self.TitleGroupInterface = self.groupFactory.getNextGroupByName(self.TITLE_OBJECT_NAME)
        self.Instruction1GroupInterface = self.groupFactory.getNextGroupByName(self.INSTRUCTION1_OBJECT_NAME)
        self.Instruction2GroupInterface = self.groupFactory.getNextGroupByName(self.INSTRUCTION2_OBJECT_NAME)
        self.Instruction1bGroupInterface = self.groupFactory.getNextGroupByName(self.INSTRUCTION1B_OBJECT_NAME)
        layerManagerEventHandler: LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        @java_inherited_overloads
        class LayoutSceneLayerManagerEventListener(LayerManagerEventListener):
            def _java_defaults(self):
                vars(self).setdefault("gdGameGlobals", None)

            def _init_fields(self) -&gt; None:
                if "gdGameGlobals" not in vars(self): self.gdGameGlobals: GD1SpecialAnimationGlobals = None
            

            def __init__(self, gdGameGlobals: GD1SpecialAnimationGlobals) -&gt; None:
                __class__._java_defaults(self)
                super().__init__()
                __class__._init_fields(self)
                self.gdGameGlobals = gdGameGlobals
            

            # throws Exception
            def onDeleteLayerManagerEvent(self, layerManagerEvent: LayerManagerEvent) -&gt; None:
                from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
                from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
                layerInterface: AllBinaryLayer = layerManagerEvent.getLayerInterface()
                self.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
        self.layerManagerEventListener = java_new_inner(self, LayoutSceneLayerManagerEventListener, self)
        layerManagerEventHandler.addListener(self.layerManagerEventListener)
    

    def layerManagerEventListenerRemove(self, layerInterface: AllBinaryLayer) -&gt; None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        if self.BackgroundGDGameLayerDestroyedList.contains(layerInterface):
            self.BackgroundGDGameLayerDestroyedList.remove(layerInterface)
            if not (self.BackgroundCacheGDGameLayerList.contains(layerInterface)):
                self.BackgroundCacheGDGameLayerList.add(layerInterface)
            else:
                pass
# from javax.microedition.lcdui.Font import Font
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.text.CustomTextAnimation import CustomTextAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.layer.behavior.DestroyOutsideBehavior import DestroyOutsideBehavior
# from org.allbinary.game.layer.behavior.GDBehavior import GDBehavior
# from org.allbinary.game.layer.SWTUtil import SWTUtil
# from org.allbinary.game.layer.GDGameLayerStrings import GDGameLayerStrings
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDNodes import GDNodes
# from org.allbinary.game.layout.GDNodeUtil import GDNodeUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener import BaseMotionGestureEventListener
# from org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener import GDMotionGestureEventListener
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
# from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
# from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDUtil import GDUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals


def _GD1SpecialAnimationGlobals_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1SpecialAnimationGlobals, "instance", _GD1SpecialAnimationGlobals_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
