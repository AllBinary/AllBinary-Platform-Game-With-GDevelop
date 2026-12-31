;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; The host decides whether and how to provide speech recognition. 
(defclass GDVoiceRecognition (JObject)
  ((f_status :initform nil)
   (f_error :initform nil)
   (f_result :initform nil)
   (f_success :initform nil)
   (f_failed :initform nil)))

(defun GDVoiceRecognition.jnew_0 ()
  (let ((this (make-instance 'GDVoiceRecognition)))
    (GDVoiceRecognition.jinit_0 this)
    this))

(defun GDVoiceRecognition.jinit_0 (this)
    (setf (slot-value this 'f_status) "")
    (setf (slot-value this 'f_error) "")
    (setf (slot-value this 'f_result) "")
    
    
  this)

    
(unless (fboundp 'jm_listen_1) (defgeneric jm_listen_1 (this p1)))
(defmethod jm_listen_1 ((this GDVoiceRecognition) _language)
  (declare (ignorable this _language))
  (let ()
    (block jreturn
        (jm_reject_1 this "Speech recognition unavailable"))))

    
(unless (fboundp 'jm_begin_1) (defgeneric jm_begin_1 (this p1)))
(defmethod jm_begin_1 ((this GDVoiceRecognition) _message)
  (declare (ignorable this _message))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_success) nil)
        (setf (JR.lexicalField this 'f_failed) nil)
        (setf (JR.lexicalField this 'f_error) "")
        (setf (JR.lexicalField this 'f_result) "")
        (setf (JR.lexicalField this 'f_status) _message))))

    
(unless (fboundp 'jm_reject_1) (defgeneric jm_reject_1 (this p1)))
(defmethod jm_reject_1 ((this GDVoiceRecognition) _message)
  (declare (ignorable this _message))
  (let ()
    (block jreturn
        (jm_begin_1 this _message)
        (setf (JR.lexicalField this 'f_error) _message)
        (setf (JR.lexicalField this 'f_failed) t))))

    
(unless (fboundp 'jm_recognized_1) (defgeneric jm_recognized_1 (this p1)))
(defmethod jm_recognized_1 ((this GDVoiceRecognition) _text)
  (declare (ignorable this _text))
  (let ()
    (block jreturn
        (jm_begin_1 this "Recognized")
        (setf (JR.lexicalField this 'f_result) _text)
        (setf (JR.lexicalField this 'f_success) t))))

    
(unless (fboundp 'jm_success_0) (defgeneric jm_success_0 (this)))
(defmethod jm_success_0 ((this GDVoiceRecognition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_success)))))

    
(unless (fboundp 'jm_failed_0) (defgeneric jm_failed_0 (this)))
(defmethod jm_failed_0 ((this GDVoiceRecognition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_failed)))))

    
(unless (fboundp 'jm_status_0) (defgeneric jm_status_0 (this)))
(defmethod jm_status_0 ((this GDVoiceRecognition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_status)))))

    
(unless (fboundp 'jm_error_0) (defgeneric jm_error_0 (this)))
(defmethod jm_error_0 ((this GDVoiceRecognition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_error)))))

    
(unless (fboundp 'jm_result_0) (defgeneric jm_result_0 (this)))
(defmethod jm_result_0 ((this GDVoiceRecognition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_result)))))


(JR.classPackage "GDVoiceRecognition" "org.allbinary.game.canvas")

