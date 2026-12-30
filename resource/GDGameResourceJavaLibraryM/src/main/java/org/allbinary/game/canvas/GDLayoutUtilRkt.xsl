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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(provide (all-defined-out))

(define GD0LayoutUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0LayoutUtil")
    (field [f_scale 0.0])))
(define (GD0LayoutUtil.jclassValue) GD0LayoutUtil%)
(JR.registerType "GD0LayoutUtil" GD0LayoutUtil%)

(define GD0LayoutUtil.jcell_instance 'jnone)
(define (GD0LayoutUtil.jstatic_instance)
  (when (eq? GD0LayoutUtil.jcell_instance 'jnone) (set! GD0LayoutUtil.jcell_instance (GD0LayoutUtil.jnew_0)))
  GD0LayoutUtil.jcell_instance)
(define (GD0LayoutUtil.jsetstatic_instance value) (set! GD0LayoutUtil.jcell_instance value))

(define (GD0LayoutUtil.jinit_0 this)
    (set-field! f_scale this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
    (let ()
      (let/ec jreturn (void))))
(define (GD0LayoutUtil.jnew_0)
  (define this (new GD0LayoutUtil% [jclass "GD0LayoutUtil"]))
  (GD0LayoutUtil.jinit_0 this)
  this)

(define (GD0LayoutUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD0LayoutUtil.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(provide (all-defined-out))

(define GD1LayoutUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1LayoutUtil")
    (field [f_scale 0.0])))
(define (GD1LayoutUtil.jclassValue) GD1LayoutUtil%)
(JR.registerType "GD1LayoutUtil" GD1LayoutUtil%)

(define GD1LayoutUtil.jcell_instance 'jnone)
(define (GD1LayoutUtil.jstatic_instance)
  (when (eq? GD1LayoutUtil.jcell_instance 'jnone) (set! GD1LayoutUtil.jcell_instance (GD1LayoutUtil.jnew_0)))
  GD1LayoutUtil.jcell_instance)
(define (GD1LayoutUtil.jsetstatic_instance value) (set! GD1LayoutUtil.jcell_instance value))

(define (GD1LayoutUtil.jinit_0 this)
    (set-field! f_scale this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
    (let ()
      (let/ec jreturn (void))))
(define (GD1LayoutUtil.jnew_0)
  (define this (new GD1LayoutUtil% [jclass "GD1LayoutUtil"]))
  (GD1LayoutUtil.jinit_0 this)
  this)

(define (GD1LayoutUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD1LayoutUtil.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
