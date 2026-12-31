;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.sprite

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDContent (JObject)
  ((f_tilemapJsonFile :initform nil)
   (f_tilesetJsonFile :initform nil)
   (f_tilemapAtlasImage :initform nil)
   (f_displayMode :initform nil)
   (f_layerIndex :initform 0)
   (f_levelIndex :initform 0)
   (f_animationSpeedScale :initform nil)
   (f_animationFps :initform nil)
   (f_directionList :initform nil)))

    
(defun GDContent.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDContent)))
    (GDContent.jinit_1 this _jsonObject)
    this))

(defun GDContent.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_directionList) (BasicArrayListD.jnew_0))
  (let (_projectStrings _levelIndex)
  (declare (ignorable _projectStrings _levelIndex))
    (block jreturn
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_tilemapJsonFile) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_TILEMAP_JSON_FILE)))
        (setf (JR.lexicalField this 'f_tilesetJsonFile) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_TILESET_JSON_FILE)))
        (setf (JR.lexicalField this 'f_tilemapAtlasImage) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_TILEMAP_ATLAS_IMAGE)))
        (setf (JR.lexicalField this 'f_displayMode) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_DISPLAY_MODE)))
        (setf (JR.lexicalField this 'f_layerIndex) (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_LAYER_INDEX)))
        (setf _levelIndex 0)
        (if (jm_has_1 _jsonObject (slot-value _projectStrings 'f_LEVEL_INDEX))
            (progn
            (setf _levelIndex (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_LEVEL_INDEX)))))
        (setf (JR.lexicalField this 'f_levelIndex) _levelIndex)
        (setf (JR.lexicalField this 'f_animationSpeedScale) (JR.float (jm_getDouble_1 _jsonObject (slot-value _projectStrings 'f_ANIMATION_SPEED_SCALE))))
        (setf (JR.lexicalField this 'f_animationFps) (JR.float (jm_getDouble_1 _jsonObject (slot-value _projectStrings 'f_ANIMATION_FPS))))))
  this)


(JR.classPackage "GDContent" "org.allbinary.gdevelop.extensions.builtin.sprite")

