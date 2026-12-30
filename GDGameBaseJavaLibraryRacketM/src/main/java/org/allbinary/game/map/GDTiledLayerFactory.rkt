#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.map

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/game/TiledLayer.rkt" (TiledLayer.jnew_5)])
(lazy-require ["../../../../org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.rkt" (PlacementAllBinaryJ2METiledLayer.jnew_4)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.rkt"))

(define GDTiledLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.map.GDTiledLayerFactory")
    (field [f_tileLayer JR.null])
    (field [f_map JR.null])
    (field [f_tileSetImage JR.null])
    (field [f_debugColor JR.null])
    (field [f_useAsMiniAllBinaryTiledLayerLateInit JR.null])
    (define/public (jm_getInstance_2 _raceTrackInfo _raceTrackData)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_useAsMiniAllBinaryTiledLayerLateInit this (PlacementAllBinaryJ2METiledLayer.jnew_4 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 (JR.i32 (- 1))) (TiledLayer.jnew_5 (JR.send (JR.get-field f_map this) jm_getWidth_0) (JR.send (JR.get-field f_map this) jm_getHeight_0) (JR.get-field f_tileSetImage this) (JR.castIntegral 'INT (JR.send (JR.get-field f_map this) jm_getTileWidth_0)) (JR.castIntegral 'INT (JR.send (JR.get-field f_map this) jm_getTileHeight_0))) (JR.send (JR.get-field f_tileLayer this) jm_getMapArray_0) (JR.valueCall (JR.get-field f_debugColor this) 'jm_intValue_0)))
        (jreturn (JR.get-field f_useAsMiniAllBinaryTiledLayerLateInit this)))))
    (define/public (jm_getMiniInstance_1 _raceTrackData)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_useAsMiniAllBinaryTiledLayerLateInit this)))))))
(define (GDTiledLayerFactory.jclassValue) GDTiledLayerFactory%)
(JR.registerType "GDTiledLayerFactory" GDTiledLayerFactory%)

(define (GDTiledLayerFactory.jinit_5 this _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_tileLayer this _tileLayer)
        (JR.set-field! f_map this _map)
        (JR.set-field! f_tileSetImage this _tileSetImage)
        (JR.set-field! f_debugColor this _debugColor))))
(define (GDTiledLayerFactory.jnew_5 _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
  (define this (new GDTiledLayerFactory% [jclass "GDTiledLayerFactory"]))
  (GDTiledLayerFactory.jinit_5 this _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor)
  this)



