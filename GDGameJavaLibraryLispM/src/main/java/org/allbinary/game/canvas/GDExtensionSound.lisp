;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Literal audio referenced only by extension events has no scene-specific factory. 
(defclass GDExtensionSound (CompositeSound)
  ())

    
(defun GDExtensionSound.jnew_1 (_fileName)
  (declare (ignorable _fileName))
  (let ((this (make-instance 'GDExtensionSound)))
    (GDExtensionSound.jinit_1 this _fileName)
    this))

(defun GDExtensionSound.jinit_1 (this _fileName)
  (declare (ignorable this _fileName))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeSound" 1 this (JR.concat "resource:/wav/" _fileName)) nil)))
  this)
(JR.inheritStatics "GDExtensionSound" "CompositeSound")


(JR.classPackage "GDExtensionSound" "org.allbinary.game.canvas")

