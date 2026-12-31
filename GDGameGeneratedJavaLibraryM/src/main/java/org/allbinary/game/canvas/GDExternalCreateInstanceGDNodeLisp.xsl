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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;externalLayouts - externalLayoutsGDNodes
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;CreateInstance name=Phase1
(defclass GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defvar GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance :jnone)
(defun GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance ()
  (when (eq GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance :jnone) (setf GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance)
(defun (setf GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance) (value) (setf GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance value))

    
(defun GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance) (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jnew_0))))
        (return-from jreturn (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance)))))

    
(defun GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jnew_0 ()
  (let ((this (make-instance 'GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance)))
    (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jinit_0 this)
    this))

(defun GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jinit_0 (this)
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
(defmethod jm_init_2 ((this GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) _imageResources _resources)
  (declare (ignorable this _imageResources _resources))
  (let (_scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BaseX _BaseY _Base _index _stringBuilder _BaseGDGameLayer)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _baseLayerScale _abToGBUtil _allBinaryGameLayerManager _width _height _customScale _tempX _tempY _BaseX _BaseY _Base _index _stringBuilder _BaseGDGameLayer))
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
                (setf _width (jm_getWidth_0 (slot-value _imageResources 'f_BaseRectangle)))
                (setf _height (jm_getHeight_0 (slot-value _imageResources 'f_BaseRectangle)))
                (setf _customScale 1.0f0)
                (setf _tempX (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _tempY (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>f0 _baseLayerScale))
                (setf _BaseX (JR.i32 _tempX))
                (setf _BaseY (JR.i32 _tempY))
                (if (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY))
                    (progn
                    (jm_ensureCapacity_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) 1)))
                (setf _Base (jm_get_3 (slot-value (JR.lexicalField this 'f_gdObjectsFactory) 'f_BaseGDObjectFactory) _width _height (slot-value (JR.lexicalField this 'f_globals) 'f_BASE_OBJECT_NAME)))
                (jm_set_4 _Base (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _BaseX _BaseY 201)
                (setf (slot-value _Base 'f_customScale) _customScale)
                (setf _index (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList)))
                (setf _stringBuilder (StringMaker.jnew_0))
                (setf _BaseGDGameLayer (jm_create_6 (slot-value _resources 'f_BaseGDGameLayerFactory) 0 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_globals) 'f_BASE_OBJECT_NAME)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) _index)) _Base _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (jm_setAllBinaryGameLayerManager_1 _BaseGDGameLayer _allBinaryGameLayerManager)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) _BaseGDGameLayer)
                (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDInstanceGDGameLayerList) _BaseGDGameLayer)
                (jm_updateGDObject_1 _BaseGDGameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                (jm_insert_1 _allBinaryGameLayerManager _BaseGDGameLayer)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))


(JR.classPackage "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
