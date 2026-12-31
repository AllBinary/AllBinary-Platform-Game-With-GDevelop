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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.level

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGamePhase1LevelBuilder (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_COLORS :initform nil)
   (f_gdResources :initform nil)
   (f_layerManager :initform nil)
   (f_generatedWidth :initform 0)
   (f_generatedHeight :initform 0)))

(JR.registerInterfaces (quote GDGamePhase1LevelBuilder) (quote (LayerInterfaceVisitor )))

    
(defun GDGamePhase1LevelBuilder.jnew_1 (_layerManager)
  (declare (ignorable _layerManager))
  (let ((this (make-instance 'GDGamePhase1LevelBuilder)))
    (GDGamePhase1LevelBuilder.jinit_1 this _layerManager)
    this))

(defun GDGamePhase1LevelBuilder.jinit_1 (this _layerManager)
  (declare (ignorable this _layerManager))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_COLORS) (vector (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN)))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_layerManager) _layerManager)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGamePhase1LevelBuilder))
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _layerInterfaceFactory _artificialIntelligenceInterfaceFactoryInterfaceFactory)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _layerInterfaceFactory _artificialIntelligenceInterfaceFactoryInterfaceFactory))
    (block jreturn
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (setf _layerInterfaceFactory (LayerInterfaceFactory.jm_getInstance_0))
        (jm_init_0 _layerInterfaceFactory)
        (setf (slot-value (TempMovementBehaviorFactory.jm_getInstance_0) 'f_movementBehavior) (TempNoMapMovementBehavior.jm_getInstance_0))
        (setf _artificialIntelligenceInterfaceFactoryInterfaceFactory (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (jm_clear_0 _artificialIntelligenceInterfaceFactoryInterfaceFactory))))

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GDGamePhase1LevelBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_init_0 this))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this GDGamePhase1LevelBuilder) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (jm_setVisible_1 _layerInterface t)
        (jm_append_1 (JR.lexicalField this 'f_layerManager) _layerInterface))))
(JR.inheritStatics "GDGamePhase1LevelBuilder" "LayerInterfaceVisitor")


(JR.classPackage "GDGamePhase1LevelBuilder" "org.allbinary.game.level")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.level

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameTitleLevelBuilder (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_COLORS :initform nil)
   (f_gdResources :initform nil)
   (f_layerManager :initform nil)
   (f_generatedWidth :initform 0)
   (f_generatedHeight :initform 0)))

(JR.registerInterfaces (quote GDGameTitleLevelBuilder) (quote (LayerInterfaceVisitor )))

    
(defun GDGameTitleLevelBuilder.jnew_1 (_layerManager)
  (declare (ignorable _layerManager))
  (let ((this (make-instance 'GDGameTitleLevelBuilder)))
    (GDGameTitleLevelBuilder.jinit_1 this _layerManager)
    this))

(defun GDGameTitleLevelBuilder.jinit_1 (this _layerManager)
  (declare (ignorable this _layerManager))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_COLORS) (vector (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN)))
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_layerManager) _layerManager)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameTitleLevelBuilder))
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _layerInterfaceFactory _artificialIntelligenceInterfaceFactoryInterfaceFactory)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _layerInterfaceFactory _artificialIntelligenceInterfaceFactoryInterfaceFactory))
    (block jreturn
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (setf _layerInterfaceFactory (LayerInterfaceFactory.jm_getInstance_0))
        (jm_init_0 _layerInterfaceFactory)
        (setf (slot-value (TempMovementBehaviorFactory.jm_getInstance_0) 'f_movementBehavior) (TempNoMapMovementBehavior.jm_getInstance_0))
        (setf _artificialIntelligenceInterfaceFactoryInterfaceFactory (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance_0))
        (jm_clear_0 _artificialIntelligenceInterfaceFactoryInterfaceFactory))))

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GDGameTitleLevelBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_init_0 this))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this GDGameTitleLevelBuilder) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (jm_setVisible_1 _layerInterface t)
        (jm_append_1 (JR.lexicalField this 'f_layerManager) _layerInterface))))
(JR.inheritStatics "GDGameTitleLevelBuilder" "LayerInterfaceVisitor")


(JR.classPackage "GDGameTitleLevelBuilder" "org.allbinary.game.level")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
