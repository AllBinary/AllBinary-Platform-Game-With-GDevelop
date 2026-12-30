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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDResources")
    (field [f_currentLayoutRequiredTotal 0])
    (field [f_BLANK JR.null])
    (field [f_BASE JR.null])
    (field [f_LEFT JR.null])
    (field [f_RIGHT JR.null])
    (field [f_FIRE JR.null])
    (field [f_BG_2 JR.null])
    (field [f_SPACESTATION_002 JR.null])
    (field [f_BALACTIC_BACKGROUND_H_01_VH JR.null])
    (field [f_PLAYER_18_25_SPACE_SHIPS_46 JR.null])
    (field [f_LASER JR.null])
    (field [f_BOMB JR.null])
    (field [f_A18_25_SPACE_SHIPS_05 JR.null])
    (field [f_A18_25_SPACE_SHIPS_29 JR.null])
    (field [f_A18_25_SPACE_SHIPS_44 JR.null])
    (field [f_resourceStringArray JR.null])))
(define (GDResources.jclassValue) GDResources%)
(JR.registerType "GDResources" GDResources%)

(define GDResources.jcell_instance 'jnone)
(define (GDResources.jstatic_instance)
  (when (eq? GDResources.jcell_instance 'jnone) (set! GDResources.jcell_instance (GDResources.jnew_0)))
  GDResources.jcell_instance)
(define (GDResources.jsetstatic_instance value) (set! GDResources.jcell_instance value))

(define (GDResources.jinit_0 this)
    
    (set-field! f_BLANK this "blank.png")
    (set-field! f_BASE this "base.png")
    (set-field! f_LEFT this "left.png")
    (set-field! f_RIGHT this "right.png")
    (set-field! f_FIRE this "fire.png")
    (set-field! f_BG_2 this "bg_2.png")
    (set-field! f_SPACESTATION_002 this "spacestation_002.png")
    (set-field! f_BALACTIC_BACKGROUND_H_01_VH this "balactic_background_h_01_vh.png")
    (set-field! f_PLAYER_18_25_SPACE_SHIPS_46 this "player_18_25_space_ships_46.png")
    (set-field! f_LASER this "laser.png")
    (set-field! f_BOMB this "bomb.png")
    (set-field! f_A18_25_SPACE_SHIPS_05 this "a18_25_space_ships_05.png")
    (set-field! f_A18_25_SPACE_SHIPS_29 this "a18_25_space_ships_29.png")
    (set-field! f_A18_25_SPACE_SHIPS_44 this "a18_25_space_ships_44.png")
    (set-field! f_resourceStringArray this (vector (JR.get-field f_BLANK this) (JR.get-field f_BASE this) (JR.get-field f_LEFT this) (JR.get-field f_RIGHT this) (JR.get-field f_FIRE this) (JR.get-field f_BG_2 this) (JR.get-field f_SPACESTATION_002 this) (JR.get-field f_BALACTIC_BACKGROUND_H_01_VH this) (JR.get-field f_PLAYER_18_25_SPACE_SHIPS_46 this) (JR.get-field f_LASER this) (JR.get-field f_BOMB this) (JR.get-field f_A18_25_SPACE_SHIPS_05 this) (JR.get-field f_A18_25_SPACE_SHIPS_29 this) (JR.get-field f_A18_25_SPACE_SHIPS_44 this)))
  (void))
(define (GDResources.jnew_0)
  (define this (new GDResources% [jclass "GDResources"]))
  (GDResources.jinit_0 this)
  this)

(define (GDResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
