;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameLayerManager (AllBinaryGameLayerManager)
  ((f_geographicMapInterfaceArray :initform nil)
   (f_geographicMapCellTypeArray :initform nil)
   (f_layout :initform 0)))

(JR.registerInterfaces (quote GDGameLayerManager) (quote (GeographicMapCompositeInterface )))

(defvar GDGameLayerManager.jcell_MAX_LEVEL :jnone)
(defun GDGameLayerManager.jstatic_MAX_LEVEL ()
  (when (eq GDGameLayerManager.jcell_MAX_LEVEL :jnone) (setf GDGameLayerManager.jcell_MAX_LEVEL 7))
  GDGameLayerManager.jcell_MAX_LEVEL)
(defun (setf GDGameLayerManager.jstatic_MAX_LEVEL) (value) (setf GDGameLayerManager.jcell_MAX_LEVEL value))

    
(defun GDGameLayerManager.jnew_3 (_backgroundBasicColor _foregroundBasicColor _gameInfo)
  (declare (ignorable _backgroundBasicColor _foregroundBasicColor _gameInfo))
  (let ((this (make-instance 'GDGameLayerManager)))
    (GDGameLayerManager.jinit_3 this _backgroundBasicColor _foregroundBasicColor _gameInfo)
    this))

(defun GDGameLayerManager.jinit_3 (this _backgroundBasicColor _foregroundBasicColor _gameInfo)
  (declare (ignorable this _backgroundBasicColor _foregroundBasicColor _gameInfo))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryGameLayerManager" 3 this _backgroundBasicColor _foregroundBasicColor _gameInfo)
    (setf (slot-value this 'f_geographicMapInterfaceArray) (BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (setf (slot-value this 'f_geographicMapCellTypeArray) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
    (setf (slot-value this 'f_layout) 0) nil)))
  this)

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this GDGameLayerManager) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (if (null _layerInterface)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Remove: null" this "remove")
            (return-from jreturn)))
        (JR.superCall (quote AllBinaryGameLayerManager) (function jm_remove_1) this _layerInterface))))

    
(unless (fboundp 'jm_getGeographicMapInterface_0) (defgeneric jm_getGeographicMapInterface_0 (this)))
(defmethod jm_getGeographicMapInterface_0 ((this GDGameLayerManager))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_geographicMapInterfaceArray)))))

    
(unless (fboundp 'jm_setGeographicMapInterface_1) (defgeneric jm_setGeographicMapInterface_1 (this p1)))
(defmethod jm_setGeographicMapInterface_1 ((this GDGameLayerManager) _geographicMapInterfaceArray)
  (declare (ignorable this _geographicMapInterfaceArray))
  (let (_commonStrings _geographicMapEventHandler)
  (declare (ignorable _commonStrings _geographicMapEventHandler))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value _commonStrings 'f_START) (JR.str this)) this (slot-value _commonStrings 'f_PROCESS))
        (setf (JR.lexicalField this 'f_geographicMapInterfaceArray) _geographicMapInterfaceArray)
        (setf (JR.lexicalField this 'f_geographicMapCellTypeArray) (JR.newArray nil (length (JR.lexicalField this 'f_geographicMapInterfaceArray))))
        (setf _geographicMapEventHandler (GeographicMapEventHandler.jm_getInstance_0))
        (jm_fireEvent_0 _geographicMapEventHandler)
        (jm_removeAllListeners_0 _geographicMapEventHandler))))

    
(unless (fboundp 'jm_geographicMapCellTypeArray_0) (defgeneric jm_geographicMapCellTypeArray_0 (this)))
(defmethod jm_geographicMapCellTypeArray_0 ((this GDGameLayerManager))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_geographicMapCellTypeArray)))))
(JR.inheritStatics "GDGameLayerManager" "AllBinaryGameLayerManager")
(JR.inheritStatics "GDGameLayerManager" "GeographicMapCompositeInterface")


(JR.classPackage "GDGameLayerManager" "org.allbinary.game.layer")

