;;;; 
;;;; To change this template, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDFlagResources (FlagGameResources)
  ())

(defvar GDFlagResources.jcell_instance :jnone)
(defun GDFlagResources.jstatic_instance ()
  (when (eq GDFlagResources.jcell_instance :jnone) (setf GDFlagResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GDFlagResources.jcell_instance)
(defun (setf GDFlagResources.jstatic_instance) (value) (setf GDFlagResources.jcell_instance value))

    
(defun GDFlagResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GDFlagResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GDFlagResources.jstatic_instance) (GDFlagResources.jnew_0))))
        (return-from jreturn (GDFlagResources.jstatic_instance)))))

    
(defun GDFlagResources.jnew_0 ()
  (let ((this (make-instance 'GDFlagResources)))
    (GDFlagResources.jinit_0 this)
    this))

(defun GDFlagResources.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "FlagGameResources" 0 this)
  (let (_ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE)
  (declare (ignorable _ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE))
    (block jreturn
        (setf _ROOT "/gd_flag")
        (setf _SMALL "_64_by_64.png")
        (setf _MEDIUM _SMALL)
        (setf _SIZE_FOUR _SMALL)
        (setf _SIZE_FIVE _SMALL)
        (setf _SIZE_SIX _SMALL)
        (setf _SIZE (vector _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX))
        (JR.superCall (quote FlagGameResources) (function jm_init_2) this _ROOT _SIZE)
        (setf (JR.lexicalField this 'f_NAME) "Player Waypoint")))
  this)
(JR.inheritStatics "GDFlagResources" "FlagGameResources")


(JR.classPackage "GDFlagResources" "org.allbinary.game.layer")

