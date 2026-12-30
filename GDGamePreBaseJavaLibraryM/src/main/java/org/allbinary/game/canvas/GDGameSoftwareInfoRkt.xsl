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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/SoftwareInformation.rkt" (SoftwareInformation.jnew_3)])
(provide (all-defined-out))

(define GDGameSoftwareInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameSoftwareInfo")))
(define (GDGameSoftwareInfo.jclassValue) GDGameSoftwareInfo%)
(JR.registerType "GDGameSoftwareInfo" GDGameSoftwareInfo%)

(define GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON 'jnone)
(define (GDGameSoftwareInfo.jstatic_USES_RIGHT_MOUSE_BUTTON)
  (when (eq? GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON 'jnone) (set! GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON #f))
  GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON)
(define (GDGameSoftwareInfo.jsetstatic_USES_RIGHT_MOUSE_BUTTON value) (set! GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON value))

(define GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION 'jnone)
(define (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION)
  (when (eq? GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION 'jnone) (set! GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION)
(define (GDGameSoftwareInfo.jsetstatic_TEMP_HACK_CLIENT_INFORMATION value) (set! GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION value))

(define GDGameSoftwareInfo.jcell_SINGLETON 'jnone)
(define (GDGameSoftwareInfo.jstatic_SINGLETON)
  (when (eq? GDGameSoftwareInfo.jcell_SINGLETON 'jnone) (set! GDGameSoftwareInfo.jcell_SINGLETON (SoftwareInformation.jnew_3 "</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame" "1.2.0" "invaders")))
  GDGameSoftwareInfo.jcell_SINGLETON)
(define (GDGameSoftwareInfo.jsetstatic_SINGLETON value) (set! GDGameSoftwareInfo.jcell_SINGLETON value))

(define (GDGameSoftwareInfo.jinit_0 this)
  (void))
(define (GDGameSoftwareInfo.jnew_0)
  (define this (new GDGameSoftwareInfo% [jclass "GDGameSoftwareInfo"]))
  (GDGameSoftwareInfo.jinit_0 this)
  this)

(define (GDGameSoftwareInfo.jm_setTempClientInformation_1 _clientInformation)
    (let ()
      (let/ec jreturn
        (set! GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION _clientInformation))))

(define (GDGameSoftwareInfo.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameSoftwareInfo.jstatic_SINGLETON)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
