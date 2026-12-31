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

(defclass CallCountGDNodeStats (JObject)
  ((f_logUtil :initform nil)
   (f_TOTAL_CALLS :initform nil)
   (f_SIZE :initform 0)
   (f_totalCalls :initform nil)))

(defun CallCountGDNodeStats.jnew_0 ()
  (let ((this (make-instance 'CallCountGDNodeStats)))
    (CallCountGDNodeStats.jinit_0 this)
    this))

(defun CallCountGDNodeStats.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TOTAL_CALLS) "total calls: ")
    (setf (slot-value this 'f_SIZE) 16)
    (setf (slot-value this 'f_totalCalls) (JR.newArray 0 (JR.lexicalField this 'f_SIZE) 15000))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this CallCountGDNodeStats))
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
                (block jbreak (loop while (< _index 15000) do
                    (block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_totalCalls) _index2) _index) 0))
                    (setf _index (JR.i32 (+ _index 1)))))))
                (setf _index2 (JR.i32 (+ _index2 1)))))))))

    
(unless (fboundp 'jm_push_2) (defgeneric jm_push_2 (this p1 p2)))
(defmethod jm_push_2 ((this CallCountGDNodeStats) _index _name)
  (declare (ignorable this _index _name))
  (let ()
    (block jreturn
        (setf (aref (aref (JR.lexicalField this 'f_totalCalls) _index) _name) (JR.i32 (+ (aref (aref (JR.lexicalField this 'f_totalCalls) _index) _name) 1))))))

    
(unless (fboundp 'jm_log_1) (defgeneric jm_log_1 (this p1)))
(defmethod jm_log_1 ((this CallCountGDNodeStats) _stringBuilder)
  (declare (ignorable this _stringBuilder))
  (let (_commonStrings _commonSeps _index2 _index)
  (declare (ignorable _commonStrings _commonSeps _index2 _index))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (jm_delete_2 _stringBuilder 0 (jm_length_0 _stringBuilder))
        (jm_append_1 _stringBuilder (JR.lexicalField this 'f_TOTAL_CALLS))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (JR.lexicalField this 'f_SIZE)) do
                (block jcontinue
            (progn
                (setf _index2 0)
                (block jbreak (loop while (< _index2 15000) do
                    (block jcontinue
                (if (> (aref (aref (JR.lexicalField this 'f_totalCalls) _index) _index2) 20)
                    (progn
                    (jm_appendint_1 _stringBuilder _index)
                    (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_COLON))
                    (jm_appendint_1 _stringBuilder _index2)
                    (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_COLON))
                    (jm_appendlong_1 _stringBuilder (JR.i64 (aref (aref (JR.lexicalField this 'f_totalCalls) _index) _index2))))))
                    (setf _index2 (JR.i32 (+ _index2 1)))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_append_1 _stringBuilder (slot-value _commonSeps 'f_NEW_LINE))
        (if (> (jm_length_0 _stringBuilder) (JR.i32 (+ (length (JR.lexicalField this 'f_TOTAL_CALLS)) 1)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _stringBuilder) this (slot-value _commonStrings 'f_PROCESS)))))))


(JR.classPackage "CallCountGDNodeStats" "org.allbinary.game.layout")

