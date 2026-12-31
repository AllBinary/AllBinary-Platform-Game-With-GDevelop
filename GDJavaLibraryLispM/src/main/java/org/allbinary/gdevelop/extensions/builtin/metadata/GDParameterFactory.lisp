;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.metadata

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDParameterFactory (JObject)
  ((f_OBJECT :initform nil)
   (f_OBJECT_PTR :initform nil)
   (f_OBJECT_LIST :initform nil)
   (f_OBJECT_LIST_WITHOUT_PICKING :initform nil)
   (f_BEHAVIOR :initform nil)
   (f_NUMBER :initform nil)
   (f_EXPRESSION :initform nil)
   (f_CAMERA :initform nil)
   (f_FORCE_MULTIPLIER :initform nil)
   (f_STRING :initform nil)
   (f_LAYER :initform nil)
   (f_COLOR :initform nil)
   (f_FILE :initform nil)
   (f_JOY_AXIS :initform nil)
   (f_STRING_WITH_SELECTOR :initform nil)
   (f_SCENE_NAME :initform nil)
   (f_OBJECT_POINT_NAME :initform nil)
   (f_OBJECT_ANIMATION_NAME :initform nil)
   (f_VARIABLE :initform nil)
   (f_OBJECT_VAR :initform nil)
   (f_GLOBAL_VAR :initform nil)
   (f_SCENE_VAR :initform nil)
   (f_RELATIONAL_OPERATOR :initform nil)
   (f_OPERATOR :initform nil)
   (f_TRUE_OR_FALSE :initform nil)
   (f_YES_OR_NO :initform nil)))

(defvar GDParameterFactory.jcell_instance :jnone)
(defun GDParameterFactory.jstatic_instance ()
  (when (eq GDParameterFactory.jcell_instance :jnone) (setf GDParameterFactory.jcell_instance (GDParameterFactory.jnew_0)))
  GDParameterFactory.jcell_instance)
(defun (setf GDParameterFactory.jstatic_instance) (value) (setf GDParameterFactory.jcell_instance value))

(defun GDParameterFactory.jnew_0 ()
  (let ((this (make-instance 'GDParameterFactory)))
    (GDParameterFactory.jinit_0 this)
    this))

(defun GDParameterFactory.jinit_0 (this)
    (setf (slot-value this 'f_OBJECT) "anyType")
    (setf (slot-value this 'f_OBJECT_PTR) "objectPtr")
    (setf (slot-value this 'f_OBJECT_LIST) "objectList")
    (setf (slot-value this 'f_OBJECT_LIST_WITHOUT_PICKING) "objectListWithoutPicking")
    (setf (slot-value this 'f_BEHAVIOR) "behavior")
    (setf (slot-value this 'f_NUMBER) "number")
    (setf (slot-value this 'f_EXPRESSION) "expression")
    (setf (slot-value this 'f_CAMERA) "camera")
    (setf (slot-value this 'f_FORCE_MULTIPLIER) "forceMultiplier")
    (setf (slot-value this 'f_STRING) "string")
    (setf (slot-value this 'f_LAYER) "layer")
    (setf (slot-value this 'f_COLOR) "color")
    (setf (slot-value this 'f_FILE) "file")
    (setf (slot-value this 'f_JOY_AXIS) "joyaxis")
    (setf (slot-value this 'f_STRING_WITH_SELECTOR) "stringWithSelector")
    (setf (slot-value this 'f_SCENE_NAME) "sceneName")
    (setf (slot-value this 'f_OBJECT_POINT_NAME) "objectPointName")
    (setf (slot-value this 'f_OBJECT_ANIMATION_NAME) "objectAnimationName")
    (setf (slot-value this 'f_VARIABLE) "variable")
    (setf (slot-value this 'f_OBJECT_VAR) "objectvar")
    (setf (slot-value this 'f_GLOBAL_VAR) "globalvar")
    (setf (slot-value this 'f_SCENE_VAR) "scenevar")
    (setf (slot-value this 'f_RELATIONAL_OPERATOR) "relationalOperator")
    (setf (slot-value this 'f_OPERATOR) "operator")
    (setf (slot-value this 'f_TRUE_OR_FALSE) "trueorfale")
    (setf (slot-value this 'f_YES_OR_NO) "yesorno")
  this)

    
(defun GDParameterFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDParameterFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDParameterFactory) _parameterType)
  (declare (ignorable this _parameterType))
  (let ()
    (block jreturn
        (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_PTR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_PTR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_LIST)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_LIST)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_LIST_WITHOUT_PICKING)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_LIST_WITHOUT_PICKING)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_BEHAVIOR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_BEHAVIOR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_NUMBER)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_NUMBER)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_EXPRESSION)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_EXPRESSION)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_CAMERA)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_CAMERA)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_FORCE_MULTIPLIER)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_FORCE_MULTIPLIER)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_STRING)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_STRING)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_LAYER)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_LAYER)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_COLOR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_COLOR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_FILE)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_FILE)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_JOY_AXIS)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_JOY_AXIS)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_STRING_WITH_SELECTOR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_STRING_WITH_SELECTOR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_SCENE_NAME)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_SCENE_NAME)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_POINT_NAME)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_POINT_NAME)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_ANIMATION_NAME)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_ANIMATION_NAME)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_VARIABLE)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_VARIABLE)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_OBJECT_VAR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_OBJECT_VAR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_GLOBAL_VAR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_GLOBAL_VAR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_SCENE_VAR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_SCENE_VAR)))
            (if (eq (JR.compareTo _parameterType (JR.lexicalField this 'f_RELATIONAL_OPERATOR)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_RELATIONAL_OPERATOR)))
            (progn
            (JR.throw (JR.newException "RuntimeException")))))))))))))))))))))))))))))

    
(unless (fboundp 'jm_isObject_1) (defgeneric jm_isObject_1 (this p1)))
(defmethod jm_isObject_1 ((this GDParameterFactory) _parameterType)
  (declare (ignorable this _parameterType))
  (let ()
    (block jreturn
        (return-from jreturn (or (or (or (eq _parameterType (JR.lexicalField this 'f_OBJECT)) (eq _parameterType (JR.lexicalField this 'f_OBJECT_PTR))) (eq _parameterType (JR.lexicalField this 'f_OBJECT_LIST))) (eq _parameterType (JR.lexicalField this 'f_OBJECT_LIST_WITHOUT_PICKING)))))))

    
(unless (fboundp 'jm_isBehavior_1) (defgeneric jm_isBehavior_1 (this p1)))
(defmethod jm_isBehavior_1 ((this GDParameterFactory) _parameterType)
  (declare (ignorable this _parameterType))
  (let ()
    (block jreturn
        (return-from jreturn (eq _parameterType (JR.lexicalField this 'f_BEHAVIOR))))))

    
(unless (fboundp 'jm_isExpression_2) (defgeneric jm_isExpression_2 (this p1 p2)))
(defmethod jm_isExpression_2 ((this GDParameterFactory) _type _parameterType)
  (declare (ignorable this _type _parameterType))
  (let ()
    (block jreturn
        (if (eq _type (JR.lexicalField this 'f_NUMBER))
            (progn
            (return-from jreturn (or (or (eq _parameterType (JR.lexicalField this 'f_EXPRESSION)) (eq _parameterType (JR.lexicalField this 'f_CAMERA))) (eq _parameterType (JR.lexicalField this 'f_FORCE_MULTIPLIER)))))
            (if (eq _type "string")
            (progn
            (return-from jreturn (or (or (or (or (or (or (or (or (eq _parameterType (JR.lexicalField this 'f_STRING)) (eq _parameterType (JR.lexicalField this 'f_LAYER))) (eq _parameterType (JR.lexicalField this 'f_COLOR))) (eq _parameterType (JR.lexicalField this 'f_FILE))) (eq _parameterType (JR.lexicalField this 'f_JOY_AXIS))) (eq _parameterType (JR.lexicalField this 'f_STRING_WITH_SELECTOR))) (eq _parameterType (JR.lexicalField this 'f_SCENE_NAME))) (eq _parameterType (JR.lexicalField this 'f_OBJECT_POINT_NAME))) (eq _parameterType (JR.lexicalField this 'f_OBJECT_ANIMATION_NAME)))))
            (if (eq _type (JR.lexicalField this 'f_VARIABLE))
            (progn
            (return-from jreturn (or (or (eq _parameterType (JR.lexicalField this 'f_OBJECT_VAR)) (eq _parameterType (JR.lexicalField this 'f_GLOBAL_VAR))) (eq _parameterType (JR.lexicalField this 'f_SCENE_VAR))))))))
        (return-from jreturn nil))))


(JR.classPackage "GDParameterFactory" "org.allbinary.gdevelop.extensions.builtin.metadata")

