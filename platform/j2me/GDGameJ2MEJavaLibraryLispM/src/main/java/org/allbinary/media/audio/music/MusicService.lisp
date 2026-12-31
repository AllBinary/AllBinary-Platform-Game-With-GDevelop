;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio.music

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MusicService (BaseMusicService)
  ())

(defun MusicService.jnew_0 ()
  (let ((this (make-instance 'MusicService)))
    (MusicService.jinit_0 this)
    this))

(defun MusicService.jinit_0 (this)
  (JR.superInit "BaseMusicService" 0 this)
  this)
(JR.inheritStatics "MusicService" "BaseMusicService")


(JR.classPackage "MusicService" "org.allbinary.media.audio.music")

