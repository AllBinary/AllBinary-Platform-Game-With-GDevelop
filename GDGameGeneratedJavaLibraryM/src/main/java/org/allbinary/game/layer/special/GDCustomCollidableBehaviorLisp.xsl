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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCustomCollidableBehavior (CollidableBaseBehavior)
  ((f_stringUtil :initform nil)
   (f_conditionWIthGroupActions :initform nil)))

    
(defun GDCustomCollidableBehavior.jnew_2 (_collidableBehavior _collidable)
  (declare (ignorable _collidableBehavior _collidable))
  (let ((this (make-instance 'GDCustomCollidableBehavior)))
    (GDCustomCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
    this))

(defun GDCustomCollidableBehavior.jinit_2 (this _collidableBehavior _collidable)
  (declare (ignorable this _collidableBehavior _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableBaseBehavior" 1 this _collidable)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_conditionWIthGroupActions) _collidableBehavior)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (defgeneric jm_isCollision_2 (this p1 p2)))
(defmethod jm_isCollision_2 ((this GDCustomCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (when (and _collisionLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _collisionLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (let (_collisionMaskCustomGameLayer)
  (declare (ignorable _collisionMaskCustomGameLayer))
    (block jreturn
        (setf _collisionMaskCustomGameLayer _collisionLayer)
        (return-from jreturn (JR.superCall (quote CollidableBaseBehavior) (function jm_isCollision_2) this _ownerLayer _collisionLayer)))))

    
(unless (fboundp 'jm_isCollision2_2) (defgeneric jm_isCollision2_2 (this p1 p2)))
(defmethod jm_isCollision2_2 ((this GDCustomCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (let ()
    (block jreturn
        (if (&gt; (jm_size_0 (slot-value (slot-value (jm_getCollidableInferface_0 _collisionLayer) 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (if (not (eq (aref (jm_getGroupInterface_0 _ownerLayer) 0) (aref (jm_getGroupInterface_0 _collisionLayer) 0)))
                (progn
                (return-from jreturn (JR.superCall (quote CollidableBaseBehavior) (function jm_isCollision_2) this _ownerLayer _collisionLayer)))))
            (progn
            nil))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this GDCustomCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_collide_2 (call-next-method)))
  (when (and _collisionLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _collisionLayer 'CollidableCompositeLayer))) (return-from jm_collide_2 (call-next-method)))
  (let (_groupInterfaceArray _size _indexOfGroup _node _tempGameLayerUtil _index)
  (declare (ignorable _groupInterfaceArray _size _indexOfGroup _node _tempGameLayerUtil _index))
    (block jreturn
        (if (jm_isDestroyed_0 _collisionLayer)
            (progn
            (return-from jreturn)))
        (if (jm_isDestroyed_0 _ownerLayer)
            (progn
            (return-from jreturn)))
        (if (&gt; (jm_size_0 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (setf _groupInterfaceArray (jm_getGroupInterface_0 _collisionLayer))
            (setf _size (length _groupInterfaceArray))
            (setf _indexOfGroup 0)
            (setf _node nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (setf _indexOfGroup (jm_indexOf_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList) (aref _groupInterfaceArray _index)))
                (if (&gt;= _indexOfGroup 0)
                    (progn
                    (setf _node (jm_get_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_actionForGroupsList) _indexOfGroup))
                    (if t
                        (progn
                        (JR.throw (JR.newException "RuntimeException"))))
                    (setf _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
                    (jm_clear_0 _tempGameLayerUtil)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 0) _ownerLayer)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 1) _collisionLayer)
                    (jm_clear2_0 _tempGameLayerUtil))))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(defmethod jm_isCollisionInterface_2 ((this GDCustomCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollisionInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collideInterface_2) (defgeneric jm_collideInterface_2 (this p1 p2)))
(defmethod jm_collideInterface_2 ((this GDCustomCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_collideInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this))))

    
(unless (fboundp 'jm_toString_3) (defgeneric jm_toString_3 (this p1 p2 p3)))
(defmethod jm_toString_3 ((this GDCustomCollidableBehavior) _ownerLayer _collisionLayer _stringBuilder)
  (declare (ignorable this _ownerLayer _collisionLayer _stringBuilder))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (jm_getGroupInterface_0 _ownerLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (aref (jm_getGroupInterface_0 _ownerLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_append_1 _stringBuilder " != ")
        (setf _size (length (jm_getGroupInterface_0 _collisionLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (aref (jm_getGroupInterface_0 _collisionLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_toString_0 _stringBuilder)))))
(JR.inheritStatics "GDCustomCollidableBehavior" "CollidableBaseBehavior")


(JR.classPackage "GDCustomCollidableBehavior" "org.allbinary.game.layer.special")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
