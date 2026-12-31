;;;;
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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDWithAllBinaryCollidableBehavior (CollidableBaseBehavior)
  ((f_conditionWIthGroupActions :initform nil)
   (f_IS_COLLISION :initform nil)))

    
(defun GDWithAllBinaryCollidableBehavior.jnew_2 (_collidableBehavior _collidable)
  (declare (ignorable _collidableBehavior _collidable))
  (let ((this (make-instance 'GDWithAllBinaryCollidableBehavior)))
    (GDWithAllBinaryCollidableBehavior.jinit_2 this _collidableBehavior _collidable)
    this))

(defun GDWithAllBinaryCollidableBehavior.jinit_2 (this _collidableBehavior _collidable)
  (declare (ignorable this _collidableBehavior _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableBaseBehavior" 1 this _collidable)
    
    (setf (slot-value this 'f_IS_COLLISION) "isCollision") nil)
        (setf (JR.lexicalField this 'f_conditionWIthGroupActions) _collidableBehavior)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (defgeneric jm_isCollision_2 (this p1 p2)))
(defmethod jm_isCollision_2 ((this GDWithAllBinaryCollidableBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (when (and _collisionLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _collisionLayer 'CollidableCompositeLayer))) (return-from jm_isCollision_2 (call-next-method)))
  (let (_gdWithAllBinaryCollidableBehavior)
  (declare (ignorable _gdWithAllBinaryCollidableBehavior))
    (block jreturn
        (setf _gdWithAllBinaryCollidableBehavior (jm_getCollidableInferface_0 _collisionLayer))
        (if (> (jm_size_0 (slot-value (slot-value _gdWithAllBinaryCollidableBehavior 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (if (not (eq (aref (jm_getGroupInterface_0 _ownerLayer) 0) (aref (jm_getGroupInterface_0 _collisionLayer) 0)))
                (progn
                (if (not (eq _ownerLayer _collisionLayer))
                    (progn
                    (return-from jreturn (JR.superCall (quote CollidableBaseBehavior) (function jm_isCollision_2) this _ownerLayer _collisionLayer)))))))
            (progn
            nil))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this GDWithAllBinaryCollidableBehavior) _ownerLayer _collisionLayer)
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
        (if (> (jm_size_0 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList)) 0)
            (progn
            (setf _groupInterfaceArray (jm_getGroupInterface_0 _collisionLayer))
            (setf _size (length _groupInterfaceArray))
            (setf _indexOfGroup 0)
            (setf _node nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _indexOfGroup (jm_indexOf_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_groupWithActionsList) (aref _groupInterfaceArray _index)))
                (if (>= _indexOfGroup 0)
                    (progn
                    (setf _node (jm_get_1 (slot-value (JR.lexicalField this 'f_conditionWIthGroupActions) 'f_actionForGroupsList) _indexOfGroup))
                    (setf _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
                    (jm_clear_0 _tempGameLayerUtil)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 0) _ownerLayer)
                    (setf (aref (slot-value _tempGameLayerUtil 'f_gameLayerArray) 1) _collisionLayer)
                    (jm_clear2_0 _tempGameLayerUtil))))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(defmethod jm_isCollisionInterface_2 ((this GDWithAllBinaryCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_isCollisionInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this)
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collideInterface_2) (defgeneric jm_collideInterface_2 (this p1 p2)))
(defmethod jm_collideInterface_2 ((this GDWithAllBinaryCollidableBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (when (and _ownerLayer (next-method-p) (find-class 'CollidableCompositeLayer nil) (not (typep _ownerLayer 'CollidableCompositeLayer))) (return-from jm_collideInterface_2 (call-next-method)))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "No Longer Used" this))))

    
(unless (fboundp 'jm_toString_3) (defgeneric jm_toString_3 (this p1 p2 p3)))
(defmethod jm_toString_3 ((this GDWithAllBinaryCollidableBehavior) _ownerLayer _collisionLayer _stringBuilder)
  (declare (ignorable this _ownerLayer _collisionLayer _stringBuilder))
  (let (_stringUtil _size _index)
  (declare (ignorable _stringUtil _size _index))
    (block jreturn
        (setf _stringUtil (StringUtil.jm_getInstance_0))
        (setf _size (length (jm_getGroupInterface_0 _ownerLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 _stringUtil (aref (jm_getGroupInterface_0 _ownerLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_append_1 _stringBuilder " != ")
        (setf _size (length (jm_getGroupInterface_0 _collisionLayer)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (jm_toString_1 _stringUtil (aref (jm_getGroupInterface_0 _collisionLayer) _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_toString_0 _stringBuilder)))))
(JR.inheritStatics "GDWithAllBinaryCollidableBehavior" "CollidableBaseBehavior")


(JR.classPackage "GDWithAllBinaryCollidableBehavior" "org.allbinary.game.layer.special")

