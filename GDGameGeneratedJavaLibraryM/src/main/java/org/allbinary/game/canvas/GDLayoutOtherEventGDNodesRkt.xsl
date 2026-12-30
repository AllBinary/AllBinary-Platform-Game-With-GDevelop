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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn0GDNodes.rkt" (GD0BuiltIn0GDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/builtin/GD0BuiltIn1GDNodes.rkt" (GD0BuiltIn1GDNodes.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutOtherEvent name=Phase1
(define GD0SpecialAnimationOtherEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD0SpecialAnimationOtherEventGDNodes.jclassValue) GD0SpecialAnimationOtherEventGDNodes%)
(JR.registerType "GD0SpecialAnimationOtherEventGDNodes" GD0SpecialAnimationOtherEventGDNodes%)

(JR.registerClass! GD0SpecialAnimationOtherEventGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationOtherEventGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationOtherEventGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationOtherEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationOtherEventGDNodes.jcell_instance)
(define (GD0SpecialAnimationOtherEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationOtherEventGDNodes.jcell_instance value))

(define (GD0SpecialAnimationOtherEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17091"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17114"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17416"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17461"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17506"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17551"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17626"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17688"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17722 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17722"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17722 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17722 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17773 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17773"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17773 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17773 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17831"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17859"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17910"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17956"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "17979"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18127"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18188 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18188"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18188 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18188 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18241 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18241"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18241 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18241 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18301 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18301"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18301 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18301 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18375 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18375"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18375 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18375 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18397"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18456 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18456"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18456 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18456 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18551"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18610 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18610"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18610 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18610 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18701 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18701"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18701 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18701 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18711"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18770 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18770"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18770 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18770 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18890"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18965"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18970 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "18970"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18970 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18970 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19029"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19072 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19072"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19072 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19072 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19166"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19236 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19236"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19236 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19236 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19296 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19296"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19296 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19296 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19356 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19356"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19356 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19356 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19416 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19416"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19416 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19416 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19476 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19476"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19476 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19476 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node19536"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19559 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19559"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19559 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19559 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19652"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19676"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19719"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19743"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19786"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19810"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19883 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19883"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19883 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19883 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19906 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19906"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19906 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19906 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19925"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19968 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19968"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19968 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19968 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "19987"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20030 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20030"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20030 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20030 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20049"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20121 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20121"))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20121 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20121 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20144 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20144"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20144 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20144 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20258 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20258"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20258 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20258 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20354 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20354"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20354 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20354 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20432 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20432"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20432 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20432 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20455 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20455"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20455 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20455 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20497 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20497"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20497 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20497 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20520 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20520"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20520 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20520 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20543 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20543"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20543 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20543 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20603 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20603"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20603 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20603 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20699 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20699"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20699 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20699 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20722 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20722"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20722 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20722 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20744"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20805 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20805"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20805 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20805 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20828 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20828"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20828 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20828 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20877 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20877"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20877 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20877 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20991 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "20991"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20991 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20991 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21014 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21014"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21014 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21014 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21072 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21072"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21072 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21072 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21095 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21095"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21095 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21095 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node21119"/><xsl:text>"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21172 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21172"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21172 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21172 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21241 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "21241"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21241 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21241 (GD0BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21267 (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                (begin
                (raise (JR.newException "RuntimeException" "21267"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21267 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21267 (GD0BuiltIn1GDNodes.jm_getInstance_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationOtherEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationOtherEventGDNodes% [jclass "GD0SpecialAnimationOtherEventGDNodes"]))
  (GD0SpecialAnimationOtherEventGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationOtherEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationOtherEventGDNodes.jcell_instance (GD0SpecialAnimationOtherEventGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationOtherEventGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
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
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/builtin/GD1BuiltIn0GDNodes.rkt" (GD1BuiltIn0GDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/node/builtin/GD1BuiltIn1GDNodes.rkt" (GD1BuiltIn1GDNodes.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutOtherEvent name=Title
(define GD1SpecialAnimationOtherEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD1SpecialAnimationOtherEventGDNodes.jclassValue) GD1SpecialAnimationOtherEventGDNodes%)
(JR.registerType "GD1SpecialAnimationOtherEventGDNodes" GD1SpecialAnimationOtherEventGDNodes%)

(JR.registerClass! GD1SpecialAnimationOtherEventGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationOtherEventGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationOtherEventGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationOtherEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationOtherEventGDNodes.jcell_instance)
(define (GD1SpecialAnimationOtherEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationOtherEventGDNodes.jcell_instance value))

(define (GD1SpecialAnimationOtherEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_resources this (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22250 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22250"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22250 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22250 (GD1BuiltIn0GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22387 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22387"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22387 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22387 (GD1BuiltIn1GDNodes.jm_getInstance_0)))
            (when (not (JR.null? (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22424 (JR.get-field f_gameGlobals this)))))
                (begin
                (raise (JR.newException "RuntimeException" "22424"))))
            (vector-set! (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22424 (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22424 (GD1BuiltIn0GDNodes.jm_getInstance_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationOtherEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationOtherEventGDNodes% [jclass "GD1SpecialAnimationOtherEventGDNodes"]))
  (GD1SpecialAnimationOtherEventGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationOtherEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationOtherEventGDNodes.jcell_instance (GD1SpecialAnimationOtherEventGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationOtherEventGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
