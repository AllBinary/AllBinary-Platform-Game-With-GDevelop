;;;; 
;;;;Copyright (c) 2006 All Binary 
;;;;All Rights Reserved. 
;;;;Don't Duplicate or Distributed. 
;;;;Trade Secret Information 
;;;;For Internal Use Only 
;;;;Confidential 
;;;;Unpublished 
;;;; 
;;;;Created By: Travis Berthelot 
;;;;Date: August 6, 2006 
;;;; 
;;;; 
;;;;Modified By         When       ? 
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGeographicMap (RaceTrackGeographicMap)
  ((f_map :initform nil)
   (f_animationTileIndexArray :initform nil)
   (f_startTimeFrameArray :initform nil)
   (f_currentFrameArray :initform nil)
   (f_animationArray :initform nil)))

    
(defun GDGeographicMap.jnew_10 (_tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
  (declare (ignorable _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory))
  (let ((this (make-instance 'GDGeographicMap)))
    (GDGeographicMap.jinit_10 this _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
    this))

(defun GDGeographicMap.jinit_10 (this _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
  (declare (ignorable this _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory))
  (let (_tileList _size)
  (declare (ignorable _tileList _size))
    (block jreturn
        (progn (JR.superInit "RaceTrackGeographicMap" 7 this (RaceTrackInfo.jnew_8 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (jm_getId_0 _tileLayer)) (JR.toString (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (jm_getId_0 _tileLayer))) (RaceTrackFrictionProperties.jnew_2 0 0) _foregroundColor _backgroundColor 0 0 0) (RaceTrackData.jnew_7 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getTileWidth_0 _map) (jm_getTileHeight_0 _map) (JR.idiv (jm_getTileWidth_0 _map) 4) (JR.idiv (jm_getTileHeight_0 _map) 4) _cellTypeIdToGeographicMapCellType (jm_getMapArray_0 _tileLayer)) _tiledLayerFactoryInterface (SimpleGeographicMapCellPositionFactory.jnew_0) (GeographicMapCellPositionBaseFactory.jnew_0) _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_map) _map)
        (setf _tileList (BasicArrayListD.jnew_0))
        (jm_createAnimationTiles_1 this _tileList)
        (setf _size (jm_size_0 _tileList))
        (setf (JR.lexicalField this 'f_animationTileIndexArray) (JR.tagArray "I" (JR.newArray 0 _size)))
        (setf (JR.lexicalField this 'f_startTimeFrameArray) (JR.tagArray "J" (JR.newArray 0 _size)))
        (setf (JR.lexicalField this 'f_currentFrameArray) (JR.tagArray "I" (JR.newArray 0 _size)))
        (setf (JR.lexicalField this 'f_animationArray) (JR.newArray nil _size))
        (jm_setAnimations_1 this _tileList)))
  this)

    
(unless (fboundp 'jm_getMap_0) (defgeneric jm_getMap_0 (this)))
(defmethod jm_getMap_0 ((this GDGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_map)))))

    
(unless (fboundp 'jm_createAnimationTiles_1) (defgeneric jm_createAnimationTiles_1 (this p1)))
(defmethod jm_createAnimationTiles_1 ((this GDGeographicMap) _tileList)
  (declare (ignorable this _tileList))
  (let (_tileSetList _size _tileSet _tile _animation _tileCount _index2 _index)
  (declare (ignorable _tileSetList _size _tileSet _tile _animation _tileCount _index2 _index))
    (block jreturn
        (setf _tileSetList (jm_getTileSets_0 (JR.lexicalField this 'f_map)))
        (setf _size (jm_size_0 _tileSetList))
        (if (> _size 0)
            (progn
            (setf _tileSet nil)
            (setf _tile nil)
            (setf _animation nil)
            (setf _tileCount 0)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _tileSet (jm_get_1 _tileSetList _index))
                (setf _tileCount (jm_getTilecount_0 _tileSet))
                (progn
                    (setf _index2 0)
                    (block jbreak (loop while (< _index2 _tileCount) do
                        (block jcontinue
                    (setf _tile (jm_getTile_1 _tileSet _index2))
                    (setf _animation (jm_getAnimation_0 _tile))
                    (if (not (eq _animation (TiledAnimation.jstatic_NULL_ANIMATION)))
                        (progn
                        (jm_add_1 _tileList _tile))))
                        (setf _index2 (JR.i32 (+ _index2 1)))))))
                    (setf _index (JR.i32 (+ _index 1)))))))))))

    
(unless (fboundp 'jm_setAnimations_1) (defgeneric jm_setAnimations_1 (this p1)))
(defmethod jm_setAnimations_1 ((this GDGeographicMap) _tileList)
  (declare (ignorable this _tileList))
  (let (_features _openGLFeatureFactory _size _animationTileIndex _CREATING_ANIMATION_TILE _tile _animation _allBinaryJ2METiledLayer _tiledLayer _index)
  (declare (ignorable _features _openGLFeatureFactory _size _animationTileIndex _CREATING_ANIMATION_TILE _tile _animation _allBinaryJ2METiledLayer _tiledLayer _index))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (return-from jreturn)))
        (setf _size (jm_size_0 _tileList))
        (setf _animationTileIndex 0)
        (setf _CREATING_ANIMATION_TILE "Creating AnimationTile: ")
        (setf _tile nil)
        (setf _animation nil)
        (setf _allBinaryJ2METiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _tiledLayer (jm_getTiledLayer_0 _allBinaryJ2METiledLayer))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _tile (jm_get_1 _tileList _index))
            (setf _animationTileIndex (jm_createAnimatedTile_1 _tiledLayer (jm_getId_0 _tile)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat _CREATING_ANIMATION_TILE (JR.str _animationTileIndex)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf _animation (jm_getAnimation_0 _tile))
            (setf (aref (JR.lexicalField this 'f_animationArray) _index) _animation)
            (setf (aref (JR.lexicalField this 'f_animationTileIndexArray) _index) _animationTileIndex)
            (jm_updateCells_3 _allBinaryJ2METiledLayer (jm_getMapArray_0 (jm_getLayer_1 (JR.lexicalField this 'f_map) 0)) (jm_getTileid_0 (jm_get_1 (jm_getFrame_0 _animation) 0)) _animationTileIndex))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this GDGeographicMap))
  (declare (ignorable this))
  (let (_features _openGLFeatureFactory _startTime _size _animation _frame _tiledLayer _index)
  (declare (ignorable _features _openGLFeatureFactory _startTime _size _animation _frame _tiledLayer _index))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (return-from jreturn)))
        (setf _startTime (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
        (setf _size (length (JR.lexicalField this 'f_animationArray)))
        (setf _animation nil)
        (setf _frame nil)
        (setf _tiledLayer (jm_getTiledLayer_0 (jm_getAllBinaryTiledLayer_0 this)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _animation (aref (JR.lexicalField this 'f_animationArray) _index))
            (setf _frame (jm_get_1 (jm_getFrame_0 _animation) (aref (JR.lexicalField this 'f_currentFrameArray) _index)))
            (if (> (JR.i64 (- _startTime (aref (JR.lexicalField this 'f_startTimeFrameArray) _index))) (JR.i64 (jm_getDuration_0 _frame)))
                (progn
                (setf (aref (JR.lexicalField this 'f_startTimeFrameArray) _index) _startTime)
                (jm_setAnimatedTile_2 _tiledLayer (aref (JR.lexicalField this 'f_animationTileIndexArray) _index) (jm_getTileid_0 _frame))
                (if (< (JR.i32 (+ (aref (JR.lexicalField this 'f_currentFrameArray) _index) 1)) (jm_size_0 (jm_getFrame_0 _animation)))
                    (progn
                    (setf (aref (JR.lexicalField this 'f_currentFrameArray) _index) (JR.i32 (+ (aref (JR.lexicalField this 'f_currentFrameArray) _index) 1))))
                    (progn
                    (setf (aref (JR.lexicalField this 'f_currentFrameArray) _index) 0))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDGeographicMap))
  (declare (ignorable this))
  (let (_allBinaryTiledLayer _lastHeight _y)
  (declare (ignorable _allBinaryTiledLayer _lastHeight _y))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _lastHeight (jm_getLastHeight_0 (GameTickDisplayInfoSingleton.jm_getInstance_0)))
        (setf _y (JR.i32 (+ (JR.i32 (- _lastHeight)) (jm_getHeight_0 _allBinaryTiledLayer))))
        (jm_setPosition_3 _allBinaryTiledLayer 0 (JR.i32 (- _y)) (jm_getZP_0 _allBinaryTiledLayer)))))

    
(unless (fboundp 'jm_getCellPositionAtXY_2) (defgeneric jm_getCellPositionAtXY_2 (this p1 p2)))
(defmethod jm_getCellPositionAtXY_2 ((this GDGeographicMap) _x _y)
  (declare (ignorable this _x _y))
  (let (_allBinaryTiledLayer)
  (declare (ignorable _allBinaryTiledLayer))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (return-from jreturn (JR.superCall (quote RaceTrackGeographicMap) (function jm_getCellPositionAtXY_2) this (JR.i32 (+ _x (jm_getXP_0 _allBinaryTiledLayer))) (JR.i32 (+ _y (jm_getYP_0 _allBinaryTiledLayer))))))))

    
(unless (fboundp 'jm_getCellPositionAtXYNoThrow_2) (defgeneric jm_getCellPositionAtXYNoThrow_2 (this p1 p2)))
(defmethod jm_getCellPositionAtXYNoThrow_2 ((this GDGeographicMap) _x _y)
  (declare (ignorable this _x _y))
  (let (_allBinaryTiledLayer)
  (declare (ignorable _allBinaryTiledLayer))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (return-from jreturn (JR.superCall (quote RaceTrackGeographicMap) (function jm_getCellPositionAtXYNoThrow_2) this (JR.i32 (+ _x (jm_getXP_0 _allBinaryTiledLayer))) (JR.i32 (+ _y (jm_getYP_0 _allBinaryTiledLayer))))))))
(JR.inheritStatics "GDGeographicMap" "RaceTrackGeographicMap")


(JR.classPackage "GDGeographicMap" "org.allbinary.game.map")

