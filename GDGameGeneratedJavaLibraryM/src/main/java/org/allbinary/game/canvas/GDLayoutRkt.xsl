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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;layoutName=Phase1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDSpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/form/GDFormInputProcessor.rkt" (GDFormInputProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeUtil.rkt" (GDNodeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.rkt" (MovedMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.rkt" (ScrolledMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GDGlobalsSpecialAnimation.rkt" (GDGlobalsSpecialAnimation.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0SpecialAnimationBuilder.rkt" (GD0SpecialAnimationBuilder.jnew_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))

;Layout name=Phase1
(define GD0SpecialAnimation%
  (class GDSpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimation")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_stringBuilder JR.null])
    (field [f_gdNodes JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdGlobalsSpecialAnimation JR.null])
    (field [f_globals JR.null])
    (field [f_builder JR.null])
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_clear #f])
    (define/public (jm_processMotionEvents_0)
    (let ([_motionEventList JR.null][_motionEventSize JR.null][_motionGestureEvent JR.null][_motionGestureInput JR.null][_pressedAlready JR.null][_index JR.null][_scrollingMotionEventList JR.null])
      (let/ec jreturn
        (set! _motionEventList (vector-ref (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this))))
        (set! _motionEventSize (JR.send _motionEventList jm_size_0))
        (set! _motionGestureEvent JR.null)
        (set! _motionGestureInput JR.null)
        (set! _pressedAlready #f)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (set! _motionGestureEvent (JR.send _motionEventList jm_get_1 _index))
            (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)
                (set! _pressedAlready #t))
                (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (when _pressedAlready
                    (begin
                    (set! _motionEventSize _index)
                    (jbreak (void))))
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput))))
            (JR.send (JR.get-field f_lastPointGDNode (JR.get-field f_globals this)) jm_processMotion_2 _motionGestureEvent (JR.get-field f_lastMotionGestureInput (JR.get-field f_globals this)))
            (JR.send (JR.get-field f_mouseButtonGDNode_19564 (JR.get-field f_globals this)) jm_processMotion_2 _motionGestureEvent (JR.get-field f_lastMotionGestureInput (JR.get-field f_globals this)))
            (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.send (JR.get-field f_mouseButtonGDNode_19564 (JR.get-field f_globals this)) jm_processReleased_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (JR.send _motionEventList jm_removeAt_1 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _scrollingMotionEventList (vector-ref (JR.get-field f_scrollingMotionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this))))
        (set! _motionEventSize (JR.send _scrollingMotionEventList jm_size_0))
        (set! _pressedAlready #f)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (set! _motionGestureEvent (JR.send _scrollingMotionEventList jm_get_1 _index))
            (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)
                (set! _pressedAlready #t))
                (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (when _pressedAlready
                    (begin
                    (set! _motionEventSize _index)
                    (jbreak (void))))
                (JR.set-field! f_lastScrollingMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (JR.send _scrollingMotionEventList jm_removeAt_1 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_process_0)
    (let ([_size JR.null][_gameLayer JR.null][_index JR.null][_removeList JR.null][_gdGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)) jm_loop_0)
            (if (= (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this)) 0)
                (begin
                (JR.set-field! f_processingMotionEventListIndex (JR.get-field f_globals this) 1)
                (JR.set-field! f_inUseMotionEventListIndex (JR.get-field f_globals this) 0))
                (begin
                (JR.set-field! f_processingMotionEventListIndex (JR.get-field f_globals this) 0)
                (JR.set-field! f_inUseMotionEventListIndex (JR.get-field f_globals this) 1)))
            (if (= (JR.get-field f_processingScrollingMotionEventListIndex (JR.get-field f_globals this)) 0)
                (begin
                (JR.set-field! f_processingScrollingMotionEventListIndex (JR.get-field f_globals this) 1)
                (JR.set-field! f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this) 0))
                (begin
                (JR.set-field! f_processingScrollingMotionEventListIndex (JR.get-field f_globals this) 0)
                (JR.set-field! f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this) 1)))
            (JR.send this jm_processMotionEvents_0)
            (JR.send (JR.get-field f_gdNodes this) jm_process_0)
            (JR.send (JR.get-field f_gdGlobalsSpecialAnimation this) jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18188 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18241 (JR.get-field f_gameGlobals this))) jm_process_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18301 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18375 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19236 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19296 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19356 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19416 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19476 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19559 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19883 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19906 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19968 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20030 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20121 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20144 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20258 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20354 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20432 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20497 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20520 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20603 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20699 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20722 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20805 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20877 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20991 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21014 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21072 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21095 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21172 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21241 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21267 (JR.get-field f_gameGlobals this))) jm_process_0)
            (set! _size 0)
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _removeList (BasicArrayListD.jnew_0))
                (set! _size (JR.send (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (when (JR.send (JR.get-field f_destroyOutsideBehavior (JR.get-field f_globals this)) jm_process_3 (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) _index (JR.get-field f_graphics (JR.get-field f_globals this)))
                        (begin
                        (JR.send _removeList jm_add_1 (JR.send (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (set! _gdGameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _removeList jm_size_0))
                        (let/ec jcontinue
                    (set! _gdGameLayer (JR.send _removeList jm_get_1 _index))
                    (JR.send _gdGameLayer jm_setDestroyed_1 #t))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (set! _size (JR.send (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _removeList (BasicArrayListD.jnew_0))
                (set! _size (JR.send (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (when (JR.send (JR.get-field f_destroyOutsideBehavior (JR.get-field f_globals this)) jm_process_3 (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) _index (JR.get-field f_graphics (JR.get-field f_globals this)))
                        (begin
                        (JR.send _removeList jm_add_1 (JR.send (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (set! _gdGameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _removeList jm_size_0))
                        (let/ec jcontinue
                    (set! _gdGameLayer (JR.send _removeList jm_get_1 _index))
                    (JR.send _gdGameLayer jm_setDestroyed_1 #t))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (set! _size (JR.send (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.set-field! f_lastStartTime (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)) (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_basicColorUtil JR.null])
      (let/ec jreturn
        (set! _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (JR.send _basicColorUtil jm_setBasicColorP3_3 _graphics (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
        (JR.send this jm_textObjectText5_2 _x _y)
        (JR.send this jm_textObjectText6_2 _x _y)
        (JR.send this jm_textObjectText7_2 _x _y)
        (JR.send this jm_textObjectText8_2 _x _y))))
    (define/public (jm_textObjectText5_2 _x _y)
    (let ([_CountSize JR.null][_CountGDGameLayer JR.null][_CountGDobject JR.null][_CountX JR.null][_CountY JR.null][_CountRectangle JR.null])
      (let/ec jreturn
        (set! _CountSize (JR.send (JR.get-field f_CountRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _CountSize 0))
            (begin
            (set! _CountGDGameLayer (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _CountGDobject (JR.get-field f_gdObject _CountGDGameLayer))
            (set! _CountX (JR.i32 (+ _x (JR.get-field f_xP _CountGDobject))))
            (set! _CountY (JR.i32 (+ _y (JR.get-field f_yP _CountGDobject))))
            (set! _CountRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _CountX _CountY) (JR.send _CountGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _CountGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_CountRectangleList (JR.get-field f_globals this)) jm_add_1 _CountRectangle))))))
    (define/public (jm_textObjectText6_2 _x _y)
    (let ([_ScoreNUMSize JR.null][_ScoreNUMGDGameLayer JR.null][_ScoreNUMGDobject JR.null][_ScoreNUMX JR.null][_ScoreNUMY JR.null][_ScoreNUMRectangle JR.null])
      (let/ec jreturn
        (set! _ScoreNUMSize (JR.send (JR.get-field f_ScoreNUMRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _ScoreNUMSize 0))
            (begin
            (set! _ScoreNUMGDGameLayer (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _ScoreNUMGDobject (JR.get-field f_gdObject _ScoreNUMGDGameLayer))
            (set! _ScoreNUMX (JR.i32 (+ _x (JR.get-field f_xP _ScoreNUMGDobject))))
            (set! _ScoreNUMY (JR.i32 (+ _y (JR.get-field f_yP _ScoreNUMGDobject))))
            (set! _ScoreNUMRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _ScoreNUMX _ScoreNUMY) (JR.send _ScoreNUMGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _ScoreNUMGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_ScoreNUMRectangleList (JR.get-field f_globals this)) jm_add_1 _ScoreNUMRectangle))))))
    (define/public (jm_textObjectText7_2 _x _y)
    (let ([_ScoreTEXTSize JR.null][_ScoreTEXTGDGameLayer JR.null][_ScoreTEXTGDobject JR.null][_ScoreTEXTX JR.null][_ScoreTEXTY JR.null][_ScoreTEXTRectangle JR.null])
      (let/ec jreturn
        (set! _ScoreTEXTSize (JR.send (JR.get-field f_ScoreTEXTRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _ScoreTEXTSize 0))
            (begin
            (set! _ScoreTEXTGDGameLayer (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _ScoreTEXTGDobject (JR.get-field f_gdObject _ScoreTEXTGDGameLayer))
            (set! _ScoreTEXTX (JR.i32 (+ _x (JR.get-field f_xP _ScoreTEXTGDobject))))
            (set! _ScoreTEXTY (JR.i32 (+ _y (JR.get-field f_yP _ScoreTEXTGDobject))))
            (set! _ScoreTEXTRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _ScoreTEXTX _ScoreTEXTY) (JR.send _ScoreTEXTGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _ScoreTEXTGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_ScoreTEXTRectangleList (JR.get-field f_globals this)) jm_add_1 _ScoreTEXTRectangle))))))
    (define/public (jm_textObjectText8_2 _x _y)
    (let ([_BombTextNUMSize JR.null][_BombTextNUMGDGameLayer JR.null][_BombTextNUMGDobject JR.null][_BombTextNUMX JR.null][_BombTextNUMY JR.null][_BombTextNUMRectangle JR.null])
      (let/ec jreturn
        (set! _BombTextNUMSize (JR.send (JR.get-field f_BombTextNUMRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _BombTextNUMSize 0))
            (begin
            (set! _BombTextNUMGDGameLayer (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _BombTextNUMGDobject (JR.get-field f_gdObject _BombTextNUMGDGameLayer))
            (set! _BombTextNUMX (JR.i32 (+ _x (JR.get-field f_xP _BombTextNUMGDobject))))
            (set! _BombTextNUMY (JR.i32 (+ _y (JR.get-field f_yP _BombTextNUMGDobject))))
            (set! _BombTextNUMRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _BombTextNUMX _BombTextNUMY) (JR.send _BombTextNUMGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _BombTextNUMGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_BombTextNUMRectangleList (JR.get-field f_globals this)) jm_add_1 _BombTextNUMRectangle))))))
    (define/override (jm_open_0)
    (let ()
      (let/ec jreturn
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (MovedMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (ScrolledMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_open_0))))
    (define/override (jm_close_0)
    (let ([_motionEventListOfList JR.null][_size JR.null][_motionEventList JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_close_0)
        (JR.send (MovedMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (ScrolledMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (set! _motionEventListOfList (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)))
        (set! _size (JR.length _motionEventListOfList))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _motionEventList (vector-ref _motionEventListOfList _index))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            (JR.send _motionEventList jm_clear_0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) (JR.get-field f_NO_MOTION (JR.get-field f_touchMotionGestureFactory this))))))
    (define/public (jm_reinitInstances_0)
    (let ([_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_size JR.null][_gameLayer JR.null][_index JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_clear this))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_globals this) jm_reset_0)
        (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
        (set! _size 0)
        (set! _gameLayer JR.null)
        (set! _size (JR.send (JR.get-field f_ShipGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_ShipGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_ShipGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_LeftGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_LeftGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_LeftGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_RightGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_RightGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_RightGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_FireGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_FireGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_FireGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_ScoreTEXTGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_ScoreTEXTGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_ScoreTEXTGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_ScoreNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_ScoreNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_ScoreNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_CountGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_CountGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_CountGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_BombTextNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_BombTextNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_BombTextNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (JR.send (JR.get-field f_builder this) jm_build_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "This layout should not be the highscore layout" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.set-field! f_highscoreSubmissionComplete (JR.get-field f_globals this) #f)
        (JR.set-field! f_clear this #f))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clear this #t)
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_reset_0)
        (JR.send (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Invader1CacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Invader2CacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Invader3CacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ShipCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BackgroundCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BulletCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_LeftCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_RightCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_FireCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreTEXTRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreTEXTCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreNUMRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_ScoreNUMCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_UFOCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BombCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_CountRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_CountCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BombTextNUMRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BombTextNUMCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BaseCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_gdNodes this) jm_clear_0))))
    (define/override (jm_getGlobals_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_globals this)))))))
(define (GD0SpecialAnimation.jclassValue) GD0SpecialAnimation%)
(JR.registerType "GD0SpecialAnimation" GD0SpecialAnimation%)

(JR.registerClass! GD0SpecialAnimation% GDSpecialAnimation% #f)

(define GD0SpecialAnimation.jcell_instance 'jnone)
(define (GD0SpecialAnimation.jstatic_instance)
  (JR.clinitChain GDSpecialAnimation%)
  (when (eq? GD0SpecialAnimation.jcell_instance 'jnone) (set! GD0SpecialAnimation.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimation.jcell_instance)
(define (GD0SpecialAnimation.jsetstatic_instance value)
  (JR.clinitChain GDSpecialAnimation%) (set! GD0SpecialAnimation.jcell_instance value))

(define (GD0SpecialAnimation.jinit_0 this)
  (GDSpecialAnimation.jinit_0 this)
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_stringBuilder this (StringMaker.jnew_0))
    (set-field! f_gdNodes this (JR.send (GDNodeUtil.jm_getInstance_0) jm_getOrCreateInstance_1 0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdGlobalsSpecialAnimation this (GDGlobalsSpecialAnimation.jm_getInstance_0))
    
    
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    (set-field! f_clear this #f)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.f32 1.0))
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_reset_0)
        (JR.set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstanceOrCreate_0))
        (GD0GDObjectsFactory.jm_getInstanceOrCreate_0)
        (JR.set-field! f_builder this (GD0SpecialAnimationBuilder.jnew_0))
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_log_2 (JR.get-field f_stringBuilder this) this)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD0SpecialAnimation.jnew_0)
  (JR.clinitChain GDSpecialAnimation%)
  (define this (new GD0SpecialAnimation% [jclass "GD0SpecialAnimation"]))
  (GD0SpecialAnimation.jinit_0 this)
  this)

(define (GD0SpecialAnimation.jm_getInstance_2 _abCanvas _allBinaryGameLayerManager)
  (JR.clinitChain GDSpecialAnimation%)
    (let ([_abToGBUtil JR.null][_myInstance JR.null])
      (let/ec jreturn
        (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (JR.set-field! f_abCanvas _abToGBUtil _abCanvas)
        (JR.set-field! f_allBinaryGameLayerManager _abToGBUtil _allBinaryGameLayerManager)
        (if (eq? (GD0SpecialAnimation.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimation.jcell_instance (GD0SpecialAnimation.jnew_0)))
            (begin
            (set! _myInstance (GD0SpecialAnimation.jstatic_instance))
            (JR.send _myInstance jm_reinitInstances_0)))
        (jreturn (GD0SpecialAnimation.jstatic_instance)))))

(define (GD0SpecialAnimation.jm_getInstance_0)
  (JR.clinitChain GDSpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD0SpecialAnimation.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#lang racket/base
;;layoutName=Title
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDSpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/form/GDFormInputProcessor.rkt" (GDFormInputProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeUtil.rkt" (GDNodeUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorSetUtil.rkt" (BasicColorSetUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.rkt" (BasicMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.rkt" (MovedMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.rkt" (ScrolledMotionGesturesHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GDGlobalsSpecialAnimation.rkt" (GDGlobalsSpecialAnimation.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD1SpecialAnimationBuilder.rkt" (GD1SpecialAnimationBuilder.jnew_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))

;Layout name=Title
(define GD1SpecialAnimation%
  (class GDSpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimation")
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_gameTickTimeDelayHelper JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_stringBuilder JR.null])
    (field [f_gdNodes JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdGlobalsSpecialAnimation JR.null])
    (field [f_globals JR.null])
    (field [f_builder JR.null])
    (field [f_touchMotionGestureFactory JR.null])
    (field [f_clear #f])
    (define/public (jm_processMotionEvents_0)
    (let ([_motionEventList JR.null][_motionEventSize JR.null][_motionGestureEvent JR.null][_motionGestureInput JR.null][_pressedAlready JR.null][_index JR.null][_scrollingMotionEventList JR.null])
      (let/ec jreturn
        (set! _motionEventList (vector-ref (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this))))
        (set! _motionEventSize (JR.send _motionEventList jm_size_0))
        (set! _motionGestureEvent JR.null)
        (set! _motionGestureInput JR.null)
        (set! _pressedAlready #f)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (set! _motionGestureEvent (JR.send _motionEventList jm_get_1 _index))
            (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)
                (set! _pressedAlready #t))
                (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (when _pressedAlready
                    (begin
                    (set! _motionEventSize _index)
                    (jbreak (void))))
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput))))
            (JR.send (JR.get-field f_lastPointGDNode (JR.get-field f_globals this)) jm_processMotion_2 _motionGestureEvent (JR.get-field f_lastMotionGestureInput (JR.get-field f_globals this)))
            (JR.send (JR.get-field f_mouseButtonGDNode_22392 (JR.get-field f_globals this)) jm_processMotion_2 _motionGestureEvent (JR.get-field f_lastMotionGestureInput (JR.get-field f_globals this)))
            (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.send (JR.get-field f_mouseButtonGDNode_22392 (JR.get-field f_globals this)) jm_processReleased_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (JR.send _motionEventList jm_removeAt_1 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _scrollingMotionEventList (vector-ref (JR.get-field f_scrollingMotionEventListOfList (JR.get-field f_globals this)) (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this))))
        (set! _motionEventSize (JR.send _scrollingMotionEventList jm_size_0))
        (set! _pressedAlready #f)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (set! _motionGestureEvent (JR.send _scrollingMotionEventList jm_get_1 _index))
            (set! _motionGestureInput (JR.send _motionGestureEvent jm_getMotionGesture_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)
                (set! _pressedAlready #t))
                (when (eq? _motionGestureInput (JR.get-field f_RELEASED (JR.get-field f_touchMotionGestureFactory this)))
                (begin
                (when _pressedAlready
                    (begin
                    (set! _motionEventSize _index)
                    (jbreak (void))))
                (JR.set-field! f_lastScrollingMotionGestureInput (JR.get-field f_globals this) _motionGestureInput)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _motionEventSize)
                (let/ec jcontinue
            (JR.send _scrollingMotionEventList jm_removeAt_1 0))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_process_0)
    (let ([_size JR.null][_gameLayer JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)) jm_loop_0)
            (if (= (JR.get-field f_processingMotionEventListIndex (JR.get-field f_globals this)) 0)
                (begin
                (JR.set-field! f_processingMotionEventListIndex (JR.get-field f_globals this) 1)
                (JR.set-field! f_inUseMotionEventListIndex (JR.get-field f_globals this) 0))
                (begin
                (JR.set-field! f_processingMotionEventListIndex (JR.get-field f_globals this) 0)
                (JR.set-field! f_inUseMotionEventListIndex (JR.get-field f_globals this) 1)))
            (if (= (JR.get-field f_processingScrollingMotionEventListIndex (JR.get-field f_globals this)) 0)
                (begin
                (JR.set-field! f_processingScrollingMotionEventListIndex (JR.get-field f_globals this) 1)
                (JR.set-field! f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this) 0))
                (begin
                (JR.set-field! f_processingScrollingMotionEventListIndex (JR.get-field f_globals this) 0)
                (JR.set-field! f_inUseScrollingMotionEventListIndex (JR.get-field f_globals this) 1)))
            (JR.send this jm_processMotionEvents_0)
            (JR.send (JR.get-field f_gdNodes this) jm_process_0)
            (JR.send (JR.get-field f_gdGlobalsSpecialAnimation this) jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22250 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22387 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22424 (JR.get-field f_gameGlobals this))) jm_process_0)
            (set! _size 0)
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (when (not (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this))))
                (begin
                (set! _size (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _gameLayer JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (&lt; _index _size)
                        (let/ec jcontinue
                    (set! _gameLayer (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
                    (JR.send _gameLayer jm_process_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                    (JR.send _gameLayer jm_animate_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.set-field! f_lastStartTime (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this)) (JR.get-field f_startTime (JR.get-field f_gameTickTimeDelayHelper this)))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_basicColorUtil JR.null])
      (let/ec jreturn
        (set! _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (JR.send _basicColorUtil jm_setBasicColorP3_3 _graphics (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (JR.valueCall (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
        (JR.send this jm_textObjectText1_2 _x _y)
        (JR.send this jm_textObjectText2_2 _x _y)
        (JR.send this jm_textObjectText4_2 _x _y)
        (JR.send this jm_textObjectText5_2 _x _y))))
    (define/public (jm_textObjectText1_2 _x _y)
    (let ([_TitleSize JR.null][_TitleGDGameLayer JR.null][_TitleGDobject JR.null][_TitleX JR.null][_TitleY JR.null][_TitleRectangle JR.null])
      (let/ec jreturn
        (set! _TitleSize (JR.send (JR.get-field f_TitleRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _TitleSize 0))
            (begin
            (set! _TitleGDGameLayer (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _TitleGDobject (JR.get-field f_gdObject _TitleGDGameLayer))
            (set! _TitleX (JR.i32 (+ _x (JR.get-field f_xP _TitleGDobject))))
            (set! _TitleY (JR.i32 (+ _y (JR.get-field f_yP _TitleGDobject))))
            (set! _TitleRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _TitleX _TitleY) (JR.send _TitleGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _TitleGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_TitleRectangleList (JR.get-field f_globals this)) jm_add_1 _TitleRectangle))))))
    (define/public (jm_textObjectText2_2 _x _y)
    (let ([_Instruction2Size JR.null][_Instruction2GDGameLayer JR.null][_Instruction2GDobject JR.null][_Instruction2X JR.null][_Instruction2Y JR.null][_Instruction2Rectangle JR.null])
      (let/ec jreturn
        (set! _Instruction2Size (JR.send (JR.get-field f_Instruction2RectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _Instruction2Size 0))
            (begin
            (set! _Instruction2GDGameLayer (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _Instruction2GDobject (JR.get-field f_gdObject _Instruction2GDGameLayer))
            (set! _Instruction2X (JR.i32 (+ _x (JR.get-field f_xP _Instruction2GDobject))))
            (set! _Instruction2Y (JR.i32 (+ _y (JR.get-field f_yP _Instruction2GDobject))))
            (set! _Instruction2Rectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _Instruction2X _Instruction2Y) (JR.send _Instruction2GDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _Instruction2GDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_Instruction2RectangleList (JR.get-field f_globals this)) jm_add_1 _Instruction2Rectangle))))))
    (define/public (jm_textObjectText4_2 _x _y)
    (let ([_Instruction1Size JR.null][_Instruction1GDGameLayer JR.null][_Instruction1GDobject JR.null][_Instruction1X JR.null][_Instruction1Y JR.null][_Instruction1Rectangle JR.null])
      (let/ec jreturn
        (set! _Instruction1Size (JR.send (JR.get-field f_Instruction1RectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _Instruction1Size 0))
            (begin
            (set! _Instruction1GDGameLayer (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _Instruction1GDobject (JR.get-field f_gdObject _Instruction1GDGameLayer))
            (set! _Instruction1X (JR.i32 (+ _x (JR.get-field f_xP _Instruction1GDobject))))
            (set! _Instruction1Y (JR.i32 (+ _y (JR.get-field f_yP _Instruction1GDobject))))
            (set! _Instruction1Rectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _Instruction1X _Instruction1Y) (JR.send _Instruction1GDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _Instruction1GDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_Instruction1RectangleList (JR.get-field f_globals this)) jm_add_1 _Instruction1Rectangle))))))
    (define/public (jm_textObjectText5_2 _x _y)
    (let ([_Instruction1bSize JR.null][_Instruction1bGDGameLayer JR.null][_Instruction1bGDobject JR.null][_Instruction1bX JR.null][_Instruction1bY JR.null][_Instruction1bRectangle JR.null])
      (let/ec jreturn
        (set! _Instruction1bSize (JR.send (JR.get-field f_Instruction1bRectangleList (JR.get-field f_globals this)) jm_size_0))
        (when (not (= _Instruction1bSize 0))
            (begin
            (set! _Instruction1bGDGameLayer (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_get_1 0))
            (set! _Instruction1bGDobject (JR.get-field f_gdObject _Instruction1bGDGameLayer))
            (set! _Instruction1bX (JR.i32 (+ _x (JR.get-field f_xP _Instruction1bGDobject))))
            (set! _Instruction1bY (JR.i32 (+ _y (JR.get-field f_yP _Instruction1bGDobject))))
            (set! _Instruction1bRectangle (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 _Instruction1bX _Instruction1bY) (JR.send _Instruction1bGDobject jm_Width_1 (JR.get-field f_graphics (JR.get-field f_globals this))) (JR.send _Instruction1bGDobject jm_Height_1 (JR.get-field f_graphics (JR.get-field f_globals this)))))
            (JR.send (JR.get-field f_Instruction1bRectangleList (JR.get-field f_globals this)) jm_add_1 _Instruction1bRectangle))))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    (define/override (jm_open_0)
    (let ()
      (let/ec jreturn
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (MovedMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (ScrolledMotionGesturesHandler.jm_getInstance_0) jm_addListenerInterface_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_open_0))))
    (define/override (jm_close_0)
    (let ([_motionEventListOfList JR.null][_size JR.null][_motionEventList JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_close_0)
        (JR.send (MovedMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (BasicMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (JR.send (ScrolledMotionGesturesHandler.jm_getInstance_0) jm_removeListener_1 (JR.get-field f_eventListenerInterfaceLastPoint (JR.get-field f_globals this)))
        (set! _motionEventListOfList (JR.get-field f_motionEventListOfList (JR.get-field f_globals this)))
        (set! _size (JR.length _motionEventListOfList))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _motionEventList (vector-ref _motionEventListOfList _index))
            (JR.send _motionEventList jm_clear_0))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_lastMotionGestureInput (JR.get-field f_globals this) (JR.get-field f_NO_MOTION (JR.get-field f_touchMotionGestureFactory this))))))
    (define/public (jm_reinitInstances_0)
    (let ([_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_size JR.null][_gameLayer JR.null][_index JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_clear this))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_globals this) jm_reset_0)
        (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
        (set! _size 0)
        (set! _gameLayer JR.null)
        (set! _size (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_TitleGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_TitleGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_TitleGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_Instruction1GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_Instruction1GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_Instruction1GDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_Instruction2GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_Instruction2GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_Instruction2GDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (set! _size (JR.send (JR.get-field f_Instruction1bGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _gameLayer (JR.send (JR.get-field f_Instruction1bGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_get_1 _index))
            (JR.send (JR.send (JR.send _gameLayer jm_getDimensionalBehavior_0) jm_getAnimationBehavior_0) jm_add_1 _gameLayer)
            (JR.send (JR.get-field f_gdObject _gameLayer) jm_reset_0)
            (JR.send _gameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
            (JR.send _allBinaryGameLayerManager jm_insert_1 _gameLayer))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_addAllList_1 (JR.get-field f_Instruction1bGDInstanceGDGameLayerList (JR.get-field f_globals this)))
        (JR.send (JR.get-field f_builder this) jm_build_0)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "This layout should not be the highscore layout" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
        (JR.set-field! f_highscoreSubmissionComplete (JR.get-field f_globals this) #f)
        (JR.set-field! f_clear this #f))))
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clear this #t)
        (JR.send (GDFormInputProcessor.jm_getInstance_0) jm_reset_0)
        (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_BackgroundCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_TitleRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_TitleCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1RectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1CacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction2RectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction2CacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1bRectangleList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_Instruction1bCacheGDGameLayerList (JR.get-field f_globals this)) jm_clear_0)
        (JR.send (JR.get-field f_gdNodes this) jm_clear_0))))
    (define/override (jm_getGlobals_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_globals this)))))))
(define (GD1SpecialAnimation.jclassValue) GD1SpecialAnimation%)
(JR.registerType "GD1SpecialAnimation" GD1SpecialAnimation%)

(JR.registerClass! GD1SpecialAnimation% GDSpecialAnimation% #f)

(define GD1SpecialAnimation.jcell_instance 'jnone)
(define (GD1SpecialAnimation.jstatic_instance)
  (JR.clinitChain GDSpecialAnimation%)
  (when (eq? GD1SpecialAnimation.jcell_instance 'jnone) (set! GD1SpecialAnimation.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimation.jcell_instance)
(define (GD1SpecialAnimation.jsetstatic_instance value)
  (JR.clinitChain GDSpecialAnimation%) (set! GD1SpecialAnimation.jcell_instance value))

(define (GD1SpecialAnimation.jinit_0 this)
  (GDSpecialAnimation.jinit_0 this)
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_gameTickTimeDelayHelper this (GameTickTimeDelayHelperFactory.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_stringBuilder this (StringMaker.jnew_0))
    (set-field! f_gdNodes this (JR.send (GDNodeUtil.jm_getInstance_0) jm_getOrCreateInstance_1 1))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdGlobalsSpecialAnimation this (GDGlobalsSpecialAnimation.jm_getInstance_0))
    
    
    (set-field! f_touchMotionGestureFactory this (TouchMotionGestureFactory.jm_getInstance_0))
    (set-field! f_clear this #f)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_reset_0)
        (JR.set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstanceOrCreate_0))
        (GD1GDObjectsFactory.jm_getInstanceOrCreate_0)
        (JR.set-field! f_builder this (GD1SpecialAnimationBuilder.jnew_0))
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_log_2 (JR.get-field f_stringBuilder this) this)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD1SpecialAnimation.jnew_0)
  (JR.clinitChain GDSpecialAnimation%)
  (define this (new GD1SpecialAnimation% [jclass "GD1SpecialAnimation"]))
  (GD1SpecialAnimation.jinit_0 this)
  this)

(define (GD1SpecialAnimation.jm_getInstance_2 _abCanvas _allBinaryGameLayerManager)
  (JR.clinitChain GDSpecialAnimation%)
    (let ([_abToGBUtil JR.null][_myInstance JR.null])
      (let/ec jreturn
        (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (JR.set-field! f_abCanvas _abToGBUtil _abCanvas)
        (JR.set-field! f_allBinaryGameLayerManager _abToGBUtil _allBinaryGameLayerManager)
        (if (eq? (GD1SpecialAnimation.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimation.jcell_instance (GD1SpecialAnimation.jnew_0)))
            (begin
            (set! _myInstance (GD1SpecialAnimation.jstatic_instance))
            (JR.send _myInstance jm_reinitInstances_0)))
        (jreturn (GD1SpecialAnimation.jstatic_instance)))))

(define (GD1SpecialAnimation.jm_getInstance_0)
  (JR.clinitChain GDSpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD1SpecialAnimation.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
