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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(define GDGlobalSpecialAnimationResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources")))
(define (GDGlobalSpecialAnimationResources.jclassValue) GDGlobalSpecialAnimationResources%)
(JR.registerType "GDGlobalSpecialAnimationResources" GDGlobalSpecialAnimationResources%)

(JR.registerClass! GDGlobalSpecialAnimationResources% SpecialAnimation% #f)

(define GDGlobalSpecialAnimationResources.jcell_instance 'jnone)
(define (GDGlobalSpecialAnimationResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GDGlobalSpecialAnimationResources.jcell_instance 'jnone) (set! GDGlobalSpecialAnimationResources.jcell_instance (GDGlobalSpecialAnimationResources.jnew_0)))
  GDGlobalSpecialAnimationResources.jcell_instance)
(define (GDGlobalSpecialAnimationResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GDGlobalSpecialAnimationResources.jcell_instance value))

(define (GDGlobalSpecialAnimationResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (GDGlobalSpecialAnimationResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GDGlobalSpecialAnimationResources% [jclass "GDGlobalSpecialAnimationResources"]))
  (GDGlobalSpecialAnimationResources.jinit_0 this)
  this)

(define (GDGlobalSpecialAnimationResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalSpecialAnimationResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
