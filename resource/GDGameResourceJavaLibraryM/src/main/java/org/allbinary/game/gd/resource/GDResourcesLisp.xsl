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
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDResources (JObject)
  ((f_currentLayoutRequiredTotal :initform 0)
   (f_BLANK :initform nil)
   (f_BASE :initform nil)
   (f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_FIRE :initform nil)
   (f_BG_2 :initform nil)
   (f_SPACESTATION_002 :initform nil)
   (f_BALACTIC_BACKGROUND_H_01_VH :initform nil)
   (f_PLAYER_18_25_SPACE_SHIPS_46 :initform nil)
   (f_LASER :initform nil)
   (f_BOMB :initform nil)
   (f_A18_25_SPACE_SHIPS_05 :initform nil)
   (f_A18_25_SPACE_SHIPS_29 :initform nil)
   (f_A18_25_SPACE_SHIPS_44 :initform nil)
   (f_resourceStringArray :initform nil)))

(defvar GDResources.jcell_instance :jnone)
(defun GDResources.jstatic_instance ()
  (when (eq GDResources.jcell_instance :jnone) (setf GDResources.jcell_instance (GDResources.jnew_0)))
  GDResources.jcell_instance)
(defun (setf GDResources.jstatic_instance) (value) (setf GDResources.jcell_instance value))

(defun GDResources.jnew_0 ()
  (let ((this (make-instance 'GDResources)))
    (GDResources.jinit_0 this)
    this))

(defun GDResources.jinit_0 (this)
    
    (setf (slot-value this 'f_BLANK) "blank.png")
    (setf (slot-value this 'f_BASE) "base.png")
    (setf (slot-value this 'f_LEFT) "left.png")
    (setf (slot-value this 'f_RIGHT) "right.png")
    (setf (slot-value this 'f_FIRE) "fire.png")
    (setf (slot-value this 'f_BG_2) "bg_2.png")
    (setf (slot-value this 'f_SPACESTATION_002) "spacestation_002.png")
    (setf (slot-value this 'f_BALACTIC_BACKGROUND_H_01_VH) "balactic_background_h_01_vh.png")
    (setf (slot-value this 'f_PLAYER_18_25_SPACE_SHIPS_46) "player_18_25_space_ships_46.png")
    (setf (slot-value this 'f_LASER) "laser.png")
    (setf (slot-value this 'f_BOMB) "bomb.png")
    (setf (slot-value this 'f_A18_25_SPACE_SHIPS_05) "a18_25_space_ships_05.png")
    (setf (slot-value this 'f_A18_25_SPACE_SHIPS_29) "a18_25_space_ships_29.png")
    (setf (slot-value this 'f_A18_25_SPACE_SHIPS_44) "a18_25_space_ships_44.png")
    (setf (slot-value this 'f_resourceStringArray) (vector (JR.lexicalField this 'f_BLANK) (JR.lexicalField this 'f_BASE) (JR.lexicalField this 'f_LEFT) (JR.lexicalField this 'f_RIGHT) (JR.lexicalField this 'f_FIRE) (JR.lexicalField this 'f_BG_2) (JR.lexicalField this 'f_SPACESTATION_002) (JR.lexicalField this 'f_BALACTIC_BACKGROUND_H_01_VH) (JR.lexicalField this 'f_PLAYER_18_25_SPACE_SHIPS_46) (JR.lexicalField this 'f_LASER) (JR.lexicalField this 'f_BOMB) (JR.lexicalField this 'f_A18_25_SPACE_SHIPS_05) (JR.lexicalField this 'f_A18_25_SPACE_SHIPS_29) (JR.lexicalField this 'f_A18_25_SPACE_SHIPS_44)))
  this)

    
(defun GDResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDResources.jstatic_instance)))))


(JR.classPackage "GDResources" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
