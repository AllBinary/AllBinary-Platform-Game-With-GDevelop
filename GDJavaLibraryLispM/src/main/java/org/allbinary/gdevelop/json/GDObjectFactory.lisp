;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDObjectFactory (JObject)
  ((f_SPRITE :initform nil)
   (f_TILE_MAP :initform nil)
   (f_PARTICLE_SYSTEM_PARTICLE_EMITTER :initform nil)))

(defvar GDObjectFactory.jcell_instance :jnone)
(defun GDObjectFactory.jstatic_instance ()
  (when (eq GDObjectFactory.jcell_instance :jnone) (setf GDObjectFactory.jcell_instance (GDObjectFactory.jnew_0)))
  GDObjectFactory.jcell_instance)
(defun (setf GDObjectFactory.jstatic_instance) (value) (setf GDObjectFactory.jcell_instance value))

(defun GDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GDObjectFactory)))
    (GDObjectFactory.jinit_0 this)
    this))

(defun GDObjectFactory.jinit_0 (this)
    (setf (slot-value this 'f_SPRITE) "Sprite")
    (setf (slot-value this 'f_TILE_MAP) "TileMap::TileMap")
    (setf (slot-value this 'f_PARTICLE_SYSTEM_PARTICLE_EMITTER) "ParticleSystem::ParticleEmitter")
  this)

    
(defun GDObjectFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDObjectFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this GDObjectFactory) _jsonObject)
  (declare (ignorable this _jsonObject))
  (let (_gdProjectStrings _type)
  (declare (ignorable _gdProjectStrings _type))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _type (jm_getString_1 _jsonObject (slot-value _gdProjectStrings 'f_TYPE)))
        (if (eq (JR.compareTo _type (JR.lexicalField this 'f_SPRITE)) 0)
            (progn
            (return-from jreturn (GDSpriteObject.jnew_2 (JR.lexicalField this 'f_SPRITE) _jsonObject)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_PARTICLE_SYSTEM_PARTICLE_EMITTER)) 0)
            (progn
            (return-from jreturn (GDParticleSystemParticleEmitterObject.jnew_2 (JR.lexicalField this 'f_PARTICLE_SYSTEM_PARTICLE_EMITTER) _jsonObject)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_TILE_MAP)) 0)
            (progn
            (return-from jreturn (GDTileMapObject.jnew_2 (JR.lexicalField this 'f_TILE_MAP) _jsonObject)))
            (progn
            (return-from jreturn (GDObject.jnew_2 _type _jsonObject)))))))))


(JR.classPackage "GDObjectFactory" "org.allbinary.gdevelop.json")

