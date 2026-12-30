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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"
  "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessor.rkt" (GameInputProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNode.rkt" (GDNode.jnew_1 GDNode.jclassValue GDNode.jinit_1)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempGameLayerUtil.rkt" (TempGameLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GDGlobalsGDObjectsFactory.rkt" (GDGlobalsGDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0SpecialAnimationTouchImageResources.rkt" (GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GDGlobalSpecialAnimationImageResources.rkt" (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GDGlobalsGDResources.rkt" (GDGlobalsGDResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalEventGDNodes.rkt" (GD0SpecialAnimationExternalEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalLayoutGDNodes.rkt" (GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalActionGDNodes.rkt" (GD0SpecialAnimationExternalActionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalConditionGDNodes.rkt" (GD0SpecialAnimationExternalConditionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalOtherEventGDNodes.rkt" (GD0SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationExternalObjectEventGDNodes.rkt" (GD0SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationActionGDNodes.rkt" (GD0SpecialAnimationActionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationConditionGDNodes.rkt" (GD0SpecialAnimationConditionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationOtherEventGDNodes.rkt" (GD0SpecialAnimationOtherEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationObjectEventGDNodes.rkt" (GD0SpecialAnimationObjectEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD0Game0CreateInstance.rkt" (GD0Game0CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game1CreateInstance.rkt" (GD0Game1CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game2CreateInstance.rkt" (GD0Game2CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game3CreateInstance.rkt" (GD0Game3CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game4CreateInstance.rkt" (GD0Game4CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game5CreateInstance.rkt" (GD0Game5CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game6CreateInstance.rkt" (GD0Game6CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game7CreateInstance.rkt" (GD0Game7CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD0Game8CreateInstance.rkt" (GD0Game8CreateInstance.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutBuilder name=Phase1
(define GD0SpecialAnimationBuilder%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationBuilder")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdGlobalsObjectsFactory JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_createSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD0SpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationTouchImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD0SpecialAnimationTouchImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createGlobalSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GDGlobalSpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createGlobalsSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GDGlobalsGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_build_0)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_tempGameLayerUtil JR.null][_nodeList19171 JR.null][_nodeList20149 JR.null][_nodeList20263 JR.null][_nodeList20359 JR.null][_nodeList20608 JR.null][_nodeList20882 JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (set! _nodeList19171 (BasicArrayListD.jnew_0))
            (set! _nodeList20149 (BasicArrayListD.jnew_0))
            (set! _nodeList20263 (BasicArrayListD.jnew_0))
            (set! _nodeList20359 (BasicArrayListD.jnew_0))
            (set! _nodeList20608 (BasicArrayListD.jnew_0))
            (set! _nodeList20882 (BasicArrayListD.jnew_0))
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this))) jm_process_0)
            (when (JR.null? (vector-ref (JR.get-field f_anyKeyProcessorArray (JR.get-field f_globals this)) 0))
                (begin
                (vector-set! (JR.get-field f_anyKeyProcessorArray (JR.get-field f_globals this)) 0 (GameInputProcessor.jm_getInstance_0))))
            (GameInputProcessorUtil.jm_init_1 (JR.get-field f_inputProcessorArray (JR.get-field f_globals this)))
            (GameInputProcessorUtil.jm_init_1 (JR.get-field f_unmappedInputProcessorArray (JR.get-field f_globals this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "DepartScene - completed newCanvas is now false" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (JR.set-field! f_newCanvas (JR.get-field f_gameGlobalsFactory this) #f)
            (JR.set-field! f_initialized (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)) #t))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this))))))))
(define (GD0SpecialAnimationBuilder.jclassValue) GD0SpecialAnimationBuilder%)
(JR.registerType "GD0SpecialAnimationBuilder" GD0SpecialAnimationBuilder%)

(JR.registerClass! GD0SpecialAnimationBuilder% SpecialAnimation% #f)

(define (GD0SpecialAnimationBuilder.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdGlobalsObjectsFactory this (GDGlobalsGDObjectsFactory.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_logUtil JR.null][_commonStrings JR.null][_externalEventNodes JR.null][_externalLayoutNodes JR.null][_externalActionNodes JR.null][_externalConditionNodes JR.null][_externalOtherEventNodes JR.null][_externalObjectEventNodes JR.null][_actionNodes JR.null][_conditionNodes JR.null][_otherEventNodes JR.null][_objectEventNodes JR.null][_nodeArray JR.null][_size JR.null][_globalImageResources JR.null][_imageResources JR.null][_touchImageResources JR.null][_globalResources JR.null][_resources JR.null])
      (let/ec jreturn
        (void)
        (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.f32 1.0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (JR.get-field f_commonStrings this))) jm_append_1 ":GD0SpecialAnimationBuilder scale: ") jm_appendfloat_1 _scale) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (void)
        (JR.set-field! f_eventListenerInterfaceLastPoint (JR.get-field f_globals this) (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 this))
        (JR.set-field! f_lastPointGDNode (JR.get-field f_globals this) (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                (jreturn #t))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m1 janonThis _motionGestureEvent _lastMotionGestureInput))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon (JR.i32 (- 14489)))
    janon))
        (JR.set-field! f_mouseButtonGDNode_19564 (JR.get-field f_globals this) (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                (jreturn (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19564 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))))]
      [janon_m2 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (jreturn (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_19564 _gameGlobals)) jm_processReleased_0)))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m1 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m2 janonThis))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon (JR.i32 (- 19564)))
    janon))
        (set! _externalEventNodes JR.null)
        (set! _externalLayoutNodes JR.null)
        (set! _externalActionNodes JR.null)
        (set! _externalConditionNodes JR.null)
        (set! _externalOtherEventNodes JR.null)
        (set! _externalObjectEventNodes JR.null)
        (set! _actionNodes JR.null)
        (set! _conditionNodes JR.null)
        (set! _otherEventNodes JR.null)
        (set! _objectEventNodes JR.null)
        (set! _nodeArray (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)))
        (set! _size (JR.length _nodeArray))
        (set! _globalImageResources (JR.send this jm_createGlobalSpecialAnimationImageResources_0))
        (set! _imageResources (JR.send this jm_createSpecialAnimationImageResources_0))
        (set! _touchImageResources (JR.send this jm_createSpecialAnimationTouchImageResources_0))
        (set! _globalResources (JR.send this jm_createGlobalsSpecialAnimationGDResources_0))
        (set! _resources (JR.send this jm_createSpecialAnimationGDResources_0))
        (set! _externalEventNodes (GD0SpecialAnimationExternalEventGDNodes.jm_getInstance_0))
        (set! _externalLayoutNodes (GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0))
        (set! _externalActionNodes (GD0SpecialAnimationExternalActionGDNodes.jm_getInstance_0))
        (set! _externalConditionNodes (GD0SpecialAnimationExternalConditionGDNodes.jm_getInstance_0))
        (set! _externalOtherEventNodes (GD0SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0))
        (set! _externalObjectEventNodes (GD0SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0))
        (set! _actionNodes (GD0SpecialAnimationActionGDNodes.jm_getInstance_0))
        (set! _conditionNodes (GD0SpecialAnimationConditionGDNodes.jm_getInstance_0))
        (set! _otherEventNodes (GD0SpecialAnimationOtherEventGDNodes.jm_getInstance_0))
        (set! _objectEventNodes (GD0SpecialAnimationObjectEventGDNodes.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (GD0Game0CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game1CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game2CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game3CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game4CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game5CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game6CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game7CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD0Game8CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources))
        (JR.send this jm_build_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD0SpecialAnimationBuilder.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationBuilder% [jclass "GD0SpecialAnimationBuilder"]))
  (GD0SpecialAnimationBuilder.jinit_0 this)
  this)

(define GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%
  (class GDMotionGestureEventListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener")
    (field [f_gameGlobalsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_jlocalOuter JR.null])
    (define/override (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    (set! _logUtil (LogUtil.jm_getInstance_0))
                    (set! _commonStrings (CommonStrings.jm_getInstance_0))
                    (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_PROCESS _commonStrings) _e)))])
                    (when (not (JR.get-field f_initialized this))
                        (begin
                        (jreturn (void))))
                    (JR.set-field! f_point (JR.get-field f_gameGlobalsFactory this) (JR.send _motionGestureEvent jm_getCurrentPoint_0))
                    (JR.send (vector-ref (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_inUseMotionEventListIndex (JR.get-field f_globals this))) jm_add_1 _motionGestureEvent)))))
    (define/override (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
                (JR.send (vector-ref (JR.get-field f_scrollingMotionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this))) jm_add_1 _motionGestureEvent))))))
(define (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jclassValue) GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%)
(JR.registerType "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%)

(JR.registerClass! GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener% GDMotionGestureEventListener% #f)

(define (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
  (GDMotionGestureEventListener.jinit_0 this)
            (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
            (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
  (void))
(define (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 jlocalOuter)
  (JR.clinitChain GDMotionGestureEventListener%)
  (define this (new GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener% [jclass "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener"]))
  (set-field! f_jlocalOuter this jlocalOuter)
  (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
  this)




</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"
  "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessorUtil.rkt" (GameInputProcessorUtil.jm_init_1)])
(lazy-require ["../../../../org/allbinary/game/input/GameInputProcessor.rkt" (GameInputProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNode.rkt" (GDNode.jnew_1 GDNode.jclassValue GDNode.jinit_1)])
(lazy-require ["../../../../org/allbinary/game/layer/special/TempGameLayerUtil.rkt" (TempGameLayerUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GDGlobalsGDObjectsFactory.rkt" (GDGlobalsGDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD1SpecialAnimationTouchImageResources.rkt" (GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GDGlobalSpecialAnimationImageResources.rkt" (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GDGlobalsGDResources.rkt" (GDGlobalsGDResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalEventGDNodes.rkt" (GD1SpecialAnimationExternalEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalLayoutGDNodes.rkt" (GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalActionGDNodes.rkt" (GD1SpecialAnimationExternalActionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalConditionGDNodes.rkt" (GD1SpecialAnimationExternalConditionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalOtherEventGDNodes.rkt" (GD1SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationExternalObjectEventGDNodes.rkt" (GD1SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationActionGDNodes.rkt" (GD1SpecialAnimationActionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationConditionGDNodes.rkt" (GD1SpecialAnimationConditionGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationOtherEventGDNodes.rkt" (GD1SpecialAnimationOtherEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationObjectEventGDNodes.rkt" (GD1SpecialAnimationObjectEventGDNodes.jm_getInstance_0)])
(lazy-require ["./GD1Game0CreateInstance.rkt" (GD1Game0CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD1Game1CreateInstance.rkt" (GD1Game1CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD1Game2CreateInstance.rkt" (GD1Game2CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD1Game3CreateInstance.rkt" (GD1Game3CreateInstance.jm_getInstance_0)])
(lazy-require ["./GD1Game4CreateInstance.rkt" (GD1Game4CreateInstance.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutBuilder name=Title
(define GD1SpecialAnimationBuilder%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationBuilder")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdGlobalsObjectsFactory JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_createSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD1SpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationTouchImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD1SpecialAnimationTouchImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createGlobalSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GDGlobalSpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createGlobalsSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GDGlobalsGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_build_0)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_tempGameLayerUtil JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22250 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this))) jm_process_0)
            (when (JR.null? (vector-ref (JR.get-field f_anyKeyProcessorArray (JR.get-field f_globals this)) 0))
                (begin
                (vector-set! (JR.get-field f_anyKeyProcessorArray (JR.get-field f_globals this)) 0 (GameInputProcessor.jm_getInstance_0))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            (GameInputProcessorUtil.jm_init_1 (JR.get-field f_inputProcessorArray (JR.get-field f_globals this)))
            (GameInputProcessorUtil.jm_init_1 (JR.get-field f_unmappedInputProcessorArray (JR.get-field f_globals this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "DepartScene - completed newCanvas is now false" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (JR.set-field! f_newCanvas (JR.get-field f_gameGlobalsFactory this) #f)
            (JR.set-field! f_initialized (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)) #t))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this))))))))
(define (GD1SpecialAnimationBuilder.jclassValue) GD1SpecialAnimationBuilder%)
(JR.registerType "GD1SpecialAnimationBuilder" GD1SpecialAnimationBuilder%)

(JR.registerClass! GD1SpecialAnimationBuilder% SpecialAnimation% #f)

(define (GD1SpecialAnimationBuilder.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdGlobalsObjectsFactory this (GDGlobalsGDObjectsFactory.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_logUtil JR.null][_commonStrings JR.null][_externalEventNodes JR.null][_externalLayoutNodes JR.null][_externalActionNodes JR.null][_externalConditionNodes JR.null][_externalOtherEventNodes JR.null][_externalObjectEventNodes JR.null][_actionNodes JR.null][_conditionNodes JR.null][_otherEventNodes JR.null][_objectEventNodes JR.null][_nodeArray JR.null][_size JR.null][_globalImageResources JR.null][_imageResources JR.null][_touchImageResources JR.null][_globalResources JR.null][_resources JR.null])
      (let/ec jreturn
        (void)
        (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START (JR.get-field f_commonStrings this))) jm_append_1 ":GD1SpecialAnimationBuilder scale: ") jm_appendfloat_1 _scale) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (void)
        (JR.set-field! f_eventListenerInterfaceLastPoint (JR.get-field f_globals this) (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 this))
        (JR.set-field! f_lastPointGDNode (JR.get-field f_globals this) (let* (
      [_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0)]
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                (jreturn #t))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m1 janonThis _motionGestureEvent _lastMotionGestureInput))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon (JR.i32 (- 21310)))
    janon))
        (JR.set-field! f_mouseButtonGDNode_22392 (JR.get-field f_globals this) (let* (
      [_gdUtil (GDUtil.jm_getInstance_0)]
      [_gameGlobals (GDGameGlobals.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
                (jreturn (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22392 _gameGlobals)) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))))]
      [janon_m2 (lambda (janonSelf)
    (let ()
      (let/ec jreturn
                (jreturn (send (vector-ref (get-field f_nodeArray _gameGlobals) (get-field f_NODE_22392 _gameGlobals)) jm_processReleased_0)))))]
      [janon (new (class (GDNode.jclassValue) (super-new)
        (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput) (janon_m1 janonThis _motionGestureEvent _lastMotionGestureInput))
        (define/override (jm_processReleased_0) (janon_m2 janonThis))) [jclass "GDNode"])])
    (JR.clinitChain (GDNode.jclassValue))
    (GDNode.jinit_1 janon (JR.i32 (- 22392)))
    janon))
        (set! _externalEventNodes JR.null)
        (set! _externalLayoutNodes JR.null)
        (set! _externalActionNodes JR.null)
        (set! _externalConditionNodes JR.null)
        (set! _externalOtherEventNodes JR.null)
        (set! _externalObjectEventNodes JR.null)
        (set! _actionNodes JR.null)
        (set! _conditionNodes JR.null)
        (set! _otherEventNodes JR.null)
        (set! _objectEventNodes JR.null)
        (set! _nodeArray (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)))
        (set! _size (JR.length _nodeArray))
        (set! _globalImageResources (JR.send this jm_createGlobalSpecialAnimationImageResources_0))
        (set! _imageResources (JR.send this jm_createSpecialAnimationImageResources_0))
        (set! _touchImageResources (JR.send this jm_createSpecialAnimationTouchImageResources_0))
        (set! _globalResources (JR.send this jm_createGlobalsSpecialAnimationGDResources_0))
        (set! _resources (JR.send this jm_createSpecialAnimationGDResources_0))
        (set! _externalEventNodes (GD1SpecialAnimationExternalEventGDNodes.jm_getInstance_0))
        (set! _externalLayoutNodes (GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0))
        (set! _externalActionNodes (GD1SpecialAnimationExternalActionGDNodes.jm_getInstance_0))
        (set! _externalConditionNodes (GD1SpecialAnimationExternalConditionGDNodes.jm_getInstance_0))
        (set! _externalOtherEventNodes (GD1SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0))
        (set! _externalObjectEventNodes (GD1SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0))
        (set! _actionNodes (GD1SpecialAnimationActionGDNodes.jm_getInstance_0))
        (set! _conditionNodes (GD1SpecialAnimationConditionGDNodes.jm_getInstance_0))
        (set! _otherEventNodes (GD1SpecialAnimationOtherEventGDNodes.jm_getInstance_0))
        (set! _objectEventNodes (GD1SpecialAnimationObjectEventGDNodes.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (GD1Game0CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD1Game1CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD1Game2CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD1Game3CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (GD1Game4CreateInstance.jm_getInstance_0) jm_init_2 _imageResources _resources))
        (JR.send this jm_build_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD1SpecialAnimationBuilder.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationBuilder% [jclass "GD1SpecialAnimationBuilder"]))
  (GD1SpecialAnimationBuilder.jinit_0 this)
  this)

(define GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%
  (class GDMotionGestureEventListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener")
    (field [f_gameGlobalsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_jlocalOuter JR.null])
    (define/override (jm_onMotionGestureEvent_1 _motionGestureEvent)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (set! _logUtil (LogUtil.jm_getInstance_0))
                    (set! _commonStrings (CommonStrings.jm_getInstance_0))
                    (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_PROCESS _commonStrings) _e)))])
                    (when (not (JR.get-field f_initialized this))
                        (begin
                        (jreturn (void))))
                    (JR.set-field! f_point (JR.get-field f_gameGlobalsFactory this) (JR.send _motionGestureEvent jm_getCurrentPoint_0))
                    (JR.send (vector-ref (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_inUseMotionEventListIndex (JR.get-field f_globals this))) jm_add_1 _motionGestureEvent)))))
    (define/override (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn
                (JR.send (vector-ref (JR.get-field f_scrollingMotionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this))) jm_add_1 _motionGestureEvent))))))
(define (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jclassValue) GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%)
(JR.registerType "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener%)

(JR.registerClass! GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener% GDMotionGestureEventListener% #f)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>
(define (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
  (GDMotionGestureEventListener.jinit_0 this)
            (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
            (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
  (void))
(define (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 jlocalOuter)
  (JR.clinitChain GDMotionGestureEventListener%)
  (define this (new GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener% [jclass "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener"]))
  (set-field! f_jlocalOuter this jlocalOuter)
  (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
  this)




</xsl:text>
</xsl:template>
</xsl:stylesheet>
