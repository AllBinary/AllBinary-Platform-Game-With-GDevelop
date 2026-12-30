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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0SpecialAnimationGDResources.rkt" (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD0Game0ExternalLinkLayoutGDNode.rkt" (GD0Game0ExternalLinkLayoutGDNode.jm_getInstance_0)])
(lazy-require ["./GD0Game1ExternalLinkLayoutGDNode.rkt" (GD0Game1ExternalLinkLayoutGDNode.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutExternalEvent name=Phase1
(define GD0SpecialAnimationExternalLayoutGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes")
    (field [f_globals JR.null])
    (field [f_layoutNameList JR.null])
    (field [f_layoutGDNodeList JR.null])
    (define/public (jm_createSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD0SpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))))
(define (GD0SpecialAnimationExternalLayoutGDNodes.jclassValue) GD0SpecialAnimationExternalLayoutGDNodes%)
(JR.registerType "GD0SpecialAnimationExternalLayoutGDNodes" GD0SpecialAnimationExternalLayoutGDNodes%)

(JR.registerClass! GD0SpecialAnimationExternalLayoutGDNodes% SpecialAnimation% #f)

(define GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance 'jnone)
(define (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance 'jnone) (set! GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance)
(define (GD0SpecialAnimationExternalLayoutGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance value))

(define (GD0SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_layoutNameList this (BasicArrayListD.jnew_0))
    (set-field! f_layoutGDNodeList this (BasicArrayListD.jnew_0))
    (let ([_imageResources JR.null][_resources JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _imageResources (JR.send this jm_createSpecialAnimationImageResources_0))
            (set! _resources (JR.send this jm_createSpecialAnimationGDResources_0))
            (JR.send (GD0Game0ExternalLinkLayoutGDNode.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (JR.get-field f_layoutNameList this) jm_add_1 "LandscapeBases")
            (JR.send (JR.get-field f_layoutGDNodeList this) jm_add_1 (JR.get-field f_LandscapeBasesGDNode (JR.get-field f_globals this)))
            (JR.send (GD0Game1ExternalLinkLayoutGDNode.jm_getInstance_0) jm_init_2 _imageResources _resources)
            (JR.send (JR.get-field f_layoutNameList this) jm_add_1 "PortraitBases")
            (JR.send (JR.get-field f_layoutGDNodeList this) jm_add_1 (JR.get-field f_PortraitBasesGDNode (JR.get-field f_globals this)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD0SpecialAnimationExternalLayoutGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationExternalLayoutGDNodes% [jclass "GD0SpecialAnimationExternalLayoutGDNodes"]))
  (GD0SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
  this)

(define (GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationExternalLayoutGDNodes.jcell_instance (GD0SpecialAnimationExternalLayoutGDNodes.jnew_0))))
        (jreturn (GD0SpecialAnimationExternalLayoutGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0)])
(lazy-require ["./GD1SpecialAnimationGDResources.rkt" (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;LayoutExternalEvent name=Title
(define GD1SpecialAnimationExternalLayoutGDNodes%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationExternalLayoutGDNodes")
    (field [f_globals JR.null])
    (field [f_layoutNameList JR.null])
    (field [f_layoutGDNodeList JR.null])
    (define/public (jm_createSpecialAnimationImageResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)) "GD1SpecialAnimationImageResources") this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))
    (define/public (jm_createSpecialAnimationGDResources_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (jreturn (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0)))
        (jreturn JR.null))))))
(define (GD1SpecialAnimationExternalLayoutGDNodes.jclassValue) GD1SpecialAnimationExternalLayoutGDNodes%)
(JR.registerType "GD1SpecialAnimationExternalLayoutGDNodes" GD1SpecialAnimationExternalLayoutGDNodes%)

(JR.registerClass! GD1SpecialAnimationExternalLayoutGDNodes% SpecialAnimation% #f)

(define GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance 'jnone)
(define (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance 'jnone) (set! GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance)
(define (GD1SpecialAnimationExternalLayoutGDNodes.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance value))

(define (GD1SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_layoutNameList this (BasicArrayListD.jnew_0))
    (set-field! f_layoutGDNodeList this (BasicArrayListD.jnew_0))
    (let ([_imageResources JR.null][_resources JR.null])
      (let/ec jreturn
        (void)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _imageResources (JR.send this jm_createSpecialAnimationImageResources_0))
            (set! _resources (JR.send this jm_createSpecialAnimationGDResources_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))))
(define (GD1SpecialAnimationExternalLayoutGDNodes.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationExternalLayoutGDNodes% [jclass "GD1SpecialAnimationExternalLayoutGDNodes"]))
  (GD1SpecialAnimationExternalLayoutGDNodes.jinit_0 this)
  this)

(define (GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationExternalLayoutGDNodes.jcell_instance (GD1SpecialAnimationExternalLayoutGDNodes.jnew_0))))
        (jreturn (GD1SpecialAnimationExternalLayoutGDNodes.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
