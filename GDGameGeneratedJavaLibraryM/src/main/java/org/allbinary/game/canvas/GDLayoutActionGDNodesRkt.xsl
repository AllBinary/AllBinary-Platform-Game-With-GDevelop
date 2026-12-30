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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/action/GD0Action0GDNodes.rkt" (GD0Action0GDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/action/GD0Action1GDNodes.rkt" (GD0Action1GDNodes.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GDGlobalSpecialAnimationImageResources.rkt" (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutAction name=Phase1
(define GD0SpecialAnimationActionGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes")
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_abeClientInformation JR.null])))
(define (GD0SpecialAnimationActionGDNodes.jclassValue) GD0SpecialAnimationActionGDNodes%)
(JR.registerType "GD0SpecialAnimationActionGDNodes" GD0SpecialAnimationActionGDNodes%)

(JR.registerClass! GD0SpecialAnimationActionGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationActionGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationActionGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationActionGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationActionGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationActionGDNodes.jcell_instance)
(define (GD0SpecialAnimationActionGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationActionGDNodes.jcell_instance value))

(define (GD0SpecialAnimationActionGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_globalImageResources JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _globalImageResources (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17130"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17144"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17158"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17176"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17194"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17212"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17230"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17248"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17266"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17284"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17302"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17320"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17338"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17421"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17439"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17466"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17484"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17511"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17529"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17556"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17574"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17634 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17634"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17634 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17634 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17699 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17699"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17699 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17699 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17727 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17727"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17727 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17727 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17748 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17748"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17748 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17748 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17778 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17778"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17778 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17778 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17836"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17864 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17864"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17864 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17864 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17885 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "17885"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17885 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17885 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17915 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17915"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17915 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17915 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17933 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17933"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17933 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17933 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18005"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18027"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18045"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18067"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18085"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18107"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18132"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18150"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18168"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18264"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18282"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18324"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18338"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18350"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18362"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18402 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18402"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18402 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18402 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18420 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18420"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18420 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18420 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18438 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18438"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18438 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18438 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18506 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18506"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18506 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18506 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18528 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18528"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18528 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18528 (GD0Action1GDNodes.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18556"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18574 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18574"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18574 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18574 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18592 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18592"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18592 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18592 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18660 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18660"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18660 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18660 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18682 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18682"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18682 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18682 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18716 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18716"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18716 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18716 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18734 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18734"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18734 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18734 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18752 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18752"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18752 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18752 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node18820"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18842 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18842"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18842 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18842 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18860 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18860"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18860 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18860 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18895"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18909"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18993"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19011"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19052"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19095"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19113"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19190"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19259"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19277"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19319"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "19337"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19379"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19397"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19439"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19457"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19499"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19517"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19578"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19592"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19606"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19620"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19634"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19699"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node19766"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19833"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19855"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19948"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20010"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20072"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20094"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20168"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20182"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20196"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (GD0Action1GDNodes.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node20214"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20232"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20282"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20296"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node20310"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20328"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20378"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20392"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20406"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20437 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20437"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20437 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20437 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20478"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20525 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20525"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20525 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20525 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20566"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20580"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20627"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20641"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20655"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20673"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20767"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20789"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20810 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20810"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20810 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20810 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20847"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "20901"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20915"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20929"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20947"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20965"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21037"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (GD0Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node21053"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21100"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21224 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21224"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21224 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21224 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21272"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (GD0Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21290"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (GD0Action0GDNodes.jm_getInstance_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationActionGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationActionGDNodes% [jclass "GD0SpecialAnimationActionGDNodes"]))
  (GD0SpecialAnimationActionGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationActionGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationActionGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationActionGDNodes.jcell_instance (GD0SpecialAnimationActionGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationActionGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/action/GD1Action1GDNodes.rkt" (GD1Action1GDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/action/GD1Action0GDNodes.rkt" (GD1Action0GDNodes.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./GDGlobalSpecialAnimationImageResources.rkt" (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutAction name=Title
(define GD1SpecialAnimationActionGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes")
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_abeClientInformation JR.null])))
(define (GD1SpecialAnimationActionGDNodes.jclassValue) GD1SpecialAnimationActionGDNodes%)
(JR.registerType "GD1SpecialAnimationActionGDNodes" GD1SpecialAnimationActionGDNodes%)

(JR.registerClass! GD1SpecialAnimationActionGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationActionGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationActionGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationActionGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationActionGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationActionGDNodes.jcell_instance)
(define (GD1SpecialAnimationActionGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationActionGDNodes.jcell_instance value))

(define (GD1SpecialAnimationActionGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_abeClientInformation this (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_globalImageResources JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _globalImageResources (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22266"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (GD1Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22284"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (GD1Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22302"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (GD1Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22320"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (GD1Action0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22338"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (GD1Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22406"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (GD1Action1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22440"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (GD1Action0GDNodes.jm_getInstance_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationActionGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationActionGDNodes% [jclass "GD1SpecialAnimationActionGDNodes"]))
  (GD1SpecialAnimationActionGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationActionGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationActionGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationActionGDNodes.jcell_instance (GD1SpecialAnimationActionGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationActionGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
