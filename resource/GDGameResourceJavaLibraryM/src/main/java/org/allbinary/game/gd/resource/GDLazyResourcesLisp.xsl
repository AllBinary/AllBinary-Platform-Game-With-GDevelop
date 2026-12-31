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
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDLazyResources (JObject)
  ((f_gdResources :initform nil)
   (f_imageResourceWidthArray :initform nil)
   (f_imageResourceHeightArray :initform nil)
   (f_requiredResourcesBeforeLoadingArray :initform nil)))

(defvar GDLazyResources.jcell_instance :jnone)
(defun GDLazyResources.jstatic_instance ()
  (when (eq GDLazyResources.jcell_instance :jnone) (setf GDLazyResources.jcell_instance (GDLazyResources.jnew_0)))
  GDLazyResources.jcell_instance)
(defun (setf GDLazyResources.jstatic_instance) (value) (setf GDLazyResources.jcell_instance value))

(defun GDLazyResources.jnew_0 ()
  (let ((this (make-instance 'GDLazyResources)))
    (GDLazyResources.jinit_0 this)
    this))

(defun GDLazyResources.jinit_0 (this)
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_imageResourceWidthArray) (vector 32 5 512 512 512 2048 64 2048 48 8 16 48 48 48))
    (setf (slot-value this 'f_imageResourceHeightArray) (vector 32 8 512 512 512 1365 64 1583 48 8 16 48 48 48))
    (setf (slot-value this 'f_requiredResourcesBeforeLoadingArray) (vector))
  this)

    
(defun GDLazyResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDLazyResources.jstatic_instance)))))


(JR.classPackage "GDLazyResources" "org.allbinary.game.gd.resource")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
