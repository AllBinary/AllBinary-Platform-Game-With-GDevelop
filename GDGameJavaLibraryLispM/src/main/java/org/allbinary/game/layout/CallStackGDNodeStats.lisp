;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass CallStackGDNodeStats (JObject)
  ((f_logUtil :initform nil)
   (f_SIZE :initform 0)
   (f_callStack :initform nil)
   (f_total :initform 0)))

(defun CallStackGDNodeStats.jnew_0 ()
  (let ((this (make-instance 'CallStackGDNodeStats)))
    (CallStackGDNodeStats.jinit_0 this)
    this))

(defun CallStackGDNodeStats.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_SIZE) 16)
    (setf (slot-value this 'f_callStack) (JR.newArray 0 (JR.lexicalField this 'f_SIZE) 6000))
    (setf (slot-value this 'f_total) 0)
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this CallStackGDNodeStats))
  (declare (ignorable this))
  (let (_index _index2)
  (declare (ignorable _index _index2))
    (block jreturn
        (progn
            (setf _index2 0)
            (block jbreak (loop while (< _index2 (JR.lexicalField this 'f_SIZE)) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (JR.lexicalField this 'f_total)) do
                    (block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_callStack) _index2) _index) 0))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (setf (JR.lexicalField this 'f_total) 0))))

    
(unless (fboundp 'jm_push_2) (defgeneric jm_push_2 (this p1 p2)))
(defmethod jm_push_2 ((this CallStackGDNodeStats) _index _name)
  (declare (ignorable this _index _name))
  (let ()
    (block jreturn
        (setf (aref (aref (JR.lexicalField this 'f_callStack) _index) (prog1 (JR.lexicalField this 'f_total) (setf (JR.lexicalField this 'f_total) (JR.i32 (+ (JR.lexicalField this 'f_total) 1))))) _name))))

    
(unless (fboundp 'jm_log_2) (defgeneric jm_log_2 (this p1 p2)))
(defmethod jm_log_2 ((this CallStackGDNodeStats) _stringBuilder _anyType)
  (declare (ignorable this _stringBuilder _anyType))
  (let (_commonStrings _commonSeps _index _index2)
  (declare (ignorable _commonStrings _commonSeps _index _index2))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (jm_delete_2 _stringBuilder 0 (jm_length_0 _stringBuilder))
        (progn
            (setf _index2 0)
            (block jbreak (loop while (< _index2 (JR.lexicalField this 'f_total)) do
                (block jcontinue
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index (JR.lexicalField this 'f_SIZE)) do
                    (block jcontinue
                (if (not (eq (aref (aref (JR.lexicalField this 'f_callStack) _index) _index2) 0))
                    (progn
                    (jm_appendint_1 _stringBuilder _index2)
                    (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_COLON))
                    (jm_appendint_1 _stringBuilder _index)
                    (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_COLON))
                    (jm_appendint_1 _stringBuilder (JR.i32 (aref (aref (JR.lexicalField this 'f_callStack) _index) _index2)))
                    (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_SEMICOLON))
                    (if (> (jm_length_0 _stringBuilder) 256)
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _stringBuilder) _anyType (slot-value _commonStrings 'f_PROCESS))
                        (jm_delete_2 _stringBuilder 0 (jm_length_0 _stringBuilder)))))))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1))))))
        (if (> (jm_length_0 _stringBuilder) 0)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _stringBuilder) _anyType (slot-value _commonStrings 'f_PROCESS)))))))


(JR.classPackage "CallStackGDNodeStats" "org.allbinary.game.layout")

