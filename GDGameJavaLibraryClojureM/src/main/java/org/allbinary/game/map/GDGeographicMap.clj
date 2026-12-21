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

(ns GDGeographicMap)

(JR/register 'GDGeographicMap 'RaceTrackGeographicMap '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :map nil)
  (JR/fdefault this :animationTileIndexArray nil)
  (JR/fdefault this :startTimeFrameArray nil)
  (JR/fdefault this :currentFrameArray nil)
  (JR/fdefault this :animationArray nil)
  this)

    
(defn jinit_10 [this p_tiledLayerFactoryInterface p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_geographicMapCellTypeFactory p_foregroundColor p_backgroundColor p_debugColor p_customMapGeneratorBaseFactory]
  (let [ l_tiledLayerFactoryInterface p_tiledLayerFactoryInterface l_tileLayer p_tileLayer l_cellTypeIdToGeographicMapCellType p_cellTypeIdToGeographicMapCellType l_map p_map l_tileSetImage p_tileSetImage l_geographicMapCellTypeFactory p_geographicMapCellTypeFactory l_foregroundColor p_foregroundColor l_backgroundColor p_backgroundColor l_debugColor p_debugColor l_customMapGeneratorBaseFactory p_customMapGeneratorBaseFactory l_tileList (volatile! nil) l_size (volatile! nil)]
        (RaceTrackGeographicMap/jinit_7 this (RaceTrackInfo/jnew_8 (JR/invoke (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0) :jm_getAt_1 (JR/invoke l_tileLayer :jm_getId_0)) (JR/to-string-of (JR/invoke (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0) :jm_getAt_1 (JR/invoke l_tileLayer :jm_getId_0))) (RaceTrackFrictionProperties/jnew_2 0 0) l_foregroundColor l_backgroundColor 0 0 0) (RaceTrackData/jnew_7 (JR/invoke (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0) :jm_getAt_1 0) (JR/invoke l_map :jm_getTileWidth_0) (JR/invoke l_map :jm_getTileHeight_0) (JR/div (JR/invoke l_map :jm_getTileWidth_0) 4) (JR/div (JR/invoke l_map :jm_getTileHeight_0) 4) l_cellTypeIdToGeographicMapCellType (JR/invoke l_tileLayer :jm_getMapArray_0)) l_tiledLayerFactoryInterface (SimpleGeographicMapCellPositionFactory/jnew_0) (GeographicMapCellPositionBaseFactory/jnew_0) l_geographicMapCellTypeFactory l_customMapGeneratorBaseFactory) (jinitfields this)
        (JR/fset this :map l_map)
        (vreset! l_tileList (BasicArrayListD/jnew_0))
        (JR/invoke this :jm_createAnimationTiles_1 @l_tileList)
        (vreset! l_size (JR/invoke @l_tileList :jm_size_0))
        (JR/fset this :animationTileIndexArray (JR/anew "INT" 1 @l_size))
        (JR/fset this :startTimeFrameArray (JR/anew "LONG" 1 @l_size))
        (JR/fset this :currentFrameArray (JR/anew "INT" 1 @l_size))
        (JR/fset this :animationArray (JR/anew "Object" 1 @l_size))
        (JR/invoke this :jm_setAnimations_1 @l_tileList))
  this)

(defn jnew_10 [p_tiledLayerFactoryInterface p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_geographicMapCellTypeFactory p_foregroundColor p_backgroundColor p_debugColor p_customMapGeneratorBaseFactory ]
  (let [o (JR/alloc 'GDGeographicMap)] (jinit_10 o p_tiledLayerFactoryInterface p_tileLayer p_cellTypeIdToGeographicMapCellType p_map p_tileSetImage p_geographicMapCellTypeFactory p_foregroundColor p_backgroundColor p_debugColor p_customMapGeneratorBaseFactory) o))

    
(defn jm_getMap_0 [this]
  (let []
        (JR/fget this :map)))

    
(defn jm_createAnimationTiles_1 [this p_tileList]
  (let [ l_tileList p_tileList l_tileSetList (volatile! nil) l_size (volatile! nil) l_tileSet (volatile! nil) l_tile (volatile! nil) l_animation (volatile! nil) l_tileCount (volatile! nil) l_index2 (volatile! nil) l_index (volatile! nil)]
        (vreset! l_tileSetList (JR/invoke (JR/fget this :map) :jm_getTileSets_0))
        (vreset! l_size (JR/invoke @l_tileSetList :jm_size_0))
        (if (> @l_size 0)
            (do
            (vreset! l_tileSet nil)
            (vreset! l_tile nil)
            (vreset! l_animation nil)
            (vreset! l_tileCount 0)
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_tileSet (JR/invoke @l_tileSetList :jm_get_1 @l_index))
                (vreset! l_tileCount (JR/invoke @l_tileSet :jm_getTilecount_0))
                (do (vreset! l_index2 0)
                    (JR/jfor false false (< @l_index2 @l_tileCount) (do (JR/vinc l_index2 1 :int false))
                    (vreset! l_tile (JR/invoke @l_tileSet :jm_getTile_1 @l_index2))
                    (vreset! l_animation (JR/invoke @l_tile :jm_getAnimation_0))
                    (if (not (JR/eq @l_animation (JR/sget 'Animation "NULL_ANIMATION")))
                        (do
                        (JR/invoke l_tileList :jm_add_1 @l_tile)))))))))))
(JR/signature 'GDGeographicMap :jm_createAnimationTiles_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_createAnimationTiles_1)

    
(defn jm_setAnimations_1 [this p_tileList]
  (let [ l_tileList p_tileList l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil) l_size (volatile! nil) l_animationTileIndex (volatile! nil) l_CREATING_ANIMATION_TILE (volatile! nil) l_tile (volatile! nil) l_animation (volatile! nil) l_allBinaryJ2METiledLayer (volatile! nil) l_tiledLayer (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (JR/jreturn)))
        (vreset! l_size (JR/invoke l_tileList :jm_size_0))
        (vreset! l_animationTileIndex 0)
        (vreset! l_CREATING_ANIMATION_TILE "Creating AnimationTile: ")
        (vreset! l_tile nil)
        (vreset! l_animation nil)
        (vreset! l_allBinaryJ2METiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer_0))
        (vreset! l_tiledLayer (JR/invoke @l_allBinaryJ2METiledLayer :jm_getTiledLayer_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_tile (JR/invoke l_tileList :jm_get_1 @l_index))
            (vreset! l_animationTileIndex (JR/invoke @l_tiledLayer :jm_createAnimatedTile_1 (JR/invoke @l_tile :jm_getId_0)))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (str (JR/s @l_CREATING_ANIMATION_TILE) (JR/s @l_animationTileIndex)) this (JR/fget (JR/fget this :commonStrings) :PROCESS))
            (vreset! l_animation (JR/invoke @l_tile :jm_getAnimation_0))
            (JR/aset* (JR/fget this :animationArray) @l_index @l_animation)
            (JR/aset* (JR/fget this :animationTileIndexArray) @l_index @l_animationTileIndex)
            (JR/invoke @l_allBinaryJ2METiledLayer :jm_updateCells_3 (JR/invoke (JR/invoke (JR/fget this :map) :jm_getLayer_1 0) :jm_getMapArray_0) (JR/invoke (JR/invoke (JR/invoke @l_animation :jm_getFrame_0) :jm_get_1 0) :jm_getTileid_0) @l_animationTileIndex))))))
(JR/signature 'GDGeographicMap :jm_setAnimations_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_setAnimations_1)

    
(defn jm_update_0 [this]
  (let [ l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil) l_startTime (volatile! nil) l_size (volatile! nil) l_animation (volatile! nil) l_frame (volatile! nil) l_tiledLayer (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (JR/jreturn)))
        (vreset! l_startTime (JR/fget (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0) :startTime))
        (vreset! l_size (JR/alen (JR/fget this :animationArray)))
        (vreset! l_animation nil)
        (vreset! l_frame nil)
        (vreset! l_tiledLayer (JR/invoke (JR/invoke this :jm_getAllBinaryTiledLayer_0) :jm_getTiledLayer_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_animation (JR/aget* (JR/fget this :animationArray) @l_index))
            (vreset! l_frame (JR/invoke (JR/invoke @l_animation :jm_getFrame_0) :jm_get_1 (JR/aget* (JR/fget this :currentFrameArray) @l_index)))
            (if (> (unchecked-subtract @l_startTime (JR/aget* (JR/fget this :startTimeFrameArray) @l_index)) (JR/invoke @l_frame :jm_getDuration_0))
                (do
                (JR/aset* (JR/fget this :startTimeFrameArray) @l_index @l_startTime)
                (JR/invoke @l_tiledLayer :jm_setAnimatedTile_2 (JR/aget* (JR/fget this :animationTileIndexArray) @l_index) (JR/invoke @l_frame :jm_getTileid_0))
                (if (< (unchecked-int (unchecked-add (JR/aget* (JR/fget this :currentFrameArray) @l_index) 1)) (JR/invoke (JR/invoke @l_animation :jm_getFrame_0) :jm_size_0))
                    (do
                    (JR/ainc (JR/fget this :currentFrameArray) @l_index 1 :int false))
                    (do
                    (JR/aset* (JR/fget this :currentFrameArray) @l_index 0))))))))))

    
(defn jm_reset_0 [this]
  (let [ l_allBinaryTiledLayer (volatile! nil) l_lastHeight (volatile! nil) l_y (volatile! nil)]
        (vreset! l_allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer_0))
        (vreset! l_lastHeight (JR/invoke (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0) :jm_getLastHeight_0))
        (vreset! l_y (JR/add (unchecked-int (unchecked-negate (JR/c2i @l_lastHeight))) (JR/invoke @l_allBinaryTiledLayer :jm_getHeight_0)))
        (JR/invoke @l_allBinaryTiledLayer :jm_setPosition_3 0 (unchecked-int (unchecked-negate (JR/c2i @l_y))) (JR/invoke @l_allBinaryTiledLayer :jm_getZP_0))))

    
(defn jm_getCellPositionAtXY_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_allBinaryTiledLayer (volatile! nil)]
        (vreset! l_allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer_0))
        (JR/invoke-super 'RaceTrackGeographicMap this :jm_getCellPositionAtXY_2 (JR/add l_x (JR/invoke @l_allBinaryTiledLayer :jm_getXP_0)) (JR/add l_y (JR/invoke @l_allBinaryTiledLayer :jm_getYP_0)))))
(JR/signature 'GDGeographicMap :jm_getCellPositionAtXY_2 "II" 'jm_getCellPositionAtXY_2)

    
(defn jm_getCellPositionAtXYNoThrow_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_allBinaryTiledLayer (volatile! nil)]
        (vreset! l_allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer_0))
        (JR/invoke-super 'RaceTrackGeographicMap this :jm_getCellPositionAtXYNoThrow_2 (JR/add l_x (JR/invoke @l_allBinaryTiledLayer :jm_getXP_0)) (JR/add l_y (JR/invoke @l_allBinaryTiledLayer :jm_getYP_0)))))
(JR/signature 'GDGeographicMap :jm_getCellPositionAtXYNoThrow_2 "II" 'jm_getCellPositionAtXYNoThrow_2)



