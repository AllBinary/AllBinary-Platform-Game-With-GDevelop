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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCustomGameLayerFactory (GDGameLayerFactory)
  ((f_primitiveDrawingAnimationFactory :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)))

    
(defun GDCustomGameLayerFactory.jnew_10 (_primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
  (declare (ignorable _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory))
  (let ((this (make-instance 'GDCustomGameLayerFactory)))
    (GDCustomGameLayerFactory.jinit_10 this _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
    this))

(defun GDCustomGameLayerFactory.jinit_10 (this _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory)
  (declare (ignorable this _primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDGameLayerFactory" 10 this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory t)
    
    
     nil)
        (setf (JR.lexicalField this 'f_primitiveDrawingAnimationFactory) _primitiveDrawingAnimationFactory)
        (setf (JR.lexicalField this 'f_width) (jm_getWidth_0 _layerInfo))
        (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 _layerInfo))))
  this)

    
(unless (fboundp 'jm_create_6) (defgeneric jm_create_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_create_6 ((this GDCustomGameLayerFactory) _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior)
  (declare (ignorable this _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_create_6 (call-next-method)))
  (when (and _collidableBehavior (next-method-p) (find-class 'GDConditionWithGroupActions nil) (not (typep _collidableBehavior 'GDConditionWithGroupActions))) (return-from jm_create_6 (call-next-method)))
  (let (_stringUtil _gdObjectWidth _gdObjectHeight _rectangle _gameLayer)
  (declare (ignorable _stringUtil _gdObjectWidth _gdObjectHeight _rectangle _gameLayer))
    (block jreturn
        (if (not (JR.startsWith _name (slot-value _gdObject 'f_name)))
            (progn
            (setf _stringUtil (StringUtil.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) _name) " 0GDObject name: ") (slot-value _gdObject 'f_name)) " animationInterfaceFactoryInterfaceArray size: ") (length (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray))) " animationInterfaceFactoryInterfaceArray[0]: ") (jm_toString_1 _stringUtil (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0)))) this "create" (JR.newException "Exception"))))
        (setf _gdObjectWidth (jm_Width_1 _gdObject nil))
        (setf _gdObjectHeight (jm_Height_1 _gdObject nil))
        (if (and (and (/= _gdObjectWidth 0) (/= _gdObjectHeight 0)) (or (/= (JR.lexicalField this 'f_width) _gdObjectWidth) (/= (JR.lexicalField this 'f_height) _gdObjectHeight)))
            (progn
            (jm_setWidth_1 (JR.lexicalField this 'f_layerInfo) _gdObjectWidth)
            (jm_setHeight_1 (JR.lexicalField this 'f_layerInfo) _gdObjectHeight))
            (progn
            (jm_setWidth_1 (JR.lexicalField this 'f_layerInfo) (JR.lexicalField this 'f_width))
            (jm_setHeight_1 (JR.lexicalField this 'f_layerInfo) (JR.lexicalField this 'f_height))))
        (setf _rectangle (jm_init_3 this _gdObject _scaleX _scaleY))
        (setf _gameLayer (GDCustomGameLayer.jnew_15 _layoutIndex (jm_getInstance_1 (JR.lexicalField this 'f_primitiveDrawingAnimationFactory) 0) (JR.lexicalField this 'f_gameLayerList) (JR.lexicalField this 'f_gameLayerDestroyedList) (JR.lexicalField this 'f_behaviorList) (RemoteInfo.jstatic_REMOTE_INFO) (JR.lexicalField this 'f_groupInterface) _name (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_proceduralAnimationInterfaceFactoryInterfaceArray) _rectangle (JR.lexicalField this 'f_rectangleArrayOfArrays) _gdObject (jm_create_0 (JR.lexicalField this 'f_animationBehaviorFactory)) (JR.lexicalField this 'f_resetAnimationBehavior)))
        (if (jm_hasCollisionMask_0 _gameLayer)
            (progn
            (jm_setCollidableInferface_1 _gameLayer (GDCustomMaskCollidableBehavior.jnew_2 _collidableBehavior t)))
            (progn
            (jm_setCollidableInferface_1 _gameLayer (GDCustomCollidableBehavior.jnew_2 _collidableBehavior t))))
        (return-from jreturn _gameLayer))))

    
(unless (fboundp 'jm_init_3) (defgeneric jm_init_3 (this p1 p2 p3)))
(defmethod jm_init_3 ((this GDCustomGameLayerFactory) _gdObject _scaleX _scaleY)
  (declare (ignorable this _gdObject _scaleX _scaleY))
  (let (_rectangle)
  (declare (ignorable _rectangle))
    (block jreturn
        (jm_updateScale_2 _gdObject _scaleX _scaleY)
        (setf _rectangle (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (JR.i32 (* (coerce (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) 'single-float) _scaleX)) (JR.i32 (* (coerce (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo)) 'single-float) _scaleY))))
        (return-from jreturn _rectangle))))
(JR.inheritStatics "GDCustomGameLayerFactory" "GDGameLayerFactory")


(JR.classPackage "GDCustomGameLayerFactory" "org.allbinary.game.layer")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
