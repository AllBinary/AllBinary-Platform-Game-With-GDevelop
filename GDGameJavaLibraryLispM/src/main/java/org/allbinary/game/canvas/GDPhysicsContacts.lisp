;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Preserve contacts that begin and end between two GDevelop event passes. 
(defclass GDPhysicsContacts (JObject)
  ((f_previous :initform nil)
   (f_current :initform nil)))

(defun GDPhysicsContacts.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsContacts)))
    (GDPhysicsContacts.jinit_0 this)
    this))

(defun GDPhysicsContacts.jinit_0 (this)
    (setf (slot-value this 'f_previous) (IdentityHashMap.jnew_0))
    (setf (slot-value this 'f_current) (IdentityHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_begin_1) (defgeneric jm_begin_1 (this p1)))
(defmethod jm_begin_1 ((this GDPhysicsContacts) _body)
  (declare (ignorable this _body))
  (let (_edge)
  (declare (ignorable _edge))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_previous))
        (progn
            (setf _edge (jm_getContactList_0 _body))
            (block jbreak (loop while (not (null _edge)) do
                (block jcontinue
            (if (jm_isTouching_0 (slot-value _edge 'f_contact))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_previous) (slot-value _edge 'f_other) t))))
                (setf _edge (slot-value _edge 'f_next)))))
        (jm_clear_0 (JR.lexicalField this 'f_current)))))

    
(unless (fboundp 'jm_sample_1) (defgeneric jm_sample_1 (this p1)))
(defmethod jm_sample_1 ((this GDPhysicsContacts) _body)
  (declare (ignorable this _body))
  (let (_edge)
  (declare (ignorable _edge))
    (block jreturn
        (progn
            (setf _edge (jm_getContactList_0 _body))
            (block jbreak (loop while (not (null _edge)) do
                (block jcontinue
            (if (jm_isTouching_0 (slot-value _edge 'f_contact))
                (progn
                (jm_put_2 (JR.lexicalField this 'f_current) (slot-value _edge 'f_other) t))))
                (setf _edge (slot-value _edge 'f_next))))))))

    
(unless (fboundp 'jm_touching_2) (defgeneric jm_touching_2 (this p1 p2)))
(defmethod jm_touching_2 ((this GDPhysicsContacts) _other _started)
  (declare (ignorable this _other _started))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_current) _other) (or (not _started) (not (jm_containsKey_1 (JR.lexicalField this 'f_previous) _other))))))))


(JR.classPackage "GDPhysicsContacts" "org.allbinary.game.canvas")

