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
;;;; package org.allbinary.media.audio.music

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MusicManagerFactory (JObject)
  ())

(defun MusicManagerFactory.jnew_0 ()
  (let ((this (make-instance 'MusicManagerFactory)))
    (MusicManagerFactory.jinit_0 this)
    this))

(defun MusicManagerFactory.jinit_0 (this)
  this)

    
(defun MusicManagerFactory.jm_createMusicManager_1 (_list)
  (declare (ignorable _list))
  (let ()
    (block jreturn
        (return-from jreturn (MusicManager.jnew_2 "MusicService" _list)))))


(JR.classPackage "MusicManagerFactory" "org.allbinary.media.audio.music")

