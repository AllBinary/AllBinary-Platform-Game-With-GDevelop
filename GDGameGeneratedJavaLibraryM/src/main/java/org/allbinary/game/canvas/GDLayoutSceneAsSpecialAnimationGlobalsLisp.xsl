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
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGlobals name=Phase1
(defclass GD0SpecialAnimationGlobals (GDSceneGlobals)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_groupFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gdNodeUtil :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_PROCESS_RELEASE :initform nil)
   (f_highscoreSubmissionComplete :initform nil)
   (f_LandscapeBasesGDNode :initform nil)
   (f_PortraitBasesGDNode :initform nil)
   (f_graphics :initform nil)
   (f_ENEMY_OBJECT_GROUPS_NAME :initform nil)
   (f_EnemyGroupInterface :initform nil)
   (f_EnemyGDGameLayerListOfList :initform nil)
   (f_EnemyGDGameLayerRemoveListOfList :initform nil)
   (f_EnemyCacheGDGameLayerListOfList :initform nil)
   (f_EnemyGDConditionWithGroupActionsList :initform nil)
   (f_Invader1GDGameLayerList :initform nil)
   (f_Invader1RemoveList :initform nil)
   (f_Invader1RectangleList :initform nil)
   (f_INVADER :initform nil)
   (f_Invader2GDGameLayerList :initform nil)
   (f_Invader2RemoveList :initform nil)
   (f_Invader2RectangleList :initform nil)
   (f_Invader3GDGameLayerList :initform nil)
   (f_Invader3RemoveList :initform nil)
   (f_Invader3RectangleList :initform nil)
   (f_ShipGDGameLayerList :initform nil)
   (f_ShipRemoveList :initform nil)
   (f_ShipRectangleList :initform nil)
   (f_SHIP :initform nil)
   (f_BackgroundGDGameLayerList :initform nil)
   (f_BackgroundRemoveList :initform nil)
   (f_BackgroundRectangleList :initform nil)
   (f_BulletGDGameLayerList :initform nil)
   (f_BulletRemoveList :initform nil)
   (f_BulletRectangleList :initform nil)
   (f_LeftGDGameLayerList :initform nil)
   (f_LeftRemoveList :initform nil)
   (f_LeftRectangleList :initform nil)
   (f_RightGDGameLayerList :initform nil)
   (f_RightRemoveList :initform nil)
   (f_RightRectangleList :initform nil)
   (f_FireGDGameLayerList :initform nil)
   (f_FireRemoveList :initform nil)
   (f_FireRectangleList :initform nil)
   (f_ScoreTEXTGDGameLayerList :initform nil)
   (f_ScoreTEXTRemoveList :initform nil)
   (f_ScoreTEXTRectangleList :initform nil)
   (f_ScoreNUMGDGameLayerList :initform nil)
   (f_ScoreNUMRemoveList :initform nil)
   (f_ScoreNUMRectangleList :initform nil)
   (f_UFOGDGameLayerList :initform nil)
   (f_UFORemoveList :initform nil)
   (f_UFORectangleList :initform nil)
   (f_BombGDGameLayerList :initform nil)
   (f_BombRemoveList :initform nil)
   (f_BombRectangleList :initform nil)
   (f_CountGDGameLayerList :initform nil)
   (f_CountRemoveList :initform nil)
   (f_CountRectangleList :initform nil)
   (f_BombTextNUMGDGameLayerList :initform nil)
   (f_BombTextNUMRemoveList :initform nil)
   (f_BombTextNUMRectangleList :initform nil)
   (f_BaseGDGameLayerList :initform nil)
   (f_BaseRemoveList :initform nil)
   (f_BaseRectangleList :initform nil)
   (f_ShipGDInstanceGDGameLayerList :initform nil)
   (f_BackgroundGDInstanceGDGameLayerList :initform nil)
   (f_LeftGDInstanceGDGameLayerList :initform nil)
   (f_RightGDInstanceGDGameLayerList :initform nil)
   (f_FireGDInstanceGDGameLayerList :initform nil)
   (f_ScoreTEXTGDInstanceGDGameLayerList :initform nil)
   (f_ScoreNUMGDInstanceGDGameLayerList :initform nil)
   (f_CountGDInstanceGDGameLayerList :initform nil)
   (f_BombTextNUMGDInstanceGDGameLayerList :initform nil)
   (f_BaseGDInstanceGDGameLayerList :initform nil)
   (f_destroyOutsideBehavior :initform nil)
   (f_Invader1CacheGDGameLayerList :initform nil)
   (f_Invader2CacheGDGameLayerList :initform nil)
   (f_Invader3CacheGDGameLayerList :initform nil)
   (f_ShipCacheGDGameLayerList :initform nil)
   (f_BackgroundCacheGDGameLayerList :initform nil)
   (f_BulletCacheGDGameLayerList :initform nil)
   (f_LeftCacheGDGameLayerList :initform nil)
   (f_RightCacheGDGameLayerList :initform nil)
   (f_FireCacheGDGameLayerList :initform nil)
   (f_ScoreTEXTCacheGDGameLayerList :initform nil)
   (f_ScoreNUMCacheGDGameLayerList :initform nil)
   (f_UFOCacheGDGameLayerList :initform nil)
   (f_BombCacheGDGameLayerList :initform nil)
   (f_CountCacheGDGameLayerList :initform nil)
   (f_BombTextNUMCacheGDGameLayerList :initform nil)
   (f_BaseCacheGDGameLayerList :initform nil)
   (f_INVADER1_OBJECT_NAME :initform nil)
   (f_INVADER2_OBJECT_NAME :initform nil)
   (f_INVADER3_OBJECT_NAME :initform nil)
   (f_SHIP_OBJECT_NAME :initform nil)
   (f_BACKGROUND_OBJECT_NAME :initform nil)
   (f_BULLET_OBJECT_NAME :initform nil)
   (f_LEFT_OBJECT_NAME :initform nil)
   (f_RIGHT_OBJECT_NAME :initform nil)
   (f_FIRE_OBJECT_NAME :initform nil)
   (f_SCORETEXT_OBJECT_NAME :initform nil)
   (f_SCORENUM_OBJECT_NAME :initform nil)
   (f_UFO_OBJECT_NAME :initform nil)
   (f_BOMB_OBJECT_NAME :initform nil)
   (f_COUNT_OBJECT_NAME :initform nil)
   (f_BOMBTEXTNUM_OBJECT_NAME :initform nil)
   (f_BASE_OBJECT_NAME :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_SPRITE :initform nil)
   (f_TEXTOBJECT__TEXT :initform nil)
   (f_enemyDirection :initform 0)
   (f_enemyCount :initform 0)
   (f_delayNominator :initform 0)
   (f_enemyRow :initform 0)
   (f_invader1Count :initform 0)
   (f_invader2Count :initform 0)
   (f_invader3Count :initform 0)
   (f_UFOTime :initform 0)
   (f_bombCount :initform 0)
   (f_randomValue :initform 0)
   (f_BOMB_MAX :initform 0)
   (f_bombFrequency :initform 0)
   (f_InvaderTimerTimeDelayHelper :initform nil)
   (f_mouseButtonGDNode_19564 :initform nil)
   (f_UFOTimerTimeDelayHelper :initform nil)
   (f_eventListenerInterfaceLastPoint :initform nil)
   (f_lastPointGDNode :initform nil)
   (f_inUseMotionEventListIndex :initform 0)
   (f_processingMotionEventListIndex :initform 0)
   (f_motionEventListOfList :initform nil)
   (f_inUseScrollingMotionEventListIndex :initform 0)
   (f_processingScrollingMotionEventListIndex :initform 0)
   (f_scrollingMotionEventListOfList :initform nil)
   (f_lastMotionGestureInput :initform nil)
   (f_lastScrollingMotionGestureInput :initform nil)
   (f_Invader1GroupInterface :initform nil)
   (f_Invader2GroupInterface :initform nil)
   (f_Invader3GroupInterface :initform nil)
   (f_ShipGroupInterface :initform nil)
   (f_BackgroundGroupInterface :initform nil)
   (f_BulletGroupInterface :initform nil)
   (f_LeftGroupInterface :initform nil)
   (f_RightGroupInterface :initform nil)
   (f_FireGroupInterface :initform nil)
   (f_ScoreTEXTGroupInterface :initform nil)
   (f_ScoreNUMGroupInterface :initform nil)
   (f_UFOGroupInterface :initform nil)
   (f_BombGroupInterface :initform nil)
   (f_CountGroupInterface :initform nil)
   (f_BombTextNUMGroupInterface :initform nil)
   (f_BaseGroupInterface :initform nil)
   (f_Invader1GDGameLayerDestroyedList :initform nil)
   (f_Invader2GDGameLayerDestroyedList :initform nil)
   (f_Invader3GDGameLayerDestroyedList :initform nil)
   (f_ShipGDGameLayerDestroyedList :initform nil)
   (f_BackgroundGDGameLayerDestroyedList :initform nil)
   (f_BulletGDGameLayerDestroyedList :initform nil)
   (f_LeftGDGameLayerDestroyedList :initform nil)
   (f_RightGDGameLayerDestroyedList :initform nil)
   (f_FireGDGameLayerDestroyedList :initform nil)
   (f_ScoreTEXTGDGameLayerDestroyedList :initform nil)
   (f_ScoreNUMGDGameLayerDestroyedList :initform nil)
   (f_UFOGDGameLayerDestroyedList :initform nil)
   (f_BombGDGameLayerDestroyedList :initform nil)
   (f_CountGDGameLayerDestroyedList :initform nil)
   (f_BombTextNUMGDGameLayerDestroyedList :initform nil)
   (f_BaseGDGameLayerDestroyedList :initform nil)
   (f_layerManagerEventListener :initform nil)))

(defclass GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener (LayerManagerEventListener)
  ((f_gdGameGlobals :initform nil)))

            
(defun GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew_1 (_gdGameGlobals)
  (declare (ignorable _gdGameGlobals))
  (let ((this (make-instance 'GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)))
    (JR.rememberOuter this)
    (GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jinit_1 this _gdGameGlobals)
    this))

(defun GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jinit_1 (this _gdGameGlobals)
  (declare (ignorable this _gdGameGlobals))
  (JR.superInit "LayerManagerEventListener" 0 this)
            
  (let ()
    (block jreturn
                (setf (JR.lexicalField this 'f_gdGameGlobals) _gdGameGlobals)))
  this)

            
(unless (fboundp 'jm_onDeleteLayerManagerEvent_1) (defgeneric jm_onDeleteLayerManagerEvent_1 (this p1)))
(defmethod jm_onDeleteLayerManagerEvent_1 ((this GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) _layerManagerEvent)
  (declare (ignorable this _layerManagerEvent))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
                (setf _layerInterface (jm_getLayerInterface_0 _layerManagerEvent))
                (jm_layerManagerEventListenerRemove_1 (JR.lexicalField this 'f_gdGameGlobals) _layerInterface))))
(JR.inheritStatics "GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" "LayerManagerEventListener")


(defvar GD0SpecialAnimationGlobals.jcell_instance :jnone)
(defun GD0SpecialAnimationGlobals.jstatic_instance ()
  (when (eq GD0SpecialAnimationGlobals.jcell_instance :jnone) (setf GD0SpecialAnimationGlobals.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationGlobals.jcell_instance)
(defun (setf GD0SpecialAnimationGlobals.jstatic_instance) (value) (setf GD0SpecialAnimationGlobals.jcell_instance value))

    
(defun GD0SpecialAnimationGlobals.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationGlobals.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationGlobals.jstatic_instance) (GD0SpecialAnimationGlobals.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationGlobals.jstatic_instance)))))

    
(defun GD0SpecialAnimationGlobals.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimationGlobals.jstatic_instance)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0SpecialAnimationGlobals))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_enemyDirection) 0)
        (setf (JR.lexicalField this 'f_enemyCount) 0)
        (setf (JR.lexicalField this 'f_delayNominator) 0)
        (setf (JR.lexicalField this 'f_enemyRow) 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        (setf (JR.lexicalField this 'f_invader1Count) 0)
        (setf (JR.lexicalField this 'f_invader2Count) 0)
        (setf (JR.lexicalField this 'f_invader3Count) 0)
        (setf (JR.lexicalField this 'f_UFOTime) 0)
        (setf (JR.lexicalField this 'f_bombCount) 0)
        (setf (JR.lexicalField this 'f_randomValue) 0)
        (setf (JR.lexicalField this 'f_BOMB_MAX) 0)
        (setf (JR.lexicalField this 'f_bombFrequency) 0))))

    
(defun GD0SpecialAnimationGlobals.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationGlobals)))
    (GD0SpecialAnimationGlobals.jinit_0 this)
    this))

(defun GD0SpecialAnimationGlobals.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDSceneGlobals" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupFactory) (GroupFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeUtil) (GDNodeUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_PROCESS_RELEASE) "processReleased")
    (setf (slot-value this 'f_highscoreSubmissionComplete) nil)
    (setf (slot-value this 'f_LandscapeBasesGDNode) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_PortraitBasesGDNode) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_graphics) (Graphics.jnew_0))
    (setf (slot-value this 'f_ENEMY_OBJECT_GROUPS_NAME) "Enemy")
    (setf (slot-value this 'f_EnemyGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_ENEMY_OBJECT_GROUPS_NAME)))
    (setf (slot-value this 'f_EnemyGDGameLayerListOfList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_EnemyGDGameLayerRemoveListOfList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_EnemyCacheGDGameLayerListOfList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_EnemyGDConditionWithGroupActionsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader1GDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader1RemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader1RectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_INVADER) "Invader")
    (setf (slot-value this 'f_Invader2GDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader2RemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader2RectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader3GDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader3RemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Invader3RectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ShipGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ShipRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ShipRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_SHIP) "Ship")
    (setf (slot-value this 'f_BackgroundGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BackgroundRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BackgroundRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BulletGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BulletRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BulletRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_LeftGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_LeftRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_LeftRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_RightGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_RightRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_RightRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_FireGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_FireRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_FireRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreTEXTGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreTEXTRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreTEXTRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreNUMGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreNUMRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ScoreNUMRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_UFOGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_UFORemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_UFORectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CountGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CountRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CountRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombTextNUMGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombTextNUMRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BombTextNUMRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BaseGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BaseRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BaseRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_ShipGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BackgroundGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_LeftGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_RightGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_FireGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreTEXTGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreNUMGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_CountGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BombTextNUMGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BaseGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_destroyOutsideBehavior) (DestroyOutsideBehavior.jnew_0))
    (setf (slot-value this 'f_Invader1CacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Invader2CacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Invader3CacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ShipCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BackgroundCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BulletCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_LeftCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_RightCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_FireCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreTEXTCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreNUMCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_UFOCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BombCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_CountCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BombTextNUMCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BaseCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_INVADER1_OBJECT_NAME) "Invader1")
    (setf (slot-value this 'f_INVADER2_OBJECT_NAME) "Invader2")
    (setf (slot-value this 'f_INVADER3_OBJECT_NAME) "Invader3")
    (setf (slot-value this 'f_SHIP_OBJECT_NAME) "Ship")
    (setf (slot-value this 'f_BACKGROUND_OBJECT_NAME) "Background")
    (setf (slot-value this 'f_BULLET_OBJECT_NAME) "Bullet")
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    (setf (slot-value this 'f_LEFT_OBJECT_NAME) "Left")
    (setf (slot-value this 'f_RIGHT_OBJECT_NAME) "Right")
    (setf (slot-value this 'f_FIRE_OBJECT_NAME) "Fire")
    (setf (slot-value this 'f_SCORETEXT_OBJECT_NAME) "ScoreTEXT")
    (setf (slot-value this 'f_SCORENUM_OBJECT_NAME) "ScoreNUM")
    (setf (slot-value this 'f_UFO_OBJECT_NAME) "UFO")
    (setf (slot-value this 'f_BOMB_OBJECT_NAME) "Bomb")
    (setf (slot-value this 'f_COUNT_OBJECT_NAME) "Count")
    (setf (slot-value this 'f_BOMBTEXTNUM_OBJECT_NAME) "BombTextNUM")
    (setf (slot-value this 'f_BASE_OBJECT_NAME) "Base")
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_SPRITE) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_SPRITE))
    (setf (slot-value this 'f_TEXTOBJECT__TEXT) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_TEXTOBJECT__TEXT))
    (setf (slot-value this 'f_enemyDirection) 0)
    (setf (slot-value this 'f_enemyCount) 0)
    (setf (slot-value this 'f_delayNominator) 0)
    (setf (slot-value this 'f_enemyRow) 0)
    (setf (slot-value this 'f_invader1Count) 0)
    (setf (slot-value this 'f_invader2Count) 0)
    (setf (slot-value this 'f_invader3Count) 0)
    (setf (slot-value this 'f_UFOTime) 0)
    (setf (slot-value this 'f_bombCount) 0)
    (setf (slot-value this 'f_randomValue) 0)
    (setf (slot-value this 'f_BOMB_MAX) 0)
    (setf (slot-value this 'f_bombFrequency) 0)
    (setf (slot-value this 'f_InvaderTimerTimeDelayHelper) (TimeDelayHelper.jnew_1 (JR.i32 (JR.idiv (JR.i32 (* 1000 (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (JR.lexicalField this 'f_delayNominator)))) (jm_GlobalVariable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_defaultDenominator))))))
    (setf (slot-value this 'f_mouseButtonGDNode_19564) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_UFOTimerTimeDelayHelper) (TimeDelayHelper.jnew_1 (JR.i32 (* 1000 15))))
    (setf (slot-value this 'f_eventListenerInterfaceLastPoint) (GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
    (setf (slot-value this 'f_lastPointGDNode) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_inUseMotionEventListIndex) 0)
    (setf (slot-value this 'f_processingMotionEventListIndex) 0)
    (setf (slot-value this 'f_motionEventListOfList) (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (setf (slot-value this 'f_inUseScrollingMotionEventListIndex) 0)
    (setf (slot-value this 'f_processingScrollingMotionEventListIndex) 0)
    (setf (slot-value this 'f_scrollingMotionEventListOfList) (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (setf (slot-value this 'f_lastMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION))
    (setf (slot-value this 'f_lastScrollingMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_Invader1GDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Invader2GDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Invader3GDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ShipGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BackgroundGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BulletGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_LeftGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_RightGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_FireGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreTEXTGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_ScoreNUMGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_UFOGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BombGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_CountGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BombTextNUMGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BaseGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    
  (let (_scale _scaleLayout _scaleTouchButtons _layerManagerEventHandler _layerInterface)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _layerManagerEventHandler _layerInterface))
    (block jreturn
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (setf (JR.lexicalField this 'f_Invader1GroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INVADER1_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_Invader2GroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INVADER2_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_Invader3GroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INVADER3_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_ShipGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_SHIP_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BACKGROUND_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_BulletGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BULLET_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_LeftGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_LEFT_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_RightGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_RIGHT_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_FireGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_FIRE_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_ScoreTEXTGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_SCORETEXT_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_ScoreNUMGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_SCORENUM_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_UFOGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_UFO_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_BombGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BOMB_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_CountGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_COUNT_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_BombTextNUMGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BOMBTEXTNUM_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_BaseGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BASE_OBJECT_NAME)))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerListOfList) (JR.lexicalField this 'f_Invader1GDGameLayerList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerRemoveListOfList) (JR.lexicalField this 'f_Invader1RemoveList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyCacheGDGameLayerListOfList) (JR.lexicalField this 'f_Invader1CacheGDGameLayerList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerListOfList) (JR.lexicalField this 'f_Invader2GDGameLayerList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerRemoveListOfList) (JR.lexicalField this 'f_Invader2RemoveList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyCacheGDGameLayerListOfList) (JR.lexicalField this 'f_Invader2CacheGDGameLayerList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerListOfList) (JR.lexicalField this 'f_Invader3GDGameLayerList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerRemoveListOfList) (JR.lexicalField this 'f_Invader3RemoveList))
        (jm_add_1 (JR.lexicalField this 'f_EnemyCacheGDGameLayerListOfList) (JR.lexicalField this 'f_Invader3CacheGDGameLayerList))
        (setf _layerManagerEventHandler (LayerManagerEventHandler.jm_getInstance_0))
        nil
        (setf (JR.lexicalField this 'f_layerManagerEventListener) (let ((*JR.enclosingInstance* this)) (GD0SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew_1 this)))
        (jm_addListener_1 _layerManagerEventHandler (JR.lexicalField this 'f_layerManagerEventListener))))
  this)

    
(unless (fboundp 'jm_layerManagerEventListenerRemove_1) (defgeneric jm_layerManagerEventListenerRemove_1 (this p1)))
(defmethod jm_layerManagerEventListenerRemove_1 ((this GD0SpecialAnimationGlobals) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_Invader1GDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_Invader1GDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_Invader1CacheGDGameLayerList) _layerInterface))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (progn
                (jm_add_1 (JR.lexicalField this 'f_Invader1CacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_Invader2GDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_Invader2GDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_Invader2CacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_Invader2CacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_Invader3GDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_Invader3GDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_Invader3CacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_Invader3CacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_ShipGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_ShipGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_ShipCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_ShipCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_BackgroundGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_BackgroundGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_BackgroundCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_BackgroundCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_BulletGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_BulletGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_BulletCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_BulletCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_LeftGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_LeftGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_LeftCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_LeftCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_RightGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_RightGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_RightCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_RightCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_FireGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_FireGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_FireCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_FireCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_UFOGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_UFOGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_UFOCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_UFOCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_BombGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_BombGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_BombCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_BombCacheGDGameLayerList) _layerInterface))
                (progn
                nil))))
        (if (jm_contains_1 (JR.lexicalField this 'f_BaseGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_BaseGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_BaseCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_BaseCacheGDGameLayerList) _layerInterface))
                (progn
                nil)))))))
(JR.inheritStatics "GD0SpecialAnimationGlobals" "GDSceneGlobals")


(JR.classPackage "GD0SpecialAnimationGlobals" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>;;;;game
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGlobals name=Title
(defclass GD1SpecialAnimationGlobals (GDSceneGlobals)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_groupFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gdNodeUtil :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_PROCESS_RELEASE :initform nil)
   (f_highscoreSubmissionComplete :initform nil)
   (f_graphics :initform nil)
   (f_BackgroundGDGameLayerList :initform nil)
   (f_BackgroundRemoveList :initform nil)
   (f_BackgroundRectangleList :initform nil)
   (f_TitleGDGameLayerList :initform nil)
   (f_TitleRemoveList :initform nil)
   (f_TitleRectangleList :initform nil)
   (f_Instruction1GDGameLayerList :initform nil)
   (f_Instruction1RemoveList :initform nil)
   (f_Instruction1RectangleList :initform nil)
   (f_Instruction2GDGameLayerList :initform nil)
   (f_Instruction2RemoveList :initform nil)
   (f_Instruction2RectangleList :initform nil)
   (f_Instruction1bGDGameLayerList :initform nil)
   (f_Instruction1bRemoveList :initform nil)
   (f_Instruction1bRectangleList :initform nil)
   (f_BackgroundGDInstanceGDGameLayerList :initform nil)
   (f_TitleGDInstanceGDGameLayerList :initform nil)
   (f_Instruction1GDInstanceGDGameLayerList :initform nil)
   (f_Instruction2GDInstanceGDGameLayerList :initform nil)
   (f_Instruction1bGDInstanceGDGameLayerList :initform nil)
   (f_BackgroundCacheGDGameLayerList :initform nil)
   (f_TitleCacheGDGameLayerList :initform nil)
   (f_Instruction1CacheGDGameLayerList :initform nil)
   (f_Instruction2CacheGDGameLayerList :initform nil)
   (f_Instruction1bCacheGDGameLayerList :initform nil)
   (f_BACKGROUND_OBJECT_NAME :initform nil)
   (f_TITLE_OBJECT_NAME :initform nil)
   (f_INSTRUCTION1_OBJECT_NAME :initform nil)
   (f_INSTRUCTION2_OBJECT_NAME :initform nil)
   (f_INSTRUCTION1B_OBJECT_NAME :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_SPRITE :initform nil)
   (f_TEXTOBJECT__TEXT :initform nil)
   (f_mouseButtonGDNode_22392 :initform nil)
   (f_eventListenerInterfaceLastPoint :initform nil)
   (f_lastPointGDNode :initform nil)
   (f_inUseMotionEventListIndex :initform 0)
   (f_processingMotionEventListIndex :initform 0)
   (f_motionEventListOfList :initform nil)
   (f_inUseScrollingMotionEventListIndex :initform 0)
   (f_processingScrollingMotionEventListIndex :initform 0)
   (f_scrollingMotionEventListOfList :initform nil)
   (f_lastMotionGestureInput :initform nil)
   (f_lastScrollingMotionGestureInput :initform nil)
   (f_BackgroundGroupInterface :initform nil)
   (f_TitleGroupInterface :initform nil)
   (f_Instruction1GroupInterface :initform nil)
   (f_Instruction2GroupInterface :initform nil)
   (f_Instruction1bGroupInterface :initform nil)
   (f_BackgroundGDGameLayerDestroyedList :initform nil)
   (f_TitleGDGameLayerDestroyedList :initform nil)
   (f_Instruction1GDGameLayerDestroyedList :initform nil)
   (f_Instruction2GDGameLayerDestroyedList :initform nil)
   (f_Instruction1bGDGameLayerDestroyedList :initform nil)
   (f_layerManagerEventListener :initform nil)))

(defclass GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener (LayerManagerEventListener)
  ((f_gdGameGlobals :initform nil)))

            
(defun GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew_1 (_gdGameGlobals)
  (declare (ignorable _gdGameGlobals))
  (let ((this (make-instance 'GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener)))
    (JR.rememberOuter this)
    (GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jinit_1 this _gdGameGlobals)
    this))

(defun GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jinit_1 (this _gdGameGlobals)
  (declare (ignorable this _gdGameGlobals))
  (JR.superInit "LayerManagerEventListener" 0 this)
            
  (let ()
    (block jreturn
                (setf (JR.lexicalField this 'f_gdGameGlobals) _gdGameGlobals)))
  this)

            
(unless (fboundp 'jm_onDeleteLayerManagerEvent_1) (defgeneric jm_onDeleteLayerManagerEvent_1 (this p1)))
(defmethod jm_onDeleteLayerManagerEvent_1 ((this GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener) _layerManagerEvent)
  (declare (ignorable this _layerManagerEvent))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
                (setf _layerInterface (jm_getLayerInterface_0 _layerManagerEvent))
                (jm_layerManagerEventListenerRemove_1 (JR.lexicalField this 'f_gdGameGlobals) _layerInterface))))
(JR.inheritStatics "GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" "LayerManagerEventListener")


(defvar GD1SpecialAnimationGlobals.jcell_instance :jnone)
(defun GD1SpecialAnimationGlobals.jstatic_instance ()
  (when (eq GD1SpecialAnimationGlobals.jcell_instance :jnone) (setf GD1SpecialAnimationGlobals.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationGlobals.jcell_instance)
(defun (setf GD1SpecialAnimationGlobals.jstatic_instance) (value) (setf GD1SpecialAnimationGlobals.jcell_instance value))

    
(defun GD1SpecialAnimationGlobals.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationGlobals.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationGlobals.jstatic_instance) (GD1SpecialAnimationGlobals.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationGlobals.jstatic_instance)))))

    
(defun GD1SpecialAnimationGlobals.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimationGlobals.jstatic_instance)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1SpecialAnimationGlobals))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(defun GD1SpecialAnimationGlobals.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationGlobals)))
    (GD1SpecialAnimationGlobals.jinit_0 this)
    this))

(defun GD1SpecialAnimationGlobals.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDSceneGlobals" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupFactory) (GroupFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeUtil) (GDNodeUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_PROCESS_RELEASE) "processReleased")
    (setf (slot-value this 'f_highscoreSubmissionComplete) nil)
    (setf (slot-value this 'f_graphics) (Graphics.jnew_0))
    (setf (slot-value this 'f_BackgroundGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BackgroundRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BackgroundRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_TitleGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_TitleRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_TitleRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1GDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1RemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1RectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction2GDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction2RemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction2RectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1bGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1bRemoveList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_Instruction1bRectangleList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_BackgroundGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_TitleGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1GDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction2GDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1bGDInstanceGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BackgroundCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_TitleCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1CacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction2CacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1bCacheGDGameLayerList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_BACKGROUND_OBJECT_NAME) "Background")
    (setf (slot-value this 'f_TITLE_OBJECT_NAME) "Title")
    (setf (slot-value this 'f_INSTRUCTION1_OBJECT_NAME) "Instruction1")
    (setf (slot-value this 'f_INSTRUCTION2_OBJECT_NAME) "Instruction2")
    (setf (slot-value this 'f_INSTRUCTION1B_OBJECT_NAME) "Instruction1b")
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_SPRITE) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_SPRITE))
    (setf (slot-value this 'f_TEXTOBJECT__TEXT) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_TEXTOBJECT__TEXT))
    (setf (slot-value this 'f_mouseButtonGDNode_22392) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_eventListenerInterfaceLastPoint) (GDMotionGestureEventListener.jstatic_NULL_GD_MOTION_GESTURE_EVENT_LISTENER))
    (setf (slot-value this 'f_lastPointGDNode) (slot-value (JR.lexicalField this 'f_gdNodeUtil) 'f_NULL_GDNODE))
    (setf (slot-value this 'f_inUseMotionEventListIndex) 0)
    (setf (slot-value this 'f_processingMotionEventListIndex) 0)
    (setf (slot-value this 'f_motionEventListOfList) (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (setf (slot-value this 'f_inUseScrollingMotionEventListIndex) 0)
    (setf (slot-value this 'f_processingScrollingMotionEventListIndex) 0)
    (setf (slot-value this 'f_scrollingMotionEventListOfList) (vector (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0)))
    (setf (slot-value this 'f_lastMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION))
    (setf (slot-value this 'f_lastScrollingMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION))
    
    
    
    
    
    (setf (slot-value this 'f_BackgroundGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_TitleGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1GDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction2GDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    (setf (slot-value this 'f_Instruction1bGDGameLayerDestroyedList) (BasicArrayList.jnew_1 (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
    
  (let (_scale _scaleLayout _scaleTouchButtons _layerManagerEventHandler _layerInterface)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _layerManagerEventHandler _layerInterface))
    (block jreturn
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (setf (JR.lexicalField this 'f_BackgroundGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_BACKGROUND_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_TitleGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_TITLE_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1GroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INSTRUCTION1_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_Instruction2GroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INSTRUCTION2_OBJECT_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1bGroupInterface) (jm_getNextGroupByName_1 (JR.lexicalField this 'f_groupFactory) (JR.lexicalField this 'f_INSTRUCTION1B_OBJECT_NAME)))
        (setf _layerManagerEventHandler (LayerManagerEventHandler.jm_getInstance_0))
        nil
        (setf (JR.lexicalField this 'f_layerManagerEventListener) (let ((*JR.enclosingInstance* this)) (GD1SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.jnew_1 this)))
        (jm_addListener_1 _layerManagerEventHandler (JR.lexicalField this 'f_layerManagerEventListener))))
  this)

    
(unless (fboundp 'jm_layerManagerEventListenerRemove_1) (defgeneric jm_layerManagerEventListenerRemove_1 (this p1)))
(defmethod jm_layerManagerEventListenerRemove_1 ((this GD1SpecialAnimationGlobals) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (if (jm_contains_1 (JR.lexicalField this 'f_BackgroundGDGameLayerDestroyedList) _layerInterface)
            (progn
            (jm_remove_1 (JR.lexicalField this 'f_BackgroundGDGameLayerDestroyedList) _layerInterface)
            (if (not (jm_contains_1 (JR.lexicalField this 'f_BackgroundCacheGDGameLayerList) _layerInterface))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_BackgroundCacheGDGameLayerList) _layerInterface))
                (progn
                nil)))))))
(JR.inheritStatics "GD1SpecialAnimationGlobals" "GDSceneGlobals")


(JR.classPackage "GD1SpecialAnimationGlobals" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
