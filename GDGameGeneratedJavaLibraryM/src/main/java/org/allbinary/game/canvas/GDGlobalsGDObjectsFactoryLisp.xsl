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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGlobalsGDObjectsFactory (JObject)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)))

;ObjectsGroups - GDObject
(defclass GDGlobalsGDObjectsFactory_Enemy (GDObject)
  ((f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(defun GDGlobalsGDObjectsFactory_Enemy.jnew_4 (_width _height _name _type)
  (declare (ignorable _width _height _name _type))
  (let ((this (make-instance 'GDGlobalsGDObjectsFactory_Enemy)))
    (JR.rememberOuter this)
    (GDGlobalsGDObjectsFactory_Enemy.jinit_4 this _width _height _name _type)
    this))

(defun GDGlobalsGDObjectsFactory_Enemy.jinit_4 (this _width _height _name _type)
  (declare (ignorable this _width _height _name _type))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name _type)
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDGlobalsGDObjectsFactory_Enemy))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))
(JR.inheritStatics "GDGlobalsGDObjectsFactory_Enemy" "GDObject")


(defvar GDGlobalsGDObjectsFactory.jcell_instance :jnone)
(defun GDGlobalsGDObjectsFactory.jstatic_instance ()
  (when (eq GDGlobalsGDObjectsFactory.jcell_instance :jnone) (setf GDGlobalsGDObjectsFactory.jcell_instance (GDGlobalsGDObjectsFactory.jnew_0)))
  GDGlobalsGDObjectsFactory.jcell_instance)
(defun (setf GDGlobalsGDObjectsFactory.jstatic_instance) (value) (setf GDGlobalsGDObjectsFactory.jcell_instance value))

    
(defun GDGlobalsGDObjectsFactory.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGlobalsGDObjectsFactory.jstatic_instance)))))

    
(defun GDGlobalsGDObjectsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGlobalsGDObjectsFactory.jstatic_instance)))))

    
(defun GDGlobalsGDObjectsFactory.jnew_0 ()
  (let ((this (make-instance 'GDGlobalsGDObjectsFactory)))
    (GDGlobalsGDObjectsFactory.jinit_0 this)
    this))

(defun GDGlobalsGDObjectsFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "GDGlobalsGDObjectsFactory" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
