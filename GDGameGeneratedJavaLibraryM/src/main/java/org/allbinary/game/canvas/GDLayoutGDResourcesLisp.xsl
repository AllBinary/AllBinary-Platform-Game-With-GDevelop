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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGDResources name=Phase1
(defclass GD0SpecialAnimationGDResources (SpecialAnimation)
  ((f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_globals :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)
   (f_EnemyGDGameLayerFactoryList :initform nil)
   (f_Invader1AnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader1LayerInfo :initform nil)
   (f_Invader1RectangleArrayOfArrays :initform nil)
   (f_Invader2AnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader2LayerInfo :initform nil)
   (f_Invader2RectangleArrayOfArrays :initform nil)
   (f_Invader3AnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Invader3LayerInfo :initform nil)
   (f_Invader3RectangleArrayOfArrays :initform nil)
   (f_ShipAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ShipProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ShipLayerInfo :initform nil)
   (f_ShipRectangleArrayOfArrays :initform nil)
   (f_BackgroundAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BackgroundLayerInfo :initform nil)
   (f_BackgroundRectangleArrayOfArrays :initform nil)
   (f_BulletAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BulletProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BulletLayerInfo :initform nil)
   (f_BulletRectangleArrayOfArrays :initform nil)
   (f_LeftAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_LeftProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_LeftLayerInfo :initform nil)
   (f_LeftRectangleArrayOfArrays :initform nil)
   (f_RightAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_RightProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_RightLayerInfo :initform nil)
   (f_RightRectangleArrayOfArrays :initform nil)
   (f_FireAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_FireProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_FireLayerInfo :initform nil)
   (f_FireRectangleArrayOfArrays :initform nil)
   (f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ScoreTEXTLayerInfo :initform nil)
   (f_ScoreTEXTRectangleArrayOfArrays :initform nil)
   (f_ScoreNUMAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_ScoreNUMLayerInfo :initform nil)
   (f_ScoreNUMRectangleArrayOfArrays :initform nil)
   (f_UFOAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_UFOProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_UFOLayerInfo :initform nil)
   (f_UFORectangleArrayOfArrays :initform nil)
   (f_BombAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BombProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BombLayerInfo :initform nil)
   (f_BombRectangleArrayOfArrays :initform nil)
   (f_CountAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_CountProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_CountLayerInfo :initform nil)
   (f_CountRectangleArrayOfArrays :initform nil)
   (f_BombTextNUMAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BombTextNUMLayerInfo :initform nil)
   (f_BombTextNUMRectangleArrayOfArrays :initform nil)
   (f_BaseAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BaseProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BaseLayerInfo :initform nil)
   (f_BaseRectangleArrayOfArrays :initform nil)
   (f_Invader1GDGameLayerFactory :initform nil)
   (f_Invader2GDGameLayerFactory :initform nil)
   (f_Invader3GDGameLayerFactory :initform nil)
   (f_ShipGDGameLayerFactory :initform nil)
   (f_BackgroundGDGameLayerFactory :initform nil)
   (f_BulletGDGameLayerFactory :initform nil)
   (f_LeftGDGameLayerFactory :initform nil)
   (f_RightGDGameLayerFactory :initform nil)
   (f_FireGDGameLayerFactory :initform nil)
   (f_ScoreTEXTGDGameLayerFactory :initform nil)
   (f_ScoreNUMGDGameLayerFactory :initform nil)
   (f_UFOGDGameLayerFactory :initform nil)
   (f_BombGDGameLayerFactory :initform nil)
   (f_CountGDGameLayerFactory :initform nil)
   (f_BombTextNUMGDGameLayerFactory :initform nil)
   (f_BaseGDGameLayerFactory :initform nil)))

(defvar GD0SpecialAnimationGDResources.jcell_instance :jnone)
(defun GD0SpecialAnimationGDResources.jstatic_instance ()
  (when (eq GD0SpecialAnimationGDResources.jcell_instance :jnone) (setf GD0SpecialAnimationGDResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationGDResources.jcell_instance)
(defun (setf GD0SpecialAnimationGDResources.jstatic_instance) (value) (setf GD0SpecialAnimationGDResources.jcell_instance value))

    
(defun GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationGDResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationGDResources.jstatic_instance) (GD0SpecialAnimationGDResources.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationGDResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationGDResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimationGDResources.jstatic_instance)))))

    
(defun GD0SpecialAnimationGDResources.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationGDResources)))
    (GD0SpecialAnimationGDResources.jinit_0 this)
    this))

(defun GD0SpecialAnimationGDResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _colorAsInt _basicColor _size _animationInterfaceFactoryInterfaceComposite1 _baseAnimationInterfaceFactoryInterfaceComposite1 _Invader1BehaviorList _animationInterfaceFactoryInterfaceComposite2 _baseAnimationInterfaceFactoryInterfaceComposite2 _Invader2BehaviorList _animationInterfaceFactoryInterfaceComposite3 _baseAnimationInterfaceFactoryInterfaceComposite3 _Invader3BehaviorList _animationInterfaceFactoryInterfaceComposite4 _baseAnimationInterfaceFactoryInterfaceComposite4 _ShipBehaviorList _animationInterfaceFactoryInterfaceComposite5 _baseAnimationInterfaceFactoryInterfaceComposite5 _BackgroundBehaviorList _animationInterfaceFactoryInterfaceComposite6 _baseAnimationInterfaceFactoryInterfaceComposite6 _BulletBehaviorList _animationInterfaceFactoryInterfaceComposite7 _baseAnimationInterfaceFactoryInterfaceComposite7 _LeftBehaviorList _animationInterfaceFactoryInterfaceComposite8 _baseAnimationInterfaceFactoryInterfaceComposite8 _RightBehaviorList _animationInterfaceFactoryInterfaceComposite9 _baseAnimationInterfaceFactoryInterfaceComposite9 _FireBehaviorList _animationInterfaceFactoryInterfaceComposite10 _baseAnimationInterfaceFactoryInterfaceComposite10 _ScoreTEXTBehaviorList _ScoreTEXTCustomTextAnimationFactory _customTextAnimationFactory _rectangle _animationInterfaceFactoryInterfaceComposite11 _baseAnimationInterfaceFactoryInterfaceComposite11 _ScoreNUMBehaviorList _ScoreNUMCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite12 _baseAnimationInterfaceFactoryInterfaceComposite12 _UFOBehaviorList _animationInterfaceFactoryInterfaceComposite13 _baseAnimationInterfaceFactoryInterfaceComposite13 _BombBehaviorList _animationInterfaceFactoryInterfaceComposite14 _baseAnimationInterfaceFactoryInterfaceComposite14 _CountBehaviorList _CountCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite15 _baseAnimationInterfaceFactoryInterfaceComposite15 _BombTextNUMBehaviorList _BombTextNUMCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite16 _baseAnimationInterfaceFactoryInterfaceComposite16 _BaseBehaviorList)
  (declare (ignorable _scale _colorAsInt _basicColor _size _animationInterfaceFactoryInterfaceComposite1 _baseAnimationInterfaceFactoryInterfaceComposite1 _Invader1BehaviorList _animationInterfaceFactoryInterfaceComposite2 _baseAnimationInterfaceFactoryInterfaceComposite2 _Invader2BehaviorList _animationInterfaceFactoryInterfaceComposite3 _baseAnimationInterfaceFactoryInterfaceComposite3 _Invader3BehaviorList _animationInterfaceFactoryInterfaceComposite4 _baseAnimationInterfaceFactoryInterfaceComposite4 _ShipBehaviorList _animationInterfaceFactoryInterfaceComposite5 _baseAnimationInterfaceFactoryInterfaceComposite5 _BackgroundBehaviorList _animationInterfaceFactoryInterfaceComposite6 _baseAnimationInterfaceFactoryInterfaceComposite6 _BulletBehaviorList _animationInterfaceFactoryInterfaceComposite7 _baseAnimationInterfaceFactoryInterfaceComposite7 _LeftBehaviorList _animationInterfaceFactoryInterfaceComposite8 _baseAnimationInterfaceFactoryInterfaceComposite8 _RightBehaviorList _animationInterfaceFactoryInterfaceComposite9 _baseAnimationInterfaceFactoryInterfaceComposite9 _FireBehaviorList _animationInterfaceFactoryInterfaceComposite10 _baseAnimationInterfaceFactoryInterfaceComposite10 _ScoreTEXTBehaviorList _ScoreTEXTCustomTextAnimationFactory _customTextAnimationFactory _rectangle _animationInterfaceFactoryInterfaceComposite11 _baseAnimationInterfaceFactoryInterfaceComposite11 _ScoreNUMBehaviorList _ScoreNUMCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite12 _baseAnimationInterfaceFactoryInterfaceComposite12 _UFOBehaviorList _animationInterfaceFactoryInterfaceComposite13 _baseAnimationInterfaceFactoryInterfaceComposite13 _BombBehaviorList _animationInterfaceFactoryInterfaceComposite14 _baseAnimationInterfaceFactoryInterfaceComposite14 _CountBehaviorList _CountCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite15 _baseAnimationInterfaceFactoryInterfaceComposite15 _BombTextNUMBehaviorList _BombTextNUMCustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite16 _baseAnimationInterfaceFactoryInterfaceComposite16 _BaseBehaviorList))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD0SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0))
    (setf (slot-value this 'f_EnemyGDGameLayerFactoryList) (BasicArrayListD.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_Invader1GDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_Invader2GDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_Invader3GDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_ShipGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_BackgroundGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_BulletGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_LeftGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_RightGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_FireGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_ScoreTEXTGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_ScoreNUMGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_UFOGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_BombGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_CountGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_BombTextNUMGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_BaseGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _scale (jm_getScaleThreed_1 (GDConfig.jm_getInstance_0) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale)))
        (jm_init_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 0)
        (setf _colorAsInt 0)
        (setf _basicColor nil)
        (setf _size 0)
        (setf _animationInterfaceFactoryInterfaceComposite1 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader1AnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite1))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite1 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite1))
        (setf (JR.lexicalField this 'f_Invader1LayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Invader1RectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER1_ANIMATION_NAME)))
        (setf _Invader1BehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_Invader1GDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGroupInterface) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GroupInterface)) _Invader1BehaviorList (JR.lexicalField this 'f_Invader1AnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader1LayerInfo) (JR.lexicalField this 'f_Invader1RectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite2 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader2AnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite2))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite2 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite2))
        (setf (JR.lexicalField this 'f_Invader2LayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Invader2RectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER2_ANIMATION_NAME)))
        (setf _Invader2BehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_Invader2GDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGroupInterface) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GroupInterface)) _Invader2BehaviorList (JR.lexicalField this 'f_Invader2AnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader2LayerInfo) (JR.lexicalField this 'f_Invader2RectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite3 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader3AnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite3))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite3 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite3))
        (setf (JR.lexicalField this 'f_Invader3LayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Invader3RectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INVADER3_ANIMATION_NAME)))
        (setf _Invader3BehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_Invader3GDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGroupInterface) (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GroupInterface)) _Invader3BehaviorList (JR.lexicalField this 'f_Invader3AnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Invader3LayerInfo) (JR.lexicalField this 'f_Invader3RectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite4 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ShipAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite4))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite4 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ShipProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite4))
        (setf (JR.lexicalField this 'f_ShipLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_RECTANGLE_NAME)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (setf (JR.lexicalField this 'f_ShipRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SHIP_ANIMATION_NAME)))
        (setf _ShipBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_ShipGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGroupInterface)) _ShipBehaviorList (JR.lexicalField this 'f_ShipAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ShipProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ShipLayerInfo) (JR.lexicalField this 'f_ShipRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite5 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite5))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite5 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite5))
        (setf (JR.lexicalField this 'f_BackgroundLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME)))
        (setf _BackgroundBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_BackgroundGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGroupInterface)) _BackgroundBehaviorList (JR.lexicalField this 'f_BackgroundAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BackgroundLayerInfo) (JR.lexicalField this 'f_BackgroundRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite6 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BulletAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite6))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite6 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BulletProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite6))
        (setf (JR.lexicalField this 'f_BulletLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BulletRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BULLET_ANIMATION_NAME)))
        (setf _BulletBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_BulletGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGroupInterface)) _BulletBehaviorList (JR.lexicalField this 'f_BulletAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BulletProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BulletLayerInfo) (JR.lexicalField this 'f_BulletRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite7 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_LeftAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite7))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite7 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_LeftProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite7))
        (setf (JR.lexicalField this 'f_LeftLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_LeftRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_LEFT_ANIMATION_NAME)))
        (setf _LeftBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_LeftGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGroupInterface)) _LeftBehaviorList (JR.lexicalField this 'f_LeftAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_LeftProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_LeftLayerInfo) (JR.lexicalField this 'f_LeftRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite8 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_RightAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite8))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite8 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_RightProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite8))
        (setf (JR.lexicalField this 'f_RightLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_RightRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_RIGHT_ANIMATION_NAME)))
        (setf _RightBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_RightGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_RightGroupInterface)) _RightBehaviorList (JR.lexicalField this 'f_RightAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_RightProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_RightLayerInfo) (JR.lexicalField this 'f_RightRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite9 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_FireAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite9))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite9 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_FireProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite9))
        (setf (JR.lexicalField this 'f_FireLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_FireRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_FIRE_ANIMATION_NAME)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        (setf _FireBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_FireGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_FireGroupInterface)) _FireBehaviorList (JR.lexicalField this 'f_FireAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_FireProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_FireLayerInfo) (JR.lexicalField this 'f_FireRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite10 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite10))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite10 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite10))
        (setf (JR.lexicalField this 'f_ScoreTEXTLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_ScoreTEXTRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORETEXT_ANIMATION_NAME)))
        (setf _ScoreTEXTBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 255 255 255))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _ScoreTEXTCustomTextAnimationFactory (aref (JR.lexicalField this 'f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _ScoreTEXTCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_ScoreTEXTLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _ScoreTEXTCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_ScoreTEXTLayerInfo) (jm_getHeight_0 _ScoreTEXTCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_ScoreTEXTGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _ScoreTEXTCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGroupInterface)) _ScoreTEXTBehaviorList (JR.lexicalField this 'f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ScoreTEXTLayerInfo) (JR.lexicalField this 'f_ScoreTEXTRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite11 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ScoreNUMAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite11))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite11 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite11))
        (setf (JR.lexicalField this 'f_ScoreNUMLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_ScoreNUMRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_SCORENUM_ANIMATION_NAME)))
        (setf _ScoreNUMBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 255 255 255))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _ScoreNUMCustomTextAnimationFactory (aref (JR.lexicalField this 'f_ScoreNUMAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _ScoreNUMCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_ScoreNUMLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _ScoreNUMCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_ScoreNUMLayerInfo) (jm_getHeight_0 _ScoreNUMCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_ScoreNUMGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _ScoreNUMCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGroupInterface)) _ScoreNUMBehaviorList (JR.lexicalField this 'f_ScoreNUMAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_ScoreNUMLayerInfo) (JR.lexicalField this 'f_ScoreNUMRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite12 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_UFOAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite12))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite12 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_UFOProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite12))
        (setf (JR.lexicalField this 'f_UFOLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_UFORectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_UFO_ANIMATION_NAME)))
        (setf _UFOBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_UFOGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGroupInterface)) _UFOBehaviorList (JR.lexicalField this 'f_UFOAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_UFOProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_UFOLayerInfo) (JR.lexicalField this 'f_UFORectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        (setf _animationInterfaceFactoryInterfaceComposite13 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BombAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite13))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite13 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BombProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite13))
        (setf (JR.lexicalField this 'f_BombLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BombRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMB_ANIMATION_NAME)))
        (setf _BombBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_BombGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BombGroupInterface)) _BombBehaviorList (JR.lexicalField this 'f_BombAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BombProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BombLayerInfo) (JR.lexicalField this 'f_BombRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite14 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_CountAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite14))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite14 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_CountProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite14))
        (setf (JR.lexicalField this 'f_CountLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_CountRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_COUNT_ANIMATION_NAME)))
        (setf _CountBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 255 255 255))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _CountCustomTextAnimationFactory (aref (JR.lexicalField this 'f_CountAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _CountCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_CountLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _CountCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_CountLayerInfo) (jm_getHeight_0 _CountCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_CountGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_3))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _CountCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_CountGroupInterface)) _CountBehaviorList (JR.lexicalField this 'f_CountAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_CountProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_CountLayerInfo) (JR.lexicalField this 'f_CountRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite15 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BombTextNUMAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite15))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite15 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite15))
        (setf (JR.lexicalField this 'f_BombTextNUMLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BombTextNUMRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BOMBTEXTNUM_ANIMATION_NAME)))
        (setf _BombTextNUMBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 255 255 255))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _BombTextNUMCustomTextAnimationFactory (aref (JR.lexicalField this 'f_BombTextNUMAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _BombTextNUMCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_BombTextNUMLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _BombTextNUMCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_BombTextNUMLayerInfo) (jm_getHeight_0 _BombTextNUMCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_BombTextNUMGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_4))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _BombTextNUMCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGroupInterface)) _BombTextNUMBehaviorList (JR.lexicalField this 'f_BombTextNUMAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BombTextNUMLayerInfo) (JR.lexicalField this 'f_BombTextNUMRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite16 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BaseAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite16))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        (setf _baseAnimationInterfaceFactoryInterfaceComposite16 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BaseProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite16))
        (setf (JR.lexicalField this 'f_BaseLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BaseRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BASE_ANIMATION_NAME)))
        (setf _BaseBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_BaseGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGroupInterface)) _BaseBehaviorList (JR.lexicalField this 'f_BaseAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BaseProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BaseLayerInfo) (JR.lexicalField this 'f_BaseRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerFactoryList) (JR.lexicalField this 'f_Invader1GDGameLayerFactory))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerFactoryList) (JR.lexicalField this 'f_Invader2GDGameLayerFactory))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDGameLayerFactoryList) (JR.lexicalField this 'f_Invader3GDGameLayerFactory))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)
(JR.inheritStatics "GD0SpecialAnimationGDResources" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationGDResources" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_1 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_1) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_2 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_2) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_3 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_3) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_4 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationGDResources_4) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGDResources name=Title
(defclass GD1SpecialAnimationGDResources (SpecialAnimation)
  ((f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_globals :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)
   (f_BackgroundAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_BackgroundLayerInfo :initform nil)
   (f_BackgroundRectangleArrayOfArrays :initform nil)
   (f_TitleAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_TitleProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_TitleLayerInfo :initform nil)
   (f_TitleRectangleArrayOfArrays :initform nil)
   (f_Instruction1AnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction1LayerInfo :initform nil)
   (f_Instruction1RectangleArrayOfArrays :initform nil)
   (f_Instruction2AnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction2LayerInfo :initform nil)
   (f_Instruction2RectangleArrayOfArrays :initform nil)
   (f_Instruction1bAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_Instruction1bLayerInfo :initform nil)
   (f_Instruction1bRectangleArrayOfArrays :initform nil)
   (f_BackgroundGDGameLayerFactory :initform nil)
   (f_TitleGDGameLayerFactory :initform nil)
   (f_Instruction1GDGameLayerFactory :initform nil)
   (f_Instruction2GDGameLayerFactory :initform nil)
   (f_Instruction1bGDGameLayerFactory :initform nil)))

(defvar GD1SpecialAnimationGDResources.jcell_instance :jnone)
(defun GD1SpecialAnimationGDResources.jstatic_instance ()
  (when (eq GD1SpecialAnimationGDResources.jcell_instance :jnone) (setf GD1SpecialAnimationGDResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationGDResources.jcell_instance)
(defun (setf GD1SpecialAnimationGDResources.jstatic_instance) (value) (setf GD1SpecialAnimationGDResources.jcell_instance value))

    
(defun GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationGDResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationGDResources.jstatic_instance) (GD1SpecialAnimationGDResources.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationGDResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationGDResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimationGDResources.jstatic_instance)))))

    
(defun GD1SpecialAnimationGDResources.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationGDResources)))
    (GD1SpecialAnimationGDResources.jinit_0 this)
    this))

(defun GD1SpecialAnimationGDResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _colorAsInt _basicColor _size _animationInterfaceFactoryInterfaceComposite1 _baseAnimationInterfaceFactoryInterfaceComposite1 _BackgroundBehaviorList _animationInterfaceFactoryInterfaceComposite2 _baseAnimationInterfaceFactoryInterfaceComposite2 _TitleBehaviorList _TitleCustomTextAnimationFactory _customTextAnimationFactory _rectangle _animationInterfaceFactoryInterfaceComposite3 _baseAnimationInterfaceFactoryInterfaceComposite3 _Instruction1BehaviorList _Instruction1CustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite4 _baseAnimationInterfaceFactoryInterfaceComposite4 _Instruction2BehaviorList _Instruction2CustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite5 _baseAnimationInterfaceFactoryInterfaceComposite5 _Instruction1bBehaviorList _Instruction1bCustomTextAnimationFactory)
  (declare (ignorable _scale _colorAsInt _basicColor _size _animationInterfaceFactoryInterfaceComposite1 _baseAnimationInterfaceFactoryInterfaceComposite1 _BackgroundBehaviorList _animationInterfaceFactoryInterfaceComposite2 _baseAnimationInterfaceFactoryInterfaceComposite2 _TitleBehaviorList _TitleCustomTextAnimationFactory _customTextAnimationFactory _rectangle _animationInterfaceFactoryInterfaceComposite3 _baseAnimationInterfaceFactoryInterfaceComposite3 _Instruction1BehaviorList _Instruction1CustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite4 _baseAnimationInterfaceFactoryInterfaceComposite4 _Instruction2BehaviorList _Instruction2CustomTextAnimationFactory _animationInterfaceFactoryInterfaceComposite5 _baseAnimationInterfaceFactoryInterfaceComposite5 _Instruction1bBehaviorList _Instruction1bCustomTextAnimationFactory))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD1SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_BackgroundGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_TitleGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_Instruction1GDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_Instruction2GDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (setf (slot-value this 'f_Instruction1bGDGameLayerFactory) (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _scale (jm_getScaleThreed_1 (GDConfig.jm_getInstance_0) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale)))
        (jm_init_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) 1)
        (setf _colorAsInt 0)
        (setf _basicColor nil)
        (setf _size 0)
        (setf _animationInterfaceFactoryInterfaceComposite1 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite1))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite1 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite1))
        (setf (JR.lexicalField this 'f_BackgroundLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_BackgroundRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_BACKGROUND_ANIMATION_NAME)))
        (setf _BackgroundBehaviorList (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_BackgroundGDGameLayerFactory) (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGroupInterface)) _BackgroundBehaviorList (JR.lexicalField this 'f_BackgroundAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_BackgroundLayerInfo) (JR.lexicalField this 'f_BackgroundRectangleArrayOfArrays) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (setf _animationInterfaceFactoryInterfaceComposite2 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_TitleAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite2))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite2 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_TitleProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite2))
        (setf (JR.lexicalField this 'f_TitleLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_TitleRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_TITLE_ANIMATION_NAME)))
        (setf _TitleBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 178 0 0))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        (setf _TitleCustomTextAnimationFactory (aref (JR.lexicalField this 'f_TitleAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _TitleCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_TitleLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _TitleCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_TitleLayerInfo) (jm_getHeight_0 _TitleCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_TitleGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _TitleCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGroupInterface)) _TitleBehaviorList (JR.lexicalField this 'f_TitleAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_TitleProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_TitleLayerInfo) (JR.lexicalField this 'f_TitleRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite3 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1AnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite3))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite3 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite3))
        (setf (JR.lexicalField this 'f_Instruction1LayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1RectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1_ANIMATION_NAME)))
        (setf _Instruction1BehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 250 251 133))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _Instruction1CustomTextAnimationFactory (aref (JR.lexicalField this 'f_Instruction1AnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _Instruction1CustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_Instruction1LayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction1CustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_Instruction1LayerInfo) (jm_getHeight_0 _Instruction1CustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_Instruction1GDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction1CustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GroupInterface)) _Instruction1BehaviorList (JR.lexicalField this 'f_Instruction1AnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction1LayerInfo) (JR.lexicalField this 'f_Instruction1RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (setf _animationInterfaceFactoryInterfaceComposite4 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction2AnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite4))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite4 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite4))
        (setf (JR.lexicalField this 'f_Instruction2LayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Instruction2RectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION2_ANIMATION_NAME)))
        (setf _Instruction2BehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 145 218 76))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _Instruction2CustomTextAnimationFactory (aref (JR.lexicalField this 'f_Instruction2AnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _Instruction2CustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_Instruction2LayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction2CustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_Instruction2LayerInfo) (jm_getHeight_0 _Instruction2CustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_Instruction2GDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_3))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction2CustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GroupInterface)) _Instruction2BehaviorList (JR.lexicalField this 'f_Instruction2AnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction2LayerInfo) (JR.lexicalField this 'f_Instruction2RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        (setf _animationInterfaceFactoryInterfaceComposite5 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1bAnimationInterfaceFactoryInterfaceArray) (jm_getAnimationInterfaceFactoryInterfaceArray_0 _animationInterfaceFactoryInterfaceComposite5))
        (setf _baseAnimationInterfaceFactoryInterfaceComposite5 (jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray) (jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 _baseAnimationInterfaceFactoryInterfaceComposite5))
        (setf (JR.lexicalField this 'f_Instruction1bLayerInfo) (jm_getRectangle_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_RECTANGLE_NAME)))
        (setf (JR.lexicalField this 'f_Instruction1bRectangleArrayOfArrays) (jm_getRectangleArrayOfArrays_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (slot-value (JR.lexicalField this 'f_specialAnimationResources) 'f_INSTRUCTION1B_ANIMATION_NAME)))
        (setf _Instruction1bBehaviorList (BasicArrayListD.jnew_0))
        (setf _colorAsInt (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 250 251 133))
        (setf _basicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) _colorAsInt))
        (setf _Instruction1bCustomTextAnimationFactory (aref (JR.lexicalField this 'f_Instruction1bAnimationInterfaceFactoryInterfaceArray) 0))
        (setf (slot-value _Instruction1bCustomTextAnimationFactory 'f_basicColor) _basicColor)
        (jm_setWidth_1 (JR.lexicalField this 'f_Instruction1bLayerInfo) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction1bCustomTextAnimationFactory) 'single-float) _scale)))
        (jm_setHeight_1 (JR.lexicalField this 'f_Instruction1bLayerInfo) (jm_getHeight_0 _Instruction1bCustomTextAnimationFactory))
        (setf (JR.lexicalField this 'f_Instruction1bGDGameLayerFactory) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_4))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _gdObject _scaleX _scaleY) (declare (ignorable janonSelf _gdObject _scaleX _scaleY)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_customTextAnimationFactory _rectangle)
  (declare (ignorable _customTextAnimationFactory _rectangle))
    (block jreturn
                (setf _customTextAnimationFactory (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0))
                (setf (slot-value _gdObject 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _Instruction1bCustomTextAnimationFactory) 'single-float) _scale)))
                (setf (slot-value _gdObject 'f_height) (jm_getHeight_0 _customTextAnimationFactory))
                (setf _rectangle (Rectangle.jnew_3 (slot-value (JR.lexicalField this 'f_pointFactory) 'f_ZERO_ZERO) (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo))))
                (return-from jreturn _rectangle))))))) (JR.superInit "GDCustomGameLayerFactory" 10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerDestroyedList) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGroupInterface)) _Instruction1bBehaviorList (JR.lexicalField this 'f_Instruction1bAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_Instruction1bLayerInfo) (JR.lexicalField this 'f_Instruction1bRectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory.jm_getInstance_0)) (let ((this janon)) (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0)) ) janon))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)
(JR.inheritStatics "GD1SpecialAnimationGDResources" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationGDResources" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_1 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_1) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_2 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_2) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_3 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_3) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_4 (GDCustomGameLayerFactory) ((jcallbacks :initform #()) (f_pointFactory :initform nil)))
(JR.defmethod jm_init_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationGDResources_4) _gdObject _scaleX _scaleY) (funcall (aref (slot-value this 'jcallbacks) 0) this _gdObject _scaleX _scaleY))

</xsl:text>
</xsl:template>
</xsl:stylesheet>
