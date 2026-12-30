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
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDCustomGameLayerFactory.rkt" (GDCustomGameLayerFactory.jnew_10 GDCustomGameLayerFactory.jclassValue GDCustomGameLayerFactory.jinit_10)])
(lazy-require ["../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.rkt" (GDAnimationBehaviorBaseFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRotationBehaviorFactory.rkt" (GDRotationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/NullGDGameLayerFactory.rkt" (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationResources.rkt" (GD0SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutGDResources name=Phase1
(define GD0SpecialAnimationGDResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationGDResources")
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_globals JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
    (field [f_EnemyGDGameLayerFactoryList JR.null])
    (field [f_Invader1AnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader1LayerInfo JR.null])
    (field [f_Invader1RectangleArrayOfArrays JR.null])
    (field [f_Invader2AnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader2LayerInfo JR.null])
    (field [f_Invader2RectangleArrayOfArrays JR.null])
    (field [f_Invader3AnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Invader3LayerInfo JR.null])
    (field [f_Invader3RectangleArrayOfArrays JR.null])
    (field [f_ShipAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ShipProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ShipLayerInfo JR.null])
    (field [f_ShipRectangleArrayOfArrays JR.null])
    (field [f_BackgroundAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BackgroundLayerInfo JR.null])
    (field [f_BackgroundRectangleArrayOfArrays JR.null])
    (field [f_BulletAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BulletProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BulletLayerInfo JR.null])
    (field [f_BulletRectangleArrayOfArrays JR.null])
    (field [f_LeftAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_LeftProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_LeftLayerInfo JR.null])
    (field [f_LeftRectangleArrayOfArrays JR.null])
    (field [f_RightAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_RightProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_RightLayerInfo JR.null])
    (field [f_RightRectangleArrayOfArrays JR.null])
    (field [f_FireAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_FireProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_FireLayerInfo JR.null])
    (field [f_FireRectangleArrayOfArrays JR.null])
    (field [f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ScoreTEXTLayerInfo JR.null])
    (field [f_ScoreTEXTRectangleArrayOfArrays JR.null])
    (field [f_ScoreNUMAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_ScoreNUMLayerInfo JR.null])
    (field [f_ScoreNUMRectangleArrayOfArrays JR.null])
    (field [f_UFOAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_UFOProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_UFOLayerInfo JR.null])
    (field [f_UFORectangleArrayOfArrays JR.null])
    (field [f_BombAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BombProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BombLayerInfo JR.null])
    (field [f_BombRectangleArrayOfArrays JR.null])
    (field [f_CountAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_CountProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_CountLayerInfo JR.null])
    (field [f_CountRectangleArrayOfArrays JR.null])
    (field [f_BombTextNUMAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BombTextNUMLayerInfo JR.null])
    (field [f_BombTextNUMRectangleArrayOfArrays JR.null])
    (field [f_BaseAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BaseProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BaseLayerInfo JR.null])
    (field [f_BaseRectangleArrayOfArrays JR.null])
    (field [f_Invader1GDGameLayerFactory JR.null])
    (field [f_Invader2GDGameLayerFactory JR.null])
    (field [f_Invader3GDGameLayerFactory JR.null])
    (field [f_ShipGDGameLayerFactory JR.null])
    (field [f_BackgroundGDGameLayerFactory JR.null])
    (field [f_BulletGDGameLayerFactory JR.null])
    (field [f_LeftGDGameLayerFactory JR.null])
    (field [f_RightGDGameLayerFactory JR.null])
    (field [f_FireGDGameLayerFactory JR.null])
    (field [f_ScoreTEXTGDGameLayerFactory JR.null])
    (field [f_ScoreNUMGDGameLayerFactory JR.null])
    (field [f_UFOGDGameLayerFactory JR.null])
    (field [f_BombGDGameLayerFactory JR.null])
    (field [f_CountGDGameLayerFactory JR.null])
    (field [f_BombTextNUMGDGameLayerFactory JR.null])
    (field [f_BaseGDGameLayerFactory JR.null])))
(define (GD0SpecialAnimationGDResources.jclassValue) GD0SpecialAnimationGDResources%)
(JR.registerType "GD0SpecialAnimationGDResources" GD0SpecialAnimationGDResources%)

(JR.registerClass! GD0SpecialAnimationGDResources% SpecialAnimation% #f)

(define GD0SpecialAnimationGDResources.jcell_instance 'jnone)
(define (GD0SpecialAnimationGDResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationGDResources.jcell_instance 'jnone) (set! GD0SpecialAnimationGDResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationGDResources.jcell_instance)
(define (GD0SpecialAnimationGDResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationGDResources.jcell_instance value))

(define (GD0SpecialAnimationGDResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD0SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0))
    (set-field! f_EnemyGDGameLayerFactoryList this (BasicArrayListD.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_Invader1GDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_Invader2GDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_Invader3GDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_ShipGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_BackgroundGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_BulletGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_LeftGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_RightGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_FireGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_ScoreTEXTGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_ScoreNUMGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_UFOGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_BombGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    (set-field! f_CountGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_BombTextNUMGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_BaseGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (let ([_scale JR.null][_colorAsInt JR.null][_basicColor JR.null][_size JR.null][_animationInterfaceFactoryInterfaceComposite1 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite1 JR.null][_Invader1BehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite2 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite2 JR.null][_Invader2BehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite3 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite3 JR.null][_Invader3BehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite4 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite4 JR.null][_ShipBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite5 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite5 JR.null][_BackgroundBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite6 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite6 JR.null][_BulletBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite7 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite7 JR.null][_LeftBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite8 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite8 JR.null][_RightBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite9 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite9 JR.null][_FireBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite10 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite10 JR.null][_ScoreTEXTBehaviorList JR.null][_ScoreTEXTCustomTextAnimationFactory JR.null][_customTextAnimationFactory JR.null][_rectangle JR.null][_animationInterfaceFactoryInterfaceComposite11 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite11 JR.null][_ScoreNUMBehaviorList JR.null][_ScoreNUMCustomTextAnimationFactory JR.null][_animationInterfaceFactoryInterfaceComposite12 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite12 JR.null][_UFOBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite13 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite13 JR.null][_BombBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite14 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite14 JR.null][_CountBehaviorList JR.null][_CountCustomTextAnimationFactory JR.null][_animationInterfaceFactoryInterfaceComposite15 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite15 JR.null][_BombTextNUMBehaviorList JR.null][_BombTextNUMCustomTextAnimationFactory JR.null][_animationInterfaceFactoryInterfaceComposite16 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite16 JR.null][_BaseBehaviorList JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _scale (JR.send (GDConfig.jm_getInstance_0) jm_getScaleThreed_1 (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0))))
        (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_init_1 0)
        (set! _colorAsInt 0)
        (set! _basicColor JR.null)
        (set! _size 0)
        (set! _animationInterfaceFactoryInterfaceComposite1 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader1AnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite1 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite1 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER1_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite1 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Invader1LayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INVADER1_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader1RectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INVADER1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Invader1BehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_Invader1GDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Invader1GDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_EnemyGroupInterface (JR.get-field f_globals this)) (JR.get-field f_Invader1GroupInterface (JR.get-field f_globals this))) _Invader1BehaviorList (JR.get-field f_Invader1AnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader1LayerInfo this) (JR.get-field f_Invader1RectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite2 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader2AnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite2 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite2 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER2_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite2 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Invader2LayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INVADER2_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader2RectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INVADER2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Invader2BehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_Invader2GDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Invader2GDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_EnemyGroupInterface (JR.get-field f_globals this)) (JR.get-field f_Invader2GroupInterface (JR.get-field f_globals this))) _Invader2BehaviorList (JR.get-field f_Invader2AnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader2LayerInfo this) (JR.get-field f_Invader2RectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite3 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER3_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader3AnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite3 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite3 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INVADER3_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite3 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Invader3LayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INVADER3_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Invader3RectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INVADER3_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Invader3BehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_Invader3GDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Invader3GDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_EnemyGroupInterface (JR.get-field f_globals this)) (JR.get-field f_Invader3GroupInterface (JR.get-field f_globals this))) _Invader3BehaviorList (JR.get-field f_Invader3AnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Invader3LayerInfo this) (JR.get-field f_Invader3RectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite4 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SHIP_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ShipAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite4 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite4 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SHIP_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ShipProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite4 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (JR.set-field! f_ShipLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_SHIP_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ShipRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_SHIP_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _ShipBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_ShipGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_ShipGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_ShipGroupInterface (JR.get-field f_globals this))) _ShipBehaviorList (JR.get-field f_ShipAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ShipProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ShipLayerInfo this) (JR.get-field f_ShipRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite5 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite5 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite5 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BACKGROUND_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite5 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BackgroundLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BACKGROUND_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BackgroundBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_BackgroundGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BackgroundGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BackgroundGroupInterface (JR.get-field f_globals this))) _BackgroundBehaviorList (JR.get-field f_BackgroundAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BackgroundLayerInfo this) (JR.get-field f_BackgroundRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite6 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BULLET_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BulletAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite6 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite6 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BULLET_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BulletProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite6 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BulletLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BULLET_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BulletRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BULLET_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BulletBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_BulletGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BulletGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BulletGroupInterface (JR.get-field f_globals this))) _BulletBehaviorList (JR.get-field f_BulletAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BulletProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BulletLayerInfo this) (JR.get-field f_BulletRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite7 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_LEFT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_LeftAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite7 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite7 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_LEFT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_LeftProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite7 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_LeftLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_LEFT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_LeftRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_LEFT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _LeftBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_LeftGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_LeftGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_LeftGroupInterface (JR.get-field f_globals this))) _LeftBehaviorList (JR.get-field f_LeftAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_LeftProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_LeftLayerInfo this) (JR.get-field f_LeftRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite8 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_RIGHT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_RightAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite8 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite8 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_RIGHT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_RightProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite8 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_RightLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_RIGHT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_RightRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_RIGHT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _RightBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_RightGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_RightGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_RightGroupInterface (JR.get-field f_globals this))) _RightBehaviorList (JR.get-field f_RightAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_RightProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_RightLayerInfo this) (JR.get-field f_RightRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite9 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_FIRE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_FireAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite9 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite9 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_FIRE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_FireProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite9 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_FireLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_FIRE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_FireRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_FIRE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        (set! _FireBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_FireGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_FireGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_FireGroupInterface (JR.get-field f_globals this))) _FireBehaviorList (JR.get-field f_FireAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_FireProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_FireLayerInfo this) (JR.get-field f_FireRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite10 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SCORETEXT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite10 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite10 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SCORETEXT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite10 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_ScoreTEXTLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_SCORETEXT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreTEXTRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_SCORETEXT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _ScoreTEXTBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 255 255 255))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _ScoreTEXTCustomTextAnimationFactory (vector-ref (JR.get-field f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _ScoreTEXTCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_ScoreTEXTLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _ScoreTEXTCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_ScoreTEXTLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _ScoreTEXTCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_ScoreTEXTGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _ScoreTEXTCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_ScoreTEXTGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_ScoreTEXTGroupInterface (JR.get-field f_globals this))) _ScoreTEXTBehaviorList (JR.get-field f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ScoreTEXTLayerInfo this) (JR.get-field f_ScoreTEXTRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite11 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SCORENUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreNUMAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite11 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite11 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_SCORENUM_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite11 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_ScoreNUMLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_SCORENUM_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_ScoreNUMRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_SCORENUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _ScoreNUMBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 255 255 255))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _ScoreNUMCustomTextAnimationFactory (vector-ref (JR.get-field f_ScoreNUMAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _ScoreNUMCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_ScoreNUMLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _ScoreNUMCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_ScoreNUMLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _ScoreNUMCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_ScoreNUMGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _ScoreNUMCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_ScoreNUMGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_ScoreNUMGroupInterface (JR.get-field f_globals this))) _ScoreNUMBehaviorList (JR.get-field f_ScoreNUMAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_ScoreNUMLayerInfo this) (JR.get-field f_ScoreNUMRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite12 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_UFO_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_UFOAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite12 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite12 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_UFO_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_UFOProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite12 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_UFOLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_UFO_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_UFORectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_UFO_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _UFOBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_UFOGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_UFOGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_UFOGroupInterface (JR.get-field f_globals this))) _UFOBehaviorList (JR.get-field f_UFOAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_UFOProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_UFOLayerInfo this) (JR.get-field f_UFORectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        (set! _animationInterfaceFactoryInterfaceComposite13 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BOMB_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite13 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite13 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BOMB_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite13 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BombLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BOMB_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BOMB_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BombBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_BombGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BombGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BombGroupInterface (JR.get-field f_globals this))) _BombBehaviorList (JR.get-field f_BombAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BombProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BombLayerInfo this) (JR.get-field f_BombRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite14 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_COUNT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_CountAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite14 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite14 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_COUNT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_CountProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite14 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_CountLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_COUNT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_CountRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_COUNT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _CountBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 255 255 255))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _CountCustomTextAnimationFactory (vector-ref (JR.get-field f_CountAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _CountCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_CountLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _CountCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_CountLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _CountCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_CountGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _CountCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_CountGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_CountGroupInterface (JR.get-field f_globals this))) _CountBehaviorList (JR.get-field f_CountAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_CountProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_CountLayerInfo this) (JR.get-field f_CountRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite15 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BOMBTEXTNUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombTextNUMAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite15 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite15 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite15 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BombTextNUMLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BOMBTEXTNUM_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BombTextNUMRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BOMBTEXTNUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BombTextNUMBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 255 255 255))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _BombTextNUMCustomTextAnimationFactory (vector-ref (JR.get-field f_BombTextNUMAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _BombTextNUMCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_BombTextNUMLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _BombTextNUMCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_BombTextNUMLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _BombTextNUMCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_BombTextNUMGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _BombTextNUMCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BombTextNUMGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BombTextNUMGroupInterface (JR.get-field f_globals this))) _BombTextNUMBehaviorList (JR.get-field f_BombTextNUMAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BombTextNUMLayerInfo this) (JR.get-field f_BombTextNUMRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite16 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BASE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BaseAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite16 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite16 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BASE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        (JR.set-field! f_BaseProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite16 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BaseLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BASE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BaseRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BASE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BaseBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_BaseGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BaseGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BaseGroupInterface (JR.get-field f_globals this))) _BaseBehaviorList (JR.get-field f_BaseAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BaseProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BaseLayerInfo this) (JR.get-field f_BaseRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (JR.send (JR.get-field f_EnemyGDGameLayerFactoryList this) jm_add_1 (JR.get-field f_Invader1GDGameLayerFactory this))
        (JR.send (JR.get-field f_EnemyGDGameLayerFactoryList this) jm_add_1 (JR.get-field f_Invader2GDGameLayerFactory this))
        (JR.send (JR.get-field f_EnemyGDGameLayerFactoryList this) jm_add_1 (JR.get-field f_Invader3GDGameLayerFactory this))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD0SpecialAnimationGDResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationGDResources% [jclass "GD0SpecialAnimationGDResources"]))
  (GD0SpecialAnimationGDResources.jinit_0 this)
  this)

(define (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationGDResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationGDResources.jcell_instance (GD0SpecialAnimationGDResources.jnew_0))))
        (jreturn (GD0SpecialAnimationGDResources.jstatic_instance)))))

(define (GD0SpecialAnimationGDResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD0SpecialAnimationGDResources.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDCustomGameLayerFactory.rkt" (GDCustomGameLayerFactory.jnew_10 GDCustomGameLayerFactory.jclassValue GDCustomGameLayerFactory.jinit_10)])
(lazy-require ["../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.rkt" (GDAnimationBehaviorBaseFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRotationBehaviorFactory.rkt" (GDRotationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/NullGDGameLayerFactory.rkt" (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationResources.rkt" (GD1SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutGDResources name=Title
(define GD1SpecialAnimationGDResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationGDResources")
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_globals JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
    (field [f_BackgroundAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_BackgroundLayerInfo JR.null])
    (field [f_BackgroundRectangleArrayOfArrays JR.null])
    (field [f_TitleAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_TitleProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_TitleLayerInfo JR.null])
    (field [f_TitleRectangleArrayOfArrays JR.null])
    (field [f_Instruction1AnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction1LayerInfo JR.null])
    (field [f_Instruction1RectangleArrayOfArrays JR.null])
    (field [f_Instruction2AnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction2LayerInfo JR.null])
    (field [f_Instruction2RectangleArrayOfArrays JR.null])
    (field [f_Instruction1bAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_Instruction1bLayerInfo JR.null])
    (field [f_Instruction1bRectangleArrayOfArrays JR.null])
    (field [f_BackgroundGDGameLayerFactory JR.null])
    (field [f_TitleGDGameLayerFactory JR.null])
    (field [f_Instruction1GDGameLayerFactory JR.null])
    (field [f_Instruction2GDGameLayerFactory JR.null])
    (field [f_Instruction1bGDGameLayerFactory JR.null])))
(define (GD1SpecialAnimationGDResources.jclassValue) GD1SpecialAnimationGDResources%)
(JR.registerType "GD1SpecialAnimationGDResources" GD1SpecialAnimationGDResources%)

(JR.registerClass! GD1SpecialAnimationGDResources% SpecialAnimation% #f)

(define GD1SpecialAnimationGDResources.jcell_instance 'jnone)
(define (GD1SpecialAnimationGDResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationGDResources.jcell_instance 'jnone) (set! GD1SpecialAnimationGDResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationGDResources.jcell_instance)
(define (GD1SpecialAnimationGDResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationGDResources.jcell_instance value))

(define (GD1SpecialAnimationGDResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD1SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_BackgroundGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_TitleGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_Instruction1GDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_Instruction2GDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (set-field! f_Instruction1bGDGameLayerFactory this (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (let ([_scale JR.null][_colorAsInt JR.null][_basicColor JR.null][_size JR.null][_animationInterfaceFactoryInterfaceComposite1 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite1 JR.null][_BackgroundBehaviorList JR.null][_animationInterfaceFactoryInterfaceComposite2 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite2 JR.null][_TitleBehaviorList JR.null][_TitleCustomTextAnimationFactory JR.null][_customTextAnimationFactory JR.null][_rectangle JR.null][_animationInterfaceFactoryInterfaceComposite3 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite3 JR.null][_Instruction1BehaviorList JR.null][_Instruction1CustomTextAnimationFactory JR.null][_animationInterfaceFactoryInterfaceComposite4 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite4 JR.null][_Instruction2BehaviorList JR.null][_Instruction2CustomTextAnimationFactory JR.null][_animationInterfaceFactoryInterfaceComposite5 JR.null][_baseAnimationInterfaceFactoryInterfaceComposite5 JR.null][_Instruction1bBehaviorList JR.null][_Instruction1bCustomTextAnimationFactory JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _scale (JR.send (GDConfig.jm_getInstance_0) jm_getScaleThreed_1 (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0))))
        (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_init_1 1)
        (set! _colorAsInt 0)
        (set! _basicColor JR.null)
        (set! _size 0)
        (set! _animationInterfaceFactoryInterfaceComposite1 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite1 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite1 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_BACKGROUND_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite1 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_BackgroundLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_BACKGROUND_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_BackgroundRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _BackgroundBehaviorList (BasicArrayListD.jnew_0))
        (JR.set-field! f_BackgroundGDGameLayerFactory this (GDCustomGameLayerFactory.jnew_10 (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_BackgroundGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_BackgroundGroupInterface (JR.get-field f_globals this))) _BackgroundBehaviorList (JR.get-field f_BackgroundAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_BackgroundLayerInfo this) (JR.get-field f_BackgroundRectangleArrayOfArrays this) (GDRotationBehaviorFactory.jm_getInstance_0)))
        (set! _animationInterfaceFactoryInterfaceComposite2 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_TITLE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_TitleAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite2 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite2 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_TITLE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        (JR.set-field! f_TitleProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite2 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_TitleLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_TITLE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_TitleRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_TITLE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _TitleBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 178 0 0))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _TitleCustomTextAnimationFactory (vector-ref (JR.get-field f_TitleAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _TitleCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_TitleLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _TitleCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_TitleLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _TitleCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_TitleGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _TitleCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_TitleGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_TitleGroupInterface (JR.get-field f_globals this))) _TitleBehaviorList (JR.get-field f_TitleAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_TitleProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_TitleLayerInfo this) (JR.get-field f_TitleRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite3 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1AnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite3 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite3 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite3 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Instruction1LayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INSTRUCTION1_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1RectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INSTRUCTION1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Instruction1BehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 250 251 133))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _Instruction1CustomTextAnimationFactory (vector-ref (JR.get-field f_Instruction1AnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _Instruction1CustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_Instruction1LayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _Instruction1CustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_Instruction1LayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _Instruction1CustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_Instruction1GDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _Instruction1CustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Instruction1GDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_Instruction1GroupInterface (JR.get-field f_globals this))) _Instruction1BehaviorList (JR.get-field f_Instruction1AnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction1LayerInfo this) (JR.get-field f_Instruction1RectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite4 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction2AnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite4 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite4 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite4 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Instruction2LayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INSTRUCTION2_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction2RectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INSTRUCTION2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Instruction2BehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 145 218 76))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _Instruction2CustomTextAnimationFactory (vector-ref (JR.get-field f_Instruction2AnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _Instruction2CustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_Instruction2LayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _Instruction2CustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_Instruction2LayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _Instruction2CustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_Instruction2GDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _Instruction2CustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Instruction2GDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_Instruction2GroupInterface (JR.get-field f_globals this))) _Instruction2BehaviorList (JR.get-field f_Instruction2AnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction2LayerInfo this) (JR.get-field f_Instruction2RectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (set! _animationInterfaceFactoryInterfaceComposite5 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION1B_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1bAnimationInterfaceFactoryInterfaceArray this (JR.send _animationInterfaceFactoryInterfaceComposite5 jm_getAnimationInterfaceFactoryInterfaceArray_0))
        (set! _baseAnimationInterfaceFactoryInterfaceComposite5 (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getBasicAnimationInterfaceFactoryInstance_1 (JR.get-field f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray this (JR.send _baseAnimationInterfaceFactoryInterfaceComposite5 jm_getBasicAnimationInterfaceFactoryInterfaceArray_0))
        (JR.set-field! f_Instruction1bLayerInfo this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangle_1 (JR.get-field f_INSTRUCTION1B_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this))))
        (JR.set-field! f_Instruction1bRectangleArrayOfArrays this (JR.send (JR.get-field f_animationInterfaceFactoryInterfaceFactory this) jm_getRectangleArrayOfArrays_1 (JR.get-field f_INSTRUCTION1B_ANIMATION_NAME (JR.get-field f_specialAnimationResources this))))
        (set! _Instruction1bBehaviorList (BasicArrayListD.jnew_0))
        (set! _colorAsInt (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 250 251 133))
        (set! _basicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 _colorAsInt))
        (set! _Instruction1bCustomTextAnimationFactory (vector-ref (JR.get-field f_Instruction1bAnimationInterfaceFactoryInterfaceArray this) 0))
        (JR.set-field! f_basicColor _Instruction1bCustomTextAnimationFactory _basicColor)
        (JR.send (JR.get-field f_Instruction1bLayerInfo this) jm_setWidth_1 (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (JR.send _Instruction1bCustomTextAnimationFactory jm_getWidth_0)) _scale))))
        (JR.send (JR.get-field f_Instruction1bLayerInfo this) jm_setHeight_1 (JR.castIntegral 'INT (JR.send _Instruction1bCustomTextAnimationFactory jm_getHeight_0)))
        (JR.set-field! f_Instruction1bGDGameLayerFactory this (let* (
      [_pointFactory (PointFactory.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _gdObject _scaleX _scaleY)
    (let ([_customTextAnimationFactory JR.null][_rectangle JR.null])
      (let/ec jreturn
                (set! _customTextAnimationFactory (vector-ref (get-field f_animationInterfaceFactoryInterfaceArray janonSelf) 0))
                (set-field! f_width _gdObject (JR.castIntegral 'INT (JR.f32 (JR.fdiv (JR.f32 (send _Instruction1bCustomTextAnimationFactory jm_getWidth_0)) _scale))))
                (set-field! f_height _gdObject (JR.castIntegral 'INT (send _customTextAnimationFactory jm_getHeight_0)))
                (set! _rectangle (Rectangle.jnew_3 (get-field f_ZERO_ZERO _pointFactory) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getWidth_0)) (JR.castIntegral 'INT (send (get-field f_layerInfo janonSelf) jm_getHeight_0))))
                (jreturn _rectangle))))]
      [janon (new (class (GDCustomGameLayerFactory.jclassValue) (super-new)
        (define/override (jm_init_3 _gdObject _scaleX _scaleY) (janon_m1 janonThis _gdObject _scaleX _scaleY))) [jclass "GDCustomGameLayerFactory"])])
    (JR.clinitChain (GDCustomGameLayerFactory.jclassValue))
    (GDCustomGameLayerFactory.jinit_10 janon (NullAnimationFactory.jm_getFactoryInstance_0) (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) (JR.get-field f_Instruction1bGDGameLayerDestroyedList (JR.get-field f_globals this)) (vector (JR.get-field f_Instruction1bGroupInterface (JR.get-field f_globals this))) _Instruction1bBehaviorList (JR.get-field f_Instruction1bAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray this) (JR.get-field f_Instruction1bLayerInfo this) (JR.get-field f_Instruction1bRectangleArrayOfArrays this) (GDAnimationBehaviorBaseFactory.jm_getInstance_0))
    janon))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD1SpecialAnimationGDResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationGDResources% [jclass "GD1SpecialAnimationGDResources"]))
  (GD1SpecialAnimationGDResources.jinit_0 this)
  this)

(define (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationGDResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationGDResources.jcell_instance (GD1SpecialAnimationGDResources.jnew_0))))
        (jreturn (GD1SpecialAnimationGDResources.jstatic_instance)))))

(define (GD1SpecialAnimationGDResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD1SpecialAnimationGDResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
