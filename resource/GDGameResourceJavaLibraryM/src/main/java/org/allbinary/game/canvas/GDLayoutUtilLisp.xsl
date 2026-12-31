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
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD0LayoutUtil (JObject)
  ((f_scale :initform 0.0f0)))

(defvar GD0LayoutUtil.jcell_instance :jnone)
(defun GD0LayoutUtil.jstatic_instance ()
  (when (eq GD0LayoutUtil.jcell_instance :jnone) (setf GD0LayoutUtil.jcell_instance (GD0LayoutUtil.jnew_0)))
  GD0LayoutUtil.jcell_instance)
(defun (setf GD0LayoutUtil.jstatic_instance) (value) (setf GD0LayoutUtil.jcell_instance value))

    
(defun GD0LayoutUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0LayoutUtil.jstatic_instance)))))

    
(defun GD0LayoutUtil.jnew_0 ()
  (let ((this (make-instance 'GD0LayoutUtil)))
    (GD0LayoutUtil.jinit_0 this)
    this))

(defun GD0LayoutUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_scale) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD0LayoutUtil" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD1LayoutUtil (JObject)
  ((f_scale :initform 0.0f0)))

(defvar GD1LayoutUtil.jcell_instance :jnone)
(defun GD1LayoutUtil.jstatic_instance ()
  (when (eq GD1LayoutUtil.jcell_instance :jnone) (setf GD1LayoutUtil.jcell_instance (GD1LayoutUtil.jnew_0)))
  GD1LayoutUtil.jcell_instance)
(defun (setf GD1LayoutUtil.jstatic_instance) (value) (setf GD1LayoutUtil.jcell_instance value))

    
(defun GD1LayoutUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1LayoutUtil.jstatic_instance)))))

    
(defun GD1LayoutUtil.jnew_0 ()
  (let ((this (make-instance 'GD1LayoutUtil)))
    (GD1LayoutUtil.jinit_0 this)
    this))

(defun GD1LayoutUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_scale) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GD1LayoutUtil" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
