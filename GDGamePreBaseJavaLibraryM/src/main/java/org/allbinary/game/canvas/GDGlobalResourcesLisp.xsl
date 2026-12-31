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
<xsl:text>;;;;instancesAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(defclass GDGlobalSpecialAnimationResources (SpecialAnimation)
  ())

(defvar GDGlobalSpecialAnimationResources.jcell_instance :jnone)
(defun GDGlobalSpecialAnimationResources.jstatic_instance ()
  (when (eq GDGlobalSpecialAnimationResources.jcell_instance :jnone) (setf GDGlobalSpecialAnimationResources.jcell_instance (GDGlobalSpecialAnimationResources.jnew_0)))
  GDGlobalSpecialAnimationResources.jcell_instance)
(defun (setf GDGlobalSpecialAnimationResources.jstatic_instance) (value) (setf GDGlobalSpecialAnimationResources.jcell_instance value))

    
(defun GDGlobalSpecialAnimationResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGlobalSpecialAnimationResources.jstatic_instance)))))

    
(defun GDGlobalSpecialAnimationResources.jnew_0 ()
  (let ((this (make-instance 'GDGlobalSpecialAnimationResources)))
    (GDGlobalSpecialAnimationResources.jinit_0 this)
    this))

(defun GDGlobalSpecialAnimationResources.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GDGlobalSpecialAnimationResources" "SpecialAnimation")


(JR.classPackage "GDGlobalSpecialAnimationResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
