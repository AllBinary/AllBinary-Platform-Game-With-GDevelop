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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlacementAllBinaryJ2METiledLayer (AllBinaryJ2METiledLayer)
  ((f_colorArray :initform nil)))

    
(defun PlacementAllBinaryJ2METiledLayer.jnew_4 (_dataId _tiledLayer _i_Map2DArray _debugColor)
  (declare (ignorable _dataId _tiledLayer _i_Map2DArray _debugColor))
  (let ((this (make-instance 'PlacementAllBinaryJ2METiledLayer)))
    (PlacementAllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _i_Map2DArray _debugColor)
    this))

(defun PlacementAllBinaryJ2METiledLayer.jinit_4 (this _dataId _tiledLayer _i_Map2DArray _debugColor)
  (declare (ignorable this _dataId _tiledLayer _i_Map2DArray _debugColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryJ2METiledLayer" 4 this _dataId _tiledLayer _i_Map2DArray _debugColor)
    (setf (slot-value this 'f_colorArray) (vector (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN)) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW)) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLUE)))) nil)))
  this)

    
(unless (fboundp 'jm_setPosition_3) (defgeneric jm_setPosition_3 (this p1 p2 p3)))
(defmethod jm_setPosition_3 ((this PlacementAllBinaryJ2METiledLayer) _x _y _z)
  (declare (ignorable this _x _y _z))
  (let ()
    (block jreturn
        (JR.superCall (quote AllBinaryJ2METiledLayer) (function jm_setPosition_3) this _x _y _z))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this PlacementAllBinaryJ2METiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paint_1 (call-next-method)))
  (let ()
    (block jreturn
        (JR.superCall (quote AllBinaryJ2METiledLayer) (function jm_paint_1) this _graphics))))

    
(unless (fboundp 'jm_paintPlacementDebug_1) (defgeneric jm_paintPlacementDebug_1 (this p1)))
(defmethod jm_paintPlacementDebug_1 ((this PlacementAllBinaryJ2METiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "PlacementAllBinaryJ2METiledLayer" "AllBinaryJ2METiledLayer")


(JR.classPackage "PlacementAllBinaryJ2METiledLayer" "org.allbinary.game.layer")

