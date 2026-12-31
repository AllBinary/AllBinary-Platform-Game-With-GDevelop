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
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameSoftwareInfo (JObject)
  ())

(defvar GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON :jnone)
(defun GDGameSoftwareInfo.jstatic_USES_RIGHT_MOUSE_BUTTON ()
  (when (eq GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON :jnone) (setf GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON nil))
  GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON)
(defun (setf GDGameSoftwareInfo.jstatic_USES_RIGHT_MOUSE_BUTTON) (value) (setf GDGameSoftwareInfo.jcell_USES_RIGHT_MOUSE_BUTTON value))

(defvar GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION :jnone)
(defun GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION ()
  (when (eq GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION :jnone) (setf GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION)
(defun (setf GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION) (value) (setf GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION value))

(defvar GDGameSoftwareInfo.jcell_SINGLETON :jnone)
(defun GDGameSoftwareInfo.jstatic_SINGLETON ()
  (when (eq GDGameSoftwareInfo.jcell_SINGLETON :jnone) (setf GDGameSoftwareInfo.jcell_SINGLETON (SoftwareInformation.jnew_3 "</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame" "1.2.0" "invaders")))
  GDGameSoftwareInfo.jcell_SINGLETON)
(defun (setf GDGameSoftwareInfo.jstatic_SINGLETON) (value) (setf GDGameSoftwareInfo.jcell_SINGLETON value))

(defun GDGameSoftwareInfo.jnew_0 ()
  (let ((this (make-instance 'GDGameSoftwareInfo)))
    (GDGameSoftwareInfo.jinit_0 this)
    this))

(defun GDGameSoftwareInfo.jinit_0 (this)
  this)

    
(defun GDGameSoftwareInfo.jm_setTempClientInformation_1 (_clientInformation)
  (declare (ignorable _clientInformation))
  (let ()
    (block jreturn
        (setf (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION) _clientInformation))))

    
(defun GDGameSoftwareInfo.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameSoftwareInfo.jstatic_SINGLETON)))))


(JR.classPackage "GDGameSoftwareInfo" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
