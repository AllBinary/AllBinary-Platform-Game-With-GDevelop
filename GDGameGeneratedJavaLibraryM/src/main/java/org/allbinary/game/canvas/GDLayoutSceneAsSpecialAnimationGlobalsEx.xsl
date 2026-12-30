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

#LayoutGlobals name=Phase1
defmodule GD0SpecialAnimationGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDSceneGlobals
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_layerManagerEventListenerRemove), do: AllBinaryLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :groupFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gdNodeUtil, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :PROCESS_RELEASE, nil)
    JR.put(this, :highscoreSubmissionComplete, false)
    JR.put(this, :LandscapeBasesGDNode, nil)
    JR.put(this, :PortraitBasesGDNode, nil)
    JR.put(this, :graphics, nil)
    JR.put(this, :ENEMY_OBJECT_GROUPS_NAME, nil)
    JR.put(this, :EnemyGroupInterface, nil)
    JR.put(this, :EnemyGDGameLayerListOfList, nil)
    JR.put(this, :EnemyGDGameLayerRemoveListOfList, nil)
    JR.put(this, :EnemyCacheGDGameLayerListOfList, nil)
    JR.put(this, :EnemyGDConditionWithGroupActionsList, nil)
    JR.put(this, :Invader1GDGameLayerList, nil)
    JR.put(this, :Invader1RemoveList, nil)
    JR.put(this, :Invader1RectangleList, nil)
    JR.put(this, :INVADER, nil)
    JR.put(this, :Invader2GDGameLayerList, nil)
    JR.put(this, :Invader2RemoveList, nil)
    JR.put(this, :Invader2RectangleList, nil)
    JR.put(this, :Invader3GDGameLayerList, nil)
    JR.put(this, :Invader3RemoveList, nil)
    JR.put(this, :Invader3RectangleList, nil)
    JR.put(this, :ShipGDGameLayerList, nil)
    JR.put(this, :ShipRemoveList, nil)
    JR.put(this, :ShipRectangleList, nil)
    JR.put(this, :SHIP, nil)
    JR.put(this, :BackgroundGDGameLayerList, nil)
    JR.put(this, :BackgroundRemoveList, nil)
    JR.put(this, :BackgroundRectangleList, nil)
    JR.put(this, :BulletGDGameLayerList, nil)
    JR.put(this, :BulletRemoveList, nil)
    JR.put(this, :BulletRectangleList, nil)
    JR.put(this, :LeftGDGameLayerList, nil)
    JR.put(this, :LeftRemoveList, nil)
    JR.put(this, :LeftRectangleList, nil)
    JR.put(this, :RightGDGameLayerList, nil)
    JR.put(this, :RightRemoveList, nil)
    JR.put(this, :RightRectangleList, nil)
    JR.put(this, :FireGDGameLayerList, nil)
    JR.put(this, :FireRemoveList, nil)
    JR.put(this, :FireRectangleList, nil)
    JR.put(this, :ScoreTEXTGDGameLayerList, nil)
    JR.put(this, :ScoreTEXTRemoveList, nil)
    JR.put(this, :ScoreTEXTRectangleList, nil)
    JR.put(this, :ScoreNUMGDGameLayerList, nil)
    JR.put(this, :ScoreNUMRemoveList, nil)
    JR.put(this, :ScoreNUMRectangleList, nil)
    JR.put(this, :UFOGDGameLayerList, nil)
    JR.put(this, :UFORemoveList, nil)
    JR.put(this, :UFORectangleList, nil)
    JR.put(this, :BombGDGameLayerList, nil)
    JR.put(this, :BombRemoveList, nil)
    JR.put(this, :BombRectangleList, nil)
    JR.put(this, :CountGDGameLayerList, nil)
    JR.put(this, :CountRemoveList, nil)
    JR.put(this, :CountRectangleList, nil)
    JR.put(this, :BombTextNUMGDGameLayerList, nil)
    JR.put(this, :BombTextNUMRemoveList, nil)
    JR.put(this, :BombTextNUMRectangleList, nil)
    JR.put(this, :BaseGDGameLayerList, nil)
    JR.put(this, :BaseRemoveList, nil)
    JR.put(this, :BaseRectangleList, nil)
    JR.put(this, :ShipGDInstanceGDGameLayerList, nil)
    JR.put(this, :BackgroundGDInstanceGDGameLayerList, nil)
    JR.put(this, :LeftGDInstanceGDGameLayerList, nil)
    JR.put(this, :RightGDInstanceGDGameLayerList, nil)
    JR.put(this, :FireGDInstanceGDGameLayerList, nil)
    JR.put(this, :ScoreTEXTGDInstanceGDGameLayerList, nil)
    JR.put(this, :ScoreNUMGDInstanceGDGameLayerList, nil)
    JR.put(this, :CountGDInstanceGDGameLayerList, nil)
    JR.put(this, :BombTextNUMGDInstanceGDGameLayerList, nil)
    JR.put(this, :BaseGDInstanceGDGameLayerList, nil)
    JR.put(this, :destroyOutsideBehavior, nil)
    JR.put(this, :Invader1CacheGDGameLayerList, nil)
    JR.put(this, :Invader2CacheGDGameLayerList, nil)
    JR.put(this, :Invader3CacheGDGameLayerList, nil)
    JR.put(this, :ShipCacheGDGameLayerList, nil)
    JR.put(this, :BackgroundCacheGDGameLayerList, nil)
    JR.put(this, :BulletCacheGDGameLayerList, nil)
    JR.put(this, :LeftCacheGDGameLayerList, nil)
    JR.put(this, :RightCacheGDGameLayerList, nil)
    JR.put(this, :FireCacheGDGameLayerList, nil)
    JR.put(this, :ScoreTEXTCacheGDGameLayerList, nil)
    JR.put(this, :ScoreNUMCacheGDGameLayerList, nil)
    JR.put(this, :UFOCacheGDGameLayerList, nil)
    JR.put(this, :BombCacheGDGameLayerList, nil)
    JR.put(this, :CountCacheGDGameLayerList, nil)
    JR.put(this, :BombTextNUMCacheGDGameLayerList, nil)
    JR.put(this, :BaseCacheGDGameLayerList, nil)
    JR.put(this, :INVADER1_OBJECT_NAME, nil)
    JR.put(this, :INVADER2_OBJECT_NAME, nil)
    JR.put(this, :INVADER3_OBJECT_NAME, nil)
    JR.put(this, :SHIP_OBJECT_NAME, nil)
    JR.put(this, :BACKGROUND_OBJECT_NAME, nil)
    JR.put(this, :BULLET_OBJECT_NAME, nil)
    JR.put(this, :LEFT_OBJECT_NAME, nil)
    JR.put(this, :RIGHT_OBJECT_NAME, nil)
    JR.put(this, :FIRE_OBJECT_NAME, nil)
    JR.put(this, :SCORETEXT_OBJECT_NAME, nil)
    JR.put(this, :SCORENUM_OBJECT_NAME, nil)
    JR.put(this, :UFO_OBJECT_NAME, nil)
    JR.put(this, :BOMB_OBJECT_NAME, nil)
    JR.put(this, :COUNT_OBJECT_NAME, nil)
    JR.put(this, :BOMBTEXTNUM_OBJECT_NAME, nil)
    JR.put(this, :BASE_OBJECT_NAME, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :SPRITE, nil)
    JR.put(this, :TEXTOBJECT__TEXT, nil)
    JR.put(this, :enemyDirection, 0)
    JR.put(this, :enemyCount, 0)
    JR.put(this, :delayNominator, 0)
    JR.put(this, :enemyRow, 0)
    JR.put(this, :invader1Count, 0)
    JR.put(this, :invader2Count, 0)
    JR.put(this, :invader3Count, 0)
    JR.put(this, :UFOTime, 0)
    JR.put(this, :bombCount, 0)
    JR.put(this, :randomValue, 0)
    JR.put(this, :BOMB_MAX, 0)
    JR.put(this, :bombFrequency, 0)
    JR.put(this, :InvaderTimerTimeDelayHelper, nil)
    JR.put(this, :mouseButtonGDNode_19564, nil)
    JR.put(this, :UFOTimerTimeDelayHelper, nil)
    JR.put(this, :eventListenerInterfaceLastPoint, nil)
    JR.put(this, :lastPointGDNode, nil)
    JR.put(this, :inUseMotionEventListIndex, 0)
    JR.put(this, :processingMotionEventListIndex, 0)
    JR.put(this, :motionEventListOfList, nil)
    JR.put(this, :inUseScrollingMotionEventListIndex, 0)
    JR.put(this, :processingScrollingMotionEventListIndex, 0)
    JR.put(this, :scrollingMotionEventListOfList, nil)
    JR.put(this, :lastMotionGestureInput, nil)
    JR.put(this, :lastScrollingMotionGestureInput, nil)
    JR.put(this, :Invader1GroupInterface, nil)
    JR.put(this, :Invader2GroupInterface, nil)
    JR.put(this, :Invader3GroupInterface, nil)
    JR.put(this, :ShipGroupInterface, nil)
    JR.put(this, :BackgroundGroupInterface, nil)
    JR.put(this, :BulletGroupInterface, nil)
    JR.put(this, :LeftGroupInterface, nil)
    JR.put(this, :RightGroupInterface, nil)
    JR.put(this, :FireGroupInterface, nil)
    JR.put(this, :ScoreTEXTGroupInterface, nil)
    JR.put(this, :ScoreNUMGroupInterface, nil)
    JR.put(this, :UFOGroupInterface, nil)
    JR.put(this, :BombGroupInterface, nil)
    JR.put(this, :CountGroupInterface, nil)
    JR.put(this, :BombTextNUMGroupInterface, nil)
    JR.put(this, :BaseGroupInterface, nil)
    JR.put(this, :Invader1GDGameLayerDestroyedList, nil)
    JR.put(this, :Invader2GDGameLayerDestroyedList, nil)
    JR.put(this, :Invader3GDGameLayerDestroyedList, nil)
    JR.put(this, :ShipGDGameLayerDestroyedList, nil)
    JR.put(this, :BackgroundGDGameLayerDestroyedList, nil)
    JR.put(this, :BulletGDGameLayerDestroyedList, nil)
    JR.put(this, :LeftGDGameLayerDestroyedList, nil)
    JR.put(this, :RightGDGameLayerDestroyedList, nil)
    JR.put(this, :FireGDGameLayerDestroyedList, nil)
    JR.put(this, :ScoreTEXTGDGameLayerDestroyedList, nil)
    JR.put(this, :ScoreNUMGDGameLayerDestroyedList, nil)
    JR.put(this, :UFOGDGameLayerDestroyedList, nil)
    JR.put(this, :BombGDGameLayerDestroyedList, nil)
    JR.put(this, :CountGDGameLayerDestroyedList, nil)
    JR.put(this, :BombTextNUMGDGameLayerDestroyedList, nil)
    JR.put(this, :BaseGDGameLayerDestroyedList, nil)
    JR.put(this, :layerManagerEventListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :groupFactory, GroupFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gdNodeUtil, GDNodeUtil.jm_getInstance())
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :PROCESS_RELEASE, "processReleased")
        JR.put(this, :highscoreSubmissionComplete, false)
        JR.rput(this, :LandscapeBasesGDNode, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.rput(this, :PortraitBasesGDNode, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.rput(this, :graphics, Graphics.jnew())
        JR.rput(this, :ENEMY_OBJECT_GROUPS_NAME, "Enemy")
        JR.rput(this, :EnemyGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :ENEMY_OBJECT_GROUPS_NAME)]))
        JR.rput(this, :EnemyGDGameLayerListOfList, BasicArrayListD.jnew())
        JR.rput(this, :EnemyGDGameLayerRemoveListOfList, BasicArrayListD.jnew())
        JR.rput(this, :EnemyCacheGDGameLayerListOfList, BasicArrayListD.jnew())
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        JR.rput(this, :EnemyGDConditionWithGroupActionsList, BasicArrayListD.jnew())
        JR.rput(this, :Invader1GDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Invader1RemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Invader1RectangleList, BasicArrayListD.jnew())
        JR.rput(this, :INVADER, "Invader")
        JR.rput(this, :Invader2GDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Invader2RemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Invader2RectangleList, BasicArrayListD.jnew())
        JR.rput(this, :Invader3GDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Invader3RemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Invader3RectangleList, BasicArrayListD.jnew())
        JR.rput(this, :ShipGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :ShipRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :ShipRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :SHIP, "Ship")
        JR.rput(this, :BackgroundGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BackgroundRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BackgroundRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :BulletGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BulletRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BulletRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :LeftGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :LeftRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :LeftRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :RightGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :RightRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :RightRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :FireGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :FireRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :FireRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreTEXTGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreTEXTRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreTEXTRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreNUMGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreNUMRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :ScoreNUMRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :UFOGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :UFORemoveList, BasicArrayListD.jnew())
        JR.rput(this, :UFORectangleList, BasicArrayListD.jnew())
        JR.rput(this, :BombGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BombRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BombRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :CountGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :CountRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :CountRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :BombTextNUMGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BombTextNUMRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BombTextNUMRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :BaseGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BaseRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BaseRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :ShipGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BackgroundGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :LeftGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :RightGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :FireGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreTEXTGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreNUMGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :CountGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BombTextNUMGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BaseGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :destroyOutsideBehavior, DestroyOutsideBehavior.jnew())
        JR.rput(this, :Invader1CacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Invader2CacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Invader3CacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ShipCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BackgroundCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BulletCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :LeftCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :RightCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :FireCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreTEXTCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreNUMCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :UFOCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BombCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :CountCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BombTextNUMCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BaseCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :INVADER1_OBJECT_NAME, "Invader1")
        JR.rput(this, :INVADER2_OBJECT_NAME, "Invader2")
        JR.rput(this, :INVADER3_OBJECT_NAME, "Invader3")
        JR.rput(this, :SHIP_OBJECT_NAME, "Ship")
        JR.rput(this, :BACKGROUND_OBJECT_NAME, "Background")
        JR.rput(this, :BULLET_OBJECT_NAME, "Bullet")
        JR.rput(this, :LEFT_OBJECT_NAME, "Left")
        JR.rput(this, :RIGHT_OBJECT_NAME, "Right")
        JR.rput(this, :FIRE_OBJECT_NAME, "Fire")
        JR.rput(this, :SCORETEXT_OBJECT_NAME, "ScoreTEXT")
        JR.rput(this, :SCORENUM_OBJECT_NAME, "ScoreNUM")
        JR.rput(this, :UFO_OBJECT_NAME, "UFO")
        JR.rput(this, :BOMB_OBJECT_NAME, "Bomb")
        JR.rput(this, :COUNT_OBJECT_NAME, "Count")
        JR.rput(this, :BOMBTEXTNUM_OBJECT_NAME, "BombTextNUM")
        JR.rput(this, :BASE_OBJECT_NAME, "Base")
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :SPRITE, JR.get(JR.get(this, :gameGlobals), :SPRITE))
        JR.rput(this, :TEXTOBJECT__TEXT, JR.get(JR.get(this, :gameGlobals), :TEXTOBJECT__TEXT))
        JR.put(this, :enemyDirection, 0)
        JR.put(this, :enemyCount, 0)
        JR.put(this, :delayNominator, 0)
        JR.put(this, :enemyRow, 0)
        JR.put(this, :invader1Count, 0)
        JR.put(this, :invader2Count, 0)
        JR.put(this, :invader3Count, 0)
        JR.put(this, :UFOTime, 0)
        JR.put(this, :bombCount, 0)
        JR.put(this, :randomValue, 0)
        JR.put(this, :BOMB_MAX, 0)
        JR.put(this, :bombFrequency, 0)
        JR.rput(this, :InvaderTimerTimeDelayHelper, TimeDelayHelper.jnew(JR.int32((JR.divide((1000 * JR.call(JR.get(this, :gdUtil), :jm_Variable, [JR.get(this, :delayNominator)])), JR.call(JR.get(this, :gdUtil), :jm_GlobalVariable, [JR.get(JR.get(this, :gameGlobals), :defaultDenominator)]))))))
        JR.rput(this, :mouseButtonGDNode_19564, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.rput(this, :UFOTimerTimeDelayHelper, TimeDelayHelper.jnew((JR.int32(1000 * 15))))
        JR.rput(this, :eventListenerInterfaceLastPoint, GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER())
        JR.rput(this, :lastPointGDNode, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.put(this, :inUseMotionEventListIndex, 0)
        JR.put(this, :processingMotionEventListIndex, 0)
        JR.rput(this, :motionEventListOfList, JR.afrom([BasicArrayListD.jnew(), BasicArrayListD.jnew()]))
        JR.put(this, :inUseScrollingMotionEventListIndex, 0)
        JR.put(this, :processingScrollingMotionEventListIndex, 0)
        JR.rput(this, :scrollingMotionEventListOfList, JR.afrom([BasicArrayListD.jnew(), BasicArrayListD.jnew()]))
        JR.rput(this, :lastMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
        JR.rput(this, :lastScrollingMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :Invader1GDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Invader2GDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Invader3GDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ShipGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BackgroundGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BulletGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :LeftGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :RightGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        JR.rput(this, :FireGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreTEXTGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :ScoreNUMGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :UFOGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BombGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :CountGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BombTextNUMGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BaseGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0SpecialAnimationGlobals.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0SpecialAnimationGlobals.jstatic_set_instance(GD0SpecialAnimationGlobals.jnew())
        end
        throw({:jreturn, GD0SpecialAnimationGlobals.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0SpecialAnimationGlobals.jstatic_instance()
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.put(this, :enemyDirection, 0)
        JR.put(this, :enemyCount, 0)
        JR.put(this, :delayNominator, 0)
        JR.put(this, :enemyRow, 0)
        JR.put(this, :invader1Count, 0)
        JR.put(this, :invader2Count, 0)
        JR.put(this, :invader3Count, 0)
        JR.put(this, :UFOTime, 0)
        JR.put(this, :bombCount, 0)
        JR.put(this, :randomValue, 0)
        JR.put(this, :BOMB_MAX, 0)
        JR.put(this, :bombFrequency, 0)
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDSceneGlobals.jinit(this)
      jinitfields(this)
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        JR.rput(this, :Invader1GroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INVADER1_OBJECT_NAME)]))
        JR.rput(this, :Invader2GroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INVADER2_OBJECT_NAME)]))
        JR.rput(this, :Invader3GroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INVADER3_OBJECT_NAME)]))
        JR.rput(this, :ShipGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :SHIP_OBJECT_NAME)]))
        JR.rput(this, :BackgroundGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BACKGROUND_OBJECT_NAME)]))
        JR.rput(this, :BulletGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BULLET_OBJECT_NAME)]))
        JR.rput(this, :LeftGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :LEFT_OBJECT_NAME)]))
        JR.rput(this, :RightGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :RIGHT_OBJECT_NAME)]))
        JR.rput(this, :FireGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :FIRE_OBJECT_NAME)]))
        JR.rput(this, :ScoreTEXTGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :SCORETEXT_OBJECT_NAME)]))
        JR.rput(this, :ScoreNUMGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :SCORENUM_OBJECT_NAME)]))
        JR.rput(this, :UFOGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :UFO_OBJECT_NAME)]))
        JR.rput(this, :BombGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BOMB_OBJECT_NAME)]))
        JR.rput(this, :CountGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :COUNT_OBJECT_NAME)]))
        JR.rput(this, :BombTextNUMGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BOMBTEXTNUM_OBJECT_NAME)]))
        JR.rput(this, :BaseGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BASE_OBJECT_NAME)]))
        JR.call(JR.get(this, :EnemyGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader1GDGameLayerList)])
        JR.call(JR.get(this, :EnemyGDGameLayerRemoveListOfList), :jm_add, [JR.get(this, :Invader1RemoveList)])
        JR.call(JR.get(this, :EnemyCacheGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader1CacheGDGameLayerList)])
        JR.call(JR.get(this, :EnemyGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader2GDGameLayerList)])
        JR.call(JR.get(this, :EnemyGDGameLayerRemoveListOfList), :jm_add, [JR.get(this, :Invader2RemoveList)])
        JR.call(JR.get(this, :EnemyCacheGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader2CacheGDGameLayerList)])
        JR.call(JR.get(this, :EnemyGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader3GDGameLayerList)])
        JR.call(JR.get(this, :EnemyGDGameLayerRemoveListOfList), :jm_add, [JR.get(this, :Invader3RemoveList)])
        JR.call(JR.get(this, :EnemyCacheGDGameLayerListOfList), :jm_add, [JR.get(this, :Invader3CacheGDGameLayerList)])
        l_layerManagerEventHandler = LayerManagerEventHandler.jm_getInstance()
        JR.rput(this, :layerManagerEventListener, GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew(this, this))
        JR.call(l_layerManagerEventHandler, :jm_addListener, [JR.get(this, :layerManagerEventListener)])
    end)
  end


  def jm_layerManagerEventListenerRemove(this, p_layerInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(JR.get(this, :Invader1GDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :Invader1GDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :Invader1CacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :Invader1CacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :Invader2GDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :Invader2GDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :Invader2CacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :Invader2CacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :Invader3GDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :Invader3GDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :Invader3CacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :Invader3CacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :ShipGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :ShipGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :ShipCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :ShipCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :BackgroundGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :BackgroundGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :BackgroundCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :BackgroundCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :BulletGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :BulletGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :BulletCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :BulletCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :LeftGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :LeftGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :LeftCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :LeftCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :RightGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :RightGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :RightCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :RightCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :FireGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :FireGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :FireCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :FireCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :UFOGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :UFOGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :UFOCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :UFOCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :BombGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            JR.call(JR.get(this, :BombGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :BombCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :BombCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
        if JR.call(JR.get(this, :BaseGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :BaseGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :BaseCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :BaseCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
    end)
  end
end



#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0SpecialAnimationGlobals

defmodule GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerManagerEventListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDeleteLayerManagerEvent), do: LayerManagerEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :gdGameGlobals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_gdGameGlobals) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_gdGameGlobals)
    this
  end

  def jinit(this, p_jouter, p_gdGameGlobals) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      LayerManagerEventListener.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :gdGameGlobals, p_gdGameGlobals)
    end)
  end


  def jm_onDeleteLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_layerInterface = JR.call(p_layerManagerEvent, :jm_getLayerInterface, [])
        JR.call(JR.get(this, :gdGameGlobals), :jm_layerManagerEventListenerRemove, [l_layerInterface])
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutGlobals name=Title
defmodule GD1SpecialAnimationGlobals do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDSceneGlobals
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_layerManagerEventListenerRemove), do: AllBinaryLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :groupFactory, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gdNodeUtil, nil)
    JR.put(this, :touchMotionGestureFactory, nil)
    JR.put(this, :PROCESS_RELEASE, nil)
    JR.put(this, :highscoreSubmissionComplete, false)
    JR.put(this, :graphics, nil)
    JR.put(this, :BackgroundGDGameLayerList, nil)
    JR.put(this, :BackgroundRemoveList, nil)
    JR.put(this, :BackgroundRectangleList, nil)
    JR.put(this, :TitleGDGameLayerList, nil)
    JR.put(this, :TitleRemoveList, nil)
    JR.put(this, :TitleRectangleList, nil)
    JR.put(this, :Instruction1GDGameLayerList, nil)
    JR.put(this, :Instruction1RemoveList, nil)
    JR.put(this, :Instruction1RectangleList, nil)
    JR.put(this, :Instruction2GDGameLayerList, nil)
    JR.put(this, :Instruction2RemoveList, nil)
    JR.put(this, :Instruction2RectangleList, nil)
    JR.put(this, :Instruction1bGDGameLayerList, nil)
    JR.put(this, :Instruction1bRemoveList, nil)
    JR.put(this, :Instruction1bRectangleList, nil)
    JR.put(this, :BackgroundGDInstanceGDGameLayerList, nil)
    JR.put(this, :TitleGDInstanceGDGameLayerList, nil)
    JR.put(this, :Instruction1GDInstanceGDGameLayerList, nil)
    JR.put(this, :Instruction2GDInstanceGDGameLayerList, nil)
    JR.put(this, :Instruction1bGDInstanceGDGameLayerList, nil)
    JR.put(this, :BackgroundCacheGDGameLayerList, nil)
    JR.put(this, :TitleCacheGDGameLayerList, nil)
    JR.put(this, :Instruction1CacheGDGameLayerList, nil)
    JR.put(this, :Instruction2CacheGDGameLayerList, nil)
    JR.put(this, :Instruction1bCacheGDGameLayerList, nil)
    JR.put(this, :BACKGROUND_OBJECT_NAME, nil)
    JR.put(this, :TITLE_OBJECT_NAME, nil)
    JR.put(this, :INSTRUCTION1_OBJECT_NAME, nil)
    JR.put(this, :INSTRUCTION2_OBJECT_NAME, nil)
    JR.put(this, :INSTRUCTION1B_OBJECT_NAME, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :SPRITE, nil)
    JR.put(this, :TEXTOBJECT__TEXT, nil)
    JR.put(this, :mouseButtonGDNode_22392, nil)
    JR.put(this, :eventListenerInterfaceLastPoint, nil)
    JR.put(this, :lastPointGDNode, nil)
    JR.put(this, :inUseMotionEventListIndex, 0)
    JR.put(this, :processingMotionEventListIndex, 0)
    JR.put(this, :motionEventListOfList, nil)
    JR.put(this, :inUseScrollingMotionEventListIndex, 0)
    JR.put(this, :processingScrollingMotionEventListIndex, 0)
    JR.put(this, :scrollingMotionEventListOfList, nil)
    JR.put(this, :lastMotionGestureInput, nil)
    JR.put(this, :lastScrollingMotionGestureInput, nil)
    JR.put(this, :BackgroundGroupInterface, nil)
    JR.put(this, :TitleGroupInterface, nil)
    JR.put(this, :Instruction1GroupInterface, nil)
    JR.put(this, :Instruction2GroupInterface, nil)
    JR.put(this, :Instruction1bGroupInterface, nil)
    JR.put(this, :BackgroundGDGameLayerDestroyedList, nil)
    JR.put(this, :TitleGDGameLayerDestroyedList, nil)
    JR.put(this, :Instruction1GDGameLayerDestroyedList, nil)
    JR.put(this, :Instruction2GDGameLayerDestroyedList, nil)
    JR.put(this, :Instruction1bGDGameLayerDestroyedList, nil)
    JR.put(this, :layerManagerEventListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :groupFactory, GroupFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gdNodeUtil, GDNodeUtil.jm_getInstance())
        JR.rput(this, :touchMotionGestureFactory, TouchMotionGestureFactory.jm_getInstance())
        JR.rput(this, :PROCESS_RELEASE, "processReleased")
        JR.put(this, :highscoreSubmissionComplete, false)
        JR.rput(this, :graphics, Graphics.jnew())
        JR.rput(this, :BackgroundGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :BackgroundRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :BackgroundRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :TitleGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :TitleRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :TitleRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1GDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1RemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1RectangleList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction2GDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction2RemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction2RectangleList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1bGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1bRemoveList, BasicArrayListD.jnew())
        JR.rput(this, :Instruction1bRectangleList, BasicArrayListD.jnew())
        JR.rput(this, :BackgroundGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :TitleGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1GDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction2GDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1bGDInstanceGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BackgroundCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :TitleCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1CacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction2CacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1bCacheGDGameLayerList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :BACKGROUND_OBJECT_NAME, "Background")
        JR.rput(this, :TITLE_OBJECT_NAME, "Title")
        JR.rput(this, :INSTRUCTION1_OBJECT_NAME, "Instruction1")
        JR.rput(this, :INSTRUCTION2_OBJECT_NAME, "Instruction2")
        JR.rput(this, :INSTRUCTION1B_OBJECT_NAME, "Instruction1b")
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :SPRITE, JR.get(JR.get(this, :gameGlobals), :SPRITE))
        JR.rput(this, :TEXTOBJECT__TEXT, JR.get(JR.get(this, :gameGlobals), :TEXTOBJECT__TEXT))
        JR.rput(this, :mouseButtonGDNode_22392, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.rput(this, :eventListenerInterfaceLastPoint, GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER())
        JR.rput(this, :lastPointGDNode, JR.get(JR.get(this, :gdNodeUtil), :NULL_GDNODE))
        JR.put(this, :inUseMotionEventListIndex, 0)
        JR.put(this, :processingMotionEventListIndex, 0)
        JR.rput(this, :motionEventListOfList, JR.afrom([BasicArrayListD.jnew(), BasicArrayListD.jnew()]))
        JR.put(this, :inUseScrollingMotionEventListIndex, 0)
        JR.put(this, :processingScrollingMotionEventListIndex, 0)
        JR.rput(this, :scrollingMotionEventListOfList, JR.afrom([BasicArrayListD.jnew(), BasicArrayListD.jnew()]))
        JR.rput(this, :lastMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
        JR.rput(this, :lastScrollingMotionGestureInput, JR.get(JR.get(this, :touchMotionGestureFactory), :NO_MOTION))
        
        
        
        
        
        JR.rput(this, :BackgroundGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :TitleGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1GDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction2GDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        JR.rput(this, :Instruction1bGDGameLayerDestroyedList, BasicArrayList.jnew(JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)))
        
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1SpecialAnimationGlobals.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1SpecialAnimationGlobals.jstatic_set_instance(GD1SpecialAnimationGlobals.jnew())
        end
        throw({:jreturn, GD1SpecialAnimationGlobals.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1SpecialAnimationGlobals.jstatic_instance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        nil
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDSceneGlobals.jinit(this)
      jinitfields(this)
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        JR.rput(this, :BackgroundGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :BACKGROUND_OBJECT_NAME)]))
        JR.rput(this, :TitleGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :TITLE_OBJECT_NAME)]))
        JR.rput(this, :Instruction1GroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INSTRUCTION1_OBJECT_NAME)]))
        JR.rput(this, :Instruction2GroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INSTRUCTION2_OBJECT_NAME)]))
        JR.rput(this, :Instruction1bGroupInterface, JR.call(JR.get(this, :groupFactory), :jm_getNextGroupByName, [JR.get(this, :INSTRUCTION1B_OBJECT_NAME)]))
        l_layerManagerEventHandler = LayerManagerEventHandler.jm_getInstance()
        JR.rput(this, :layerManagerEventListener, GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew(this, this))
        JR.call(l_layerManagerEventHandler, :jm_addListener, [JR.get(this, :layerManagerEventListener)])
    end)
  end


  def jm_layerManagerEventListenerRemove(this, p_layerInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if JR.call(JR.get(this, :BackgroundGDGameLayerDestroyedList), :jm_contains, [p_layerInterface]) do
            JR.call(JR.get(this, :BackgroundGDGameLayerDestroyedList), :jm_remove, [p_layerInterface])
            if !JR.call(JR.get(this, :BackgroundCacheGDGameLayerList), :jm_contains, [p_layerInterface]) do
                JR.call(JR.get(this, :BackgroundCacheGDGameLayerList), :jm_add, [p_layerInterface])
            else
                nil
            end
        end
    end)
  end
end



#game
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1SpecialAnimationGlobals

defmodule GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: LayerManagerEventListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDeleteLayerManagerEvent), do: LayerManagerEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :gdGameGlobals, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_jouter, p_gdGameGlobals) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_gdGameGlobals)
    this
  end

  def jinit(this, p_jouter, p_gdGameGlobals) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      LayerManagerEventListener.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
        JR.rput(this, :gdGameGlobals, p_gdGameGlobals)
    end)
  end


  def jm_onDeleteLayerManagerEvent(this, p_layerManagerEvent) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_layerInterface = JR.call(p_layerManagerEvent, :jm_getLayerInterface, [])
        JR.call(JR.get(this, :gdGameGlobals), :jm_layerManagerEventListenerRemove, [l_layerInterface])
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
