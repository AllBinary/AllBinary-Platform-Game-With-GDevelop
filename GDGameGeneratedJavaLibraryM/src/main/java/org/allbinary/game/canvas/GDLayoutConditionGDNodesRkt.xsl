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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Runnable.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_KEY_NUM0)])
(lazy-require ["../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GDRGameInputProcessor.rkt" (GDRGameInputProcessor.jnew_0 GDRGameInputProcessor.jclassValue GDRGameInputProcessor.jinit_0)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessor.rkt" (GameInputProcessor.jnew_0 GameInputProcessor.jclassValue GameInputProcessor.jinit_0)])
(lazy-require ["../../../../org/allbinary/game/input/InputFactory.rkt" (InputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNode.rkt" (GDNode.jnew_1 GDNode.jclassValue GDNode.jinit_1)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeUtil.rkt" (GDNodeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/NullRunnable.rkt" (NullRunnable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/thread/ABRunnable.rkt" (ABRunnable.jnew_0 ABRunnable.jclassValue ABRunnable.jinit_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutCondition name=Phase1
(define GD0SpecialAnimationConditionGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_touchScreenFactory JR.null])
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_groupLayerManagerListener JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdNodes JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD0SpecialAnimationConditionGDNodes.jclassValue) GD0SpecialAnimationConditionGDNodes%)
(JR.registerType "GD0SpecialAnimationConditionGDNodes" GD0SpecialAnimationConditionGDNodes%)

(JR.registerClass! GD0SpecialAnimationConditionGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationConditionGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationConditionGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationConditionGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationConditionGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationConditionGDNodes.jcell_instance)
(define (GD0SpecialAnimationConditionGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationConditionGDNodes.jcell_instance value))

(define (GD0SpecialAnimationConditionGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_touchScreenFactory this (TouchScreenFactory.jm_getInstance_0))
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_groupLayerManagerListener this (GroupLayerManagerListener.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdNodes this (JR.send (GDNodeUtil.jm_getInstance_0) jm_getOrCreateInstance_1 0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_gdObject JR.null][_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> JR.null][_NODE_17961 JR.null][_NODE_17981 JR.null][_result JR.null][_NODE_18246 JR.null][_NODE_18306 JR.null][_NODE_18380 JR.null][_NODE_18461 JR.null][_Invader1GDGameLayer JR.null][_Invader1 JR.null][_NODE_18463 JR.null][_NODE_18481 JR.null][_NODE_18615 JR.null][_Invader2GDGameLayer JR.null][_Invader2 JR.null][_NODE_18617 JR.null][_NODE_18635 JR.null][_NODE_18775 JR.null][_Invader3GDGameLayer JR.null][_Invader3 JR.null][_NODE_18777 JR.null][_NODE_18795 JR.null][_EnemyGDGameLayer JR.null][_Enemy JR.null][_NODE_18975 JR.null][_NODE_19034 JR.null][_NODE_19077 JR.null][_EnemySize2 JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex2 JR.null][_BaseGDGameLayerList JR.null][_BaseGDGameLayer25 JR.null][_Base25 JR.null][_sizeG JR.null][_EnemyGDGameLayerList JR.null][_indexG JR.null][_NODE_19171 JR.null][_NODE_19241 JR.null][_NODE_19301 JR.null][_NODE_19361 JR.null][_NODE_19421 JR.null][_NODE_19481 JR.null][_NODE_19564 JR.null][_size JR.null][_point JR.null][_NODE_19657 JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_NODE_19681 JR.null][_NODE_19724 JR.null][_NODE_19748 JR.null][_NODE_19791 JR.null][_NODE_19815 JR.null][_NODE_19911 JR.null][_NODE_19930 JR.null][_NODE_19973 JR.null][_NODE_19992 JR.null][_NODE_20035 JR.null][_NODE_20054 JR.null][_EnemySize3 JR.null][_EnemyIndex3 JR.null][_BulletGDGameLayerList JR.null][_BulletGDGameLayer JR.null][_Bullet JR.null][_sizeG25 JR.null][_EnemyGDGameLayerList25 JR.null][_EnemyGDGameLayer25 JR.null][_Enemy25 JR.null][_indexG25 JR.null][_NODE_20149 JR.null][_BombGDGameLayerList JR.null][_BombGDGameLayer25 JR.null][_Bomb25 JR.null][_NODE_20263 JR.null][_NODE_20359 JR.null][_NODE_20460 JR.null][_BombGDGameLayer JR.null][_Bomb JR.null][_NODE_20548 JR.null][_NODE_20608 JR.null][_NODE_20727 JR.null][_NODE_20749 JR.null][_NODE_20833 JR.null][_BulletGDGameLayer25 JR.null][_Bullet25 JR.null][_UFOGDGameLayerList JR.null][_UFOGDGameLayer JR.null][_UFO JR.null][_NODE_20882 JR.null][_NODE_21019 JR.null][_NODE_21177 JR.null][_ShipGDGameLayerList JR.null][_NODE_21179 JR.null][_NODE_21198 JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (let* (
      [_gameGlobalsFactory (GameGlobalsFactory.jm_getInstance_0)]
      [_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (get-field f_newCanvas _gameGlobalsFactory)
                        (begin
                        (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                        (jreturn #t)))
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon </xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this)) _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            (set! _NODE_17961 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_17961 "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_invader1Count _globals) 9)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_17961) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_invader1Count _globals) 9)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 17961)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17961"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this)) _NODE_17961)
            (set! _NODE_17981 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_17981 "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_invader1Count _globals) 9)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_17981) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_invader1Count _globals) 9)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 17981)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17981"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this)) _NODE_17981)
            (set! _NODE_18246 (let* (
      [_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18246 "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (if (= (get-field f_controlsTimeoutTime _gameGlobals) (JR.i64 (- 1)))
                        (begin
                        (set! _result #t))
                        (begin
                        (void)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processIndexStats_1 _index)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18246) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index) (janon_m2 janonThis _index))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processIndexStats_1)
        (define/public (jsuper_jm_processIndexStats_1 jp1) (super jm_processIndexStats_1 jp1))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18246)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18246"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this)) _NODE_18246)
            (set! _NODE_18306 (let* (
      [_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18306 "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (if (&lt; (get-field f_controlsTimeoutTime _gameGlobals) (JR.i64 (- (get-field f_startTime _gameTickTimeDelayHelper) 3000)))
                        (begin
                        (set! _result #t))
                        (begin
                        (void)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processIndexStats_1 _index)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18306) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index) (janon_m2 janonThis _index))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processIndexStats_1)
        (define/public (jsuper_jm_processIndexStats_1 jp1) (super jm_processIndexStats_1 jp1))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18306)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18306"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this)) _NODE_18306)
            (set! _NODE_18380 (let* (
      [_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_resources (GD0SpecialAnimationGDResources.jm_getInstance_0)]
      [_EVENT_AS_STRING_18375 "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable="]
      [_CONDITION_AS_STRING_18380 "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set-field! f_delay (get-field f_InvaderTimerTimeDelayHelper _globals) (JR.castIntegral 'INT (JR.idiv (JR.i32 (* 1000 (send _gdUtil jm_Variable_1 (get-field f_delayNominator _globals)))) (send _gdUtil jm_GlobalVariable_1 (get-field f_defaultDenominator _gameGlobals)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    (if (send (get-field f_InvaderTimerTimeDelayHelper _globals) jm_isTime_1 (get-field f_startTime _gameTickTimeDelayHelper))
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18380) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18380)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18380"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this)) _NODE_18380)
            (set! _NODE_18461 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18461 "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters="]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18463 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18481 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processSub_0)))
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18463 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18481 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)))
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18463 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18481 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processArraySub_1 _gameLayerArray)))
                    (jreturn _result))))]
      [janon_m4 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18528 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processEnd_0))))]
      [janon_m5 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18528 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processEnd_0))))]
      [janon_m6 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processGD_1 (get-field f_tempGameLayerArray _gameGlobals))
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18528 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18506 _gameGlobals)) jm_processEnd_0))))]
      [janon_m7 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m8 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processSub_0) (janon_m4 janonThis))
        (define/override (jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput) (janon_m5 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processArraySub_1 _gameLayerArray) (janon_m6 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m7 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m8 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18461)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18461"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this)) _NODE_18461)
            (set! _NODE_18463 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18463 "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader1GDGameLayer JR.null][_Invader1 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18463) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader1GDGameLayer (vector-ref _gameLayerArray 4))
                        (set! _Invader1 (get-field f_gdObject _Invader1GDGameLayer))
                        (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18463)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18463 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18463"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18463 (JR.get-field f_gameGlobals this)) _NODE_18463)
            (set! _NODE_18481 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18481 "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader1GDGameLayer JR.null][_Invader1 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18481) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader1GDGameLayer (vector-ref _gameLayerArray 4))
                        (set! _Invader1 (get-field f_gdObject _Invader1GDGameLayer))
                        (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18481)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18481 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18481"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18481 (JR.get-field f_gameGlobals this)) _NODE_18481)
            (set! _NODE_18615 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18615 "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters="]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18617 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18635 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processSub_0)))
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18617 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18635 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)))
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18617 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18635 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processArraySub_1 _gameLayerArray)))
                    (jreturn _result))))]
      [janon_m4 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18682 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processEnd_0))))]
      [janon_m5 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18682 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processEnd_0))))]
      [janon_m6 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processGD_1 (get-field f_tempGameLayerArray _gameGlobals))
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18682 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18660 _gameGlobals)) jm_processEnd_0))))]
      [janon_m7 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m8 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processSub_0) (janon_m4 janonThis))
        (define/override (jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput) (janon_m5 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processArraySub_1 _gameLayerArray) (janon_m6 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m7 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m8 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18615)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18615"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this)) _NODE_18615)
            (set! _NODE_18617 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18617 "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader2GDGameLayer JR.null][_Invader2 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18617) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader2GDGameLayer (vector-ref _gameLayerArray 5))
                        (set! _Invader2 (get-field f_gdObject _Invader2GDGameLayer))
                        (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18617)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18617 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18617"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18617 (JR.get-field f_gameGlobals this)) _NODE_18617)
            (set! _NODE_18635 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18635 "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader2GDGameLayer JR.null][_Invader2 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18635) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader2GDGameLayer (vector-ref _gameLayerArray 5))
                        (set! _Invader2 (get-field f_gdObject _Invader2GDGameLayer))
                        (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18635)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18635 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "18635"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18635 (JR.get-field f_gameGlobals this)) _NODE_18635)
            (set! _NODE_18775 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18775 "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters="]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18777 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18795 _gameGlobals)) jm_process_0))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processSub_0)))
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18777 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18795 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)))
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (set! _result #t)
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18777 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when (not (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18795 _gameGlobals)) jm_processGD_1 _gameLayerArray))
                        (begin
                        (set! _result #f)))
                    (when _result
                        (begin
                        (send janonSelf jm_processArraySub_1 _gameLayerArray)))
                    (jreturn _result))))]
      [janon_m4 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18842 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18860 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processEnd_0))))]
      [janon_m5 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processCreate_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18842 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18860 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processEnd_0))))]
      [janon_m6 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processGD_1 (get-field f_tempGameLayerArray _gameGlobals))
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18842 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_18860 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> _gameGlobals)) jm_processEnd_0))))]
      [janon_m7 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m8 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processSub_0) (janon_m4 janonThis))
        (define/override (jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput) (janon_m5 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processArraySub_1 _gameLayerArray) (janon_m6 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m7 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m8 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18775)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18775"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this)) _NODE_18775)
            (set! _NODE_18777 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18777 "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader3GDGameLayer JR.null][_Invader3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18777) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader3GDGameLayer (vector-ref _gameLayerArray 6))
                        (set! _Invader3 (get-field f_gdObject _Invader3GDGameLayer))
                        (when (&lt; (get-field f_bombCount _globals) (send _gdUtil jm_Variable_1 (get-field f_BOMB_MAX _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18777)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18777 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18777"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18777 (JR.get-field f_gameGlobals this)) _NODE_18777)
            (set! _NODE_18795 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18795 "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_Invader3GDGameLayer JR.null][_Invader3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18795) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _Invader3GDGameLayer (vector-ref _gameLayerArray 6))
                        (set! _Invader3 (get-field f_gdObject _Invader3GDGameLayer))
                        (when (&lt; (get-field f_randomValue _globals) (send _gdUtil jm_Variable_1 (get-field f_bombFrequency _globals)))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18795)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18795 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18795"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18795 (JR.get-field f_gameGlobals this)) _NODE_18795)
            (set! _NODE_18975 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_18975 "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_EnemyGDGameLayer JR.null][_Enemy JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_18975) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _EnemyGDGameLayer (vector-ref _gameLayerArray 0))
                        (set! _Enemy (get-field f_gdObject _EnemyGDGameLayer))
                        (when (&lt; (send _EnemyGDGameLayer jm_getXP_0) 60)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 18975)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18975"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this)) _NODE_18975)
            (set! _NODE_19034 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19034 "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&gt; (JR.toDouble (get-field f_delayNominator _globals)) 0.1)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_EnemyGDGameLayer JR.null][_Enemy JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19034) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _EnemyGDGameLayer (vector-ref _gameLayerArray 0))
                        (set! _Enemy (get-field f_gdObject _EnemyGDGameLayer))
                        (when (&gt; (JR.toDouble (get-field f_delayNominator _globals)) 0.1)
                            (begin
                            (jreturn #t))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19034)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19034"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this)) _NODE_19034)
            (set! _NODE_19077 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19077 "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_EnemyGDGameLayer JR.null][_Enemy JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19077) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _EnemyGDGameLayer (vector-ref _gameLayerArray 0))
                        (set! _Enemy (get-field f_gdObject _EnemyGDGameLayer))
                        (when (&gt; (send _EnemyGDGameLayer jm_getXP_0) (send _gdUtil jm_SceneWindowWidth_0))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19077)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19077"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this)) _NODE_19077)
            (set! _NODE_19171 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19171 "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_EnemySize2 JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex2 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _EnemySize2 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex2 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex2 _EnemySize2)
                            (let/ec jcontinue
                        (set! _gdGameLayerList2 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex2))
                        (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                        (set! _index2 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                    (let/ec jcontinue
                                (set! _initialSize (send _gdGameLayerList jm_size_0))
                                (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                                (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                    (begin
                                    (when (send _gameLayer2 jm_isDestroyed_0)
                                        (begin
                                        (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_19171 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                        (jreturn _result)))
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                                    (set! _result #t)))
                                (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                    (begin
                                    (set! _index (JR.i32 (- _index 1)))))
                                (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                            (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                                (begin
                                (set! _index2 (JR.i32 (- _index2 1)))))
                            (set! _index2 (JR.i32 (+ _index2 1)))) (jloop)))))
                            (set! _EnemyIndex2 (JR.i32 (+ _EnemyIndex2 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_EnemySize2 JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex2 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _EnemySize2 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex2 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex2 _EnemySize2)
                            (let/ec jcontinue
                        (set! _gdGameLayerList2 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex2))
                        (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_19171 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop)))))
                            (set! _EnemyIndex2 (JR.i32 (+ _EnemyIndex2 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BaseGDGameLayerList JR.null][_BaseGDGameLayer25 JR.null][_Base25 JR.null][_sizeG JR.null][_EnemyGDGameLayerList JR.null][_EnemyGDGameLayer JR.null][_Enemy JR.null][_indexG JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19171) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BaseGDGameLayerList (get-field f_BaseGDGameLayerList _globals))
                        (when (= (send _BaseGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BaseGDGameLayer25 (send _BaseGDGameLayerList jm_get_1 0))
                        (set! _Base25 (get-field f_gdObject _BaseGDGameLayer25))
                        (set! _sizeG (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                        (begin
                            (set! _indexG 0)
                            (let/ec jbreak (let jloop () (when (&lt; _indexG _sizeG)
                                (let/ec jcontinue
                            (set! _EnemyGDGameLayerList (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _indexG))
                            (when (= (send _EnemyGDGameLayerList jm_size_0) 0)
                                (begin
                                (jreturn #f)))
                            (set! _EnemyGDGameLayer (send _EnemyGDGameLayerList jm_get_1 0))
                            (set! _Enemy (get-field f_gdObject _EnemyGDGameLayer))
                            (when (send (send _BaseGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BaseGDGameLayer25 _EnemyGDGameLayer)
                                (begin
                                (when (send _BaseGDGameLayer25 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_19171 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! _gameLayerArray 0 _EnemyGDGameLayer)
                                (vector-set! _gameLayerArray 44 _BaseGDGameLayer25)
                                (set! _result #t))))
                                (set! _indexG (JR.i32 (+ _indexG 1))) (jloop))))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19171)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19171"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this)) _NODE_19171)
            (set! _NODE_19241 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19241 "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_enemyCount _globals) 3)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19241) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_enemyCount _globals) 3)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19241)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19241"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this)) _NODE_19241)
            (set! _NODE_19301 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19301 "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: "]
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_enemyCount _globals) 7)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19301) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_enemyCount _globals) 7)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19301)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19301"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this)) _NODE_19301)
            (set! _NODE_19361 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19361 "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_enemyCount _globals) 12)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19361) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_enemyCount _globals) 12)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19361)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19361"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this)) _NODE_19361)
            (set! _NODE_19421 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19421 "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_enemyCount _globals) 18)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19421) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_enemyCount _globals) 18)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19421)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19421"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this)) _NODE_19421)
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            (set! _NODE_19481 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19481 "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: "]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (&lt; (get-field f_enemyCount _globals) 23)
                        (begin
                        (send janonSelf jsuper_jm_processStatsE_0)
                        (jreturn #t)))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19481) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when (&lt; (get-field f_enemyCount _globals) 23)
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19481)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19481"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this)) _NODE_19481)
            (set! _NODE_19564 (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19564 "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"]
      [_released #t]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19578 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19592 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19606 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19620 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19634 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19652 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19719 _gameGlobals)) jm_process_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19786 _gameGlobals)) jm_process_0)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (when (eq? (send _motionGestureEvent jm_getMotionGesture_0) (get-field f_RELEASED _touchMotionGestureFactory))
                        (begin
                        (set! _released #t)
                        (jreturn #f)))
                    (when (eq? (send _motionGestureEvent jm_getMotionGesture_0) (get-field f_PRESSED _touchMotionGestureFactory))
                        (begin
                        (set! _released #f)))
                    (when _released
                        (begin
                        (jreturn #f)))
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19578 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19592 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19606 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19620 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19634 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19652 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19719 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19786 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (jreturn #t))))]
      [janon_m3 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jm_processReleasedStats_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19578 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19592 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19606 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19620 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19634 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19652 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19719 _gameGlobals)) jm_processReleased_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19786 _gameGlobals)) jm_processReleased_0)
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19564) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m3 janonThis))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19564)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19564 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "19564"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19564 (JR.get-field f_gameGlobals this)) _NODE_19564)
            (set! _NODE_19657 (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_rectangleCollisionUtil (RectangleCollisionUtil.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19657 "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,"]
      [_runnable (let* (
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_logUtil (LogUtil.jm_getInstance_0)]
      [_commonStrings (CommonStrings.jm_getInstance_0)]
      [_gdNodeStatsFactory (GDNodeStatsFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                            (send _logUtil jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL _commonStrings) "Runnable") janonSelf (get-field f_RUN _commonStrings) _e)))])
                            (send _gdNodeStatsFactory jm_push_2 0 19657)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19676 _gameGlobals)) jm_process_0)
                            (send _gdNodeStatsFactory jm_push_2 1 19657)))))]
      [janon (new (class (ABRunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 janonThis))) [jclass "ABRunnable"])])
    (JR.clinitChain (ABRunnable.jclassValue))
    (ABRunnable.jinit_0 janon)
    janon)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set-field! f_currentRunnable janonSelf _runnable)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_size JR.null][_gameLayer JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _size (send (get-field f_LeftGDGameLayerList _globals) jm_size_0))
                    (set! _gameLayer JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _gameLayer (send (get-field f_LeftGDGameLayerList _globals) jm_get_1 _index))
                        (set! _point (send _motionGestureEvent jm_getCurrentPoint_0))
                        (if (send _rectangleCollisionUtil jm_isInside_6 (send _gameLayer jm_getXP_0) (JR.i32 (- (send _gameLayer jm_getYP_0) 2)) (send _gameLayer jm_getX2_0) (JR.i32 (+ (send _gameLayer jm_getY2_0) 2)) (send _point jm_getX_0) (send _point jm_getY_0))
                            (begin
                            (if (eq? _lastMotionGestureInput (get-field f_PRESSED _touchMotionGestureFactory))
                                (begin
                                (jreturn (send janonSelf jm_process_0)))
                                (when (eq? _lastMotionGestureInput (get-field f_RELEASED _touchMotionGestureFactory))
                                (begin
                                (send janonSelf jm_processReleased_0)))))
                            (begin
                            (send janonSelf jm_processReleased_0))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (jreturn #f))))]
      [janon_m3 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processReleasedStats_0)
                    (if (not (eq? (get-field f_currentRunnable janonSelf) (NullRunnable.jm_getInstance_0)))
                        (begin
                        (set-field! f_currentRunnable janonSelf (NullRunnable.jm_getInstance_0))
                        (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19676 _gameGlobals)) jm_processReleased_0))
                        (begin
                        (void)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19657) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m3 janonThis))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processReleasedStats_0)
        (define/public (jsuper_jm_processReleasedStats_0) (super jm_processReleasedStats_0))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19657)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19657"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this)) _NODE_19657)
            (JR.send (JR.get-field f_runnableList (JR.get-field f_gdNodes this)) jm_add_1 (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this))))
            (set! _NODE_19681 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19681 "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _size (send (get-field f_ShipGDGameLayerList _globals) jm_size_0))
                    (set! _ShipGDGameLayer JR.null)
                    (set! _Ship JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _ShipGDGameLayer (send (get-field f_ShipGDGameLayerList _globals) jm_get_1 _index))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
                        (when (&gt; (send _ShipGDGameLayer jm_getXP_0) 50)
                            (begin
                            (jreturn #t))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19681) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when #t
                            (begin
                            (raise (JR.newException "RuntimeException")))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19681)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19681"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this)) _NODE_19681)
            (set! _NODE_19724 (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_rectangleCollisionUtil (RectangleCollisionUtil.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19724 "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"]
      [_runnable (let* (
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_logUtil (LogUtil.jm_getInstance_0)]
      [_commonStrings (CommonStrings.jm_getInstance_0)]
      [_gdNodeStatsFactory (GDNodeStatsFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                            (send _logUtil jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL _commonStrings) "Runnable") janonSelf (get-field f_RUN _commonStrings) _e)))])
                            (send _gdNodeStatsFactory jm_push_2 0 19724)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19743 _gameGlobals)) jm_process_0)
                            (send _gdNodeStatsFactory jm_push_2 1 19724)))))]
      [janon (new (class (ABRunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 janonThis))) [jclass "ABRunnable"])])
    (JR.clinitChain (ABRunnable.jclassValue))
    (ABRunnable.jinit_0 janon)
    janon)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set-field! f_currentRunnable janonSelf _runnable)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_size JR.null][_gameLayer JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _size (send (get-field f_RightGDGameLayerList _globals) jm_size_0))
                    (set! _gameLayer JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _gameLayer (send (get-field f_RightGDGameLayerList _globals) jm_get_1 _index))
                        (set! _point (send _motionGestureEvent jm_getCurrentPoint_0))
                        (if (send _rectangleCollisionUtil jm_isInside_6 (send _gameLayer jm_getXP_0) (JR.i32 (- (send _gameLayer jm_getYP_0) 2)) (send _gameLayer jm_getX2_0) (JR.i32 (+ (send _gameLayer jm_getY2_0) 2)) (send _point jm_getX_0) (send _point jm_getY_0))
                            (begin
                            (if (eq? _lastMotionGestureInput (get-field f_PRESSED _touchMotionGestureFactory))
                                (begin
                                (jreturn (send janonSelf jm_process_0)))
                                (when (eq? _lastMotionGestureInput (get-field f_RELEASED _touchMotionGestureFactory))
                                (begin
                                (send janonSelf jm_processReleased_0)))))
                            (begin
                            (send janonSelf jm_processReleased_0))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (jreturn #f))))]
      [janon_m3 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processReleasedStats_0)
                    (if (not (eq? (get-field f_currentRunnable janonSelf) (NullRunnable.jm_getInstance_0)))
                        (begin
                        (set-field! f_currentRunnable janonSelf (NullRunnable.jm_getInstance_0))
                        (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19743 _gameGlobals)) jm_processReleased_0))
                        (begin
                        (void)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19724) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m3 janonThis))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processReleasedStats_0)
        (define/public (jsuper_jm_processReleasedStats_0) (super jm_processReleasedStats_0))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19724)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19724"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this)) _NODE_19724)
            (JR.send (JR.get-field f_runnableList (JR.get-field f_gdNodes this)) jm_add_1 (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this))))
            (set! _NODE_19748 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19748 "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _size (send (get-field f_ShipGDGameLayerList _globals) jm_size_0))
                    (set! _ShipGDGameLayer JR.null)
                    (set! _Ship JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _ShipGDGameLayer (send (get-field f_ShipGDGameLayerList _globals) jm_get_1 _index))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
                        (when (&lt; (send _ShipGDGameLayer jm_getXP_0) (send _gdUtil jm_SceneWindowWidth_0))
                            (begin
                            (jreturn #t))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19748) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when #t
                            (begin
                            (raise (JR.newException "RuntimeException")))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19748)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19748"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this)) _NODE_19748)
            (set! _NODE_19791 (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_rectangleCollisionUtil (RectangleCollisionUtil.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19791 "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,"]
      [_runnable (let* (
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_logUtil (LogUtil.jm_getInstance_0)]
      [_commonStrings (CommonStrings.jm_getInstance_0)]
      [_gdNodeStatsFactory (GDNodeStatsFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                            (send _logUtil jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL _commonStrings) "Runnable") janonSelf (get-field f_RUN _commonStrings) _e)))])
                            (send _gdNodeStatsFactory jm_push_2 0 19791)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19810 _gameGlobals)) jm_process_0)
                            (send _gdNodeStatsFactory jm_push_2 1 19791)))))]
      [janon (new (class (ABRunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 janonThis))) [jclass "ABRunnable"])])
    (JR.clinitChain (ABRunnable.jclassValue))
    (ABRunnable.jinit_0 janon)
    janon)]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set-field! f_currentRunnable janonSelf _runnable)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ([_size JR.null][_gameLayer JR.null][_point JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (set! _size (send (get-field f_FireGDGameLayerList _globals) jm_size_0))
                    (set! _gameLayer JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _gameLayer (send (get-field f_FireGDGameLayerList _globals) jm_get_1 _index))
                        (set! _point (send _motionGestureEvent jm_getCurrentPoint_0))
                        (if (send _rectangleCollisionUtil jm_isInside_6 (send _gameLayer jm_getXP_0) (JR.i32 (- (send _gameLayer jm_getYP_0) 2)) (send _gameLayer jm_getX2_0) (JR.i32 (+ (send _gameLayer jm_getY2_0) 2)) (send _point jm_getX_0) (send _point jm_getY_0))
                            (begin
                            (if (eq? _lastMotionGestureInput (get-field f_PRESSED _touchMotionGestureFactory))
                                (begin
                                (jreturn (send janonSelf jm_process_0)))
                                (when (eq? _lastMotionGestureInput (get-field f_RELEASED _touchMotionGestureFactory))
                                (begin
                                (send janonSelf jm_processReleased_0)))))
                            (begin
                            (send janonSelf jm_processReleased_0))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (jreturn #f))))]
      [janon_m3 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processReleasedStats_0)
                    (if (not (eq? (get-field f_currentRunnable janonSelf) (NullRunnable.jm_getInstance_0)))
                        (begin
                        (set-field! f_currentRunnable janonSelf (NullRunnable.jm_getInstance_0))
                        (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19810 _gameGlobals)) jm_processReleased_0))
                        (begin
                        (void)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19791) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m3 janonThis))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processReleasedStats_0)
        (define/public (jsuper_jm_processReleasedStats_0) (super jm_processReleasedStats_0))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19791)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19791"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this)) _NODE_19791)
            (JR.send (JR.get-field f_runnableList (JR.get-field f_gdNodes this)) jm_add_1 (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this))))
            (set! _NODE_19815 (let* (
      [_groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19815 "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result (send janonSelf jm_processC_0))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19815) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf)
    (let ([_size JR.null])
      (let/ec jreturn
                    (set! _size (send _groupLayerManagerListener jm_getGroupSize_1 (get-field f_BulletGroupInterface _globals)))
                    (if (&lt; _size 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processC_0) (janon_m4 janonThis))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19815)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19815"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this)) _NODE_19815)
            (set! _NODE_19911 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19911 "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_19911 janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                    (vector-set! (get-field f_inputProcessorArray _globals) (Canvas.jstatic_LEFT) (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19925 _gameGlobals)) jm_process_0))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19925 _gameGlobals)) jm_processReleased_0)
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent))))]
      [janon (new (class (GDRGameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))) [jclass "GDRGameInputProcessor"])])
    (JR.clinitChain (GDRGameInputProcessor.jclassValue))
    (GDRGameInputProcessor.jinit_0 janon)
    janon))
                    (set! _size (get-field f_MAX (InputFactory.jm_getInstance_0)))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (when (not (= _index (Canvas.jstatic_LEFT)))
                            (begin
                            (vector-set! (get-field f_unmappedInputProcessorArray _globals) _index (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m3 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m4 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon (new (class (GameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_process_2 _allbinaryLayerManager _keyAsInteger) (janon_m3 janonThis _allbinaryLayerManager _keyAsInteger))
        (define/override (jm_processReleased_2 _allbinaryLayerManager _keyAsInteger) (janon_m4 janonThis _allbinaryLayerManager _keyAsInteger))) [jclass "GameInputProcessor"])])
    (JR.clinitChain (GameInputProcessor.jclassValue))
    (GameInputProcessor.jinit_0 janon)
    janon)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (vector-set! (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19911 _gameGlobals) (GDNode.jnew_1 19911))
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19911) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19911)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19911"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this)) _NODE_19911)
            (set! _NODE_19930 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19930 "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _size (send (get-field f_ShipGDGameLayerList _globals) jm_size_0))
                    (set! _ShipGDGameLayer JR.null)
                    (set! _Ship JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _ShipGDGameLayer (send (get-field f_ShipGDGameLayerList _globals) jm_get_1 _index))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                        (when (&gt; (send _ShipGDGameLayer jm_getXP_0) 50)
                            (begin
                            (jreturn #t))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19930) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when #t
                            (begin
                            (raise (JR.newException "RuntimeException")))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19930)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19930"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this)) _NODE_19930)
            (set! _NODE_19973 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19973 "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_19973 janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                    (vector-set! (get-field f_inputProcessorArray _globals) (Canvas.jstatic_RIGHT) (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19987 _gameGlobals)) jm_process_0))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19987 _gameGlobals)) jm_processReleased_0)
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent))))]
      [janon (new (class (GDRGameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))) [jclass "GDRGameInputProcessor"])])
    (JR.clinitChain (GDRGameInputProcessor.jclassValue))
    (GDRGameInputProcessor.jinit_0 janon)
    janon))
                    (set! _size (get-field f_MAX (InputFactory.jm_getInstance_0)))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (when (not (= _index (Canvas.jstatic_RIGHT)))
                            (begin
                            (vector-set! (get-field f_unmappedInputProcessorArray _globals) _index (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m3 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m4 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon (new (class (GameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_process_2 _allbinaryLayerManager _keyAsInteger) (janon_m3 janonThis _allbinaryLayerManager _keyAsInteger))
        (define/override (jm_processReleased_2 _allbinaryLayerManager _keyAsInteger) (janon_m4 janonThis _allbinaryLayerManager _keyAsInteger))) [jclass "GameInputProcessor"])])
    (JR.clinitChain (GameInputProcessor.jclassValue))
    (GameInputProcessor.jinit_0 janon)
    janon)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (vector-set! (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19973 _gameGlobals) (GDNode.jnew_1 19973))
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19973) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19973)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19973"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this)) _NODE_19973)
            (set! _NODE_19992 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_19992 "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"]
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _size (send (get-field f_ShipGDGameLayerList _globals) jm_size_0))
                    (set! _ShipGDGameLayer JR.null)
                    (set! _Ship JR.null)
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (set! _ShipGDGameLayer (send (get-field f_ShipGDGameLayerList _globals) jm_get_1 _index))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
                        (when (&lt; (send _ShipGDGameLayer jm_getXP_0) (JR.i32 (- (send _gdUtil jm_SceneWindowWidth_0) 50)))
                            (begin
                            (jreturn #t))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_19992) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (when #t
                            (begin
                            (raise (JR.newException "RuntimeException")))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 19992)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19992"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this)) _NODE_19992)
            (set! _NODE_20035 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20035 "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"]
      [janon_m1 (lambda (janonSelf)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_20035 janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                    (vector-set! (get-field f_inputProcessorArray _globals) (Canvas.jstatic_KEY_NUM0) (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_20049 _gameGlobals)) jm_process_0))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_20049 _gameGlobals)) jm_processReleased_0)
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent))))]
      [janon (new (class (GDRGameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))) [jclass "GDRGameInputProcessor"])])
    (JR.clinitChain (GDRGameInputProcessor.jclassValue))
    (GDRGameInputProcessor.jinit_0 janon)
    janon))
                    (set! _size (get-field f_MAX (InputFactory.jm_getInstance_0)))
                    (begin
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index _size)
                            (let/ec jcontinue
                        (when (not (= _index (Canvas.jstatic_KEY_NUM0)))
                            (begin
                            (vector-set! (get-field f_unmappedInputProcessorArray _globals) _index (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_hasPressed #f]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m3 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon_m4 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn (void))))]
      [janon (new (class (GameInputProcessor.jclassValue) (super-new)
        (define/override (jm_processEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m1 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_processReleasedEvent_2 _allbinaryLayerManager _gameKeyEvent) (janon_m2 janonThis _allbinaryLayerManager _gameKeyEvent))
        (define/override (jm_process_2 _allbinaryLayerManager _keyAsInteger) (janon_m3 janonThis _allbinaryLayerManager _keyAsInteger))
        (define/override (jm_processReleased_2 _allbinaryLayerManager _keyAsInteger) (janon_m4 janonThis _allbinaryLayerManager _keyAsInteger))) [jclass "GameInputProcessor"])])
    (JR.clinitChain (GameInputProcessor.jclassValue))
    (GameInputProcessor.jinit_0 janon)
    janon)))))
                            (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                    (vector-set! (get-field f_nodeArray _gameGlobals) (get-field f_NODE_20035 _gameGlobals) (GDNode.jnew_1 20035))
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20035) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    (GDNode.jinit_1 janon 20035)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20035"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this)) _NODE_20035)
            (set! _NODE_20054 (let* (
      [_groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20054 "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result (send janonSelf jm_processC_0))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20054) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf)
    (let ([_size JR.null])
      (let/ec jreturn
                    (set! _size (send _groupLayerManagerListener jm_getGroupSize_1 (get-field f_BulletGroupInterface _globals)))
                    (if (&lt; _size 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processC_0) (janon_m4 janonThis))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20054)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20054"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this)) _NODE_20054)
            (set! _NODE_20149 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20149 "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_EnemySize3 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _EnemySize3 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex3 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex3 _EnemySize3)
                            (let/ec jcontinue
                        (set! _gdGameLayerList (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex3))
                        (set! _index2 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                    (let/ec jcontinue
                                (set! _initialSize (send _gdGameLayerList jm_size_0))
                                (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                                (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                    (begin
                                    (when (send _gameLayer2 jm_isDestroyed_0)
                                        (begin
                                        (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20149 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                        (jreturn _result)))
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 25 _gameLayer)
                                    (set! _result #t)))
                                (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                    (begin
                                    (set! _index (JR.i32 (- _index 1)))))
                                (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                            (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                                (begin
                                (set! _index2 (JR.i32 (- _index2 1)))))
                            (set! _index2 (JR.i32 (+ _index2 1)))) (jloop)))))
                            (set! _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_EnemySize3 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _EnemySize3 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex3 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex3 _EnemySize3)
                            (let/ec jcontinue
                        (set! _gdGameLayerList (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex3))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20149 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 25 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop)))))
                            (set! _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BulletGDGameLayerList JR.null][_BulletGDGameLayer JR.null][_Bullet JR.null][_sizeG25 JR.null][_EnemyGDGameLayerList25 JR.null][_EnemyGDGameLayer25 JR.null][_Enemy25 JR.null][_indexG25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20149) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BulletGDGameLayerList (get-field f_BulletGDGameLayerList _globals))
                        (when (= (send _BulletGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BulletGDGameLayer (send _BulletGDGameLayerList jm_get_1 0))
                        (set! _Bullet (get-field f_gdObject _BulletGDGameLayer))
                        (set! _sizeG25 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                        (begin
                            (set! _indexG25 0)
                            (let/ec jbreak (let jloop () (when (&lt; _indexG25 _sizeG25)
                                (let/ec jcontinue
                            (set! _EnemyGDGameLayerList25 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _indexG25))
                            (when (= (send _EnemyGDGameLayerList25 jm_size_0) 0)
                                (begin
                                (jreturn #f)))
                            (set! _EnemyGDGameLayer25 (send _EnemyGDGameLayerList25 jm_get_1 0))
                            (set! _Enemy25 (get-field f_gdObject _EnemyGDGameLayer25))
                            (when (send (send _EnemyGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _EnemyGDGameLayer25 _BulletGDGameLayer)
                                (begin
                                (when (send _EnemyGDGameLayer25 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20149 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! _gameLayerArray 9 _BulletGDGameLayer)
                                (vector-set! _gameLayerArray 25 _EnemyGDGameLayer25)
                                (set! _result #t))))
                                (set! _indexG25 (JR.i32 (+ _indexG25 1))) (jloop))))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20149)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20149"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this)) _NODE_20149)
            (set! _NODE_20263 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20263 "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BombGDGameLayerList _globals))
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20263 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 41 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                        (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (begin
                            (set! _index2 (JR.i32 (- _index2 1)))))
                        (set! _index2 (JR.i32 (+ _index2 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BombGDGameLayerList _globals))
                    (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize (send _gdGameLayerList jm_size_0))
                        (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                        (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                            (begin
                            (when (send _gameLayer2 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20263 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 41 _gameLayer)
                            (set! _result #t)))
                        (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                            (begin
                            (set! _index (JR.i32 (- _index 1)))))
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BulletGDGameLayerList JR.null][_BulletGDGameLayer JR.null][_Bullet JR.null][_BombGDGameLayerList JR.null][_BombGDGameLayer25 JR.null][_Bomb25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20263) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BulletGDGameLayerList (get-field f_BulletGDGameLayerList _globals))
                        (when (= (send _BulletGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BulletGDGameLayer (send _BulletGDGameLayerList jm_get_1 0))
                        (set! _Bullet (get-field f_gdObject _BulletGDGameLayer))
                        (set! _BombGDGameLayerList (get-field f_BombGDGameLayerList _globals))
                        (when (= (send _BombGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BombGDGameLayer25 (send _BombGDGameLayerList jm_get_1 0))
                        (set! _Bomb25 (get-field f_gdObject _BombGDGameLayer25))
                        (when (send (send _BombGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BombGDGameLayer25 _BulletGDGameLayer)
                            (begin
                            (when (send _BombGDGameLayer25 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20263 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! _gameLayerArray 9 _BulletGDGameLayer)
                            (vector-set! _gameLayerArray 41 _BombGDGameLayer25)
                            (set! _result #t))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20263)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20263"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this)) _NODE_20263)
            (set! _NODE_20359 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20359 "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20359 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                        (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (begin
                            (set! _index2 (JR.i32 (- _index2 1)))))
                        (set! _index2 (JR.i32 (+ _index2 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BulletGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                    (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize (send _gdGameLayerList jm_size_0))
                        (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                        (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                            (begin
                            (when (send _gameLayer2 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20359 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 9 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                            (set! _result #t)))
                        (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                            (begin
                            (set! _index (JR.i32 (- _index 1)))))
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BulletGDGameLayerList JR.null][_BulletGDGameLayer JR.null][_Bullet JR.null][_BaseGDGameLayerList JR.null][_BaseGDGameLayer25 JR.null][_Base25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20359) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                        (set! _BulletGDGameLayerList (get-field f_BulletGDGameLayerList _globals))
                        (when (= (send _BulletGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BulletGDGameLayer (send _BulletGDGameLayerList jm_get_1 0))
                        (set! _Bullet (get-field f_gdObject _BulletGDGameLayer))
                        (set! _BaseGDGameLayerList (get-field f_BaseGDGameLayerList _globals))
                        (when (= (send _BaseGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BaseGDGameLayer25 (send _BaseGDGameLayerList jm_get_1 0))
                        (set! _Base25 (get-field f_gdObject _BaseGDGameLayer25))
                        (when (send (send _BaseGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BaseGDGameLayer25 _BulletGDGameLayer)
                            (begin
                            (when (send _BaseGDGameLayer25 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20359 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! _gameLayerArray 9 _BulletGDGameLayer)
                            (vector-set! _gameLayerArray 44 _BaseGDGameLayer25)
                            (set! _result #t))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20359)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20359"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this)) _NODE_20359)
            (set! _NODE_20460 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20460 "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_BulletGDGameLayer JR.null][_Bullet JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20460) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BulletGDGameLayer (vector-ref _gameLayerArray 9))
                        (set! _Bullet (get-field f_gdObject _BulletGDGameLayer))
                        (when (&lt; (send _BulletGDGameLayer jm_getYP_0) (JR.i32 (- (send _Bullet jm_Height_1 JR.null))))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20460)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20460"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this)) _NODE_20460)
            (set! _NODE_20548 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_gdExtensionGDNodes (GDExtensionGDNodes.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20548 "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ([_BombGDGameLayer JR.null][_Bomb JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20548) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BombGDGameLayer (vector-ref _gameLayerArray 16))
                        (set! _Bomb (get-field f_gdObject _BombGDGameLayer))
                        (when (&gt; (send _BombGDGameLayer jm_getYP_0) (send _gdUtil jm_SceneWindowHeight_0))
                            (begin
                            (jreturn #t))))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20548)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20548"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this)) _NODE_20548)
            (set! _NODE_20608 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20608 "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BombGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20608 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 16 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                        (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (begin
                            (set! _index2 (JR.i32 (- _index2 1)))))
                        (set! _index2 (JR.i32 (+ _index2 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_BombGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BaseGDGameLayerList _globals))
                    (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize (send _gdGameLayerList jm_size_0))
                        (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                        (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                            (begin
                            (when (send _gameLayer2 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20608 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 16 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 44 _gameLayer)
                            (set! _result #t)))
                        (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                            (begin
                            (set! _index (JR.i32 (- _index 1)))))
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BombGDGameLayerList JR.null][_BombGDGameLayer JR.null][_Bomb JR.null][_BaseGDGameLayerList JR.null][_BaseGDGameLayer25 JR.null][_Base25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20608) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BombGDGameLayerList (get-field f_BombGDGameLayerList _globals))
                        (when (= (send _BombGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BombGDGameLayer (send _BombGDGameLayerList jm_get_1 0))
                        (set! _Bomb (get-field f_gdObject _BombGDGameLayer))
                        (set! _BaseGDGameLayerList (get-field f_BaseGDGameLayerList _globals))
                        (when (= (send _BaseGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BaseGDGameLayer25 (send _BaseGDGameLayerList jm_get_1 0))
                        (set! _Base25 (get-field f_gdObject _BaseGDGameLayer25))
                        (when (send (send _BaseGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BaseGDGameLayer25 _BombGDGameLayer)
                            (begin
                            (when (send _BaseGDGameLayer25 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20608 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! _gameLayerArray 16 _BombGDGameLayer)
                            (vector-set! _gameLayerArray 44 _BaseGDGameLayer25)
                            (set! _result #t))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20608)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20608"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this)) _NODE_20608)
            (set! _NODE_20727 (let* (
      [_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_resources (GD0SpecialAnimationGDResources.jm_getInstance_0)]
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>      [_EVENT_AS_STRING_20722 "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="]
      [_CONDITION_AS_STRING_20727 "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set-field! f_delay (get-field f_UFOTimerTimeDelayHelper _globals) (JR.castIntegral 'INT (JR.i32 (* 1000 15))))
                    (if (send (get-field f_UFOTimerTimeDelayHelper _globals) jm_isTime_1 (get-field f_startTime _gameTickTimeDelayHelper))
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20727) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20727)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20727"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this)) _NODE_20727)
            (set! _NODE_20749 (let* (
      [_groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20749 "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result (send janonSelf jm_processC_0))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20749) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf)
    (let ([_size JR.null])
      (let/ec jreturn
                    (set! _size (send _groupLayerManagerListener jm_getGroupSize_1 (get-field f_UFOGroupInterface _globals)))
                    (if (&lt; _size 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processC_0) (janon_m4 janonThis))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20749)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20749"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this)) _NODE_20749)
            (set! _NODE_20833 (let* (
      [_CONDITION_AS_STRING_20833 "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20833) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20833)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20833"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this)) _NODE_20833)
            (set! _NODE_20882 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_20882 "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_UFOGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BulletGDGameLayerList _globals))
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20882 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 15 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 34 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                        (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (begin
                            (set! _index2 (JR.i32 (- _index2 1)))))
                        (set! _index2 (JR.i32 (+ _index2 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_UFOGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BulletGDGameLayerList _globals))
                    (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize (send _gdGameLayerList jm_size_0))
                        (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                        (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                            (begin
                            (when (send _gameLayer2 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20882 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 15 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 34 _gameLayer)
                            (set! _result #t)))
                        (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                            (begin
                            (set! _index (JR.i32 (- _index 1)))))
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_BulletGDGameLayerList JR.null][_BulletGDGameLayer25 JR.null][_Bullet25 JR.null][_UFOGDGameLayerList JR.null][_UFOGDGameLayer JR.null][_UFO JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_20882) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _BulletGDGameLayerList (get-field f_BulletGDGameLayerList _globals))
                        (when (= (send _BulletGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BulletGDGameLayer25 (send _BulletGDGameLayerList jm_get_1 0))
                        (set! _Bullet25 (get-field f_gdObject _BulletGDGameLayer25))
                        (set! _UFOGDGameLayerList (get-field f_UFOGDGameLayerList _globals))
                        (when (= (send _UFOGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _UFOGDGameLayer (send _UFOGDGameLayerList jm_get_1 0))
                        (set! _UFO (get-field f_gdObject _UFOGDGameLayer))
                        (when (send (send _BulletGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BulletGDGameLayer25 _UFOGDGameLayer)
                            (begin
                            (when (send _BulletGDGameLayer25 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_20882 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! _gameLayerArray 15 _UFOGDGameLayer)
                            (vector-set! _gameLayerArray 34 _BulletGDGameLayer25)
                            (set! _result #t))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 20882)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20882"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this)) _NODE_20882)
            (set! _NODE_21019 (let* (
      [_groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_21019 "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result (send janonSelf jm_processC_0))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_21019) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf)
    (let ([_size JR.null])
      (let/ec jreturn
                    (set! _size (send _groupLayerManagerListener jm_getGroupSize_1 (get-field f_EnemyGroupInterface _globals)))
                    (if (= _size 0)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f))))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processC_0) (janon_m4 janonThis))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 21019)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21019"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this)) _NODE_21019)
            (set! _NODE_21177 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_21177 "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters="]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21179 _gameGlobals)) jm_process_0)
                        (begin
                        (set! _result #t)))
                    (when _result
                        (begin
                        (send janonSelf jm_processSub_0)
                        (jreturn _result)))
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21198 _gameGlobals)) jm_process_0)
                        (begin
                        (set! _result #t)))
                    (when _result
                        (begin
                        (send janonSelf jm_processSub_0)
                        (jreturn _result)))
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21179 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                        (begin
                        (send janonSelf jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)
                        (jreturn #t)))
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21198 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                        (begin
                        (send janonSelf jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput)
                        (jreturn #t)))
                    (jreturn #f))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21179 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                        (begin
                        (send janonSelf jm_processArraySub_1 _gameLayerArray)
                        (jreturn #t)))
                    (when (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21198 _gameGlobals)) jm_processGD_1 _gameLayerArray)
                        (begin
                        (send janonSelf jm_processArraySub_1 _gameLayerArray)
                        (jreturn #t)))
                    (jreturn #f))))]
      [janon_m4 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21224 _gameGlobals)) jm_process_0))))]
      [janon_m5 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21224 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput))))]
      [janon_m6 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_21224 _gameGlobals)) jm_processGD_1 _gameLayerArray))))]
      [janon_m7 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m8 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processSub_0) (janon_m4 janonThis))
        (define/override (jm_processMotionSub_2 _motionGestureEvent _lastMotionGestureInput) (janon_m5 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processArraySub_1 _gameLayerArray) (janon_m6 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m7 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m8 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 21177)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21177"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this)) _NODE_21177)
            (set! _NODE_21179 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_21179 "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_EnemySize3 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_ShipGDGameLayerList _globals))
                    (set! _EnemySize3 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex3 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex3 _EnemySize3)
                            (let/ec jcontinue
                        (set! _gdGameLayerList (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex3))
                        (set! _index2 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                            (set! _index 0)
                            (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                                    (let/ec jcontinue
                                (set! _initialSize (send _gdGameLayerList jm_size_0))
                                (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                                (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                    (begin
                                    (when (send _gameLayer2 jm_isDestroyed_0)
                                        (begin
                                        (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21179 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                        (jreturn _result)))
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 7 _gameLayer2)
                                    (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 25 _gameLayer)
                                    (set! _result #t)))
                                (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                    (begin
                                    (set! _index (JR.i32 (- _index 1)))))
                                (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                            (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                                (begin
                                (set! _index2 (JR.i32 (- _index2 1)))))
                            (set! _index2 (JR.i32 (+ _index2 1)))) (jloop)))))
                            (set! _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_EnemySize3 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null][_EnemyIndex3 JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_ShipGDGameLayerList _globals))
                    (set! _EnemySize3 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                    (begin
                        (set! _EnemyIndex3 0)
                        (let/ec jbreak (let jloop () (when (&lt; _EnemyIndex3 _EnemySize3)
                            (let/ec jcontinue
                        (set! _gdGameLayerList (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _EnemyIndex3))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21179 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 7 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 25 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop)))))
                            (set! _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))) (jloop)))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_ShipGDGameLayerList JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_sizeG25 JR.null][_EnemyGDGameLayerList25 JR.null][_EnemyGDGameLayer25 JR.null][_Enemy25 JR.null][_indexG25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_21179) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _ShipGDGameLayerList (get-field f_ShipGDGameLayerList _globals))
                        (when (= (send _ShipGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _ShipGDGameLayer (send _ShipGDGameLayerList jm_get_1 0))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
                        (set! _sizeG25 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_size_0))
                        (begin
                            (set! _indexG25 0)
                            (let/ec jbreak (let jloop () (when (&lt; _indexG25 _sizeG25)
                                (let/ec jcontinue
                            (set! _EnemyGDGameLayerList25 (send (get-field f_EnemyGDGameLayerListOfList _globals) jm_get_1 _indexG25))
                            (when (= (send _EnemyGDGameLayerList25 jm_size_0) 0)
                                (begin
                                (jreturn #f)))
                            (set! _EnemyGDGameLayer25 (send _EnemyGDGameLayerList25 jm_get_1 0))
                            (set! _Enemy25 (get-field f_gdObject _EnemyGDGameLayer25))
                            (when (send (send _EnemyGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _EnemyGDGameLayer25 _ShipGDGameLayer)
                                (begin
                                (when (send _EnemyGDGameLayer25 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21179 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! _gameLayerArray 7 _ShipGDGameLayer)
                                (vector-set! _gameLayerArray 25 _EnemyGDGameLayer25)
                                (set! _result #t))))
                                (set! _indexG25 (JR.i32 (+ _indexG25 1))) (jloop))))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 21179)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21179 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21179"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21179 (JR.get-field f_gameGlobals this)) _NODE_21179)
            (set! _NODE_21198 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD0SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_21198 "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,"]
      [janon_m1 (lambda (janonSelf)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_index2 JR.null][_initialSize2 JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_ShipGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BombGDGameLayerList _globals))
                    (set! _index2 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                    (let/ec jbreak (let jloop () (when (&lt; _index2 (send _gdGameLayerList2 jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize2 (send _gdGameLayerList2 jm_size_0))
                        (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index2))
                        (set! _index 0)
                        (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                                (let/ec jcontinue
                            (set! _initialSize (send _gdGameLayerList jm_size_0))
                            (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                            (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                                (begin
                                (when (send _gameLayer2 jm_isDestroyed_0)
                                    (begin
                                    (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21198 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                    (jreturn _result)))
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 7 _gameLayer2)
                                (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 41 _gameLayer)
                                (set! _result #t)))
                            (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                                (begin
                                (set! _index (JR.i32 (- _index 1)))))
                            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                        (when (&gt; _initialSize2 (send _gdGameLayerList2 jm_size_0))
                            (begin
                            (set! _index2 (JR.i32 (- _index2 1)))))
                        (set! _index2 (JR.i32 (+ _index2 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m2 (lambda (janonSelf _index3)
    (let ([_result JR.null][_gdGameLayerList2 JR.null][_gdGameLayerList JR.null][_gameLayer2 JR.null][_index JR.null][_initialSize JR.null][_gameLayer JR.null])
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (set! _result #f)
                    (set! _gdGameLayerList2 (get-field f_ShipGDGameLayerList _globals))
                    (set! _gdGameLayerList (get-field f_BombGDGameLayerList _globals))
                    (set! _gameLayer2 (send _gdGameLayerList2 jm_get_1 _index3))
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (send _gdGameLayerList jm_size_0))
                            (let/ec jcontinue
                        (set! _initialSize (send _gdGameLayerList jm_size_0))
                        (set! _gameLayer (send _gdGameLayerList jm_get_1 _index))
                        (when (send (send _gameLayer2 jm_getCollidableInferface_0) jm_isCollision_2 _gameLayer2 _gameLayer)
                            (begin
                            (when (send _gameLayer2 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21198 " Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 0 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 1 _gameLayer)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 7 _gameLayer2)
                            (vector-set! (get-field f_tempGameLayerArray _gameGlobals) 41 _gameLayer)
                            (set! _result #t)))
                        (when (&gt; _initialSize (send _gdGameLayerList jm_size_0))
                            (begin
                            (set! _index (JR.i32 (- _index 1)))))
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                    (send janonSelf jsuper_jm_processStatsE_0)
                    (jreturn _result))))]
      [janon_m3 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ([_result JR.null][_ShipGDGameLayerList JR.null][_ShipGDGameLayer JR.null][_Ship JR.null][_BombGDGameLayerList JR.null][_BombGDGameLayer25 JR.null][_Bomb25 JR.null])
      (let/ec jreturn
                    (set! _result #f)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_21198) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (set! _ShipGDGameLayerList (get-field f_ShipGDGameLayerList _globals))
                        (when (= (send _ShipGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _ShipGDGameLayer (send _ShipGDGameLayerList jm_get_1 0))
                        (set! _Ship (get-field f_gdObject _ShipGDGameLayer))
                        (set! _BombGDGameLayerList (get-field f_BombGDGameLayerList _globals))
                        (when (= (send _BombGDGameLayerList jm_size_0) 0)
                            (begin
                            (jreturn #f)))
                        (set! _BombGDGameLayer25 (send _BombGDGameLayerList jm_get_1 0))
                        (set! _Bomb25 (get-field f_gdObject _BombGDGameLayer25))
                        (when (send (send _BombGDGameLayer25 jm_getCollidableInferface_0) jm_isCollision_2 _BombGDGameLayer25 _ShipGDGameLayer)
                            (begin
                            (when (send _BombGDGameLayer25 jm_isDestroyed_0)
                                (begin
                                (send (get-field f_logUtil janonSelf) jm_putF_3 (JR.concat _CONDITION_AS_STRING_21198 " GD Collision not allowed is already destroyed") janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                                (jreturn _result)))
                            (vector-set! _gameLayerArray 7 _ShipGDGameLayer)
                            (vector-set! _gameLayerArray 41 _BombGDGameLayer25)
                            (set! _result #t))))
                    (jreturn _result))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processIndex_1 _index3) (janon_m2 janonThis _index3))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m3 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processStatsE_0)
        (define/public (jsuper_jm_processStatsE_0) (super jm_processStatsE_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 21198)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21198 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21198"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21198 (JR.get-field f_gameGlobals this)) _NODE_21198)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationConditionGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationConditionGDNodes% [jclass "GD0SpecialAnimationConditionGDNodes"]))
  (GD0SpecialAnimationConditionGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationConditionGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationConditionGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationConditionGDNodes.jcell_instance (GD0SpecialAnimationConditionGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationConditionGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GDRGameInputProcessor.rkt" (GDRGameInputProcessor.jnew_0 GDRGameInputProcessor.jclassValue GDRGameInputProcessor.jinit_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNode.rkt" (GDNode.jnew_1 GDNode.jclassValue GDNode.jinit_1)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeUtil.rkt" (GDNodeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchScreenFactory.rkt" (TouchScreenFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutCondition name=Title
(define GD1SpecialAnimationConditionGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_stringUtil JR.null])
    (field [f_EMPTY_STRING JR.null])
    (field [f_touchScreenFactory JR.null])
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_groupLayerManagerListener JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdNodes JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD1SpecialAnimationConditionGDNodes.jclassValue) GD1SpecialAnimationConditionGDNodes%)
(JR.registerType "GD1SpecialAnimationConditionGDNodes" GD1SpecialAnimationConditionGDNodes%)

(JR.registerClass! GD1SpecialAnimationConditionGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationConditionGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationConditionGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationConditionGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationConditionGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationConditionGDNodes.jcell_instance)
(define (GD1SpecialAnimationConditionGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationConditionGDNodes.jcell_instance value))

(define (GD1SpecialAnimationConditionGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_EMPTY_STRING this (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)))
    (set-field! f_touchScreenFactory this (TouchScreenFactory.jm_getInstance_0))
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_groupLayerManagerListener this (GroupLayerManagerListener.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdNodes this (JR.send (GDNodeUtil.jm_getInstance_0) jm_getOrCreateInstance_1 1))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_gdObject JR.null][_NODE_22255 JR.null][_NODE_22392 JR.null][_NODE_22429 JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _NODE_22255 (let* (
      [_gameGlobalsFactory (GameGlobalsFactory.jm_getInstance_0)]
      [_CONDITION_AS_STRING_22255 "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (when (get-field f_newCanvas _gameGlobalsFactory)
                        (begin
                        (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_22255 janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                        (jreturn #t)))
                    (jreturn #f))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_22255) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 22255)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22255"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this)) _NODE_22255)
            (set! _NODE_22392 (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD1SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_22392 "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"]
      [_released #t]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22406 _gameGlobals)) jm_process_0)
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (when (eq? (send _motionGestureEvent jm_getMotionGesture_0) (get-field f_RELEASED _touchMotionGestureFactory))
                        (begin
                        (set! _released #t)
                        (jreturn #f)))
                    (when (eq? (send _motionGestureEvent jm_getMotionGesture_0) (get-field f_PRESSED _touchMotionGestureFactory))
                        (begin
                        (set! _released #f)))
                    (when _released
                        (begin
                        (jreturn #f)))
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22406 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (jreturn #t))))]
      [janon_m3 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jm_processReleasedStats_0)
                    (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22406 _gameGlobals)) jm_processReleased_0)
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_22392) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m5 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m6 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m3 janonThis))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m4 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m5 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m6 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 22392)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22392 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22392"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22392 (JR.get-field f_gameGlobals this)) _NODE_22392)
            (set! _NODE_22429 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD1SpecialAnimationGlobals.jm_getInstance_0)]
      [_CONDITION_AS_STRING_22429 "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"]
      [janon_m1 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processStats_0)
                    (send (get-field f_logUtil janonSelf) jm_putF_3 _CONDITION_AS_STRING_22429 janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)))
                    (vector-set! (get-field f_anyKeyProcessorArray _globals) 0 (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [_globals (GD1SpecialAnimationGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_process_2 _allbinaryLayerManager _keyAsInteger)
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22440 _gameGlobals)) jm_process_0))))]
      [janon_m2 (lambda (janonSelf _allbinaryLayerManager _keyAsInteger)
    (let ()
      (let/ec jreturn
                            (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22440 _gameGlobals)) jm_processReleased_0)
                            (send (get-field f_releasedGameInputProcessor janonSelf) jm_processReleased_2 _allbinaryLayerManager _keyAsInteger))))]
      [janon (new (class (GDRGameInputProcessor.jclassValue) (super-new)
        (define/override (jm_process_2 _allbinaryLayerManager _keyAsInteger) (janon_m1 janonThis _allbinaryLayerManager _keyAsInteger))
        (define/override (jm_processReleased_2 _allbinaryLayerManager _keyAsInteger) (janon_m2 janonThis _allbinaryLayerManager _keyAsInteger))) [jclass "GDRGameInputProcessor"])])
    (JR.clinitChain (GDRGameInputProcessor.jclassValue))
    (GDRGameInputProcessor.jinit_0 janon)
    janon))
                    (vector-set! (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22429 _gameGlobals) (GDNode.jnew_1 22429))
                    (jreturn #t))))]
      [janon_m2 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processMotionStats_1 _motionGestureEvent)
                    (jreturn (send janonSelf jm_process_0)))))]
      [janon_m3 (lambda (janonSelf _gameLayerArray)
    (let ()
      (let/ec jreturn
                    (send janonSelf jsuper_jm_processGDStats_1 _gameLayerArray)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                        (send (get-field f_logUtil janonSelf) jm_put_4 (JR.concat (get-field f_EXCEPTION_LABEL (get-field f_commonStrings janonSelf)) _CONDITION_AS_STRING_22429) janonSelf (get-field f_PROCESS (get-field f_commonStrings janonSelf)) _e)))])
                        (jreturn (send janonSelf jm_process_0)))
                    (jreturn #t))))]
      [janon_m4 (lambda (janonSelf _gameLayer _x _y)
    (let ([_gdObject JR.null])
      (let/ec jreturn
                    (set! _gdObject (get-field f_gdObject _gameLayer))
                    (send janonSelf jm_processGDObject_3 _gdObject _x _y))))]
      [janon_m5 (lambda (janonSelf _gdObject _x _y)
    (let ()
      (let/ec jreturn
                    (raise (JR.newException "RuntimeException")))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_process_0) (janon_m1 janonThis))
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m2 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processGD_1 _gameLayerArray) (janon_m3 janonThis _gameLayerArray))
        (define/override (jm_processGDGameLayer_3 _gameLayer _x _y) (janon_m4 janonThis _gameLayer _x _y))
        (define/override (jm_processGDObject_3 _gdObject _x _y) (janon_m5 janonThis _gdObject _x _y))
        (inherit/super jm_processStats_0)
        (define/public (jsuper_jm_processStats_0) (super jm_processStats_0))
        (inherit/super jm_processMotionStats_1)
        (define/public (jsuper_jm_processMotionStats_1 jp1) (super jm_processMotionStats_1 jp1))
        (inherit/super jm_processGDStats_1)
        (define/public (jsuper_jm_processGDStats_1 jp1) (super jm_processGDStats_1 jp1))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon 22429)
    janon))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22429"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this)) _NODE_22429)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationConditionGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationConditionGDNodes% [jclass "GD1SpecialAnimationConditionGDNodes"]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>  (GD1SpecialAnimationConditionGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationConditionGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationConditionGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationConditionGDNodes.jcell_instance (GD1SpecialAnimationConditionGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationConditionGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
