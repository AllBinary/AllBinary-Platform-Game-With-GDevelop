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
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "groupFactory" (&lt;- JR.callStatic "GroupFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gdNodeUtil" (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "PROCESS_RELEASE" (JV.str "processReleased")
    JR.setField this "highscoreSubmissionComplete" (JV.bool false)
    JR.setField this "LandscapeBasesGDNode" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "PortraitBasesGDNode" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "graphics" (&lt;- JR.new "Graphics" #[])
    JR.setField this "ENEMY_OBJECT_GROUPS_NAME" (JV.str "Enemy")
    JR.setField this "EnemyGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "ENEMY_OBJECT_GROUPS_NAME")])
    JR.setField this "EnemyGDGameLayerListOfList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "EnemyGDGameLayerRemoveListOfList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "EnemyCacheGDGameLayerListOfList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "EnemyGDConditionWithGroupActionsList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader1GDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader1RemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader1RectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "INVADER" (JV.str "Invader")
    JR.setField this "Invader2GDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader2RemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader2RectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader3GDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader3RemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader3RectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ShipGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ShipRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ShipRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "SHIP" (JV.str "Ship")
    JR.setField this "BackgroundGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BulletGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BulletRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BulletRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "LeftGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "LeftRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "LeftRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "RightGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "RightRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "RightRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "FireGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "FireRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "FireRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreTEXTGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreTEXTRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreTEXTRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreNUMGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreNUMRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ScoreNUMRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "UFOGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "UFORemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "UFORectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "CountGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "CountRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "CountRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombTextNUMGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombTextNUMRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombTextNUMRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BaseGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BaseRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BaseRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ShipGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BackgroundGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "LeftGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "RightGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "FireGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreTEXTGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreNUMGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "CountGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BombTextNUMGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BaseGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "destroyOutsideBehavior" (&lt;- JR.new "DestroyOutsideBehavior" #[])
    JR.setField this "Invader1CacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Invader2CacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Invader3CacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ShipCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BackgroundCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BulletCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "LeftCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "RightCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "FireCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreTEXTCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreNUMCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "UFOCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BombCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "CountCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BombTextNUMCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BaseCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "INVADER1_OBJECT_NAME" (JV.str "Invader1")
    JR.setField this "INVADER2_OBJECT_NAME" (JV.str "Invader2")
    JR.setField this "INVADER3_OBJECT_NAME" (JV.str "Invader3")
    JR.setField this "SHIP_OBJECT_NAME" (JV.str "Ship")
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    JR.setField this "BACKGROUND_OBJECT_NAME" (JV.str "Background")
    JR.setField this "BULLET_OBJECT_NAME" (JV.str "Bullet")
    JR.setField this "LEFT_OBJECT_NAME" (JV.str "Left")
    JR.setField this "RIGHT_OBJECT_NAME" (JV.str "Right")
    JR.setField this "FIRE_OBJECT_NAME" (JV.str "Fire")
    JR.setField this "SCORETEXT_OBJECT_NAME" (JV.str "ScoreTEXT")
    JR.setField this "SCORENUM_OBJECT_NAME" (JV.str "ScoreNUM")
    JR.setField this "UFO_OBJECT_NAME" (JV.str "UFO")
    JR.setField this "BOMB_OBJECT_NAME" (JV.str "Bomb")
    JR.setField this "COUNT_OBJECT_NAME" (JV.str "Count")
    JR.setField this "BOMBTEXTNUM_OBJECT_NAME" (JV.str "BombTextNUM")
    JR.setField this "BASE_OBJECT_NAME" (JV.str "Base")
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "SPRITE" (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "SPRITE")
    JR.setField this "TEXTOBJECT__TEXT" (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "TEXTOBJECT__TEXT")
    JR.setField this "enemyDirection" (JR.asI (JV.int 0))
    JR.setField this "enemyCount" (JR.asI (JV.int 0))
    JR.setField this "delayNominator" (JR.asI (JV.int 0))
    JR.setField this "enemyRow" (JR.asI (JV.int 0))
    JR.setField this "invader1Count" (JR.asI (JV.int 0))
    JR.setField this "invader2Count" (JR.asI (JV.int 0))
    JR.setField this "invader3Count" (JR.asI (JV.int 0))
    JR.setField this "UFOTime" (JR.asJ (JV.long 0))
    JR.setField this "bombCount" (JR.asI (JV.int 0))
    JR.setField this "randomValue" (JR.asI (JV.int 0))
    JR.setField this "BOMB_MAX" (JR.asI (JV.int 0))
    JR.setField this "bombFrequency" (JR.asI (JV.int 0))
    JR.setField this "InvaderTimerTimeDelayHelper" (&lt;- JR.new "TimeDelayHelper" #[(JR.toI ((&lt;- JR.div (&lt;- JR.mul (JV.int 1000) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField this "delayNominator")])) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "GlobalVariable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "defaultDenominator")]))))])
    JR.setField this "mouseButtonGDNode_19564" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "UFOTimerTimeDelayHelper" (&lt;- JR.new "TimeDelayHelper" #[((&lt;- JR.mul (JV.int 1000) (JV.int 15)))])
    JR.setField this "eventListenerInterfaceLastPoint" (&lt;- JR.getStatic "GDMotionGestureEventListener" "NULL_GD_MOTION_GESTURE_EVENT_LISTENER")
    JR.setField this "lastPointGDNode" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "inUseMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "processingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "motionEventListOfList" (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "BasicArrayListD" #[]), (&lt;- JR.new "BasicArrayListD" #[])])
    JR.setField this "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "processingScrollingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "scrollingMotionEventListOfList" (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "BasicArrayListD" #[]), (&lt;- JR.new "BasicArrayListD" #[])])
    JR.setField this "lastMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    JR.setField this "lastScrollingMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    JR.setField this "Invader1GDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Invader2GDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Invader3GDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ShipGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BackgroundGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BulletGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "LeftGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "RightGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "FireGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreTEXTGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "ScoreNUMGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "UFOGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BombGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "CountGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BombTextNUMGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BaseGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationGlobals" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationGlobals" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationGlobals" "instance" (&lt;- JR.new "GD0SpecialAnimationGlobals" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationGlobals" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimationGlobals" "instance")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "enemyDirection" (JR.asI (JV.int 0))
    JR.setField this "enemyCount" (JR.asI (JV.int 0))
    JR.setField this "delayNominator" (JR.asI (JV.int 0))
    JR.setField this "enemyRow" (JR.asI (JV.int 0))
    JR.setField this "invader1Count" (JR.asI (JV.int 0))
    JR.setField this "invader2Count" (JR.asI (JV.int 0))
    JR.setField this "invader3Count" (JR.asI (JV.int 0))
    JR.setField this "UFOTime" (JR.asJ (JV.long 0))
    JR.setField this "bombCount" (JR.asI (JV.int 0))
    JR.setField this "randomValue" (JR.asI (JV.int 0))
    JR.setField this "BOMB_MAX" (JR.asI (JV.int 0))
    JR.setField this "bombFrequency" (JR.asI (JV.int 0))
    pure JV.null


def m_layerManagerEventListenerRemove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "Invader1GDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader1GDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "Invader1CacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader1CacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "Invader2GDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader2GDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "Invader2CacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader2CacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "Invader3GDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader3GDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "Invader3CacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "Invader3CacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "ShipGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "ShipGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "ShipCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "ShipCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "BackgroundGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "BackgroundGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "BackgroundCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "BackgroundCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "BulletGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.getField this "BulletGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "BulletCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "BulletCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "LeftGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "LeftGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "LeftCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "LeftCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "RightGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "RightGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "RightCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "RightCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "FireGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "FireGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "FireCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "FireCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "UFOGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "UFOGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "UFOCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "UFOCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "BombGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "BombGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "BombCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "BombCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "BaseGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "BaseGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "BaseCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "BaseCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDSceneGlobals" this #[]
    let _ &lt;- jfields this
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    JR.setField this "Invader1GroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INVADER1_OBJECT_NAME")])
    JR.setField this "Invader2GroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INVADER2_OBJECT_NAME")])
    JR.setField this "Invader3GroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INVADER3_OBJECT_NAME")])
    JR.setField this "ShipGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "SHIP_OBJECT_NAME")])
    JR.setField this "BackgroundGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BACKGROUND_OBJECT_NAME")])
    JR.setField this "BulletGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BULLET_OBJECT_NAME")])
    JR.setField this "LeftGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "LEFT_OBJECT_NAME")])
    JR.setField this "RightGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "RIGHT_OBJECT_NAME")])
    JR.setField this "FireGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "FIRE_OBJECT_NAME")])
    JR.setField this "ScoreTEXTGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "SCORETEXT_OBJECT_NAME")])
    JR.setField this "ScoreNUMGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "SCORENUM_OBJECT_NAME")])
    JR.setField this "UFOGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "UFO_OBJECT_NAME")])
    JR.setField this "BombGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BOMB_OBJECT_NAME")])
    JR.setField this "CountGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "COUNT_OBJECT_NAME")])
    JR.setField this "BombTextNUMGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BOMBTEXTNUM_OBJECT_NAME")])
    JR.setField this "BaseGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BASE_OBJECT_NAME")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader1GDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerRemoveListOfList") "add_1" #[(&lt;- JR.getField this "Invader1RemoveList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyCacheGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader1CacheGDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader2GDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerRemoveListOfList") "add_1" #[(&lt;- JR.getField this "Invader2RemoveList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyCacheGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader2CacheGDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader3GDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerRemoveListOfList") "add_1" #[(&lt;- JR.getField this "Invader3RemoveList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyCacheGDGameLayerListOfList") "add_1" #[(&lt;- JR.getField this "Invader3CacheGDGameLayerList")])
    let mut l_layerManagerEventHandler : JV := (&lt;- JR.callStatic "LayerManagerEventHandler" "getInstance_0" #[])
    pure ()
    JR.setField this "layerManagerEventListener" (&lt;- JR.newWith "GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" this #[] #[this])
    let _ := (&lt;- JR.call l_layerManagerEventHandler "addListener_1" #[(&lt;- JR.getField this "layerManagerEventListener")])
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGlobals",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGlobals",
    super := "GDSceneGlobals",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("groupFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("pointFactory", JV.null), ("gdNodeUtil", JV.null), ("touchMotionGestureFactory", JV.null), ("PROCESS_RELEASE", JV.null), ("highscoreSubmissionComplete", (JV.bool false)), ("LandscapeBasesGDNode", JV.null), ("PortraitBasesGDNode", JV.null), ("graphics", JV.null), ("ENEMY_OBJECT_GROUPS_NAME", JV.null), ("EnemyGroupInterface", JV.null), ("EnemyGDGameLayerListOfList", JV.null), ("EnemyGDGameLayerRemoveListOfList", JV.null), ("EnemyCacheGDGameLayerListOfList", JV.null), ("EnemyGDConditionWithGroupActionsList", JV.null), ("Invader1GDGameLayerList", JV.null), ("Invader1RemoveList", JV.null), ("Invader1RectangleList", JV.null), ("INVADER", JV.null), ("Invader2GDGameLayerList", JV.null), ("Invader2RemoveList", JV.null), ("Invader2RectangleList", JV.null), ("Invader3GDGameLayerList", JV.null), ("Invader3RemoveList", JV.null), ("Invader3RectangleList", JV.null), ("ShipGDGameLayerList", JV.null), ("ShipRemoveList", JV.null), ("ShipRectangleList", JV.null), ("SHIP", JV.null), ("BackgroundGDGameLayerList", JV.null), ("BackgroundRemoveList", JV.null), ("BackgroundRectangleList", JV.null), ("BulletGDGameLayerList", JV.null), ("BulletRemoveList", JV.null), ("BulletRectangleList", JV.null), ("LeftGDGameLayerList", JV.null), ("LeftRemoveList", JV.null), ("LeftRectangleList", JV.null), ("RightGDGameLayerList", JV.null), ("RightRemoveList", JV.null), ("RightRectangleList", JV.null), ("FireGDGameLayerList", JV.null), ("FireRemoveList", JV.null), ("FireRectangleList", JV.null), ("ScoreTEXTGDGameLayerList", JV.null), ("ScoreTEXTRemoveList", JV.null), ("ScoreTEXTRectangleList", JV.null), ("ScoreNUMGDGameLayerList", JV.null), ("ScoreNUMRemoveList", JV.null), ("ScoreNUMRectangleList", JV.null), ("UFOGDGameLayerList", JV.null), ("UFORemoveList", JV.null), ("UFORectangleList", JV.null), ("BombGDGameLayerList", JV.null), ("BombRemoveList", JV.null), ("BombRectangleList", JV.null), ("CountGDGameLayerList", JV.null), ("CountRemoveList", JV.null), ("CountRectangleList", JV.null), ("BombTextNUMGDGameLayerList", JV.null), ("BombTextNUMRemoveList", JV.null), ("BombTextNUMRectangleList", JV.null), ("BaseGDGameLayerList", JV.null), ("BaseRemoveList", JV.null), ("BaseRectangleList", JV.null), ("ShipGDInstanceGDGameLayerList", JV.null), ("BackgroundGDInstanceGDGameLayerList", JV.null), ("LeftGDInstanceGDGameLayerList", JV.null), ("RightGDInstanceGDGameLayerList", JV.null), ("FireGDInstanceGDGameLayerList", JV.null), ("ScoreTEXTGDInstanceGDGameLayerList", JV.null), ("ScoreNUMGDInstanceGDGameLayerList", JV.null), ("CountGDInstanceGDGameLayerList", JV.null), ("BombTextNUMGDInstanceGDGameLayerList", JV.null), ("BaseGDInstanceGDGameLayerList", JV.null), ("destroyOutsideBehavior", JV.null), ("Invader1CacheGDGameLayerList", JV.null), ("Invader2CacheGDGameLayerList", JV.null), ("Invader3CacheGDGameLayerList", JV.null), ("ShipCacheGDGameLayerList", JV.null), ("BackgroundCacheGDGameLayerList", JV.null), ("BulletCacheGDGameLayerList", JV.null), ("LeftCacheGDGameLayerList", JV.null), ("RightCacheGDGameLayerList", JV.null), ("FireCacheGDGameLayerList", JV.null), ("ScoreTEXTCacheGDGameLayerList", JV.null), ("ScoreNUMCacheGDGameLayerList", JV.null), ("UFOCacheGDGameLayerList", JV.null), ("BombCacheGDGameLayerList", JV.null), ("CountCacheGDGameLayerList", JV.null), ("BombTextNUMCacheGDGameLayerList", JV.null), ("BaseCacheGDGameLayerList", JV.null), ("INVADER1_OBJECT_NAME", JV.null), ("INVADER2_OBJECT_NAME", JV.null), ("INVADER3_OBJECT_NAME", JV.null), ("SHIP_OBJECT_NAME", JV.null), ("BACKGROUND_OBJECT_NAME", JV.null), ("BULLET_OBJECT_NAME", JV.null), ("LEFT_OBJECT_NAME", JV.null), ("RIGHT_OBJECT_NAME", JV.null), ("FIRE_OBJECT_NAME", JV.null), ("SCORETEXT_OBJECT_NAME", JV.null), ("SCORENUM_OBJECT_NAME", JV.null), ("UFO_OBJECT_NAME", JV.null), ("BOMB_OBJECT_NAME", JV.null), ("COUNT_OBJECT_NAME", JV.null), ("BOMBTEXTNUM_OBJECT_NAME", JV.null), ("BASE_OBJECT_NAME", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("SPRITE", JV.null), ("TEXTOBJECT__TEXT", JV.null), ("enemyDirection", (JV.int 0)), ("enemyCount", (JV.int 0)), ("delayNominator", (JV.int 0)), ("enemyRow", (JV.int 0)), ("invader1Count", (JV.int 0)), ("invader2Count", (JV.int 0)), ("invader3Count", (JV.int 0)), ("UFOTime", (JV.long 0)), ("bombCount", (JV.int 0)), ("randomValue", (JV.int 0)), ("BOMB_MAX", (JV.int 0)), ("bombFrequency", (JV.int 0)), ("InvaderTimerTimeDelayHelper", JV.null), ("mouseButtonGDNode_19564", JV.null), ("UFOTimerTimeDelayHelper", JV.null), ("eventListenerInterfaceLastPoint", JV.null), ("lastPointGDNode", JV.null), ("inUseMotionEventListIndex", (JV.int 0)), ("processingMotionEventListIndex", (JV.int 0)), ("motionEventListOfList", JV.null), ("inUseScrollingMotionEventListIndex", (JV.int 0)), ("processingScrollingMotionEventListIndex", (JV.int 0)), ("scrollingMotionEventListOfList", JV.null), ("lastMotionGestureInput", JV.null), ("lastScrollingMotionGestureInput", JV.null), ("Invader1GroupInterface", JV.null), ("Invader2GroupInterface", JV.null), ("Invader3GroupInterface", JV.null), ("ShipGroupInterface", JV.null), ("BackgroundGroupInterface", JV.null), ("BulletGroupInterface", JV.null), ("LeftGroupInterface", JV.null), ("RightGroupInterface", JV.null), ("FireGroupInterface", JV.null), ("ScoreTEXTGroupInterface", JV.null), ("ScoreNUMGroupInterface", JV.null), ("UFOGroupInterface", JV.null), ("BombGroupInterface", JV.null), ("CountGroupInterface", JV.null), ("BombTextNUMGroupInterface", JV.null), ("BaseGroupInterface", JV.null), ("Invader1GDGameLayerDestroyedList", JV.null), ("Invader2GDGameLayerDestroyedList", JV.null), ("Invader3GDGameLayerDestroyedList", JV.null), ("ShipGDGameLayerDestroyedList", JV.null), ("BackgroundGDGameLayerDestroyedList", JV.null), ("BulletGDGameLayerDestroyedList", JV.null), ("LeftGDGameLayerDestroyedList", JV.null), ("RightGDGameLayerDestroyedList", JV.null), ("FireGDGameLayerDestroyedList", JV.null), ("ScoreTEXTGDGameLayerDestroyedList", JV.null), ("ScoreNUMGDGameLayerDestroyedList", JV.null), ("UFOGDGameLayerDestroyedList", JV.null), ("BombGDGameLayerDestroyedList", JV.null), ("CountGDGameLayerDestroyedList", JV.null), ("BombTextNUMGDGameLayerDestroyedList", JV.null), ("BaseGDGameLayerDestroyedList", JV.null), ("layerManagerEventListener", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("layerManagerEventListenerRemove_1", #["AllBinaryLayer"], false, m_layerManagerEventListenerRemove_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGlobals


namespace jclass_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onDeleteLayerManagerEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManagerEvent : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (&lt;- JR.call l_layerManagerEvent "getLayerInterface_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGameGlobals") "layerManagerEventListenerRemove_1" #[l_layerInterface])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameGlobals : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "LayerManagerEventListener" this #[]
    let _ &lt;- jfields this
    JR.setField this "gdGameGlobals" l_gdGameGlobals
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
    super := "LayerManagerEventListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdGameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("onDeleteLayerManagerEvent_1", #["LayerManagerEvent"], false, m_onDeleteLayerManagerEvent_1), 
        ("jinit_1", #["GD0SpecialAnimationGlobals"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "groupFactory" (&lt;- JR.callStatic "GroupFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "gdNodeUtil" (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "PROCESS_RELEASE" (JV.str "processReleased")
    JR.setField this "highscoreSubmissionComplete" (JV.bool false)
    JR.setField this "graphics" (&lt;- JR.new "Graphics" #[])
    JR.setField this "BackgroundGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "TitleGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "TitleRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "TitleRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1GDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1RemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1RectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction2GDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction2RemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction2RectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1bGDGameLayerList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1bRemoveList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Instruction1bRectangleList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "TitleGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1GDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction2GDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1bGDInstanceGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BackgroundCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "TitleCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1CacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction2CacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1bCacheGDGameLayerList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "BACKGROUND_OBJECT_NAME" (JV.str "Background")
    JR.setField this "TITLE_OBJECT_NAME" (JV.str "Title")
    JR.setField this "INSTRUCTION1_OBJECT_NAME" (JV.str "Instruction1")
    JR.setField this "INSTRUCTION2_OBJECT_NAME" (JV.str "Instruction2")
    JR.setField this "INSTRUCTION1B_OBJECT_NAME" (JV.str "Instruction1b")
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "SPRITE" (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "SPRITE")
    JR.setField this "TEXTOBJECT__TEXT" (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "TEXTOBJECT__TEXT")
    JR.setField this "mouseButtonGDNode_22392" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "eventListenerInterfaceLastPoint" (&lt;- JR.getStatic "GDMotionGestureEventListener" "NULL_GD_MOTION_GESTURE_EVENT_LISTENER")
    JR.setField this "lastPointGDNode" (&lt;- JR.getField (&lt;- JR.getField this "gdNodeUtil") "NULL_GDNODE")
    JR.setField this "inUseMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "processingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "motionEventListOfList" (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "BasicArrayListD" #[]), (&lt;- JR.new "BasicArrayListD" #[])])
    JR.setField this "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "processingScrollingMotionEventListIndex" (JR.asI (JV.int 0))
    JR.setField this "scrollingMotionEventListOfList" (&lt;- JR.arrayOf "L" #[(&lt;- JR.new "BasicArrayListD" #[]), (&lt;- JR.new "BasicArrayListD" #[])])
    JR.setField this "lastMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    JR.setField this "lastScrollingMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    JR.setField this "BackgroundGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "TitleGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1GDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction2GDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    JR.setField this "Instruction1bGDGameLayerDestroyedList" (&lt;- JR.new "BasicArrayList" #[(&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationGlobals" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationGlobals" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationGlobals" "instance" (&lt;- JR.new "GD1SpecialAnimationGlobals" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationGlobals" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimationGlobals" "instance")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_layerManagerEventListenerRemove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "BackgroundGDGameLayerDestroyedList") "contains_1" #[l_layerInterface]) then
        let _ := (&lt;- JR.call (&lt;- JR.getField this "BackgroundGDGameLayerDestroyedList") "remove_1" #[l_layerInterface])
        if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.getField this "BackgroundCacheGDGameLayerList") "contains_1" #[l_layerInterface])) then
            let _ := (&lt;- JR.call (&lt;- JR.getField this "BackgroundCacheGDGameLayerList") "add_1" #[l_layerInterface])
            pure ()
        else
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDSceneGlobals" this #[]
    let _ &lt;- jfields this
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    JR.setField this "BackgroundGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "BACKGROUND_OBJECT_NAME")])
    JR.setField this "TitleGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "TITLE_OBJECT_NAME")])
    JR.setField this "Instruction1GroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INSTRUCTION1_OBJECT_NAME")])
    JR.setField this "Instruction2GroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INSTRUCTION2_OBJECT_NAME")])
    JR.setField this "Instruction1bGroupInterface" (&lt;- JR.call (&lt;- JR.getField this "groupFactory") "getNextGroupByName_1" #[(&lt;- JR.getField this "INSTRUCTION1B_OBJECT_NAME")])
    let mut l_layerManagerEventHandler : JV := (&lt;- JR.callStatic "LayerManagerEventHandler" "getInstance_0" #[])
    pure ()
    JR.setField this "layerManagerEventListener" (&lt;- JR.newWith "GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" this #[] #[this])
    let _ := (&lt;- JR.call l_layerManagerEventHandler "addListener_1" #[(&lt;- JR.getField this "layerManagerEventListener")])
    pure this

initialize JR.registerClass {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    name := "GD1SpecialAnimationGlobals",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGlobals",
    super := "GDSceneGlobals",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("groupFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("pointFactory", JV.null), ("gdNodeUtil", JV.null), ("touchMotionGestureFactory", JV.null), ("PROCESS_RELEASE", JV.null), ("highscoreSubmissionComplete", (JV.bool false)), ("graphics", JV.null), ("BackgroundGDGameLayerList", JV.null), ("BackgroundRemoveList", JV.null), ("BackgroundRectangleList", JV.null), ("TitleGDGameLayerList", JV.null), ("TitleRemoveList", JV.null), ("TitleRectangleList", JV.null), ("Instruction1GDGameLayerList", JV.null), ("Instruction1RemoveList", JV.null), ("Instruction1RectangleList", JV.null), ("Instruction2GDGameLayerList", JV.null), ("Instruction2RemoveList", JV.null), ("Instruction2RectangleList", JV.null), ("Instruction1bGDGameLayerList", JV.null), ("Instruction1bRemoveList", JV.null), ("Instruction1bRectangleList", JV.null), ("BackgroundGDInstanceGDGameLayerList", JV.null), ("TitleGDInstanceGDGameLayerList", JV.null), ("Instruction1GDInstanceGDGameLayerList", JV.null), ("Instruction2GDInstanceGDGameLayerList", JV.null), ("Instruction1bGDInstanceGDGameLayerList", JV.null), ("BackgroundCacheGDGameLayerList", JV.null), ("TitleCacheGDGameLayerList", JV.null), ("Instruction1CacheGDGameLayerList", JV.null), ("Instruction2CacheGDGameLayerList", JV.null), ("Instruction1bCacheGDGameLayerList", JV.null), ("BACKGROUND_OBJECT_NAME", JV.null), ("TITLE_OBJECT_NAME", JV.null), ("INSTRUCTION1_OBJECT_NAME", JV.null), ("INSTRUCTION2_OBJECT_NAME", JV.null), ("INSTRUCTION1B_OBJECT_NAME", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("SPRITE", JV.null), ("TEXTOBJECT__TEXT", JV.null), ("mouseButtonGDNode_22392", JV.null), ("eventListenerInterfaceLastPoint", JV.null), ("lastPointGDNode", JV.null), ("inUseMotionEventListIndex", (JV.int 0)), ("processingMotionEventListIndex", (JV.int 0)), ("motionEventListOfList", JV.null), ("inUseScrollingMotionEventListIndex", (JV.int 0)), ("processingScrollingMotionEventListIndex", (JV.int 0)), ("scrollingMotionEventListOfList", JV.null), ("lastMotionGestureInput", JV.null), ("lastScrollingMotionGestureInput", JV.null), ("BackgroundGroupInterface", JV.null), ("TitleGroupInterface", JV.null), ("Instruction1GroupInterface", JV.null), ("Instruction2GroupInterface", JV.null), ("Instruction1bGroupInterface", JV.null), ("BackgroundGDGameLayerDestroyedList", JV.null), ("TitleGDGameLayerDestroyedList", JV.null), ("Instruction1GDGameLayerDestroyedList", JV.null), ("Instruction2GDGameLayerDestroyedList", JV.null), ("Instruction1bGDGameLayerDestroyedList", JV.null), ("layerManagerEventListener", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("layerManagerEventListenerRemove_1", #["AllBinaryLayer"], false, m_layerManagerEventListenerRemove_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGlobals


namespace jclass_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onDeleteLayerManagerEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManagerEvent : JV := (JR.arg jargs 0)
    let mut l_layerInterface : JV := (&lt;- JR.call l_layerManagerEvent "getLayerInterface_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGameGlobals") "layerManagerEventListenerRemove_1" #[l_layerInterface])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameGlobals : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "LayerManagerEventListener" this #[]
    let _ &lt;- jfields this
    JR.setField this "gdGameGlobals" l_gdGameGlobals
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
    super := "LayerManagerEventListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdGameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("onDeleteLayerManagerEvent_1", #["LayerManagerEvent"], false, m_onDeleteLayerManagerEvent_1), 
        ("jinit_1", #["GD1SpecialAnimationGlobals"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener


</xsl:text>
</xsl:template>
</xsl:stylesheet>
