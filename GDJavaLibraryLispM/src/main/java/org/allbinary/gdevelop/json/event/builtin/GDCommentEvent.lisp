;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.event.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCommentEvent (GDEvent)
  ((f_r :initform 0)
   (f_g :initform 0)
   (f_b :initform 0)
   (f_textR :initform 0)
   (f_textG :initform 0)
   (f_textB :initform 0)
   (f_comment1 :initform nil)
   (f_comment2 :initform nil)))

    
(defun GDCommentEvent.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDCommentEvent)))
    (GDCommentEvent.jinit_2 this _type _jsonObject)
    this))

(defun GDCommentEvent.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_gdProjectStrings _colorJSONObject)
  (declare (ignorable _gdProjectStrings _colorJSONObject))
    (block jreturn
        (progn (JR.superInit "GDEvent" 2 this _type _jsonObject)
    
    
    
    
    
    
    
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _colorJSONObject (jm_getJSONObject_1 _jsonObject (slot-value _gdProjectStrings 'f_COLOR)))
        (setf (JR.lexicalField this 'f_r) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_R)))
        (setf (JR.lexicalField this 'f_g) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_G)))
        (setf (JR.lexicalField this 'f_b) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_B)))
        (setf (JR.lexicalField this 'f_textR) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_TEXT_R)))
        (setf (JR.lexicalField this 'f_textG) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_TEXT_G)))
        (setf (JR.lexicalField this 'f_textB) (jm_getInt_1 _colorJSONObject (slot-value _gdProjectStrings 'f_TEXT_B)))
        (setf (JR.lexicalField this 'f_comment1) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_COMMENT)))
        (if (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_COMMENT2))
            (progn
            (setf (JR.lexicalField this 'f_comment2) (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_COMMENT2))))
            (progn
            (setf (JR.lexicalField this 'f_comment2) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))))
  this)
(JR.inheritStatics "GDCommentEvent" "GDEvent")


(JR.classPackage "GDCommentEvent" "org.allbinary.gdevelop.json.event.builtin")

