#lang racket/base
;; 
;;Copyright (c) 2006 All Binary 
;;All Rights Reserved. 
;;Don't Duplicate or Distributed. 
;;Trade Secret Information 
;;For Internal Use Only 
;;Confidential 
;;Unpublished 
;; 
;;Created By: Travis Berthelot 
;;Date: August 6, 2006 
;; 
;; 
;;Modified By         When       ? 
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.map

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.rkt" (GeographicMapCellPositionBaseFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.rkt" (SimpleGeographicMapCellPositionFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.rkt" (RaceTrackData.jnew_7)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.rkt" (RaceTrackFrictionProperties.jnew_2)])
(lazy-require ["../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.rkt" (RaceTrackInfo.jnew_8)])
(lazy-require ["../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/mapeditor/core/Animation.rkt" (Animation.jstatic_NULL_ANIMATION)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.rkt"))

(define GDGeographicMap%
  (class RaceTrackGeographicMap%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.map.GDGeographicMap")
    (field [f_map JR.null])
    (field [f_animationTileIndexArray JR.null])
    (field [f_startTimeFrameArray JR.null])
    (field [f_currentFrameArray JR.null])
    (field [f_animationArray JR.null])
    (define/public (jm_getMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_map this)))))
    (define/public (jm_createAnimationTiles_1 _tileList)
    (let ([_tileSetList JR.null][_size JR.null][_tileSet JR.null][_tile JR.null][_animation JR.null][_tileCount JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _tileSetList (JR.send (JR.get-field f_map this) jm_getTileSets_0))
        (set! _size (JR.send _tileSetList jm_size_0))
        (when (> _size 0)
            (begin
            (set! _tileSet JR.null)
            (set! _tile JR.null)
            (set! _animation JR.null)
            (set! _tileCount 0)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _tileSet (JR.send _tileSetList jm_get_1 _index))
                (set! _tileCount (JR.send _tileSet jm_getTilecount_0))
                (begin
                    (set! _index2 0)
                    (let/ec jbreak (let jloop () (when (< _index2 _tileCount)
                        (let/ec jcontinue
                    (set! _tile (JR.send _tileSet jm_getTile_1 _index2))
                    (set! _animation (JR.send _tile jm_getAnimation_0))
                    (when (not (eq? _animation (Animation.jstatic_NULL_ANIMATION)))
                        (begin
                        (JR.send _tileList jm_add_1 _tile))))
                        (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
    (define/public (jm_setAnimations_1 _tileList)
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_size JR.null][_animationTileIndex JR.null][_CREATING_ANIMATION_TILE JR.null][_tile JR.null][_animation JR.null][_allBinaryJ2METiledLayer JR.null][_tiledLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (when (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (jreturn (void))))
        (set! _size (JR.send _tileList jm_size_0))
        (set! _animationTileIndex 0)
        (set! _CREATING_ANIMATION_TILE "Creating AnimationTile: ")
        (set! _tile JR.null)
        (set! _animation JR.null)
        (set! _allBinaryJ2METiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _tiledLayer (JR.send _allBinaryJ2METiledLayer jm_getTiledLayer_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _tile (JR.send _tileList jm_get_1 _index))
            (set! _animationTileIndex (JR.send _tiledLayer jm_createAnimatedTile_1 (JR.send _tile jm_getId_0)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat _CREATING_ANIMATION_TILE (JR.str _animationTileIndex)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))
            (vector-set! (JR.get-field f_animationArray this) _index (let ([jvalue (JR.send _tile jm_getAnimation_0)]) (set! _animation jvalue) jvalue))
            (vector-set! (JR.get-field f_animationTileIndexArray this) _index _animationTileIndex)
            (JR.send _allBinaryJ2METiledLayer jm_updateCells_3 (JR.send (JR.send (JR.get-field f_map this) jm_getLayer_1 0) jm_getMapArray_0) (JR.send (JR.send (JR.send _animation jm_getFrame_0) jm_get_1 0) jm_getTileid_0) _animationTileIndex))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_update_0)
    (let ([_features JR.null][_openGLFeatureFactory JR.null][_startTime JR.null][_size JR.null][_animation JR.null][_frame JR.null][_tiledLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (set! _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (when (or (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_2D_AND_3D _openGLFeatureFactory)) (JR.send _features jm_isFeature_1 (JR.get-field f_OPENGL_3D _openGLFeatureFactory)))
            (begin
            (jreturn (void))))
        (set! _startTime (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
        (set! _size (JR.length (JR.get-field f_animationArray this)))
        (set! _animation JR.null)
        (set! _frame JR.null)
        (set! _tiledLayer (JR.send (JR.send this jm_getAllBinaryTiledLayer_0) jm_getTiledLayer_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _animation (vector-ref (JR.get-field f_animationArray this) _index))
            (set! _frame (JR.send (JR.send _animation jm_getFrame_0) jm_get_1 (vector-ref (JR.get-field f_currentFrameArray this) _index)))
            (when (> (JR.i64 (- _startTime (vector-ref (JR.get-field f_startTimeFrameArray this) _index))) (JR.send _frame jm_getDuration_0))
                (begin
                (vector-set! (JR.get-field f_startTimeFrameArray this) _index _startTime)
                (JR.send _tiledLayer jm_setAnimatedTile_2 (vector-ref (JR.get-field f_animationTileIndexArray this) _index) (JR.send _frame jm_getTileid_0))
                (if (< (JR.i32 (+ (vector-ref (JR.get-field f_currentFrameArray this) _index) 1)) (JR.send (JR.send _animation jm_getFrame_0) jm_size_0))
                    (begin
                    (JR.update! (vector-ref (JR.get-field f_currentFrameArray this) _index) jold (JR.i32 (+ jold 1))))
                    (begin
                    (vector-set! (JR.get-field f_currentFrameArray this) _index 0))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/override (jm_reset_0)
    (let ([_allBinaryTiledLayer JR.null][_lastHeight JR.null][_y JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (set! _lastHeight (JR.send (GameTickDisplayInfoSingleton.jm_getInstance_0) jm_getLastHeight_0))
        (set! _y (JR.i32 (+ (JR.i32 (- _lastHeight)) (JR.send _allBinaryTiledLayer jm_getHeight_0))))
        (JR.send _allBinaryTiledLayer jm_setPosition_3 0 (JR.i32 (- _y)) (JR.send _allBinaryTiledLayer jm_getZP_0)))))
    (define/override (jm_getCellPositionAtXY_2 _x _y)
    (let ([_allBinaryTiledLayer JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (jreturn (super jm_getCellPositionAtXY_2 (JR.i32 (+ _x (JR.send _allBinaryTiledLayer jm_getXP_0))) (JR.i32 (+ _y (JR.send _allBinaryTiledLayer jm_getYP_0))))))))
    (define/override (jm_getCellPositionAtXYNoThrow_2 _x _y)
    (let ([_allBinaryTiledLayer JR.null])
      (let/ec jreturn
        (set! _allBinaryTiledLayer (JR.send this jm_getAllBinaryTiledLayer_0))
        (jreturn (super jm_getCellPositionAtXYNoThrow_2 (JR.i32 (+ _x (JR.send _allBinaryTiledLayer jm_getXP_0))) (JR.i32 (+ _y (JR.send _allBinaryTiledLayer jm_getYP_0))))))))))
(define (GDGeographicMap.jclassValue) GDGeographicMap%)
(JR.registerType "GDGeographicMap" GDGeographicMap%)

(JR.registerClass! GDGeographicMap% RaceTrackGeographicMap% #f)

(define (GDGeographicMap.jinit_10 this _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
  (RaceTrackGeographicMap.jinit_7 this (RaceTrackInfo.jnew_8 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.send _tileLayer jm_getId_0)) (JR.toString (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.send _tileLayer jm_getId_0))) (RaceTrackFrictionProperties.jnew_2 0 0) _foregroundColor _backgroundColor 0 0 0) (RaceTrackData.jnew_7 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0) (JR.send _map jm_getTileWidth_0) (JR.send _map jm_getTileHeight_0) (JR.idiv (JR.send _map jm_getTileWidth_0) 4) (JR.idiv (JR.send _map jm_getTileHeight_0) 4) _cellTypeIdToGeographicMapCellType (JR.send _tileLayer jm_getMapArray_0)) _tiledLayerFactoryInterface (SimpleGeographicMapCellPositionFactory.jnew_0) (GeographicMapCellPositionBaseFactory.jnew_0) _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
    
    
    
    
    
    (let ([_tileList JR.null][_size JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_map this _map)
        (set! _tileList (BasicArrayListD.jnew_0))
        (JR.send this jm_createAnimationTiles_1 _tileList)
        (set! _size (JR.send _tileList jm_size_0))
        (JR.set-field! f_animationTileIndexArray this (JR.newTypedArray #\I 0 _size))
        (JR.set-field! f_startTimeFrameArray this (JR.newTypedArray #\J 0 _size))
        (JR.set-field! f_currentFrameArray this (JR.newTypedArray #\I 0 _size))
        (JR.set-field! f_animationArray this (JR.newArray JR.null _size))
        (JR.send this jm_setAnimations_1 _tileList))))
(define (GDGeographicMap.jnew_10 _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
  (JR.clinitChain RaceTrackGeographicMap%)
  (define this (new GDGeographicMap% [jclass "GDGeographicMap"]))
  (GDGeographicMap.jinit_10 this _tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory)
  this)



