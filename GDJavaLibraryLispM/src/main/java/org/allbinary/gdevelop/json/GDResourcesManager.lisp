;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDResourcesManager (JObject)
  ((f_logUtil :initform nil)
   (f_RESOURCES :initform nil)
   (f_resourceList :initform nil)))

(defvar GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER :jnone)
(defun GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER ()
  (when (eq GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER :jnone) (setf GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER (GDResourcesManager.jnew_1 (JSONObject.jstatic_NULL_JSONOBJECT))))
  GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER)
(defun (setf GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER) (value) (setf GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER value))

    
(defun GDResourcesManager.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDResourcesManager)))
    (GDResourcesManager.jinit_1 this _jsonObject)
    this))

(defun GDResourcesManager.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_RESOURCES) "GDResources: ")
    (setf (slot-value this 'f_resourceList) (BasicArrayListD.jnew_0))
  (let (_commonStrings _gdProjectStrings _resourceFactory _conditionJSONArray _size _nextJSONObject _index)
  (declare (ignorable _commonStrings _gdProjectStrings _resourceFactory _conditionJSONArray _size _nextJSONObject _index))
    (block jreturn
        (if (eq _jsonObject (JSONObject.jstatic_NULL_JSONOBJECT))
            (progn
            nil)
            (progn
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
            (setf _resourceFactory (GDResourceFactory.jm_getInstance_0))
            (setf _conditionJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _gdProjectStrings 'f_RESOURCES)))
            (setf _size (jm_length_0 _conditionJSONArray))
            (setf _nextJSONObject nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _nextJSONObject (jm_getJSONObject_1 _conditionJSONArray _index))
                (jm_add_1 (JR.lexicalField this 'f_resourceList) (jm_create_1 _resourceFactory _nextJSONObject)))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_RESOURCES) (JR.str (jm_size_0 (JR.lexicalField this 'f_resourceList)))) this (slot-value _commonStrings 'f_CONSTRUCTOR))))))
  this)


(JR.classPackage "GDResourcesManager" "org.allbinary.gdevelop.json")

