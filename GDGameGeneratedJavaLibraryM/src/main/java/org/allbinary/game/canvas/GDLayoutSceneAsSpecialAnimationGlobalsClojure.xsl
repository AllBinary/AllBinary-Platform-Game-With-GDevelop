<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0"><xsl:text>;;game
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutGlobals name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationGlobals)

(JR/register 'GD0SpecialAnimationGlobals 'GDSceneGlobals '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :groupFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gdNodeUtil nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :PROCESS_RELEASE nil)
  (JR/fdefault this :highscoreSubmissionComplete false)
  (JR/fdefault this :LandscapeBasesGDNode nil)
  (JR/fdefault this :PortraitBasesGDNode nil)
  (JR/fdefault this :graphics nil)
  (JR/fdefault this :ENEMY_OBJECT_GROUPS_NAME nil)
  (JR/fdefault this :EnemyGroupInterface nil)
  (JR/fdefault this :EnemyGDGameLayerListOfList nil)
  (JR/fdefault this :EnemyGDGameLayerRemoveListOfList nil)
  (JR/fdefault this :EnemyCacheGDGameLayerListOfList nil)
  (JR/fdefault this :EnemyGDConditionWithGroupActionsList nil)
  (JR/fdefault this :Invader1GDGameLayerList nil)
  (JR/fdefault this :Invader1RemoveList nil)
  (JR/fdefault this :Invader1RectangleList nil)
  (JR/fdefault this :INVADER nil)
  (JR/fdefault this :Invader2GDGameLayerList nil)
  (JR/fdefault this :Invader2RemoveList nil)
  (JR/fdefault this :Invader2RectangleList nil)
  (JR/fdefault this :Invader3GDGameLayerList nil)
  (JR/fdefault this :Invader3RemoveList nil)
  (JR/fdefault this :Invader3RectangleList nil)
  (JR/fdefault this :ShipGDGameLayerList nil)
  (JR/fdefault this :ShipRemoveList nil)
  (JR/fdefault this :ShipRectangleList nil)
  (JR/fdefault this :SHIP nil)
  (JR/fdefault this :BackgroundGDGameLayerList nil)
  (JR/fdefault this :BackgroundRemoveList nil)
  (JR/fdefault this :BackgroundRectangleList nil)
  (JR/fdefault this :BulletGDGameLayerList nil)
  (JR/fdefault this :BulletRemoveList nil)
  (JR/fdefault this :BulletRectangleList nil)
  (JR/fdefault this :LeftGDGameLayerList nil)
  (JR/fdefault this :LeftRemoveList nil)
  (JR/fdefault this :LeftRectangleList nil)
  (JR/fdefault this :RightGDGameLayerList nil)
  (JR/fdefault this :RightRemoveList nil)
  (JR/fdefault this :RightRectangleList nil)
  (JR/fdefault this :FireGDGameLayerList nil)
  (JR/fdefault this :FireRemoveList nil)
  (JR/fdefault this :FireRectangleList nil)
  (JR/fdefault this :ScoreTEXTGDGameLayerList nil)
  (JR/fdefault this :ScoreTEXTRemoveList nil)
  (JR/fdefault this :ScoreTEXTRectangleList nil)
  (JR/fdefault this :ScoreNUMGDGameLayerList nil)
  (JR/fdefault this :ScoreNUMRemoveList nil)
  (JR/fdefault this :ScoreNUMRectangleList nil)
  (JR/fdefault this :UFOGDGameLayerList nil)
  (JR/fdefault this :UFORemoveList nil)
  (JR/fdefault this :UFORectangleList nil)
  (JR/fdefault this :BombGDGameLayerList nil)
  (JR/fdefault this :BombRemoveList nil)
  (JR/fdefault this :BombRectangleList nil)
  (JR/fdefault this :CountGDGameLayerList nil)
  (JR/fdefault this :CountRemoveList nil)
  (JR/fdefault this :CountRectangleList nil)
  (JR/fdefault this :BombTextNUMGDGameLayerList nil)
  (JR/fdefault this :BombTextNUMRemoveList nil)
  (JR/fdefault this :BombTextNUMRectangleList nil)
  (JR/fdefault this :BaseGDGameLayerList nil)
  (JR/fdefault this :BaseRemoveList nil)
  (JR/fdefault this :BaseRectangleList nil)
  (JR/fdefault this :ShipGDInstanceGDGameLayerList nil)
  (JR/fdefault this :BackgroundGDInstanceGDGameLayerList nil)
  (JR/fdefault this :LeftGDInstanceGDGameLayerList nil)
  (JR/fdefault this :RightGDInstanceGDGameLayerList nil)
  (JR/fdefault this :FireGDInstanceGDGameLayerList nil)
  (JR/fdefault this :ScoreTEXTGDInstanceGDGameLayerList nil)
  (JR/fdefault this :ScoreNUMGDInstanceGDGameLayerList nil)
  (JR/fdefault this :CountGDInstanceGDGameLayerList nil)
  (JR/fdefault this :BombTextNUMGDInstanceGDGameLayerList nil)
  (JR/fdefault this :BaseGDInstanceGDGameLayerList nil)
  (JR/fdefault this :destroyOutsideBehavior nil)
  (JR/fdefault this :Invader1CacheGDGameLayerList nil)
  (JR/fdefault this :Invader2CacheGDGameLayerList nil)
  (JR/fdefault this :Invader3CacheGDGameLayerList nil)
  (JR/fdefault this :ShipCacheGDGameLayerList nil)
  (JR/fdefault this :BackgroundCacheGDGameLayerList nil)
  (JR/fdefault this :BulletCacheGDGameLayerList nil)
  (JR/fdefault this :LeftCacheGDGameLayerList nil)
  (JR/fdefault this :RightCacheGDGameLayerList nil)
  (JR/fdefault this :FireCacheGDGameLayerList nil)
  (JR/fdefault this :ScoreTEXTCacheGDGameLayerList nil)
  (JR/fdefault this :ScoreNUMCacheGDGameLayerList nil)
  (JR/fdefault this :UFOCacheGDGameLayerList nil)
  (JR/fdefault this :BombCacheGDGameLayerList nil)
  (JR/fdefault this :CountCacheGDGameLayerList nil)
  (JR/fdefault this :BombTextNUMCacheGDGameLayerList nil)
  (JR/fdefault this :BaseCacheGDGameLayerList nil)
  (JR/fdefault this :INVADER1_OBJECT_NAME nil)
  (JR/fdefault this :INVADER2_OBJECT_NAME nil)
  (JR/fdefault this :INVADER3_OBJECT_NAME nil)
  (JR/fdefault this :SHIP_OBJECT_NAME nil)
  (JR/fdefault this :BACKGROUND_OBJECT_NAME nil)
  (JR/fdefault this :BULLET_OBJECT_NAME nil)
  (JR/fdefault this :LEFT_OBJECT_NAME nil)
  (JR/fdefault this :RIGHT_OBJECT_NAME nil)
  (JR/fdefault this :FIRE_OBJECT_NAME nil)
  (JR/fdefault this :SCORETEXT_OBJECT_NAME nil)
  (JR/fdefault this :SCORENUM_OBJECT_NAME nil)
  (JR/fdefault this :UFO_OBJECT_NAME nil)
  (JR/fdefault this :BOMB_OBJECT_NAME nil)
  (JR/fdefault this :COUNT_OBJECT_NAME nil)
  (JR/fdefault this :BOMBTEXTNUM_OBJECT_NAME nil)
  (JR/fdefault this :BASE_OBJECT_NAME nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :SPRITE nil)
  (JR/fdefault this :TEXTOBJECT__TEXT nil)
  (JR/fdefault this :enemyDirection 0)
  (JR/fdefault this :enemyCount 0)
  (JR/fdefault this :delayNominator 0)
  (JR/fdefault this :enemyRow 0)
  (JR/fdefault this :invader1Count 0)
  (JR/fdefault this :invader2Count 0)
  (JR/fdefault this :invader3Count 0)
  (JR/fdefault this :UFOTime 0)
  (JR/fdefault this :bombCount 0)
  (JR/fdefault this :randomValue 0)
  (JR/fdefault this :BOMB_MAX 0)
  (JR/fdefault this :bombFrequency 0)
  (JR/fdefault this :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[1]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper nil)
  (JR/fdefault this :mouseButtonGDNode_19564 nil)
  (JR/fdefault this :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[2]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper nil)
  (JR/fdefault this :eventListenerInterfaceLastPoint nil)
  (JR/fdefault this :lastPointGDNode nil)
  (JR/fdefault this :inUseMotionEventListIndex 0)
  (JR/fdefault this :processingMotionEventListIndex 0)
  (JR/fdefault this :motionEventListOfList nil)
  (JR/fdefault this :inUseScrollingMotionEventListIndex 0)
  (JR/fdefault this :processingScrollingMotionEventListIndex 0)
  (JR/fdefault this :scrollingMotionEventListOfList nil)
  (JR/fdefault this :lastMotionGestureInput nil)
  (JR/fdefault this :lastScrollingMotionGestureInput nil)
  (JR/fdefault this :Invader1GroupInterface nil)
  (JR/fdefault this :Invader2GroupInterface nil)
  (JR/fdefault this :Invader3GroupInterface nil)
  (JR/fdefault this :ShipGroupInterface nil)
  (JR/fdefault this :BackgroundGroupInterface nil)
  (JR/fdefault this :BulletGroupInterface nil)
  (JR/fdefault this :LeftGroupInterface nil)
  (JR/fdefault this :RightGroupInterface nil)
  (JR/fdefault this :FireGroupInterface nil)
  (JR/fdefault this :ScoreTEXTGroupInterface nil)
  (JR/fdefault this :ScoreNUMGroupInterface nil)
  (JR/fdefault this :UFOGroupInterface nil)
  (JR/fdefault this :BombGroupInterface nil)
  (JR/fdefault this :CountGroupInterface nil)
  (JR/fdefault this :BombTextNUMGroupInterface nil)
  (JR/fdefault this :BaseGroupInterface nil)
  (JR/fdefault this :Invader1GDGameLayerDestroyedList nil)
  (JR/fdefault this :Invader2GDGameLayerDestroyedList nil)
  (JR/fdefault this :Invader3GDGameLayerDestroyedList nil)
  (JR/fdefault this :ShipGDGameLayerDestroyedList nil)
  (JR/fdefault this :BackgroundGDGameLayerDestroyedList nil)
  (JR/fdefault this :BulletGDGameLayerDestroyedList nil)
  (JR/fdefault this :LeftGDGameLayerDestroyedList nil)
  (JR/fdefault this :RightGDGameLayerDestroyedList nil)
  (JR/fdefault this :FireGDGameLayerDestroyedList nil)
  (JR/fdefault this :ScoreTEXTGDGameLayerDestroyedList nil)
  (JR/fdefault this :ScoreNUMGDGameLayerDestroyedList nil)
  (JR/fdefault this :UFOGDGameLayerDestroyedList nil)
  (JR/fdefault this :BombGDGameLayerDestroyedList nil)
  (JR/fdefault this :CountGDGameLayerDestroyedList nil)
  (JR/fdefault this :BombTextNUMGDGameLayerDestroyedList nil)
  (JR/fdefault this :BaseGDGameLayerDestroyedList nil)
  (JR/fdefault this :layerManagerEventListener nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))</xsl:text>
<xsl:text>
    (JR/fset this :groupFactory (JR/scall 'GroupFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gdNodeUtil (JR/scall 'GDNodeUtil :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :PROCESS_RELEASE "processReleased")
    (JR/fset this :highscoreSubmissionComplete false)
    (JR/fset this :LandscapeBasesGDNode (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))
    (JR/fset this :PortraitBasesGDNode (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))
    (JR/fset this :graphics (Graphics/jnew_0))
    (JR/fset this :ENEMY_OBJECT_GROUPS_NAME "Enemy")
    (JR/fset this :EnemyGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :ENEMY_OBJECT_GROUPS_NAME)))
    (JR/fset this :EnemyGDGameLayerListOfList (BasicArrayListD/jnew_0))
    (JR/fset this :EnemyGDGameLayerRemoveListOfList (BasicArrayListD/jnew_0))
    (JR/fset this :EnemyCacheGDGameLayerListOfList (BasicArrayListD/jnew_0))
    (JR/fset this :EnemyGDConditionWithGroupActionsList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader1GDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader1RemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader1RectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :INVADER "Invader")
    (JR/fset this :Invader2GDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader2RemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader2RectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader3GDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader3RemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Invader3RectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :ShipGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :ShipRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :ShipRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :SHIP "Ship")
    (JR/fset this :BackgroundGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BackgroundRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BackgroundRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :BulletGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BulletRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BulletRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :LeftGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :LeftRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :LeftRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :RightGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :RightRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :RightRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :FireGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :FireRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :FireRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreTEXTGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreTEXTRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreTEXTRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreNUMGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreNUMRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :ScoreNUMRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :UFOGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :UFORemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :UFORectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :BombGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BombRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BombRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :CountGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :CountRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :CountRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :BombTextNUMGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BombTextNUMRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BombTextNUMRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :BaseGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BaseRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BaseRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :ShipGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BackgroundGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :LeftGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :RightGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :FireGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreTEXTGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreNUMGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :CountGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BombTextNUMGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BaseGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :destroyOutsideBehavior (DestroyOutsideBehavior/jnew_0))
    (JR/fset this :Invader1CacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Invader2CacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Invader3CacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ShipCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BackgroundCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BulletCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :LeftCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :RightCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :FireCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreTEXTCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreNUMCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :UFOCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BombCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :CountCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BombTextNUMCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BaseCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :INVADER1_OBJECT_NAME "Invader1")
    (JR/fset this :INVADER2_OBJECT_NAME "Invader2")
    (JR/fset this :INVADER3_OBJECT_NAME "Invader3")
    (JR/fset this :SHIP_OBJECT_NAME "Ship")
    (JR/fset this :BACKGROUND_OBJECT_NAME "Background")
    (JR/fset this :BULLET_OBJECT_NAME "Bullet")
    (JR/fset this :LEFT_OBJECT_NAME "Left")
    (JR/fset this :RIGHT_OBJECT_NAME "Right")
    (JR/fset this :FIRE_OBJECT_NAME "Fire")
    (JR/fset this :SCORETEXT_OBJECT_NAME "ScoreTEXT")
    (JR/fset this :SCORENUM_OBJECT_NAME "ScoreNUM")
    (JR/fset this :UFO_OBJECT_NAME "UFO")
    (JR/fset this :BOMB_OBJECT_NAME "Bomb")
    (JR/fset this :COUNT_OBJECT_NAME "Count")
    (JR/fset this :BOMBTEXTNUM_OBJECT_NAME "BombTextNUM")
    (JR/fset this :BASE_OBJECT_NAME "Base")
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :SPRITE (JR/fget (JR/fget this :gameGlobals) :SPRITE))
    (JR/fset this :TEXTOBJECT__TEXT (JR/fget (JR/fget this :gameGlobals) :TEXTOBJECT__TEXT))
    (JR/fset this :enemyDirection 0)
    (JR/fset this :enemyCount 0)
    (JR/fset this :delayNominator 0)
    (JR/fset this :enemyRow 0)
    (JR/fset this :invader1Count 0)
    (JR/fset this :invader2Count 0)
    (JR/fset this :invader3Count 0)
    (JR/fset this :UFOTime 0)
    (JR/fset this :bombCount 0)
    (JR/fset this :randomValue 0)
    (JR/fset this :BOMB_MAX 0)
    (JR/fset this :bombFrequency 0)
    (JR/fset this :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[1]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper (TimeDelayHelper/jnew_1 (JR/i32 (JR/div (* 1000 (JR/invoke (JR/fget this :gdUtil) :jm_Variable_1 (JR/fget this :delayNominator))) (JR/invoke (JR/fget this :gdUtil) :jm_GlobalVariable_1 (JR/fget (JR/fget this :gameGlobals) :defaultDenominator))))))
    (JR/fset this :mouseButtonGDNode_19564 (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))</xsl:text>
<xsl:text>
    (JR/fset this :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[2]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper (TimeDelayHelper/jnew_1 (unchecked-int (unchecked-multiply 1000 15))))
    (JR/fset this :eventListenerInterfaceLastPoint (JR/sget 'GDMotionGestureEventListener "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    (JR/fset this :lastPointGDNode (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))
    (JR/fset this :inUseMotionEventListIndex 0)
    (JR/fset this :processingMotionEventListIndex 0)
    (JR/fset this :motionEventListOfList (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :inUseScrollingMotionEventListIndex 0)
    (JR/fset this :processingScrollingMotionEventListIndex 0)
    (JR/fset this :scrollingMotionEventListOfList (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :lastMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))
    (JR/fset this :lastScrollingMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))
    (JR/fset this :Invader1GDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Invader2GDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Invader3GDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ShipGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BackgroundGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BulletGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :LeftGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :RightGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :FireGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreTEXTGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :ScoreNUMGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :UFOGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BombGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :CountGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BombTextNUMGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BaseGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationGlobals/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationGlobals/jstatic_set_instance (GD0SpecialAnimationGlobals/jnew_0))))
        (GD0SpecialAnimationGlobals/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0SpecialAnimationGlobals/jstatic_instance)))

    
(defn jm_reset_0 [this]
  (let []
        (JR/fset this :enemyDirection 0)
        (JR/fset this :enemyCount 0)
        (JR/fset this :delayNominator 0)
        (JR/fset this :enemyRow 0)
        (JR/fset this :invader1Count 0)
        (JR/fset this :invader2Count 0)
        (JR/fset this :invader3Count 0)
        (JR/fset this :UFOTime 0)
        (JR/fset this :bombCount 0)
        (JR/fset this :randomValue 0)
        (JR/fset this :BOMB_MAX 0)
        (JR/fset this :bombFrequency 0)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_layerManagerEventHandler (volatile! nil)]
    (GDSceneGlobals/jinit_0 this) (jinitfields this)
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (JR/fset this :Invader1GroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INVADER1_OBJECT_NAME)))
        (JR/fset this :Invader2GroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INVADER2_OBJECT_NAME)))
        (JR/fset this :Invader3GroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INVADER3_OBJECT_NAME)))
        (JR/fset this :ShipGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :SHIP_OBJECT_NAME)))
        (JR/fset this :BackgroundGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BACKGROUND_OBJECT_NAME)))
        (JR/fset this :BulletGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BULLET_OBJECT_NAME)))
        (JR/fset this :LeftGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :LEFT_OBJECT_NAME)))
        (JR/fset this :RightGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :RIGHT_OBJECT_NAME)))
        (JR/fset this :FireGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :FIRE_OBJECT_NAME)))
        (JR/fset this :ScoreTEXTGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :SCORETEXT_OBJECT_NAME)))
        (JR/fset this :ScoreNUMGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :SCORENUM_OBJECT_NAME)))
        (JR/fset this :UFOGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :UFO_OBJECT_NAME)))
        (JR/fset this :BombGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BOMB_OBJECT_NAME)))
        (JR/fset this :CountGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :COUNT_OBJECT_NAME)))
        (JR/fset this :BombTextNUMGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BOMBTEXTNUM_OBJECT_NAME)))
        (JR/fset this :BaseGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BASE_OBJECT_NAME)))
        (JR/invoke (JR/fget this :EnemyGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader1GDGameLayerList))
        (JR/invoke (JR/fget this :EnemyGDGameLayerRemoveListOfList) :jm_add_1 (JR/fget this :Invader1RemoveList))
        (JR/invoke (JR/fget this :EnemyCacheGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader1CacheGDGameLayerList))
        (JR/invoke (JR/fget this :EnemyGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader2GDGameLayerList))
        (JR/invoke (JR/fget this :EnemyGDGameLayerRemoveListOfList) :jm_add_1 (JR/fget this :Invader2RemoveList))
        (JR/invoke (JR/fget this :EnemyCacheGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader2CacheGDGameLayerList))
        (JR/invoke (JR/fget this :EnemyGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader3GDGameLayerList))
        (JR/invoke (JR/fget this :EnemyGDGameLayerRemoveListOfList) :jm_add_1 (JR/fget this :Invader3RemoveList))
        (JR/invoke (JR/fget this :EnemyCacheGDGameLayerListOfList) :jm_add_1 (JR/fget this :Invader3CacheGDGameLayerList))
        (vreset! l_layerManagerEventHandler (JR/scall 'LayerManagerEventHandler :jm_getInstance_0))
        nil
        (JR/fset this :layerManagerEventListener (GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener/jnew_1 this))
        (JR/invoke @l_layerManagerEventHandler :jm_addListener_1 (JR/fget this :layerManagerEventListener)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationGlobals)] (jinit_0 o) o))

    
(defn jm_layerManagerEventListenerRemove_1 [this p_layerInterface]
  (let [ l_layerInterface p_layerInterface]
        (if (JR/invoke (JR/fget this :Invader1GDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :Invader1GDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :Invader1CacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :Invader1CacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :Invader2GDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :Invader2GDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :Invader2CacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :Invader2CacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :Invader3GDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :Invader3GDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :Invader3CacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :Invader3CacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))</xsl:text>
<xsl:text>
        (if (JR/invoke (JR/fget this :ShipGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :ShipGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :ShipCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :ShipCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :BackgroundGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :BackgroundGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :BackgroundCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :BackgroundCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :BulletGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :BulletGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :BulletCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :BulletCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :LeftGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :LeftGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :LeftCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :LeftCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :RightGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :RightGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :RightCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :RightCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :FireGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :FireGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :FireCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :FireCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :UFOGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :UFOGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :UFOCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :UFOCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :BombGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :BombGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :BombCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :BombCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))
        (if (JR/invoke (JR/fget this :BaseGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :BaseGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :BaseCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :BaseCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))))
(JR/signature 'GD0SpecialAnimationGlobals :jm_layerManagerEventListenerRemove_1 "Lorg/allbinary/layer/AllBinaryLayer;" 'jm_layerManagerEventListenerRemove_1)



(ns GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)

(JR/register 'GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener 'LayerManagerEventListener '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gdGameGlobals nil)
  this)

            
(defn jinit_1 [this p_gdGameGlobals]
  (let [ l_gdGameGlobals p_gdGameGlobals]
    (LayerManagerEventListener/jinit_0 this) (jinitfields this)
                (JR/fset this :gdGameGlobals l_gdGameGlobals))
  this)

(defn jnew_1 [p_gdGameGlobals ]
  (let [o (JR/alloc 'GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)] (jinit_1 o p_gdGameGlobals) o))

            
(defn jm_onDeleteLayerManagerEvent_1 [this p_layerManagerEvent]
  (let [ l_layerManagerEvent p_layerManagerEvent l_layerInterface (volatile! nil)]
                (vreset! l_layerInterface (JR/invoke l_layerManagerEvent :jm_getLayerInterface_0))
                (JR/invoke (JR/fget this :gdGameGlobals) :jm_layerManagerEventListenerRemove_1 @l_layerInterface)))
(JR/signature 'GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener :jm_onDeleteLayerManagerEvent_1 "Lorg/allbinary/layer/event/LayerManagerEvent;" 'jm_onDeleteLayerManagerEvent_1)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;game
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutGlobals name=Title
(ns GD1SpecialAnimationGlobals)

(JR/register 'GD1SpecialAnimationGlobals 'GDSceneGlobals '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :groupFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gdNodeUtil nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :PROCESS_RELEASE nil)
  (JR/fdefault this :highscoreSubmissionComplete false)
  (JR/fdefault this :graphics nil)
  (JR/fdefault this :BackgroundGDGameLayerList nil)
  (JR/fdefault this :BackgroundRemoveList nil)
  (JR/fdefault this :BackgroundRectangleList nil)
  (JR/fdefault this :TitleGDGameLayerList nil)
  (JR/fdefault this :TitleRemoveList nil)
  (JR/fdefault this :TitleRectangleList nil)
  (JR/fdefault this :Instruction1GDGameLayerList nil)
  (JR/fdefault this :Instruction1RemoveList nil)
  (JR/fdefault this :Instruction1RectangleList nil)
  (JR/fdefault this :Instruction2GDGameLayerList nil)
  (JR/fdefault this :Instruction2RemoveList nil)
  (JR/fdefault this :Instruction2RectangleList nil)
  (JR/fdefault this :Instruction1bGDGameLayerList nil)
  (JR/fdefault this :Instruction1bRemoveList nil)
  (JR/fdefault this :Instruction1bRectangleList nil)
  (JR/fdefault this :BackgroundGDInstanceGDGameLayerList nil)
  (JR/fdefault this :TitleGDInstanceGDGameLayerList nil)
  (JR/fdefault this :Instruction1GDInstanceGDGameLayerList nil)
  (JR/fdefault this :Instruction2GDInstanceGDGameLayerList nil)
  (JR/fdefault this :Instruction1bGDInstanceGDGameLayerList nil)
  (JR/fdefault this :BackgroundCacheGDGameLayerList nil)
  (JR/fdefault this :TitleCacheGDGameLayerList nil)
  (JR/fdefault this :Instruction1CacheGDGameLayerList nil)
  (JR/fdefault this :Instruction2CacheGDGameLayerList nil)
  (JR/fdefault this :Instruction1bCacheGDGameLayerList nil)
  (JR/fdefault this :BACKGROUND_OBJECT_NAME nil)
  (JR/fdefault this :TITLE_OBJECT_NAME nil)
  (JR/fdefault this :INSTRUCTION1_OBJECT_NAME nil)
  (JR/fdefault this :INSTRUCTION2_OBJECT_NAME nil)
  (JR/fdefault this :INSTRUCTION1B_OBJECT_NAME nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :SPRITE nil)
  (JR/fdefault this :TEXTOBJECT__TEXT nil)
  (JR/fdefault this :mouseButtonGDNode_22392 nil)
  (JR/fdefault this :eventListenerInterfaceLastPoint nil)
  (JR/fdefault this :lastPointGDNode nil)
  (JR/fdefault this :inUseMotionEventListIndex 0)
  (JR/fdefault this :processingMotionEventListIndex 0)
  (JR/fdefault this :motionEventListOfList nil)
  (JR/fdefault this :inUseScrollingMotionEventListIndex 0)
  (JR/fdefault this :processingScrollingMotionEventListIndex 0)
  (JR/fdefault this :scrollingMotionEventListOfList nil)
  (JR/fdefault this :lastMotionGestureInput nil)
  (JR/fdefault this :lastScrollingMotionGestureInput nil)
  (JR/fdefault this :BackgroundGroupInterface nil)
  (JR/fdefault this :TitleGroupInterface nil)
  (JR/fdefault this :Instruction1GroupInterface nil)
  (JR/fdefault this :Instruction2GroupInterface nil)
  (JR/fdefault this :Instruction1bGroupInterface nil)
  (JR/fdefault this :BackgroundGDGameLayerDestroyedList nil)
  (JR/fdefault this :TitleGDGameLayerDestroyedList nil)
  (JR/fdefault this :Instruction1GDGameLayerDestroyedList nil)
  (JR/fdefault this :Instruction2GDGameLayerDestroyedList nil)
  (JR/fdefault this :Instruction1bGDGameLayerDestroyedList nil)
  (JR/fdefault this :layerManagerEventListener nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :groupFactory (JR/scall 'GroupFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gdNodeUtil (JR/scall 'GDNodeUtil :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :PROCESS_RELEASE "processReleased")
    (JR/fset this :highscoreSubmissionComplete false)
    (JR/fset this :graphics (Graphics/jnew_0))
    (JR/fset this :BackgroundGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :BackgroundRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :BackgroundRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :TitleGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :TitleRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :TitleRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1GDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1RemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1RectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction2GDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction2RemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction2RectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1bGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1bRemoveList (BasicArrayListD/jnew_0))
    (JR/fset this :Instruction1bRectangleList (BasicArrayListD/jnew_0))
    (JR/fset this :BackgroundGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :TitleGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1GDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction2GDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1bGDInstanceGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BackgroundCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :TitleCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1CacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction2CacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1bCacheGDGameLayerList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :BACKGROUND_OBJECT_NAME "Background")
    (JR/fset this :TITLE_OBJECT_NAME "Title")
    (JR/fset this :INSTRUCTION1_OBJECT_NAME "Instruction1")
    (JR/fset this :INSTRUCTION2_OBJECT_NAME "Instruction2")
    (JR/fset this :INSTRUCTION1B_OBJECT_NAME "Instruction1b")
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :SPRITE (JR/fget (JR/fget this :gameGlobals) :SPRITE))
    (JR/fset this :TEXTOBJECT__TEXT (JR/fget (JR/fget this :gameGlobals) :TEXTOBJECT__TEXT))
    (JR/fset this :mouseButtonGDNode_22392 (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))
    (JR/fset this :eventListenerInterfaceLastPoint (JR/sget 'GDMotionGestureEventListener "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    (JR/fset this :lastPointGDNode (JR/fget (JR/fget this :gdNodeUtil) :NULL_GDNODE))
    (JR/fset this :inUseMotionEventListIndex 0)
    (JR/fset this :processingMotionEventListIndex 0)
    (JR/fset this :motionEventListOfList (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :inUseScrollingMotionEventListIndex 0)
    (JR/fset this :processingScrollingMotionEventListIndex 0)
    (JR/fset this :scrollingMotionEventListOfList (JR/afrom "Object" 1 [(BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0)]))
    (JR/fset this :lastMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))
    (JR/fset this :lastScrollingMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))
    (JR/fset this :BackgroundGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :TitleGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1GDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction2GDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
    (JR/fset this :Instruction1bGDGameLayerDestroyedList (BasicArrayList/jnew_1 (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))</xsl:text>
<xsl:text>
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationGlobals/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationGlobals/jstatic_set_instance (GD1SpecialAnimationGlobals/jnew_0))))
        (GD1SpecialAnimationGlobals/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1SpecialAnimationGlobals/jstatic_instance)))

    
(defn jm_reset_0 [this]
  (let []
        nil))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_layerManagerEventHandler (volatile! nil)]
    (GDSceneGlobals/jinit_0 this) (jinitfields this)
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (JR/fset this :BackgroundGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :BACKGROUND_OBJECT_NAME)))
        (JR/fset this :TitleGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :TITLE_OBJECT_NAME)))
        (JR/fset this :Instruction1GroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INSTRUCTION1_OBJECT_NAME)))
        (JR/fset this :Instruction2GroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INSTRUCTION2_OBJECT_NAME)))
        (JR/fset this :Instruction1bGroupInterface (JR/invoke (JR/fget this :groupFactory) :jm_getNextGroupByName_1 (JR/fget this :INSTRUCTION1B_OBJECT_NAME)))
        (vreset! l_layerManagerEventHandler (JR/scall 'LayerManagerEventHandler :jm_getInstance_0))
        nil
        (JR/fset this :layerManagerEventListener (GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener/jnew_1 this))
        (JR/invoke @l_layerManagerEventHandler :jm_addListener_1 (JR/fget this :layerManagerEventListener)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationGlobals)] (jinit_0 o) o))

    
(defn jm_layerManagerEventListenerRemove_1 [this p_layerInterface]
  (let [ l_layerInterface p_layerInterface]
        (if (JR/invoke (JR/fget this :BackgroundGDGameLayerDestroyedList) :jm_contains_1 l_layerInterface)
            (do
            (JR/invoke (JR/fget this :BackgroundGDGameLayerDestroyedList) :jm_remove_1 l_layerInterface)
            (if (not (JR/invoke (JR/fget this :BackgroundCacheGDGameLayerList) :jm_contains_1 l_layerInterface))
                (do
                (JR/invoke (JR/fget this :BackgroundCacheGDGameLayerList) :jm_add_1 l_layerInterface))
                (do
                nil))))))
(JR/signature 'GD1SpecialAnimationGlobals :jm_layerManagerEventListenerRemove_1 "Lorg/allbinary/layer/AllBinaryLayer;" 'jm_layerManagerEventListenerRemove_1)



(ns GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)

(JR/register 'GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener 'LayerManagerEventListener '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gdGameGlobals nil)
  this)

            
(defn jinit_1 [this p_gdGameGlobals]
  (let [ l_gdGameGlobals p_gdGameGlobals]
    (LayerManagerEventListener/jinit_0 this) (jinitfields this)
                (JR/fset this :gdGameGlobals l_gdGameGlobals))
  this)

(defn jnew_1 [p_gdGameGlobals ]
  (let [o (JR/alloc 'GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)] (jinit_1 o p_gdGameGlobals) o))

            
(defn jm_onDeleteLayerManagerEvent_1 [this p_layerManagerEvent]
  (let [ l_layerManagerEvent p_layerManagerEvent l_layerInterface (volatile! nil)]
                (vreset! l_layerInterface (JR/invoke l_layerManagerEvent :jm_getLayerInterface_0))
                (JR/invoke (JR/fget this :gdGameGlobals) :jm_layerManagerEventListenerRemove_1 @l_layerInterface)))
(JR/signature 'GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener :jm_onDeleteLayerManagerEvent_1 "Lorg/allbinary/layer/event/LayerManagerEvent;" 'jm_onDeleteLayerManagerEvent_1)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
