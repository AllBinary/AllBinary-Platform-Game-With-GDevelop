;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDTiledLayerFactory (JObject)
  ((f_tileLayer :initform nil)
   (f_map :initform nil)
   (f_tileSetImage :initform nil)
   (f_debugColor :initform nil)
   (f_useAsMiniAllBinaryTiledLayerLateInit :initform nil)))

(JR.registerInterfaces (quote GDTiledLayerFactory) (quote (AllBinaryTiledLayerFactoryInterface )))

    
(defun GDTiledLayerFactory.jnew_5 (_tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
  (declare (ignorable _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor))
  (let ((this (make-instance 'GDTiledLayerFactory)))
    (GDTiledLayerFactory.jinit_5 this _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
    this))

(defun GDTiledLayerFactory.jinit_5 (this _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
  (declare (ignorable this _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor))
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_tileLayer) _tileLayer)
        (setf (JR.lexicalField this 'f_map) _map)
        (setf (JR.lexicalField this 'f_tileSetImage) _tileSetImage)
        (setf (JR.lexicalField this 'f_debugColor) _debugColor)))
  this)

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this GDTiledLayerFactory) _raceTrackInfo _raceTrackData)
  (declare (ignorable this _raceTrackInfo _raceTrackData))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_useAsMiniAllBinaryTiledLayerLateInit) (PlacementAllBinaryJ2METiledLayer.jnew_4 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.i32 (- 1))) (TiledLayer.jnew_5 (jm_getWidth_0 (JR.lexicalField this 'f_map)) (jm_getHeight_0 (JR.lexicalField this 'f_map)) (JR.lexicalField this 'f_tileSetImage) (jm_getTileWidth_0 (JR.lexicalField this 'f_map)) (jm_getTileHeight_0 (JR.lexicalField this 'f_map))) (jm_getMapArray_0 (JR.lexicalField this 'f_tileLayer)) (jm_intValue_0 (JR.lexicalField this 'f_debugColor))))
        (return-from jreturn (JR.lexicalField this 'f_useAsMiniAllBinaryTiledLayerLateInit)))))

    
(unless (fboundp 'jm_getMiniInstance_1) (defgeneric jm_getMiniInstance_1 (this p1)))
(defmethod jm_getMiniInstance_1 ((this GDTiledLayerFactory) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_useAsMiniAllBinaryTiledLayerLateInit)))))
(JR.inheritStatics "GDTiledLayerFactory" "AllBinaryTiledLayerFactoryInterface")


(JR.classPackage "GDTiledLayerFactory" "org.allbinary.game.map")

