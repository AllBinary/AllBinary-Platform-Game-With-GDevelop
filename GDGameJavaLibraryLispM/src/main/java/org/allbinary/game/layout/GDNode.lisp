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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDNode (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_nodeStatsFactory :initform nil)
   (f_currentRunnable :initform nil)
   (f_matchedForElse :initform nil)
   (f_name :initform 0)))

    
(defun GDNode.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'GDNode)))
    (GDNode.jinit_1 this _name)
    this))

(defun GDNode.jinit_1 (this _name)
  (declare (ignorable this _name))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_currentRunnable) (NullRunnable.jm_getInstance_0))
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_name) _name)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processExtensionParams_4) (defgeneric jm_processExtensionParams_4 (this p1 p2 p3 p4)))
(defmethod jm_processExtensionParams_4 ((this GDNode) _objecArray _intArray _longArray _floatArray)
  (declare (ignorable this _objecArray _intArray _longArray _floatArray))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processStats_0) (defgeneric jm_processStats_0 (this)))
(defmethod jm_processStats_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 2 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processStatsE_0) (defgeneric jm_processStatsE_0 (this)))
(defmethod jm_processStatsE_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 3 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processReleased_0) (defgeneric jm_processReleased_0 (this)))
(defmethod jm_processReleased_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_processReleasedStats_0 this)
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processReleasedStats_0) (defgeneric jm_processReleasedStats_0 (this)))
(defmethod jm_processReleasedStats_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 4 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processGameKey_1) (defgeneric jm_processGameKey_1 (this p1)))
(defmethod jm_processGameKey_1 ((this GDNode) _gameKeyEvent)
  (declare (ignorable this _gameKeyEvent))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(JR.defmethod jm_processReleased_1 ((this GDNode) _gameKeyEvent)
  (JR.overload (list
    (list (lambda ( _gameKeyEvent) 
  (let ()
    (block jreturn
        (return-from jreturn nil)))) (list "L:GameKeyEvent"))
    (list (lambda ( _keyAsInteger) 
  (let ()
    (block jreturn
        (return-from jreturn nil)))) (list "L:Integer"))) _gameKeyEvent))

    
(unless (fboundp 'jm_processKeyAsInteger_1) (defgeneric jm_processKeyAsInteger_1 (this p1)))
(defmethod jm_processKeyAsInteger_1 ((this GDNode) _keyAsInteger)
  (declare (ignorable this _keyAsInteger))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
    
(unless (fboundp 'jm_processMotion_2) (defgeneric jm_processMotion_2 (this p1 p2)))
(defmethod jm_processMotion_2 ((this GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processScrolling_2) (defgeneric jm_processScrolling_2 (this p1 p2)))
(defmethod jm_processScrolling_2 ((this GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processMotionStats_1) (defgeneric jm_processMotionStats_1 (this p1)))
(defmethod jm_processMotionStats_1 ((this GDNode) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 5 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processIndex_1) (defgeneric jm_processIndex_1 (this p1)))
(defmethod jm_processIndex_1 ((this GDNode) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processIndexStats_1) (defgeneric jm_processIndexStats_1 (this p1)))
(defmethod jm_processIndexStats_1 ((this GDNode) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 6 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processEnd_0) (defgeneric jm_processEnd_0 (this)))
(defmethod jm_processEnd_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processIndexEnd_2) (defgeneric jm_processIndexEnd_2 (this p1 p2)))
(defmethod jm_processIndexEnd_2 ((this GDNode) _index _createIndex)
  (declare (ignorable this _index _createIndex))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processEndStats_0) (defgeneric jm_processEndStats_0 (this)))
(defmethod jm_processEndStats_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 7 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processCreate_0) (defgeneric jm_processCreate_0 (this)))
(defmethod jm_processCreate_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if t
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processCreateWithGDObject_1) (defgeneric jm_processCreateWithGDObject_1 (this p1)))
(defmethod jm_processCreateWithGDObject_1 ((this GDNode) _gdObject)
  (declare (ignorable this _gdObject))
  (let ()
    (block jreturn
        (if t
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processCreateByName_3) (defgeneric jm_processCreateByName_3 (this p1 p2 p3)))
(defmethod jm_processCreateByName_3 ((this GDNode) _gdObject _createString _createIndex)
  (declare (ignorable this _gdObject _createString _createIndex))
  (let ()
    (block jreturn
        (if t
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processCreateGD_1) (defgeneric jm_processCreateGD_1 (this p1)))
(defmethod jm_processCreateGD_1 ((this GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
        (if t
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_processCreateStats_1) (defgeneric jm_processCreateStats_1 (this p1)))
(defmethod jm_processCreateStats_1 ((this GDNode) _gdObject)
  (declare (ignorable this _gdObject))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 10 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processReleasedStats_1) (defgeneric jm_processReleasedStats_1 (this p1)))
(defmethod jm_processReleasedStats_1 ((this GDNode) _gdObject)
  (declare (ignorable this _gdObject))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 11 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processGD_1) (defgeneric jm_processGD_1 (this p1)))
(defmethod jm_processGD_1 ((this GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
        (jm_processGDStats_1 this _gameLayerArray)
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processGDStats_1) (defgeneric jm_processGDStats_1 (this p1)))
(defmethod jm_processGDStats_1 ((this GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_nodeStatsFactory) 14 (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_processGDGameLayer_3) (defgeneric jm_processGDGameLayer_3 (this p1 p2 p3)))
(defmethod jm_processGDGameLayer_3 ((this GDNode) _gameLayer _x _y)
  (declare (ignorable this _gameLayer _x _y))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processGDObject_3) (defgeneric jm_processGDObject_3 (this p1 p2 p3)))
(defmethod jm_processGDObject_3 ((this GDNode) _gdObject _x _y)
  (declare (ignorable this _gdObject _x _y))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processSub_0) (defgeneric jm_processSub_0 (this)))
(defmethod jm_processSub_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processMotionSub_2) (defgeneric jm_processMotionSub_2 (this p1 p2)))
(defmethod jm_processMotionSub_2 ((this GDNode) _motionGestureEvent _lastMotionGestureInput)
  (declare (ignorable this _motionGestureEvent _lastMotionGestureInput))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processArraySub_1) (defgeneric jm_processArraySub_1 (this p1)))
(defmethod jm_processArraySub_1 ((this GDNode) _gameLayerArray)
  (declare (ignorable this _gameLayerArray))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processC_0) (defgeneric jm_processC_0 (this)))
(defmethod jm_processC_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getReturnValue_0) (defgeneric jm_getReturnValue_0 (this)))
(defmethod jm_getReturnValue_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this GDNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i64 (JR.lexicalField this 'f_name))))))


(JR.classPackage "GDNode" "org.allbinary.game.layout")

