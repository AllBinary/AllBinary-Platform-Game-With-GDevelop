# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MultiGeographicMapBehavior/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" "jnew_0" args))
(defn- GravityUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/physics/acceleration/GravityUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./GeographicMapTopViewLayerBehavior :as GeographicMapTopViewLayerBehavior)

# Java class GeographicMapTopViewMaskGameLayerBehavior
(var jproto nil)
(var jnew_3 nil)
(var jm_gravity nil)
(var jm_get nil)
(var jm_getLeftPosition nil)
(var jm_getRightPosition nil)
(var jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation nil)
(var jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap nil)
(var jm_moveAndLand nil)
(var jm_move nil)
(var jm_left nil)
(var jm_right nil)

    
(set jnew_3 (fn jnew_3 [_maxGravityActionIndex _autoStepBlocks _offsetY]
    (var this (JR/constructorTable @{:jclass "GeographicMapTopViewMaskGameLayerBehavior" :jname "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior" :f_logUtil nil :f_gravityUtil nil :f_geographicMapBehavior nil :f_unsafeGeographicMapCellPositionList nil :f_unsafePossibleGeographicMapCellPositionList nil :f_autoStepBlocks false} jproto))
        (JR/initReceiver this GeographicMapTopViewLayerBehavior/jproto GeographicMapTopViewLayerBehavior/jnew_1 _maxGravityActionIndex)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_gravityUtil (GravityUtil/jm_getInstance))
    (put this :f_geographicMapBehavior (MultiGeographicMapBehavior/jnew_0))
    (put this :f_unsafeGeographicMapCellPositionList (BasicArrayListD/jnew_0))
    (put this :f_unsafePossibleGeographicMapCellPositionList (BasicArrayListD/jnew_0))
    
        (set (this :f_autoStepBlocks) _autoStepBlocks)
    this))
    
(set jm_gravity (fn jm_gravity [this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (JR/invoke (this :f_geographicMapBehavior) :jm_getCellTypeAt _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (var _hasSolidBlock (JR/invoke this :jm_hasSolidBlock _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (do
                (JR/invoke (this :f_gravityUtil) :jm_process _velocityProperties ((this :f_gravityUtil) :f_GAME_GRAVITY_VELOCITY))
                (JR/invoke _velocityProperties :jm_limitXYToForwardAndReverseMaxVelocity)
                (JR/invoke this :jm_gravity))
                (do
                nil))))))
    
(set jm_get (fn jm_get [this _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y]
        (var _customGameLayer _layer)
        (var _frame (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
        (var _maskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame))
        (var _maskPoint (JR/invoke _maskRectangle :jm_getPoint))
        (var _viewPosition (JR/invoke _customGameLayer :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (var _xCellPosition (JR/add (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/i32 (- _x)) true))
        (var _yCellPosition (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/i32 (- _y)) true))
        (var _x2CellPosition (JR/add (JR/add (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/i32 (- _x)) true) (JR/invoke _maskRectangle :jm_getWidth) true))
        (var _y2CellPosition (JR/add (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/i32 (- _y)) true) (JR/invoke _maskRectangle :jm_getHeight) true))
        (JR/invoke (_geographicMapInterfaceArray 0) :jm_getCellPositionAtNoThrow _xCellPosition _yCellPosition _x2CellPosition _y2CellPosition _geographicMapCellPositionList)))
    
(set jm_getLeftPosition (fn jm_getLeftPosition [this _geographicMapInterfaceArray _layer]
        (var _customGameLayer _layer)
        (var _frame (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
        (var _maskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame))
        (var _maskPoint (JR/invoke _maskRectangle :jm_getPoint))
        (var _viewPosition (JR/invoke _customGameLayer :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (var _xCellPosition (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true))
        (var _yCellPosition (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/invoke _maskRectangle :jm_getHeight) true))
        (JR/invoke (_geographicMapInterfaceArray 0) :jm_getCellPositionAtXYNoThrow _xCellPosition _yCellPosition)))
    
(set jm_getRightPosition (fn jm_getRightPosition [this _geographicMapInterfaceArray _layer]
        (var _customGameLayer _layer)
        (var _frame (JR/invoke (JR/invoke _customGameLayer :jm_getIndexedAnimationInterface) :jm_getFrame))
        (var _maskRectangle (((_customGameLayer :f_rectangleArrayOfArrays) ((_customGameLayer :f_gdObject) :f_animation)) _frame))
        (var _maskPoint (JR/invoke _maskRectangle :jm_getPoint))
        (var _viewPosition (JR/invoke _customGameLayer :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (var _xCellPosition (JR/add (JR/add _viewX (JR/invoke _maskPoint :jm_getX) true) (JR/invoke _maskRectangle :jm_getWidth) true))
        (var _yCellPosition (JR/add (JR/add _viewY (JR/invoke _maskPoint :jm_getY) true) (JR/invoke _maskRectangle :jm_getHeight) true))
        (JR/invoke (_geographicMapInterfaceArray 0) :jm_getCellPositionAtXYNoThrow _xCellPosition _yCellPosition)))
    
(set jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation (fn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
        (var _geographicMapCellPositionList (this :f_unsafeGeographicMapCellPositionList))
        (JR/invoke this :jm_get _geographicMapInterfaceArray _geographicMapCellPositionList _layer _x _y)
        (var _geographicMapCellPosition (JR/invoke this :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (break (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (do
            nil))
        (break _geographicMapCellPosition)))
    
(set jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap (fn jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPositionList _velocityProperties _layer]
    (label jreturn
        (JR/invoke (this :f_unsafePossibleGeographicMapCellPositionList) :jm_clear)
        (if (> (JR/invoke _geographicMapCellPositionList :jm_size) 0)
            (do
            (var _size (JR/invoke _geographicMapCellPositionList :jm_size))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _possibleStepGeographicMapCellPosition (JR/invoke _geographicMapCellPositionList :jm_get _index))
                (var _tiledLayer (JR/invoke (_geographicMapInterfaceArray 0) :jm_getAllBinaryTiledLayer))
                (if (and (and (and (> (JR/invoke _possibleStepGeographicMapCellPosition :jm_getColumn) 0) (> (JR/invoke _possibleStepGeographicMapCellPosition :jm_getRow) 0)) (< (JR/invoke _possibleStepGeographicMapCellPosition :jm_getColumn) (JR/invoke _tiledLayer :jm_getColumns))) (< (JR/invoke _possibleStepGeographicMapCellPosition :jm_getRow) (JR/invoke _tiledLayer :jm_getRows)))
                    (do
                    (JR/invoke (this :f_geographicMapBehavior) :jm_getCellTypeAt _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                    (var _hasSolidBlock (JR/invoke this :jm_hasSolidBlock _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (var _hasOffMap (JR/invoke this :jm_isOffMap _geographicMapInterfaceArray _geographicMapCellTypeArray))
                    (if (or _hasSolidBlock _hasOffMap)
                        (do
                        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                        (do
                        (JR/invoke (this :f_unsafePossibleGeographicMapCellPositionList) :jm_add _possibleStepGeographicMapCellPosition))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (if (> (JR/invoke (this :f_unsafePossibleGeographicMapCellPositionList) :jm_size) 0)
                (do
                (return jreturn (JR/invoke (this :f_unsafePossibleGeographicMapCellPositionList) :jm_get 0)))))
            (do
            nil))
        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    
(set jm_moveAndLand (fn jm_moveAndLand [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y]
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _topViewCharacterInterface _layer)
            (JR/invoke _topViewCharacterInterface :jm_terrainMove _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (do
            nil))))
    
(set jm_move (fn jm_move [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
        (var _geographicMapCellPosition (JR/invoke this :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (JR/invoke this :jm_moveAndLand _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (break false))
            (do
            (break true)))))
    
(set jm_left (fn jm_left [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
        (var _geographicMapCellPosition (JR/invoke this :jm_getLeftPosition _geographicMapInterfaceArray _layer))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _possibleStepGeographicMapCellPosition (JR/invoke (JR/invoke (_geographicMapInterfaceArray 0) :jm_getGeographicMapCellPositionFactory) :jm_getAt (JR/invoke _geographicMapCellPosition :jm_getColumn) (JR/i32 (- (JR/invoke _geographicMapCellPosition :jm_getRow) 1))))
            (JR/invoke (this :f_geographicMapBehavior) :jm_getCellTypeAt _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (var _hasSolidBlock (JR/invoke this :jm_hasSolidBlock _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (var _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (do
                (if (this :f_autoStepBlocks)
                    (do
                    (JR/invoke _topViewCharacterInterface :jm_leftp))
                    (do
                    (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_setint 0))))
                (do
                (JR/invoke _topViewCharacterInterface :jm_leftp)))))))
    
(set jm_right (fn jm_right [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
        (var _geographicMapCellPosition (JR/invoke this :jm_getRightPosition _geographicMapInterfaceArray _layer))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _possibleStepGeographicMapCellPosition (JR/invoke (JR/invoke (_geographicMapInterfaceArray 0) :jm_getGeographicMapCellPositionFactory) :jm_getAt (JR/invoke _geographicMapCellPosition :jm_getColumn) (JR/i32 (- (JR/invoke _geographicMapCellPosition :jm_getRow) 1))))
            (JR/invoke (this :f_geographicMapBehavior) :jm_getCellTypeAt _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (var _hasSolidBlock (JR/invoke this :jm_hasSolidBlock _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (var _topViewCharacterInterface _layer)
            (if _hasSolidBlock
                (do
                (if (this :f_autoStepBlocks)
                    (do
                    (JR/invoke _topViewCharacterInterface :jm_rightp))
                    (do
                    (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_setint 0))))
                (do
                (JR/invoke _topViewCharacterInterface :jm_rightp)))))))

(set jproto (table/setproto @{:java-type "GeographicMapTopViewMaskGameLayerBehavior" :java-interfaces [] :jm_gravity jm_gravity :types_jm_gravity_4 ["Any" "VelocityProperties" "[BasicGeographicMap" "[GeographicMapCellType" "GeographicMapCellPosition" ]  :jm_gravity_4 jm_gravity :jm_get jm_get :types_jm_get_5 ["Any" "[BasicGeographicMap" "BasicArrayList" "AllBinaryLayer" "INT" "INT" ]  :jm_get_5 jm_get :jm_getLeftPosition jm_getLeftPosition :types_jm_getLeftPosition_2 ["Any" "[BasicGeographicMap" "AllBinaryLayer" ]  :jm_getLeftPosition_2 jm_getLeftPosition :jm_getRightPosition jm_getRightPosition :types_jm_getRightPosition_2 ["Any" "[BasicGeographicMap" "AllBinaryLayer" ]  :jm_getRightPosition_2 jm_getRightPosition :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation :types_jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "VelocityProperties" "AllBinaryLayer" "INT" "INT" ]  :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap :types_jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "BasicArrayList" "VelocityProperties" "AllBinaryLayer" ]  :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap :jm_moveAndLand jm_moveAndLand :types_jm_moveAndLand_7 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "GeographicMapCellPosition" "VelocityProperties" "AllBinaryLayer" "INT" "INT" ]  :jm_moveAndLand_7 jm_moveAndLand :jm_move jm_move :types_jm_move_6 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "VelocityProperties" "AllBinaryLayer" "INT" "INT" ]  :jm_move_6 jm_move :jm_left jm_left :types_jm_left_4 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "VelocityProperties" "AllBinaryLayer" ]  :jm_left_4 jm_left :jm_right jm_right :types_jm_right_4 ["Any" "[BasicGeographicMap" "[GeographicMapCellType" "VelocityProperties" "AllBinaryLayer" ]  :jm_right_4 jm_right} GeographicMapTopViewLayerBehavior/jproto))


