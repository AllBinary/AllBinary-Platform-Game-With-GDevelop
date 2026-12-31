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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ((f_pointFactory :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)
   (f_animationScale :initform 0)))

    
(defun GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (_hashtable _rectangleHashtable _rectangleArrayHashtable)
  (declare (ignorable _hashtable _rectangleHashtable _rectangleArrayHashtable))
  (let ((this (make-instance 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
    this))

(defun GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 (this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (declare (ignorable this _hashtable _rectangleHashtable _rectangleArrayHashtable))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD0SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_scale) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) 1.0f0)
    (setf (slot-value this 'f_animationScale) 1) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_init_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (let (_NaN _angleIncrement)
  (declare (ignorable _NaN _angleIncrement))
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (setf _NaN 0)
            (setf _angleIncrement 1)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (= _level 1)
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features _graphicsFeatureFactory _openGLFeatureFactory)
  (declare (ignorable _features _graphicsFeatureFactory _openGLFeatureFactory))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (and (and (and (jm_isFeature_1 _features (slot-value _graphicsFeatureFactory 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value _graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS))) (jm_isDefault_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL))) (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ((f_pointFactory :initform nil)
   (f_specialAnimationResources :initform nil)
   (f_scale :initform 0.0f0)
   (f_halfScale :initform 0.0f0)
   (f_scaleTouchButtons :initform 0.0f0)
   (f_animationScale :initform 0)))

    
(defun GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (_hashtable _rectangleHashtable _rectangleArrayHashtable)
  (declare (ignorable _hashtable _rectangleHashtable _rectangleArrayHashtable))
  (let ((this (make-instance 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 this _hashtable _rectangleHashtable _rectangleArrayHashtable)
    this))

(defun GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_3 (this _hashtable _rectangleHashtable _rectangleArrayHashtable)
  (declare (ignorable this _hashtable _rectangleHashtable _rectangleArrayHashtable))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationResources) (GD1SpecialAnimationResources.jm_getInstance_0))
    (setf (slot-value this 'f_scale) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
    (setf (slot-value this 'f_halfScale) (/ (JR.lexicalField this 'f_scale) 2.0f0))
    (setf (slot-value this 'f_scaleTouchButtons) (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
    (setf (slot-value this 'f_animationScale) 1) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_init_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (let (_NaN _angleIncrement)
  (declare (ignorable _NaN _angleIncrement))
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (setf _NaN 0)
            (setf _angleIncrement 1)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (= _level 1)
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features _graphicsFeatureFactory _openGLFeatureFactory)
  (declare (ignorable _features _graphicsFeatureFactory _openGLFeatureFactory))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (and (and (and (jm_isFeature_1 _features (slot-value _graphicsFeatureFactory 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value _graphicsFeatureFactory 'f_IMAGE_TO_ARRAY_GRAPHICS))) (jm_isDefault_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL))) (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
