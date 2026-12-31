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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGlobalsGDResources (SpecialAnimation)
  ((f_basicColorUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_animationInterfaceFactoryInterfaceFactory :initform nil)))

(defvar GDGlobalsGDResources.jcell_instance :jnone)
(defun GDGlobalsGDResources.jstatic_instance ()
  (when (eq GDGlobalsGDResources.jcell_instance :jnone) (setf GDGlobalsGDResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GDGlobalsGDResources.jcell_instance)
(defun (setf GDGlobalsGDResources.jstatic_instance) (value) (setf GDGlobalsGDResources.jcell_instance value))

    
(defun GDGlobalsGDResources.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GDGlobalsGDResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GDGlobalsGDResources.jstatic_instance) (GDGlobalsGDResources.jnew_0))))
        (return-from jreturn (GDGlobalsGDResources.jstatic_instance)))))

    
(defun GDGlobalsGDResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGlobalsGDResources.jstatic_instance)))))

    
(defun GDGlobalsGDResources.jnew_0 ()
  (let ((this (make-instance 'GDGlobalsGDResources)))
    (GDGlobalsGDResources.jinit_0 this)
    this))

(defun GDGlobalsGDResources.jinit_0 (this)
  (declare (ignorable this))
  (let (_features _openGLFeatureFactory _isThreed _scale _colorAsInt _basicColor _size)
  (declare (ignorable _features _openGLFeatureFactory _isThreed _scale _colorAsInt _basicColor _size))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GDGlobalSpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_animationInterfaceFactoryInterfaceFactory) (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf _isThreed nil)
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (setf _isThreed t)))
        (jm_init_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceFactory) (JR.i32 (- 1)))
        (setf _scale (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (setf _colorAsInt 0)
        (setf _basicColor nil)
        (setf _size 0)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)
(JR.inheritStatics "GDGlobalsGDResources" "SpecialAnimation")


(JR.classPackage "GDGlobalsGDResources" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
