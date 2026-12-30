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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutExternalOtherEvent name=Phase1
(define GD0SpecialAnimationExternalOtherEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD0SpecialAnimationExternalOtherEventGDNodes.jclassValue) GD0SpecialAnimationExternalOtherEventGDNodes%)
(JR.registerType "GD0SpecialAnimationExternalOtherEventGDNodes" GD0SpecialAnimationExternalOtherEventGDNodes%)

(JR.registerClass! GD0SpecialAnimationExternalOtherEventGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationExternalOtherEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance)
(define (GD0SpecialAnimationExternalOtherEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance value))

(define (GD0SpecialAnimationExternalOtherEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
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
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationExternalOtherEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationExternalOtherEventGDNodes% [jclass "GD0SpecialAnimationExternalOtherEventGDNodes"]))
  (GD0SpecialAnimationExternalOtherEventGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationExternalOtherEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationExternalOtherEventGDNodes.jcell_instance (GD0SpecialAnimationExternalOtherEventGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationExternalOtherEventGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutExternalOtherEvent name=Title
(define GD1SpecialAnimationExternalOtherEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_imageResources JR.null])
    (field [f_resources JR.null])))
(define (GD1SpecialAnimationExternalOtherEventGDNodes.jclassValue) GD1SpecialAnimationExternalOtherEventGDNodes%)
(JR.registerType "GD1SpecialAnimationExternalOtherEventGDNodes" GD1SpecialAnimationExternalOtherEventGDNodes%)

(JR.registerClass! GD1SpecialAnimationExternalOtherEventGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationExternalOtherEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance)
(define (GD1SpecialAnimationExternalOtherEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance value))

(define (GD1SpecialAnimationExternalOtherEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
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
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationExternalOtherEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationExternalOtherEventGDNodes% [jclass "GD1SpecialAnimationExternalOtherEventGDNodes"]))
  (GD1SpecialAnimationExternalOtherEventGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationExternalOtherEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationExternalOtherEventGDNodes.jcell_instance (GD1SpecialAnimationExternalOtherEventGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationExternalOtherEventGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
