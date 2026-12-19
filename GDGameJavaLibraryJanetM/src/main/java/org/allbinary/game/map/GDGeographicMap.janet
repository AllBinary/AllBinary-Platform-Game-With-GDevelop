# 
#Copyright (c) 2006 All Binary 
#All Rights Reserved. 
#Don't Duplicate or Distributed. 
#Trade Secret Information 
#For Internal Use Only 
#Confidential 
#Unpublished 
# 
#Created By: Travis Berthelot 
#Date: August 6, 2006 
# 
# 
#Modified By         When       ? 
#  
# Generated Code Do Not Modify
# package org.allbinary.game.map

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GeographicMapCellPositionBaseFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" "jnew_0" args))
(defn- SimpleGeographicMapCellPositionFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jnew_0" args))
(defn- RaceTrackData/jnew_7 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData" "jnew_7" args))
(defn- RaceTrackFrictionProperties/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties" "jnew_2" args))
(import ../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap :as RaceTrackGeographicMap)
(defn- RaceTrackInfo/jnew_8 [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo" "jnew_8" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- Animation/jstatic_NULL_ANIMATION [& args] (JR/call jfile "../../../../org/mapeditor/core/Animation" "jstatic_NULL_ANIMATION" args))

# Java class GDGeographicMap
(var jproto nil)
(var jnew_10 nil)
(var jm_getMap nil)
(var jm_createAnimationTiles nil)
(var jm_setAnimations nil)
(var jm_update nil)
(var jm_reset nil)
(var jm_getCellPositionAtXY nil)
(var jm_getCellPositionAtXYNoThrow nil)

    
(set jnew_10 (fn jnew_10 [_tiledLayerFactoryInterface _tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _geographicMapCellTypeFactory _foregroundColor _backgroundColor _debugColor _customMapGeneratorBaseFactory]
    (var this (JR/constructorTable @{:jclass "GDGeographicMap" :jname "org.allbinary.game.map.GDGeographicMap" :f_map nil :f_animationTileIndexArray nil :f_startTimeFrameArray nil :f_currentFrameArray nil :f_animationArray nil} jproto))
        (JR/initReceiver this RaceTrackGeographicMap/jproto RaceTrackGeographicMap/jnew_7 (RaceTrackInfo/jnew_8 (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_getAt (JR/invoke _tileLayer :jm_getId)) (JR/toString (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_getAt (JR/invoke _tileLayer :jm_getId))) (RaceTrackFrictionProperties/jnew_2 0 0) _foregroundColor _backgroundColor 0 0 0) (RaceTrackData/jnew_7 (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_getAt 0) (JR/invoke _map :jm_getTileWidth) (JR/invoke _map :jm_getTileHeight) (JR/idiv (JR/invoke _map :jm_getTileWidth) 4) (JR/idiv (JR/invoke _map :jm_getTileHeight) 4) _cellTypeIdToGeographicMapCellType (JR/invoke _tileLayer :jm_getMapArray)) _tiledLayerFactoryInterface (SimpleGeographicMapCellPositionFactory/jnew_0) (GeographicMapCellPositionBaseFactory/jnew_0) _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
    
    
    
    
    
        (set (this :f_map) _map)
        (var _tileList (BasicArrayListD/jnew_0))
        (JR/invoke this :jm_createAnimationTiles _tileList)
        (var _size (JR/invoke _tileList :jm_size))
        (set (this :f_animationTileIndexArray) (JR/tagArray "I" (array/new-filled _size 0)))
        (set (this :f_startTimeFrameArray) (JR/tagArray "J" (array/new-filled _size 0)))
        (set (this :f_currentFrameArray) (JR/tagArray "I" (array/new-filled _size 0)))
        (set (this :f_animationArray) (array/new-filled _size nil))
        (JR/invoke this :jm_setAnimations _tileList)
    this))
    
(set jm_getMap (fn jm_getMap [this]
        (this :f_map)))
    
(set jm_createAnimationTiles (fn jm_createAnimationTiles [this _tileList]
        (var _tileSetList (JR/invoke (this :f_map) :jm_getTileSets))
        (var _size (JR/invoke _tileSetList :jm_size))
        (if (> _size 0)
            (do
            (var _tileSet nil)
            (var _tile nil)
            (var _animation nil)
            (var _tileCount 0)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _tileSet (JR/invoke _tileSetList :jm_get _index))
                (set _tileCount (JR/invoke _tileSet :jm_getTilecount))
                (do
                    (var _index2 0)
                    (while (< _index2 _tileCount)
                        (do
                    (set _tile (JR/invoke _tileSet :jm_getTile _index2))
                    (set _animation (JR/invoke _tile :jm_getAnimation))
                    (if (not= _animation (Animation/jstatic_NULL_ANIMATION))
                        (do
                        (JR/invoke _tileList :jm_add _tile))))
                        (do (set _index2 (JR/i32 (+ _index2 1)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_setAnimations (fn jm_setAnimations [this _tileList]
    (label jreturn
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (return jreturn)))
        (var _size (JR/invoke _tileList :jm_size))
        (var _animationTileIndex 0)
        (var _CREATING_ANIMATION_TILE "Creating AnimationTile: ")
        (var _tile nil)
        (var _animation nil)
        (var _allBinaryJ2METiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer))
        (var _tiledLayer (JR/invoke _allBinaryJ2METiledLayer :jm_getTiledLayer))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _tile (JR/invoke _tileList :jm_get _index))
            (set _animationTileIndex (JR/invoke _tiledLayer :jm_createAnimatedTile (JR/invoke _tile :jm_getId)))
            (JR/invoke (this :f_logUtil) :jm_putF (string _CREATING_ANIMATION_TILE (JR/str _animationTileIndex)) this ((this :f_commonStrings) :f_PROCESS))
            (set _animation (JR/invoke _tile :jm_getAnimation))
            (set ((this :f_animationArray) _index) _animation)
            (set ((this :f_animationTileIndexArray) _index) _animationTileIndex)
            (JR/invoke _allBinaryJ2METiledLayer :jm_updateCells (JR/invoke (JR/invoke (this :f_map) :jm_getLayer 0) :jm_getMapArray) (JR/invoke (JR/invoke (JR/invoke _animation :jm_getFrame) :jm_get 0) :jm_getTileid) _animationTileIndex))
                (do (set _index (JR/i32 (+ _index 1)))))))))
    
(set jm_update (fn jm_update [this]
    (label jreturn
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (return jreturn)))
        (var _startTime ((GameTickTimeDelayHelperFactory/jm_getInstance) :f_startTime))
        (var _size (length (this :f_animationArray)))
        (var _animation nil)
        (var _frame nil)
        (var _tiledLayer (JR/invoke (JR/invoke this :jm_getAllBinaryTiledLayer) :jm_getTiledLayer))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _animation ((this :f_animationArray) _index))
            (set _frame (JR/invoke (JR/invoke _animation :jm_getFrame) :jm_get ((this :f_currentFrameArray) _index)))
            (if (> (- _startTime ((this :f_startTimeFrameArray) _index)) (JR/invoke _frame :jm_getDuration))
                (do
                (set ((this :f_startTimeFrameArray) _index) _startTime)
                (JR/invoke _tiledLayer :jm_setAnimatedTile ((this :f_animationTileIndexArray) _index) (JR/invoke _frame :jm_getTileid))
                (if (< (JR/i32 (+ ((this :f_currentFrameArray) _index) 1)) (JR/invoke (JR/invoke _animation :jm_getFrame) :jm_size))
                    (do
                    (set ((this :f_currentFrameArray) _index) (JR/i32 (+ ((this :f_currentFrameArray) _index) 1))))
                    (do
                    (set ((this :f_currentFrameArray) _index) 0))))))
                (do (set _index (JR/i32 (+ _index 1)))))))))
    
(set jm_reset (fn jm_reset [this]
        (var _allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer))
        (var _lastHeight (JR/invoke (GameTickDisplayInfoSingleton/jm_getInstance) :jm_getLastHeight))
        (var _y (JR/add (JR/i32 (- _lastHeight)) (JR/invoke _allBinaryTiledLayer :jm_getHeight) true))
        (JR/invoke _allBinaryTiledLayer :jm_setPosition 0 (JR/i32 (- _y)) (JR/invoke _allBinaryTiledLayer :jm_getZP))))
    
(set jm_getCellPositionAtXY (fn jm_getCellPositionAtXY [this _x _y]
        (var _allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer))
        (JR/invokeFrom RaceTrackGeographicMap/jproto this :jm_getCellPositionAtXY (JR/add _x (JR/invoke _allBinaryTiledLayer :jm_getXP) true) (JR/add _y (JR/invoke _allBinaryTiledLayer :jm_getYP) true))))
    
(set jm_getCellPositionAtXYNoThrow (fn jm_getCellPositionAtXYNoThrow [this _x _y]
        (var _allBinaryTiledLayer (JR/invoke this :jm_getAllBinaryTiledLayer))
        (JR/invokeFrom RaceTrackGeographicMap/jproto this :jm_getCellPositionAtXYNoThrow (JR/add _x (JR/invoke _allBinaryTiledLayer :jm_getXP) true) (JR/add _y (JR/invoke _allBinaryTiledLayer :jm_getYP) true))))

(set jproto (table/setproto @{:java-type "GDGeographicMap" :java-interfaces [] :jm_getMap jm_getMap :jm_getMap_0 jm_getMap :jm_createAnimationTiles jm_createAnimationTiles :types_jm_createAnimationTiles_1 ["Any" "BasicArrayList" ]  :jm_createAnimationTiles_1 jm_createAnimationTiles :jm_setAnimations jm_setAnimations :types_jm_setAnimations_1 ["Any" "BasicArrayList" ]  :jm_setAnimations_1 jm_setAnimations :jm_update jm_update :jm_update_0 jm_update :jm_reset jm_reset :jm_reset_0 jm_reset :jm_getCellPositionAtXY jm_getCellPositionAtXY :jm_getCellPositionAtXY_2 jm_getCellPositionAtXY :jm_getCellPositionAtXYNoThrow jm_getCellPositionAtXYNoThrow :jm_getCellPositionAtXYNoThrow_2 jm_getCellPositionAtXYNoThrow} RaceTrackGeographicMap/jproto))


