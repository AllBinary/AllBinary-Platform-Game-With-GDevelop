;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.gd.layer.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AppShaderResources (JObject)
  ((f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER :initform nil)
   (f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER :initform nil)
   (f_VERTEX_ARRAY :initform nil)
   (f_FRAGMENT_ARRAY :initform nil)))

(defvar AppShaderResources.jcell_instance :jnone)
(defun AppShaderResources.jstatic_instance ()
  (when (eq AppShaderResources.jcell_instance :jnone) (setf AppShaderResources.jcell_instance (AppShaderResources.jnew_0)))
  AppShaderResources.jcell_instance)
(defun (setf AppShaderResources.jstatic_instance) (value) (setf AppShaderResources.jcell_instance value))

(defun AppShaderResources.jnew_0 ()
  (let ((this (make-instance 'AppShaderResources)))
    (AppShaderResources.jinit_0 this)
    this))

(defun AppShaderResources.jinit_0 (this)
    (setf (slot-value this 'f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER) "like2_fixed_pipeline_lighting_vertex_shader_glsl")
    (setf (slot-value this 'f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER) "like2_fixed_pipeline_lighting_fragment_shader_glsl")
    (setf (slot-value this 'f_VERTEX_ARRAY) (vector (JR.lexicalField this 'f_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)))
    (setf (slot-value this 'f_FRAGMENT_ARRAY) (vector (JR.lexicalField this 'f_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)))
  this)

    
(defun AppShaderResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AppShaderResources.jstatic_instance)))))

    
(unless (fboundp 'jm_getVertexShader_1) (defgeneric jm_getVertexShader_1 (this p1)))
(defmethod jm_getVertexShader_1 ((this AppShaderResources) _shaderIndex)
  (declare (ignorable this _shaderIndex))
  (let ()
    (block jreturn
        (return-from jreturn (aref (JR.lexicalField this 'f_VERTEX_ARRAY) _shaderIndex)))))

    
(unless (fboundp 'jm_getFragmentShader_1) (defgeneric jm_getFragmentShader_1 (this p1)))
(defmethod jm_getFragmentShader_1 ((this AppShaderResources) _shaderIndex)
  (declare (ignorable this _shaderIndex))
  (let ()
    (block jreturn
        (return-from jreturn (aref (JR.lexicalField this 'f_FRAGMENT_ARRAY) _shaderIndex)))))


(JR.classPackage "AppShaderResources" "org.allbinary.game.gd.layer.resources")

