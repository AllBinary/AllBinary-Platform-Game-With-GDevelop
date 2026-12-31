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
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapTopViewMaskGameLayerBehavior (GeographicMapTopViewLayerBehavior)
  ((f_logUtil :initform nil)
   (f_gravityUtil :initform nil)
   (f_geographicMapBehavior :initform nil)
   (f_unsafeGeographicMapCellPositionList :initform nil)
   (f_unsafePossibleGeographicMapCellPositionList :initform nil)
   (f_autoStepBlocks :initform nil)))

    
(defun GeographicMapTopViewMaskGameLayerBehavior.jnew_3 (_maxGravityActionIndex _autoStepBlocks _offsetY)
  (declare (ignorable _maxGravityActionIndex _autoStepBlocks _offsetY))
  (let ((this (make-instance 'GeographicMapTopViewMaskGameLayerBehavior)))
    (GeographicMapTopViewMaskGameLayerBehavior.jinit_3 this _maxGravityActionIndex _autoStepBlocks _offsetY)
    this))

(defun GeographicMapTopViewMaskGameLayerBehavior.jinit_3 (this _maxGravityActionIndex _autoStepBlocks _offsetY)
  (declare (ignorable this _maxGravityActionIndex _autoStepBlocks _offsetY))
  (let ()
    (block jreturn
        (progn (JR.superInit "GeographicMapTopViewLayerBehavior" 1 this _maxGravityActionIndex)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gravityUtil) (GravityUtil.jm_getInstance_0))
    (setf (slot-value this 'f_geographicMapBehavior) (MultiGeographicMapBehavior.jnew_0))
    (setf (slot-value this 'f_unsafeGeographicMapCellPositionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_unsafePossibleGeographicMapCellPositionList) (BasicArrayListD.jnew_0))
     nil)
        (setf (JR.lexicalField this 'f_autoStepBlocks) _autoStepBlocks)))
  this)

    
(unless (fboundp 'jm_gravity_4) (defgeneric jm_gravity_4 (this p1 p2 p3 p4)))
(defmethod jm_gravity_4 ((this GeographicMapTopViewMaskGameLayerBehavior) _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
  (declare (ignorable this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_gravity_4 (call-next-method)))
  (when (and _geographicMapCellPosition (next-method-p) (find-class 'GeographicMapCellPosition nil) (not (typep _geographicMapCellPosition 'GeographicMapCellPosition))) (return-from jm_gravity_4 (call-next-method)))
  (let (_hasSolidBlock)
  (declare (ignorable _hasSolidBlock))
    (block jreturn
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (progn
                (jm_process_2 (JR.lexicalField this 'f_gravityUtil) _velocityProperties (slot-value (JR.lexicalField this 'f_gravityUtil) 'f_GAME_GRAVITY_VELOCITY))
                (jm_limitXYToForwardAndReverseMaxVelocity_0 _velocityProperties)
                (jm_gravity_0 this))
                (progn
                nil)))))))

    
(unless (fboundp 'jm_get_5) (defgeneric jm_get_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_get_5 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y))
  (let (_customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition _x2CellPosition _y2CellPosition)
  (declare (ignorable _customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition _x2CellPosition _y2CellPosition))
    (block jreturn
        (setf _customGameLayer _layer)
        (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
        (setf _maskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame))
        (setf _maskPoint (jm_getPoint_0 _maskRectangle))
        (setf _viewPosition (jm_getViewPosition_0 _customGameLayer))
        (setf _viewX (jm_getX_0 _viewPosition))
        (setf _viewY (jm_getY_0 _viewPosition))
        (setf _xCellPosition (JR.i32 (+ (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (JR.i32 (- _x)))))
        (setf _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (JR.i32 (- _y)))))
        (setf _x2CellPosition (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (JR.i32 (- _x)))) (jm_getWidth_0 _maskRectangle))))
        (setf _y2CellPosition (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (JR.i32 (- _y)))) (jm_getHeight_0 _maskRectangle))))
        (return-from jreturn (jm_getCellPositionAtNoThrow_5 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition _x2CellPosition _y2CellPosition _geographicMapCellPositionList)))))

    
(unless (fboundp 'jm_getLeftPosition_2) (defgeneric jm_getLeftPosition_2 (this p1 p2)))
(defmethod jm_getLeftPosition_2 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _layer)
  (declare (ignorable this _geographicMapInterfaceArray _layer))
  (let (_customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition)
  (declare (ignorable _customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition))
    (block jreturn
        (setf _customGameLayer _layer)
        (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
        (setf _maskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame))
        (setf _maskPoint (jm_getPoint_0 _maskRectangle))
        (setf _viewPosition (jm_getViewPosition_0 _customGameLayer))
        (setf _viewX (jm_getX_0 _viewPosition))
        (setf _viewY (jm_getY_0 _viewPosition))
        (setf _xCellPosition (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))))
        (setf _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (jm_getHeight_0 _maskRectangle))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getRightPosition_2) (defgeneric jm_getRightPosition_2 (this p1 p2)))
(defmethod jm_getRightPosition_2 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _layer)
  (declare (ignorable this _geographicMapInterfaceArray _layer))
  (let (_customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition)
  (declare (ignorable _customGameLayer _frame _maskRectangle _maskPoint _viewPosition _viewX _viewY _xCellPosition _yCellPosition))
    (block jreturn
        (setf _customGameLayer _layer)
        (setf _frame (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 _customGameLayer)))
        (setf _maskRectangle (aref (aref (slot-value _customGameLayer 'f_rectangleArrayOfArrays) (slot-value (slot-value _customGameLayer 'f_gdObject) 'f_animation)) _frame))
        (setf _maskPoint (jm_getPoint_0 _maskRectangle))
        (setf _viewPosition (jm_getViewPosition_0 _customGameLayer))
        (setf _viewX (jm_getX_0 _viewPosition))
        (setf _viewY (jm_getY_0 _viewPosition))
        (setf _xCellPosition (JR.i32 (+ (JR.i32 (+ _viewX (jm_getX_0 _maskPoint))) (jm_getWidth_0 _maskRectangle))))
        (setf _yCellPosition (JR.i32 (+ (JR.i32 (+ _viewY (jm_getY_0 _maskPoint))) (jm_getHeight_0 _maskRectangle))))
        (return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref _geographicMapInterfaceArray 0) _xCellPosition _yCellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6) (defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (call-next-method)))
  (let (_geographicMapCellPositionList _geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPositionList _geographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPositionList (JR.lexicalField this 'f_unsafeGeographicMapCellPositionList))
        (jm_get_5 this _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y)
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer))
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            nil))
        (return-from jreturn _geographicMapCellPosition))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5) (defgeneric jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer))
  (when (and _geographicMapCellPositionList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _geographicMapCellPositionList 'BasicArrayList))) (return-from jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (call-next-method)))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (call-next-method)))
  (let (_size _possibleStepGeographicMapCellPosition _tiledLayer _hasSolidBlock _hasOffMap _index)
  (declare (ignorable _size _possibleStepGeographicMapCellPosition _tiledLayer _hasSolidBlock _hasOffMap _index))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_unsafePossibleGeographicMapCellPositionList))
        (if (> (jm_size_0 _geographicMapCellPositionList) 0)
            (progn
            (setf _size (jm_size_0 _geographicMapCellPositionList))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _possibleStepGeographicMapCellPosition (jm_get_1 _geographicMapCellPositionList _index))
                (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 (aref _geographicMapInterfaceArray 0)))
                (if (and (and (and (> (jm_getColumn_0 _possibleStepGeographicMapCellPosition) 0) (> (jm_getRow_0 _possibleStepGeographicMapCellPosition) 0)) (< (jm_getColumn_0 _possibleStepGeographicMapCellPosition) (jm_getColumns_0 _tiledLayer))) (< (jm_getRow_0 _possibleStepGeographicMapCellPosition) (jm_getRows_0 _tiledLayer)))
                    (progn
                    (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                    (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (setf _hasOffMap (jm_isOffMap_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (if (or _hasSolidBlock _hasOffMap)
                        (progn
                        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        (progn
                        (jm_add_1 (JR.lexicalField this 'f_unsafePossibleGeographicMapCellPositionList) _possibleStepGeographicMapCellPosition))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (if (> (jm_size_0 (JR.lexicalField this 'f_unsafePossibleGeographicMapCellPositionList)) 0)
                (progn
                (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_unsafePossibleGeographicMapCellPositionList) 0)))))
            (progn
            nil))
        (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))

    
(unless (fboundp 'jm_moveAndLand_7) (defgeneric jm_moveAndLand_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_moveAndLand_7 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y))
  (when (and _geographicMapCellPosition (next-method-p) (find-class 'GeographicMapCellPosition nil) (not (typep _geographicMapCellPosition 'GeographicMapCellPosition))) (return-from jm_moveAndLand_7 (call-next-method)))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_moveAndLand_7 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_moveAndLand_7 (call-next-method)))
  (let (_topViewCharacterInterface)
  (declare (ignorable _topViewCharacterInterface))
    (block jreturn
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _topViewCharacterInterface _layer)
            (jm_terrainMove_4 _topViewCharacterInterface _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (progn
            nil)))))

    
(unless (fboundp 'jm_move_6) (defgeneric jm_move_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_move_6 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_move_6 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_move_6 (call-next-method)))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (jm_moveAndLand_7 this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_left_4) (defgeneric jm_left_4 (this p1 p2 p3 p4)))
(defmethod jm_left_4 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_left_4 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_left_4 (call-next-method)))
  (let (_geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface)
  (declare (ignorable _geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getLeftPosition_2 this _geographicMapInterfaceArray _layer))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref _geographicMapInterfaceArray 0)) (jm_getColumn_0 _geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (setf _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (progn
                (if (JR.lexicalField this 'f_autoStepBlocks)
                    (progn
                    (jm_leftp_0 _topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0))))
                (progn
                (jm_leftp_0 _topViewCharacterInterface))))))))

    
(unless (fboundp 'jm_right_4) (defgeneric jm_right_4 (this p1 p2 p3 p4)))
(defmethod jm_right_4 ((this GeographicMapTopViewMaskGameLayerBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer)
  (declare (ignorable this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer))
  (when (and _velocityProperties (next-method-p) (find-class 'VelocityProperties nil) (not (typep _velocityProperties 'VelocityProperties))) (return-from jm_right_4 (call-next-method)))
  (when (and _layer (next-method-p) (find-class 'AllBinaryLayer nil) (not (typep _layer 'AllBinaryLayer))) (return-from jm_right_4 (call-next-method)))
  (let (_geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface)
  (declare (ignorable _geographicMapCellPosition _possibleStepGeographicMapCellPosition _hasSolidBlock _topViewCharacterInterface))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getRightPosition_2 this _geographicMapInterfaceArray _layer))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref _geographicMapInterfaceArray 0)) (jm_getColumn_0 _geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (setf _hasSolidBlock (jm_hasSolidBlock_2 this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (setf _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (progn
                (if (JR.lexicalField this 'f_autoStepBlocks)
                    (progn
                    (jm_rightp_0 _topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0))))
                (progn
                (jm_rightp_0 _topViewCharacterInterface))))))))
(JR.inheritStatics "GeographicMapTopViewMaskGameLayerBehavior" "GeographicMapTopViewLayerBehavior")


(JR.classPackage "GeographicMapTopViewMaskGameLayerBehavior" "org.allbinary.game.behavior.topview")

