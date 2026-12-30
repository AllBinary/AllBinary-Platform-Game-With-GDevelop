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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./GDResources.rkt" (GDResources.jm_getInstance_0)])
(provide (all-defined-out))

(define GDLazyResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDLazyResources")
    (field [f_gdResources JR.null])
    (field [f_imageResourceWidthArray JR.null])
    (field [f_imageResourceHeightArray JR.null])
    (field [f_requiredResourcesBeforeLoadingArray JR.null])))
(define (GDLazyResources.jclassValue) GDLazyResources%)
(JR.registerType "GDLazyResources" GDLazyResources%)

(define GDLazyResources.jcell_instance 'jnone)
(define (GDLazyResources.jstatic_instance)
  (when (eq? GDLazyResources.jcell_instance 'jnone) (set! GDLazyResources.jcell_instance (GDLazyResources.jnew_0)))
  GDLazyResources.jcell_instance)
(define (GDLazyResources.jsetstatic_instance value) (set! GDLazyResources.jcell_instance value))

(define (GDLazyResources.jinit_0 this)
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_imageResourceWidthArray this (JR.typedArray #\I (vector 32 5 512 512 512 2048 64 2048 48 8 16 48 48 48)))
    (set-field! f_imageResourceHeightArray this (JR.typedArray #\I (vector 32 8 512 512 512 1365 64 1583 48 8 16 48 48 48)))
    (set-field! f_requiredResourcesBeforeLoadingArray this (vector))
  (void))
(define (GDLazyResources.jnew_0)
  (define this (new GDLazyResources% [jclass "GDLazyResources"]))
  (GDLazyResources.jinit_0 this)
  this)

(define (GDLazyResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDLazyResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
