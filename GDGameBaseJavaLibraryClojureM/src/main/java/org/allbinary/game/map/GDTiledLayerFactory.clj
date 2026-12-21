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

(ns GDTiledLayerFactory)

(JR/register 'GDTiledLayerFactory nil '[AllBinaryTiledLayerFactoryInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :tileLayer nil)
  (JR/fdefault this :map nil)
  (JR/fdefault this :tileSetImage nil)
  (JR/fdefault this :debugColor nil)
  (JR/fdefault this :useAsMiniAllBinaryTiledLayerLateInit nil)
  this)

    
(defn jinit_5 [this p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_debugColor]
  (let [ l_tileLayer p_tileLayer l_cellTypeIdToGeographicMapCellType p_cellTypeIdToGeographicMapCellType l_map p_map l_tileSetImage p_tileSetImage l_debugColor p_debugColor]
    nil (jinitfields this)
        (JR/fset this :tileLayer l_tileLayer)
        (JR/fset this :map l_map)
        (JR/fset this :tileSetImage l_tileSetImage)
        (JR/fset this :debugColor l_debugColor))
  this)

(defn jnew_5 [p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_debugColor ]
  (let [o (JR/alloc 'GDTiledLayerFactory)] (jinit_5 o p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_debugColor) o))

    
(defn jm_getInstance_2 [this p_raceTrackInfo p_raceTrackData]
  (let [ l_raceTrackInfo p_raceTrackInfo l_raceTrackData p_raceTrackData]
        (JR/fset this :useAsMiniAllBinaryTiledLayerLateInit (PlacementAllBinaryJ2METiledLayer/jnew_4 (JR/invoke (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0) :jm_getAt_1 (unchecked-int (unchecked-negate (JR/c2i 1)))) (TiledLayer/jnew_5 (JR/invoke (JR/fget this :map) :jm_getWidth_0) (JR/invoke (JR/fget this :map) :jm_getHeight_0) (JR/fget this :tileSetImage) (JR/i32 (JR/invoke (JR/fget this :map) :jm_getTileWidth_0)) (JR/i32 (JR/invoke (JR/fget this :map) :jm_getTileHeight_0))) (JR/invoke (JR/fget this :tileLayer) :jm_getMapArray_0) (JR/invoke (JR/fget this :debugColor) :jm_intValue_0)))
        (JR/fget this :useAsMiniAllBinaryTiledLayerLateInit)))
(JR/signature 'GDTiledLayerFactory :jm_getInstance_2 "Lorg/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo;Lorg/allbinary/media/graphics/geography/map/racetrack/RaceTrackData;" 'jm_getInstance_2)

    
(defn jm_getMiniInstance_1 [this p_raceTrackData]
  (let [ l_raceTrackData p_raceTrackData]
        (JR/fget this :useAsMiniAllBinaryTiledLayerLateInit)))
(JR/signature 'GDTiledLayerFactory :jm_getMiniInstance_1 "Lorg/allbinary/media/graphics/geography/map/racetrack/RaceTrackData;" 'jm_getMiniInstance_1)



