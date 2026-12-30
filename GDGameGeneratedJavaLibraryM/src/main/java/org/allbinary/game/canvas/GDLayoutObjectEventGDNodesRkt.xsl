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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutObjectEvent name=Phase1
(define GD0SpecialAnimationObjectEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationObjectEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])))
(define (GD0SpecialAnimationObjectEventGDNodes.jclassValue) GD0SpecialAnimationObjectEventGDNodes%)
(JR.registerType "GD0SpecialAnimationObjectEventGDNodes" GD0SpecialAnimationObjectEventGDNodes%)

(JR.registerClass! GD0SpecialAnimationObjectEventGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationObjectEventGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationObjectEventGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationObjectEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationObjectEventGDNodes.jcell_instance)
(define (GD0SpecialAnimationObjectEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationObjectEventGDNodes.jcell_instance value))

(define (GD0SpecialAnimationObjectEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationObjectEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationObjectEventGDNodes% [jclass "GD0SpecialAnimationObjectEventGDNodes"]))
  (GD0SpecialAnimationObjectEventGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationObjectEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationObjectEventGDNodes.jcell_instance (GD0SpecialAnimationObjectEventGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationObjectEventGDNodes.jstatic_instance)))))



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
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObjectStrings.rkt" (GDObjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutObjectEvent name=Title
(define GD1SpecialAnimationObjectEventGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationObjectEventGDNodes")
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_objectStrings JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])))
(define (GD1SpecialAnimationObjectEventGDNodes.jclassValue) GD1SpecialAnimationObjectEventGDNodes%)
(JR.registerType "GD1SpecialAnimationObjectEventGDNodes" GD1SpecialAnimationObjectEventGDNodes%)

(JR.registerClass! GD1SpecialAnimationObjectEventGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationObjectEventGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationObjectEventGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationObjectEventGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationObjectEventGDNodes.jcell_instance)
(define (GD1SpecialAnimationObjectEventGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationObjectEventGDNodes.jcell_instance value))

(define (GD1SpecialAnimationObjectEventGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_objectStrings this (GDObjectStrings.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationObjectEventGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationObjectEventGDNodes% [jclass "GD1SpecialAnimationObjectEventGDNodes"]))
  (GD1SpecialAnimationObjectEventGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationObjectEventGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationObjectEventGDNodes.jcell_instance (GD1SpecialAnimationObjectEventGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationObjectEventGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
