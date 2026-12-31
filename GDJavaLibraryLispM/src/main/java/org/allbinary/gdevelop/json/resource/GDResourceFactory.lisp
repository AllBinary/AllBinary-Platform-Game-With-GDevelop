;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDResourceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_KIND :initform nil)
   (f_IMAGE :initform nil)
   (f_AUDIO :initform nil)
   (f_ATLAS :initform nil)
   (f_SPINE :initform nil)
   (f_MODEL_3D :initform nil)
   (f_FONT :initform nil)
   (f_VIDEO :initform nil)
   (f_JSON :initform nil)
   (f_BITMAP_FONT :initform nil)
   (f_TILE_MAP :initform nil)
   (f_TILE_SET :initform nil)))

(defvar GDResourceFactory.jcell_instance :jnone)
(defun GDResourceFactory.jstatic_instance ()
  (when (eq GDResourceFactory.jcell_instance :jnone) (setf GDResourceFactory.jcell_instance (GDResourceFactory.jnew_0)))
  GDResourceFactory.jcell_instance)
(defun (setf GDResourceFactory.jstatic_instance) (value) (setf GDResourceFactory.jcell_instance value))

(defun GDResourceFactory.jnew_0 ()
  (let ((this (make-instance 'GDResourceFactory)))
    (GDResourceFactory.jinit_0 this)
    this))

(defun GDResourceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_KIND) "kind")
    (setf (slot-value this 'f_IMAGE) "image")
    (setf (slot-value this 'f_AUDIO) "audio")
    (setf (slot-value this 'f_ATLAS) "atlas")
    (setf (slot-value this 'f_SPINE) "spine")
    (setf (slot-value this 'f_MODEL_3D) "model3D")
    (setf (slot-value this 'f_FONT) "font")
    (setf (slot-value this 'f_VIDEO) "video")
    (setf (slot-value this 'f_JSON) "json")
    (setf (slot-value this 'f_BITMAP_FONT) "bitmapFont")
    (setf (slot-value this 'f_TILE_MAP) "tilemap")
    (setf (slot-value this 'f_TILE_SET) "tileset")
  this)

    
(defun GDResourceFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDResourceFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDResourceFactory) _kind)
  (declare (ignorable this _kind))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (if (equal (JR.lexicalField this 'f_ATLAS) _kind)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_ATLAS))))
        (if (equal (JR.lexicalField this 'f_SPINE) _kind)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_SPINE))))
        (if (equal (JR.lexicalField this 'f_MODEL_3D) _kind)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_MODEL_3D))))
        (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_IMAGE)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_IMAGE)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_AUDIO)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_AUDIO)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_FONT)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_FONT)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_VIDEO)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_VIDEO)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_JSON)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_JSON)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_TILE_MAP)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_TILE_MAP)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_TILE_SET)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_TILE_SET)))
            (if (eq (JR.compareTo _kind (JR.lexicalField this 'f_BITMAP_FONT)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_BITMAP_FONT)))
            (progn
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) _kind this (slot-value _commonStrings 'f_CONSTRUCTOR))
            (JR.throw (JR.newException "RuntimeException" _kind))))))))))))))

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this GDResourceFactory) _jsonObject)
  (declare (ignorable this _jsonObject))
  (let (_kind)
  (declare (ignorable _kind))
    (block jreturn
        (setf _kind (jm_get_1 this (jm_getString_1 _jsonObject (JR.lexicalField this 'f_KIND))))
        (if (or (or (eq _kind (JR.lexicalField this 'f_ATLAS)) (eq _kind (JR.lexicalField this 'f_SPINE))) (eq _kind (JR.lexicalField this 'f_MODEL_3D)))
            (progn
            (return-from jreturn (GDResource.jnew_2 _kind _jsonObject))))
        (if (eq _kind (JR.lexicalField this 'f_IMAGE))
            (progn
            (return-from jreturn (GDImageResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_AUDIO))
            (progn
            (return-from jreturn (GDAudioResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_FONT))
            (progn
            (return-from jreturn (GDFontResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_VIDEO))
            (progn
            (return-from jreturn (GDVideoResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_JSON))
            (progn
            (return-from jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_TILE_MAP))
            (progn
            (return-from jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_TILE_SET))
            (progn
            (return-from jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq _kind (JR.lexicalField this 'f_BITMAP_FONT))
            (progn
            (return-from jreturn (GDBitmapFontResource.jnew_2 _kind _jsonObject)))
            (progn
            (JR.throw (JR.newException "RuntimeException" _kind))))))))))))))


(JR.classPackage "GDResourceFactory" "org.allbinary.gdevelop.json.resource")

