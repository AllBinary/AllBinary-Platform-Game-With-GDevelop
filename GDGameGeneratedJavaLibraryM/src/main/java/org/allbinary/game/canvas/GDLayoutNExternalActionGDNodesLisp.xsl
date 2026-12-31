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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.action

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalAction name=Phase1
(defclass GD0ExternalAction0GDNodes (JObject)
  ((f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)
   (f_abeClientInformation :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)))

(defvar GD0ExternalAction0GDNodes.jcell_instance :jnone)
(defun GD0ExternalAction0GDNodes.jstatic_instance ()
  (when (eq GD0ExternalAction0GDNodes.jcell_instance :jnone) (setf GD0ExternalAction0GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0ExternalAction0GDNodes.jcell_instance)
(defun (setf GD0ExternalAction0GDNodes.jstatic_instance) (value) (setf GD0ExternalAction0GDNodes.jcell_instance value))

(defun GD0ExternalAction0GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0ExternalAction0GDNodes)))
    (GD0ExternalAction0GDNodes.jinit_0 this)
    this))

(defun GD0ExternalAction0GDNodes.jinit_0 (this)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (setf (slot-value this 'f_scale) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) 1.0f0)
  this)

    
(defun GD0ExternalAction0GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0ExternalAction0GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0ExternalAction0GDNodes.jstatic_instance) (GD0ExternalAction0GDNodes.jnew_0))))
        (return-from jreturn (GD0ExternalAction0GDNodes.jstatic_instance)))))


(JR.classPackage "GD0ExternalAction0GDNodes" "org.allbinary.game.canvas.node.action")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;objectsGroupsAsString=,,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.action

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalAction name=Phase1
(defclass GD0ExternalAction1GDNodes (JObject)
  ((f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)
   (f_abeClientInformation :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)))

(defvar GD0ExternalAction1GDNodes.jcell_instance :jnone)
(defun GD0ExternalAction1GDNodes.jstatic_instance ()
  (when (eq GD0ExternalAction1GDNodes.jcell_instance :jnone) (setf GD0ExternalAction1GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0ExternalAction1GDNodes.jcell_instance)
(defun (setf GD0ExternalAction1GDNodes.jstatic_instance) (value) (setf GD0ExternalAction1GDNodes.jcell_instance value))

(defun GD0ExternalAction1GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0ExternalAction1GDNodes)))
    (GD0ExternalAction1GDNodes.jinit_0 this)
    this))

(defun GD0ExternalAction1GDNodes.jinit_0 (this)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (setf (slot-value this 'f_scale) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) 1.0f0)
  this)

    
(defun GD0ExternalAction1GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0ExternalAction1GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0ExternalAction1GDNodes.jstatic_instance) (GD0ExternalAction1GDNodes.jnew_0))))
        (return-from jreturn (GD0ExternalAction1GDNodes.jstatic_instance)))))


(JR.classPackage "GD0ExternalAction1GDNodes" "org.allbinary.game.canvas.node.action")

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>;;;;objectsGroupsAsString=,,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.action

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalAction name=Title
(defclass GD1ExternalAction0GDNodes (JObject)
  ((f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)
   (f_abeClientInformation :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)))

(defvar GD1ExternalAction0GDNodes.jcell_instance :jnone)
(defun GD1ExternalAction0GDNodes.jstatic_instance ()
  (when (eq GD1ExternalAction0GDNodes.jcell_instance :jnone) (setf GD1ExternalAction0GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1ExternalAction0GDNodes.jcell_instance)
(defun (setf GD1ExternalAction0GDNodes.jstatic_instance) (value) (setf GD1ExternalAction0GDNodes.jcell_instance value))

(defun GD1ExternalAction0GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1ExternalAction0GDNodes)))
    (GD1ExternalAction0GDNodes.jinit_0 this)
    this))

(defun GD1ExternalAction0GDNodes.jinit_0 (this)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (setf (slot-value this 'f_scale) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
  this)

    
(defun GD1ExternalAction0GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1ExternalAction0GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1ExternalAction0GDNodes.jstatic_instance) (GD1ExternalAction0GDNodes.jnew_0))))
        (return-from jreturn (GD1ExternalAction0GDNodes.jstatic_instance)))))


(JR.classPackage "GD1ExternalAction0GDNodes" "org.allbinary.game.canvas.node.action")

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>;;;;objectsGroupsAsString=,,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas.node.action

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalAction name=Title
(defclass GD1ExternalAction1GDNodes (JObject)
  ((f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_pointFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)
   (f_abeClientInformation :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)))

(defvar GD1ExternalAction1GDNodes.jcell_instance :jnone)
(defun GD1ExternalAction1GDNodes.jstatic_instance ()
  (when (eq GD1ExternalAction1GDNodes.jcell_instance :jnone) (setf GD1ExternalAction1GDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1ExternalAction1GDNodes.jcell_instance)
(defun (setf GD1ExternalAction1GDNodes.jstatic_instance) (value) (setf GD1ExternalAction1GDNodes.jcell_instance value))

(defun GD1ExternalAction1GDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1ExternalAction1GDNodes)))
    (GD1ExternalAction1GDNodes.jinit_0 this)
    this))

(defun GD1ExternalAction1GDNodes.jinit_0 (this)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD1SpecialAnimationGDResources.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION))
    (setf (slot-value this 'f_scale) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
  this)

    
(defun GD1ExternalAction1GDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1ExternalAction1GDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1ExternalAction1GDNodes.jstatic_instance) (GD1ExternalAction1GDNodes.jnew_0))))
        (return-from jreturn (GD1ExternalAction1GDNodes.jstatic_instance)))))


(JR.classPackage "GD1ExternalAction1GDNodes" "org.allbinary.game.canvas.node.action")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
