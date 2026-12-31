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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCustomGameLayer (GDGameLayer)
  ((f_basicGeographicMapUtil :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_scale :initform 0.0f0)))

(JR.registerInterfaces (quote GDCustomGameLayer) (quote (TopViewCharacterInterface )))

    
(defun GDCustomGameLayer.jnew_15 (_layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
  (declare (ignorable _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior))
  (let ((this (make-instance 'GDCustomGameLayer)))
    (GDCustomGameLayer.jinit_15 this _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
    this))

(defun GDCustomGameLayer.jinit_15 (this _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior)
  (declare (ignorable this _layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior))
  (let (_features _openGLFeatureFactory _isThreed)
  (declare (ignorable _features _openGLFeatureFactory _isThreed))
    (block jreturn
        (progn (JR.superInit "GDGameLayer" 16 this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList (VelocityProperties.jnew_2 9600 9600) _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (ViewPosition.jm_getInstanceD_0) _gdObject _animationBehavior _resetAnimationBehavior)
    (setf (slot-value this 'f_basicGeographicMapUtil) (BasicGeographicMapUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
     nil)
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf _isThreed nil)
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (setf _isThreed t)))
        (if (= _layoutIndex 0)
            (progn
            (jm_handleLayout0_0 this)
            (setf (JR.lexicalField this 'f_scale) (jm_getScaleThreed_1 (GDConfig.jm_getInstance_0) (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale)))))
        (if (= _layoutIndex 1)
            (progn
            (jm_handleLayout1_0 this)
            (setf (JR.lexicalField this 'f_scale) (jm_getScaleThreed_1 (GDConfig.jm_getInstance_0) (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale)))))))
  this)

    
(unless (fboundp 'jm_onMeasure_0) (defgeneric jm_onMeasure_0 (this)))
(defmethod jm_onMeasure_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let (_textInterface)
  (declare (ignorable _textInterface))
    (block jreturn
        (setf _textInterface (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (JR.i32 (/ (coerce (jm_getWidth_0 _textInterface) 'single-float) (JR.lexicalField this 'f_scale))))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) (jm_getFontHeight_0 _textInterface))
        (jm_setWidth_1 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_width))
        (jm_setHeight_1 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))))

    
(unless (fboundp 'jm_upp_0) (defgeneric jm_upp_0 (this)))
(defmethod jm_upp_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_leftp_0) (defgeneric jm_leftp_0 (this)))
(defmethod jm_leftp_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_rightp_0) (defgeneric jm_rightp_0 (this)))
(defmethod jm_rightp_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_terrainMove_4) (defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(defmethod jm_terrainMove_4 ((this GDCustomGameLayer) _geographicMapInterfaceArray _geographicMapCellTypeArray _dx _dy)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _dx _dy))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_terrainEvent_5) (defgeneric jm_terrainEvent_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_terrainEvent_5 ((this GDCustomGameLayer) _dx _dy _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _dx _dy _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setValue_1) (defgeneric jm_setValue_1 (this p1)))
(defmethod jm_setValue_1 ((this GDCustomGameLayer) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (jm_setValue_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 this)) _value))))

    
(unless (fboundp 'jm_Value_0) (defgeneric jm_Value_0 (this)))
(defmethod jm_Value_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_Value_0 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 this)))))))

    
(unless (fboundp 'jm_handleLayout0_0) (defgeneric jm_handleLayout0_0 (this)))
(defmethod jm_handleLayout0_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_handleLayout1_0) (defgeneric jm_handleLayout1_0 (this)))
(defmethod jm_handleLayout1_0 ((this GDCustomGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDCustomGameLayer" "GDGameLayer")
(JR.inheritStatics "GDCustomGameLayer" "TopViewCharacterInterface")


(JR.classPackage "GDCustomGameLayer" "org.allbinary.game.layer")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
