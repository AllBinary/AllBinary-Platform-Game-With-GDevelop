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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalCondition name=Phase1
(defclass GD0SpecialAnimationExternalConditionGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_touchScreenFactory :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_groupLayerManagerListener :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdNodes :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)))

(defvar GD0SpecialAnimationExternalConditionGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationExternalConditionGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationExternalConditionGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationExternalConditionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationExternalConditionGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationExternalConditionGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationExternalConditionGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationExternalConditionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationExternalConditionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationExternalConditionGDNodes.jstatic_instance) (GD0SpecialAnimationExternalConditionGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationExternalConditionGDNodes.jstatic_instance)))))

    
(defun GD0SpecialAnimationExternalConditionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationExternalConditionGDNodes)))
    (GD0SpecialAnimationExternalConditionGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationExternalConditionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchScreenFactory) (TouchScreenFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationExternalConditionGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationExternalConditionGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutExternalCondition name=Title
(defclass GD1SpecialAnimationExternalConditionGDNodes (SpecialAnimation)
  ((f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_touchScreenFactory :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_groupLayerManagerListener :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdNodes :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)))

(defvar GD1SpecialAnimationExternalConditionGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationExternalConditionGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationExternalConditionGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationExternalConditionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationExternalConditionGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationExternalConditionGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationExternalConditionGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationExternalConditionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationExternalConditionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationExternalConditionGDNodes.jstatic_instance) (GD1SpecialAnimationExternalConditionGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationExternalConditionGDNodes.jstatic_instance)))))

    
(defun GD1SpecialAnimationExternalConditionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationExternalConditionGDNodes)))
    (GD1SpecialAnimationExternalConditionGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationExternalConditionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchScreenFactory) (TouchScreenFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 1))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationExternalConditionGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationExternalConditionGDNodes" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
