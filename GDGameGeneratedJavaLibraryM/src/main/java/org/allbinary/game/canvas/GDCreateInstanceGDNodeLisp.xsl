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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game0CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game0CreateInstance.jcell_instance :jnone)
(defun GD0Game0CreateInstance.jstatic_instance ()
  (when (eq GD0Game0CreateInstance.jcell_instance :jnone) (setf GD0Game0CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game0CreateInstance.jcell_instance)
(defun (setf GD0Game0CreateInstance.jstatic_instance) (value) (setf GD0Game0CreateInstance.jcell_instance value))

    
(defun GD0Game0CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game0CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game0CreateInstance.jstatic_instance) (GD0Game0CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game0CreateInstance.jstatic_instance)))))

    
(defun GD0Game0CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game0CreateInstance)))
    (GD0Game0CreateInstance.jinit_0 this)
    this))

(defun GD0Game0CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game0CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ShipX _ShipY _Ship _index _stringBuilder _ShipGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ShipX _ShipY _Ship _index _stringBuilder _ShipGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_ShipRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_ShipRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _ShipX (JR.i32 _tempX))
                (setf _ShipY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) 1)))
                (setf _Ship (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_ShipGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_SHIP_OBJECT_NAME)))
                (jm_set_4 _Ship (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _ShipX _ShipY 201)
                (setf (slot-value _Ship 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _ShipGDGameLayer (jm_create_6 (slot-value _resources 'f_ShipGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_SHIP_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Ship _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _ShipGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _ShipGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDInstanceGDGameLayerList) _ShipGDGameLayer)
                (jm_updateGDObject_1 _ShipGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _ShipGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game0CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game1CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game1CreateInstance.jcell_instance :jnone)
(defun GD0Game1CreateInstance.jstatic_instance ()
  (when (eq GD0Game1CreateInstance.jcell_instance :jnone) (setf GD0Game1CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game1CreateInstance.jcell_instance)
(defun (setf GD0Game1CreateInstance.jstatic_instance) (value) (setf GD0Game1CreateInstance.jcell_instance value))

    
(defun GD0Game1CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game1CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game1CreateInstance.jstatic_instance) (GD0Game1CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game1CreateInstance.jstatic_instance)))))

    
(defun GD0Game1CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game1CreateInstance)))
    (GD0Game1CreateInstance.jinit_0 this)
    this))

(defun GD0Game1CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game1CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _LeftX _LeftY _Left _index _stringBuilder _LeftGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _LeftX _LeftY _Left _index _stringBuilder _LeftGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 128)
                (setf _height 128)
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _LeftX (JR.i32 _tempX))
                (setf _LeftY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) 1)))
                (setf _Left (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_LeftGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_LEFT_OBJECT_NAME)))
                (jm_set_4 _Left (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _LeftX _LeftY 604)
                (setf (slot-value _Left 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _LeftGDGameLayer (jm_create_6 (slot-value _resources 'f_LeftGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_LEFT_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Left _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _LeftGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) _LeftGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDInstanceGDGameLayerList) _LeftGDGameLayer)
                (jm_updateGDObject_1 _LeftGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _LeftGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game1CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game2CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game2CreateInstance.jcell_instance :jnone)
(defun GD0Game2CreateInstance.jstatic_instance ()
  (when (eq GD0Game2CreateInstance.jcell_instance :jnone) (setf GD0Game2CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game2CreateInstance.jcell_instance)
(defun (setf GD0Game2CreateInstance.jstatic_instance) (value) (setf GD0Game2CreateInstance.jcell_instance value))

    
(defun GD0Game2CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game2CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game2CreateInstance.jstatic_instance) (GD0Game2CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game2CreateInstance.jstatic_instance)))))

    
(defun GD0Game2CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game2CreateInstance)))
    (GD0Game2CreateInstance.jinit_0 this)
    this))

(defun GD0Game2CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game2CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _RightX _RightY _Right _index _stringBuilder _RightGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _RightX _RightY _Right _index _stringBuilder _RightGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 128)
                (setf _height 128)
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _RightX (JR.i32 _tempX))
                (setf _RightY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) 1)))
                (setf _Right (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_RightGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_RIGHT_OBJECT_NAME)))
                (jm_set_4 _Right (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _RightX _RightY 604)
                (setf (slot-value _Right 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _RightGDGameLayer (jm_create_6 (slot-value _resources 'f_RightGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_RIGHT_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Right _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _RightGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) _RightGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDInstanceGDGameLayerList) _RightGDGameLayer)
                (jm_updateGDObject_1 _RightGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _RightGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game2CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game3CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game3CreateInstance.jcell_instance :jnone)
(defun GD0Game3CreateInstance.jstatic_instance ()
  (when (eq GD0Game3CreateInstance.jcell_instance :jnone) (setf GD0Game3CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game3CreateInstance.jcell_instance)
(defun (setf GD0Game3CreateInstance.jstatic_instance) (value) (setf GD0Game3CreateInstance.jcell_instance value))

    
(defun GD0Game3CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game3CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game3CreateInstance.jstatic_instance) (GD0Game3CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game3CreateInstance.jstatic_instance)))))

    
(defun GD0Game3CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game3CreateInstance)))
    (GD0Game3CreateInstance.jinit_0 this)
    this))

(defun GD0Game3CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game3CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _FireX _FireY _Fire _index _stringBuilder _FireGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _FireX _FireY _Fire _index _stringBuilder _FireGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 128)
                (setf _height 128)
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _FireX (JR.i32 _tempX))
                (setf _FireY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) 1)))
                (setf _Fire (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_FireGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_FIRE_OBJECT_NAME)))
                (jm_set_4 _Fire (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _FireX _FireY 604)
                (setf (slot-value _Fire 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _FireGDGameLayer (jm_create_6 (slot-value _resources 'f_FireGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_FIRE_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Fire _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _FireGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) _FireGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDInstanceGDGameLayerList) _FireGDGameLayer)
                (jm_updateGDObject_1 _FireGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _FireGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game3CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game4CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game4CreateInstance.jcell_instance :jnone)
(defun GD0Game4CreateInstance.jstatic_instance ()
  (when (eq GD0Game4CreateInstance.jcell_instance :jnone) (setf GD0Game4CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game4CreateInstance.jcell_instance)
(defun (setf GD0Game4CreateInstance.jstatic_instance) (value) (setf GD0Game4CreateInstance.jcell_instance value))

    
(defun GD0Game4CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game4CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game4CreateInstance.jstatic_instance) (GD0Game4CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game4CreateInstance.jstatic_instance)))))

    
(defun GD0Game4CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game4CreateInstance)))
    (GD0Game4CreateInstance.jinit_0 this)
    this))

(defun GD0Game4CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game4CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _CountX _CountY _Count _index _stringBuilder _CountGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _CountX _CountY _Count _index _stringBuilder _CountGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_CountRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_CountRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _CountX (JR.i32 _tempX))
                (setf _CountY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) 1)))
                (setf _Count (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_CountGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_COUNT_OBJECT_NAME)))
                (jm_set_4 _Count (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _CountX _CountY 202)
                (setf (slot-value _Count 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _CountGDGameLayer (jm_create_6 (slot-value _resources 'f_CountGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_COUNT_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Count _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _CountGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) _CountGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDInstanceGDGameLayerList) _CountGDGameLayer)
                (jm_updateGDObject_1 _CountGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _CountGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game4CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game5CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game5CreateInstance.jcell_instance :jnone)
(defun GD0Game5CreateInstance.jstatic_instance ()
  (when (eq GD0Game5CreateInstance.jcell_instance :jnone) (setf GD0Game5CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game5CreateInstance.jcell_instance)
(defun (setf GD0Game5CreateInstance.jstatic_instance) (value) (setf GD0Game5CreateInstance.jcell_instance value))

    
(defun GD0Game5CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game5CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game5CreateInstance.jstatic_instance) (GD0Game5CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game5CreateInstance.jstatic_instance)))))

    
(defun GD0Game5CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game5CreateInstance)))
    (GD0Game5CreateInstance.jinit_0 this)
    this))

(defun GD0Game5CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game5CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ScoreNUMX _ScoreNUMY _ScoreNUM _index _stringBuilder _ScoreNUMGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ScoreNUMX _ScoreNUMY _ScoreNUM _index _stringBuilder _ScoreNUMGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 89)
                (setf _height 20)
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _ScoreNUMX (JR.i32 _tempX))
                (setf _ScoreNUMY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) 1)))
                (setf _ScoreNUM (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_ScoreNUMGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_SCORENUM_OBJECT_NAME)))
                (jm_set_4 _ScoreNUM (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _ScoreNUMX _ScoreNUMY 202)
                (setf (slot-value _ScoreNUM 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _ScoreNUMGDGameLayer (jm_create_6 (slot-value _resources 'f_ScoreNUMGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_SCORENUM_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _ScoreNUM _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _ScoreNUMGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) _ScoreNUMGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDInstanceGDGameLayerList) _ScoreNUMGDGameLayer)
                (jm_updateGDObject_1 _ScoreNUMGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _ScoreNUMGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game5CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game6CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game6CreateInstance.jcell_instance :jnone)
(defun GD0Game6CreateInstance.jstatic_instance ()
  (when (eq GD0Game6CreateInstance.jcell_instance :jnone) (setf GD0Game6CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game6CreateInstance.jcell_instance)
(defun (setf GD0Game6CreateInstance.jstatic_instance) (value) (setf GD0Game6CreateInstance.jcell_instance value))

    
(defun GD0Game6CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game6CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game6CreateInstance.jstatic_instance) (GD0Game6CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game6CreateInstance.jstatic_instance)))))

    
(defun GD0Game6CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game6CreateInstance)))
    (GD0Game6CreateInstance.jinit_0 this)
    this))

(defun GD0Game6CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game6CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ScoreTEXTX _ScoreTEXTY _ScoreTEXT _index _stringBuilder _ScoreTEXTGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _ScoreTEXTX _ScoreTEXTY _ScoreTEXT _index _stringBuilder _ScoreTEXTGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_ScoreTEXTRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_ScoreTEXTRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _ScoreTEXTX (JR.i32 _tempX))
                (setf _ScoreTEXTY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) 1)))
                (setf _ScoreTEXT (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_ScoreTEXTGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_SCORETEXT_OBJECT_NAME)))
                (jm_set_4 _ScoreTEXT (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _ScoreTEXTX _ScoreTEXTY 202)
                (setf (slot-value _ScoreTEXT 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _ScoreTEXTGDGameLayer (jm_create_6 (slot-value _resources 'f_ScoreTEXTGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_SCORETEXT_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _ScoreTEXT _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _ScoreTEXTGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) _ScoreTEXTGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDInstanceGDGameLayerList) _ScoreTEXTGDGameLayer)
                (jm_updateGDObject_1 _ScoreTEXTGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _ScoreTEXTGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game6CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game7CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game7CreateInstance.jcell_instance :jnone)
(defun GD0Game7CreateInstance.jstatic_instance ()
  (when (eq GD0Game7CreateInstance.jcell_instance :jnone) (setf GD0Game7CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game7CreateInstance.jcell_instance)
(defun (setf GD0Game7CreateInstance.jstatic_instance) (value) (setf GD0Game7CreateInstance.jcell_instance value))

    
(defun GD0Game7CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game7CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game7CreateInstance.jstatic_instance) (GD0Game7CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game7CreateInstance.jstatic_instance)))))

    
(defun GD0Game7CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game7CreateInstance)))
    (GD0Game7CreateInstance.jinit_0 this)
    this))

(defun GD0Game7CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game7CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BombTextNUMX _BombTextNUMY _BombTextNUM _index _stringBuilder _BombTextNUMGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BombTextNUMX _BombTextNUMY _BombTextNUM _index _stringBuilder _BombTextNUMGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_BombTextNUMRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_BombTextNUMRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _BombTextNUMX (JR.i32 _tempX))
                (setf _BombTextNUMY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) 1)))
                (setf _BombTextNUM (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_BombTextNUMGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_BOMBTEXTNUM_OBJECT_NAME)))
                (jm_set_4 _BombTextNUM (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _BombTextNUMX _BombTextNUMY 202)
                (setf (slot-value _BombTextNUM 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _BombTextNUMGDGameLayer (jm_create_6 (slot-value _resources 'f_BombTextNUMGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_BOMBTEXTNUM_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _BombTextNUM _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _BombTextNUMGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) _BombTextNUMGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDInstanceGDGameLayerList) _BombTextNUMGDGameLayer)
                (jm_updateGDObject_1 _BombTextNUMGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _BombTextNUMGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game7CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>;;;;layoutIndex=0
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0Game8CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0Game8CreateInstance.jcell_instance :jnone)
(defun GD0Game8CreateInstance.jstatic_instance ()
  (when (eq GD0Game8CreateInstance.jcell_instance :jnone) (setf GD0Game8CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0Game8CreateInstance.jcell_instance)
(defun (setf GD0Game8CreateInstance.jstatic_instance) (value) (setf GD0Game8CreateInstance.jcell_instance value))

    
(defun GD0Game8CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0Game8CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0Game8CreateInstance.jstatic_instance) (GD0Game8CreateInstance.jnew_0))))
        (return-from jreturn (GD0Game8CreateInstance.jstatic_instance)))))

    
(defun GD0Game8CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0Game8CreateInstance)))
    (GD0Game8CreateInstance.jinit_0 this)
    this))

(defun GD0Game8CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD0Game8CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BackgroundX _BackgroundY _Background _index _stringBuilder _BackgroundGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BackgroundX _BackgroundY _Background _index _stringBuilder _BackgroundGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 1000)
                (setf _height 600)
                (setf _customScale 1.0f0)
                (setf _tempX (* (coerce (JR.i32 (- 35)) 'single-float) _baseLayerScale))
                (setf _tempY (* (coerce (JR.i32 (- 32)) 'single-float) _baseLayerScale))
                (setf _BackgroundX (JR.i32 _tempX))
                (setf _BackgroundY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 1)))
                (setf _Background (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_BackgroundGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_BACKGROUND_OBJECT_NAME)))
                (jm_set_4 _Background (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _BackgroundX _BackgroundY 0)
                (setf (slot-value _Background 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _BackgroundGDGameLayer (jm_create_6 (slot-value _resources 'f_BackgroundGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_BACKGROUND_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Background _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _BackgroundGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) _BackgroundGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList) _BackgroundGDGameLayer)
                (jm_updateGDObject_1 _BackgroundGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _BackgroundGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0Game8CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>;;;;layoutIndex=1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Title
(defclass GD1Game0CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD1Game0CreateInstance.jcell_instance :jnone)
(defun GD1Game0CreateInstance.jstatic_instance ()
  (when (eq GD1Game0CreateInstance.jcell_instance :jnone) (setf GD1Game0CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1Game0CreateInstance.jcell_instance)
(defun (setf GD1Game0CreateInstance.jstatic_instance) (value) (setf GD1Game0CreateInstance.jcell_instance value))

    
(defun GD1Game0CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1Game0CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1Game0CreateInstance.jstatic_instance) (GD1Game0CreateInstance.jnew_0))))
        (return-from jreturn (GD1Game0CreateInstance.jstatic_instance)))))

    
(defun GD1Game0CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD1Game0CreateInstance)))
    (GD1Game0CreateInstance.jinit_0 this)
    this))

(defun GD1Game0CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1Game0CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _TitleX _TitleY _Title _index _stringBuilder _TitleGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _TitleX _TitleY _Title _index _stringBuilder _TitleGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 339)
                (setf _height 40)
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _TitleX (JR.i32 _tempX))
                (setf _TitleY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) 1)))
                (setf _Title (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_TitleGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_TITLE_OBJECT_NAME)))
                (jm_set_4 _Title (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _TitleX _TitleY 201)
                (setf (slot-value _Title 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _TitleGDGameLayer (jm_create_6 (slot-value _resources 'f_TitleGDGameLayerFactory) 1 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_TITLE_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Title _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _TitleGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) _TitleGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDInstanceGDGameLayerList) _TitleGDGameLayer)
                (jm_updateGDObject_1 _TitleGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _TitleGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD1Game0CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>;;;;layoutIndex=1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Title
(defclass GD1Game1CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD1Game1CreateInstance.jcell_instance :jnone)
(defun GD1Game1CreateInstance.jstatic_instance ()
  (when (eq GD1Game1CreateInstance.jcell_instance :jnone) (setf GD1Game1CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1Game1CreateInstance.jcell_instance)
(defun (setf GD1Game1CreateInstance.jstatic_instance) (value) (setf GD1Game1CreateInstance.jcell_instance value))

    
(defun GD1Game1CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1Game1CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1Game1CreateInstance.jstatic_instance) (GD1Game1CreateInstance.jnew_0))))
        (return-from jreturn (GD1Game1CreateInstance.jstatic_instance)))))

    
(defun GD1Game1CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD1Game1CreateInstance)))
    (GD1Game1CreateInstance.jinit_0 this)
    this))

(defun GD1Game1CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1Game1CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction2X _Instruction2Y _Instruction2 _index _stringBuilder _Instruction2GDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction2X _Instruction2Y _Instruction2 _index _stringBuilder _Instruction2GDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_Instruction2Rectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_Instruction2Rectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _Instruction2X (JR.i32 _tempX))
                (setf _Instruction2Y (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) 1)))
                (setf _Instruction2 (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_Instruction2GDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION2_OBJECT_NAME)))
                (jm_set_4 _Instruction2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _Instruction2X _Instruction2Y 202)
                (setf (slot-value _Instruction2 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _Instruction2GDGameLayer (jm_create_6 (slot-value _resources 'f_Instruction2GDGameLayerFactory) 1 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION2_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Instruction2 _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _Instruction2GDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) _Instruction2GDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDInstanceGDGameLayerList) _Instruction2GDGameLayer)
                (jm_updateGDObject_1 _Instruction2GDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _Instruction2GDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD1Game1CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>;;;;layoutIndex=1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Title
(defclass GD1Game2CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD1Game2CreateInstance.jcell_instance :jnone)
(defun GD1Game2CreateInstance.jstatic_instance ()
  (when (eq GD1Game2CreateInstance.jcell_instance :jnone) (setf GD1Game2CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1Game2CreateInstance.jcell_instance)
(defun (setf GD1Game2CreateInstance.jstatic_instance) (value) (setf GD1Game2CreateInstance.jcell_instance value))

    
(defun GD1Game2CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1Game2CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1Game2CreateInstance.jstatic_instance) (GD1Game2CreateInstance.jnew_0))))
        (return-from jreturn (GD1Game2CreateInstance.jstatic_instance)))))

    
(defun GD1Game2CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD1Game2CreateInstance)))
    (GD1Game2CreateInstance.jinit_0 this)
    this))

(defun GD1Game2CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1Game2CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BackgroundX _BackgroundY _Background _index _stringBuilder _BackgroundGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BackgroundX _BackgroundY _Background _index _stringBuilder _BackgroundGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width 1077)
                (setf _height 557)
                (setf _customScale 1.0f0)
                (setf _tempX (* (coerce (JR.i32 (- 15)) 'single-float) _baseLayerScale))
                (setf _tempY (* (coerce (JR.i32 (- 14)) 'single-float) _baseLayerScale))
                (setf _BackgroundX (JR.i32 _tempX))
                (setf _BackgroundY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 1)))
                (setf _Background (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_BackgroundGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_BACKGROUND_OBJECT_NAME)))
                (jm_set_4 _Background (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _BackgroundX _BackgroundY 197)
                (setf (slot-value _Background 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _BackgroundGDGameLayer (jm_create_6 (slot-value _resources 'f_BackgroundGDGameLayerFactory) 1 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_BACKGROUND_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Background _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _BackgroundGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) _BackgroundGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList) _BackgroundGDGameLayer)
                (jm_updateGDObject_1 _BackgroundGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _BackgroundGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD1Game2CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>;;;;layoutIndex=1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Title
(defclass GD1Game3CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD1Game3CreateInstance.jcell_instance :jnone)
(defun GD1Game3CreateInstance.jstatic_instance ()
  (when (eq GD1Game3CreateInstance.jcell_instance :jnone) (setf GD1Game3CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1Game3CreateInstance.jcell_instance)
(defun (setf GD1Game3CreateInstance.jstatic_instance) (value) (setf GD1Game3CreateInstance.jcell_instance value))

    
(defun GD1Game3CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1Game3CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1Game3CreateInstance.jstatic_instance) (GD1Game3CreateInstance.jnew_0))))
        (return-from jreturn (GD1Game3CreateInstance.jstatic_instance)))))

    
(defun GD1Game3CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD1Game3CreateInstance)))
    (GD1Game3CreateInstance.jinit_0 this)
    this))

(defun GD1Game3CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1Game3CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction1X _Instruction1Y _Instruction1 _index _stringBuilder _Instruction1GDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction1X _Instruction1Y _Instruction1 _index _stringBuilder _Instruction1GDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_Instruction1Rectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_Instruction1Rectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _Instruction1X (JR.i32 _tempX))
                (setf _Instruction1Y (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) 1)))
                (setf _Instruction1 (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_Instruction1GDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION1_OBJECT_NAME)))
                (jm_set_4 _Instruction1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _Instruction1X _Instruction1Y 204)
                (setf (slot-value _Instruction1 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _Instruction1GDGameLayer (jm_create_6 (slot-value _resources 'f_Instruction1GDGameLayerFactory) 1 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION1_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Instruction1 _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _Instruction1GDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) _Instruction1GDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDInstanceGDGameLayerList) _Instruction1GDGameLayer)
                (jm_updateGDObject_1 _Instruction1GDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _Instruction1GDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD1Game3CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>;;;;layoutIndex=1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Title
(defclass GD1Game4CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD1Game4CreateInstance.jcell_instance :jnone)
(defun GD1Game4CreateInstance.jstatic_instance ()
  (when (eq GD1Game4CreateInstance.jcell_instance :jnone) (setf GD1Game4CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1Game4CreateInstance.jcell_instance)
(defun (setf GD1Game4CreateInstance.jstatic_instance) (value) (setf GD1Game4CreateInstance.jcell_instance value))

    
(defun GD1Game4CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1Game4CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1Game4CreateInstance.jstatic_instance) (GD1Game4CreateInstance.jnew_0))))
        (return-from jreturn (GD1Game4CreateInstance.jstatic_instance)))))

    
(defun GD1Game4CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD1Game4CreateInstance)))
    (GD1Game4CreateInstance.jinit_0 this)
    this))

(defun GD1Game4CreateInstance.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GD1Game4CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction1bX _Instruction1bY _Instruction1b _index _stringBuilder _Instruction1bGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _Instruction1bX _Instruction1bY _Instruction1b _index _stringBuilder _Instruction1bGDGameLayer))
    (block jreturn
        (handler-case (progn
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _baseLayerScale _scale)
            (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
            (if t
                (progn
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_Instruction1bRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_Instruction1bRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _Instruction1bX (JR.i32 _tempX))
                (setf _Instruction1bY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) 1)))
                (setf _Instruction1b (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_Instruction1bGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION1B_OBJECT_NAME)))
                (jm_set_4 _Instruction1b (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _Instruction1bX _Instruction1bY 205)
                (setf (slot-value _Instruction1b 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _Instruction1bGDGameLayer (jm_create_6 (slot-value _resources 'f_Instruction1bGDGameLayerFactory) 1 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_INSTRUCTION1B_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Instruction1b _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _Instruction1bGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) _Instruction1bGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDInstanceGDGameLayerList) _Instruction1bGDGameLayer)
                (jm_updateGDObject_1 _Instruction1bGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _Instruction1bGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD1Game4CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
