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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;;
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../javax/microedition/lcdui/Command.rkt" (Command.jnew_4 Command.jstatic_SCREEN)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDGameCommandFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.GDGameCommandFactory")
    (field [f_PHASE1_GD_LAYOUT JR.null])
    (field [f_TITLE_GD_LAYOUT JR.null])))
(define (GDGameCommandFactory.jclassValue) GDGameCommandFactory%)
(JR.registerType "GDGameCommandFactory" GDGameCommandFactory%)

(define GDGameCommandFactory.jcell_instance 'jnone)
(define (GDGameCommandFactory.jstatic_instance)
  (when (eq? GDGameCommandFactory.jcell_instance 'jnone) (set! GDGameCommandFactory.jcell_instance (GDGameCommandFactory.jnew_0)))
  GDGameCommandFactory.jcell_instance)
(define (GDGameCommandFactory.jsetstatic_instance value) (set! GDGameCommandFactory.jcell_instance value))

(define (GDGameCommandFactory.jinit_0 this)
    (set-field! f_PHASE1_GD_LAYOUT this (Command.jnew_4 "Phase1" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1))
    (set-field! f_TITLE_GD_LAYOUT this (Command.jnew_4 "Title" (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Command.jstatic_SCREEN) 1))
  (void))
(define (GDGameCommandFactory.jnew_0)
  (define this (new GDGameCommandFactory% [jclass "GDGameCommandFactory"]))
  (GDGameCommandFactory.jinit_0 this)
  this)

(define (GDGameCommandFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDGameCommandFactory.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
