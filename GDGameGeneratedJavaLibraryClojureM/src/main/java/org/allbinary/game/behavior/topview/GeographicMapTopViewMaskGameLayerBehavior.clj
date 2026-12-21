;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(ns GeographicMapTopViewMaskGameLayerBehavior)

(JR/register 'GeographicMapTopViewMaskGameLayerBehavior 'GeographicMapTopViewLayerBehavior '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :gravityUtil nil)
  (JR/fdefault this :geographicMapBehavior nil)
  (JR/fdefault this :unsafeGeographicMapCellPositionList nil)
  (JR/fdefault this :unsafePossibleGeographicMapCellPositionList nil)
  (JR/fdefault this :autoStepBlocks false)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :gravityUtil (JR/scall 'GravityUtil :jm_getInstance_0))
    (JR/fset this :geographicMapBehavior (MultiGeographicMapBehavior/jnew_0))
    (JR/fset this :unsafeGeographicMapCellPositionList (BasicArrayListD/jnew_0))
    (JR/fset this :unsafePossibleGeographicMapCellPositionList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_3 [this p_maxGravityActionIndex p_autoStepBlocks p_offsetY]
  (let [ l_maxGravityActionIndex p_maxGravityActionIndex l_autoStepBlocks p_autoStepBlocks l_offsetY p_offsetY]
        (GeographicMapTopViewLayerBehavior/jinit_1 this l_maxGravityActionIndex) (jinitfields this)
        (JR/fset this :autoStepBlocks l_autoStepBlocks))
  this)

(defn jnew_3 [p_maxGravityActionIndex p_autoStepBlocks p_offsetY ]
  (let [o (JR/alloc 'GeographicMapTopViewMaskGameLayerBehavior)] (jinit_3 o p_maxGravityActionIndex p_autoStepBlocks p_offsetY) o))

    
(defn jm_gravity_4 [this p_velocityProperties p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_geographicMapCellPosition]
  (let [ l_velocityProperties p_velocityProperties l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_geographicMapCellPosition p_geographicMapCellPosition l_hasSolidBlock (volatile! nil)]
        (if (not (JR/eq l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
            (do
            (JR/invoke (JR/fget this :geographicMapBehavior) :jm_getCellTypeAt_3 l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
            (vreset! l_hasSolidBlock (JR/invoke this :jm_hasSolidBlock_2 l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (if (not @l_hasSolidBlock)
                (do
                (JR/invoke (JR/fget this :gravityUtil) :jm_process_2 l_velocityProperties (JR/fget (JR/fget this :gravityUtil) :GAME_GRAVITY_VELOCITY))
                (JR/invoke l_velocityProperties :jm_limitXYToForwardAndReverseMaxVelocity_0)
                (JR/invoke this :jm_gravity_0))
                (do
                nil))))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_gravity_4 "Lorg/allbinary/game/physics/velocity/VelocityProperties;[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;" 'jm_gravity_4)

    
(defn jm_get_5 [this p_geographicMapInterfaceArray p_geographicMapCellPositionList p_layer p_x p_y]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellPositionList p_geographicMapCellPositionList l_layer p_layer l_x p_x l_y p_y l_customGameLayer (volatile! nil) l_frame (volatile! nil) l_maskRectangle (volatile! nil) l_maskPoint (volatile! nil) l_viewPosition (volatile! nil) l_viewX (volatile! nil) l_viewY (volatile! nil) l_xCellPosition (volatile! nil) l_yCellPosition (volatile! nil) l_x2CellPosition (volatile! nil) l_y2CellPosition (volatile! nil)]
        (vreset! l_customGameLayer l_layer)
        (vreset! l_frame (JR/invoke (JR/invoke @l_customGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
        (vreset! l_maskRectangle (JR/aget* (JR/aget* (JR/fget @l_customGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_customGameLayer :gdObject) :animation)) @l_frame))
        (vreset! l_maskPoint (JR/invoke @l_maskRectangle :jm_getPoint_0))
        (vreset! l_viewPosition (JR/invoke @l_customGameLayer :jm_getViewPosition_0))
        (vreset! l_viewX (JR/invoke @l_viewPosition :jm_getX_0))
        (vreset! l_viewY (JR/invoke @l_viewPosition :jm_getY_0))
        (vreset! l_xCellPosition (JR/add (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)) (unchecked-int (unchecked-negate (JR/c2i l_x)))))
        (vreset! l_yCellPosition (JR/add (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (unchecked-int (unchecked-negate (JR/c2i l_y)))))
        (vreset! l_x2CellPosition (JR/add (JR/add (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)) (unchecked-int (unchecked-negate (JR/c2i l_x)))) (JR/invoke @l_maskRectangle :jm_getWidth_0)))
        (vreset! l_y2CellPosition (JR/add (JR/add (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (unchecked-int (unchecked-negate (JR/c2i l_y)))) (JR/invoke @l_maskRectangle :jm_getHeight_0)))
        (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getCellPositionAtNoThrow_5 @l_xCellPosition @l_yCellPosition @l_x2CellPosition @l_y2CellPosition l_geographicMapCellPositionList)))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_get_5 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;Lorg/allbinary/util/BasicArrayList;Lorg/allbinary/layer/AllBinaryLayer;II" 'jm_get_5)

    
(defn jm_getLeftPosition_2 [this p_geographicMapInterfaceArray p_layer]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_layer p_layer l_customGameLayer (volatile! nil) l_frame (volatile! nil) l_maskRectangle (volatile! nil) l_maskPoint (volatile! nil) l_viewPosition (volatile! nil) l_viewX (volatile! nil) l_viewY (volatile! nil) l_xCellPosition (volatile! nil) l_yCellPosition (volatile! nil)]
        (vreset! l_customGameLayer l_layer)
        (vreset! l_frame (JR/invoke (JR/invoke @l_customGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
        (vreset! l_maskRectangle (JR/aget* (JR/aget* (JR/fget @l_customGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_customGameLayer :gdObject) :animation)) @l_frame))
        (vreset! l_maskPoint (JR/invoke @l_maskRectangle :jm_getPoint_0))
        (vreset! l_viewPosition (JR/invoke @l_customGameLayer :jm_getViewPosition_0))
        (vreset! l_viewX (JR/invoke @l_viewPosition :jm_getX_0))
        (vreset! l_viewY (JR/invoke @l_viewPosition :jm_getY_0))
        (vreset! l_xCellPosition (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)))
        (vreset! l_yCellPosition (JR/add (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (JR/invoke @l_maskRectangle :jm_getHeight_0)))
        (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getCellPositionAtXYNoThrow_2 @l_xCellPosition @l_yCellPosition)))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_getLeftPosition_2 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;Lorg/allbinary/layer/AllBinaryLayer;" 'jm_getLeftPosition_2)

    
(defn jm_getRightPosition_2 [this p_geographicMapInterfaceArray p_layer]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_layer p_layer l_customGameLayer (volatile! nil) l_frame (volatile! nil) l_maskRectangle (volatile! nil) l_maskPoint (volatile! nil) l_viewPosition (volatile! nil) l_viewX (volatile! nil) l_viewY (volatile! nil) l_xCellPosition (volatile! nil) l_yCellPosition (volatile! nil)]
        (vreset! l_customGameLayer l_layer)
        (vreset! l_frame (JR/invoke (JR/invoke @l_customGameLayer :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
        (vreset! l_maskRectangle (JR/aget* (JR/aget* (JR/fget @l_customGameLayer :rectangleArrayOfArrays) (JR/fget (JR/fget @l_customGameLayer :gdObject) :animation)) @l_frame))
        (vreset! l_maskPoint (JR/invoke @l_maskRectangle :jm_getPoint_0))
        (vreset! l_viewPosition (JR/invoke @l_customGameLayer :jm_getViewPosition_0))
        (vreset! l_viewX (JR/invoke @l_viewPosition :jm_getX_0))
        (vreset! l_viewY (JR/invoke @l_viewPosition :jm_getY_0))
        (vreset! l_xCellPosition (JR/add (JR/add @l_viewX (JR/invoke @l_maskPoint :jm_getX_0)) (JR/invoke @l_maskRectangle :jm_getWidth_0)))
        (vreset! l_yCellPosition (JR/add (JR/add @l_viewY (JR/invoke @l_maskPoint :jm_getY_0)) (JR/invoke @l_maskRectangle :jm_getHeight_0)))
        (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getCellPositionAtXYNoThrow_2 @l_xCellPosition @l_yCellPosition)))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_getRightPosition_2 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;Lorg/allbinary/layer/AllBinaryLayer;" 'jm_getRightPosition_2)

    
(defn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_velocityProperties p_layer p_x p_y]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_velocityProperties p_velocityProperties l_layer p_layer l_x p_x l_y p_y l_geographicMapCellPositionList (volatile! nil) l_geographicMapCellPosition (volatile! nil)](JR/method
        (vreset! l_geographicMapCellPositionList (JR/fget this :unsafeGeographicMapCellPositionList))
        (GeographicMapTopViewMaskGameLayerBehavior/jm_get_5 this l_geographicMapInterfaceArray @l_geographicMapCellPositionList l_layer l_x l_y)
        (vreset! l_geographicMapCellPosition (JR/invoke this :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 l_geographicMapInterfaceArray l_geographicMapCellTypeArray @l_geographicMapCellPositionList l_velocityProperties l_layer))
        (if (JR/eq @l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            (do
            (JR/jreturn (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
            (do
            nil))
        @l_geographicMapCellPosition)))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;II" 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6)

    
(defn jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_geographicMapCellPositionList p_velocityProperties p_layer]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_geographicMapCellPositionList p_geographicMapCellPositionList l_velocityProperties p_velocityProperties l_layer p_layer l_size (volatile! nil) l_possibleStepGeographicMapCellPosition (volatile! nil) l_tiledLayer (volatile! nil) l_hasSolidBlock (volatile! nil) l_hasOffMap (volatile! nil) l_index (volatile! nil)](JR/method
        (JR/invoke (JR/fget this :unsafePossibleGeographicMapCellPositionList) :jm_clear_0)
        (if (> (JR/invoke l_geographicMapCellPositionList :jm_size_0) 0)
            (do
            (vreset! l_size (JR/invoke l_geographicMapCellPositionList :jm_size_0))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_possibleStepGeographicMapCellPosition (JR/invoke l_geographicMapCellPositionList :jm_get_1 @l_index))
                (vreset! l_tiledLayer (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getAllBinaryTiledLayer_0))
                (if (and (and (and (> (JR/invoke @l_possibleStepGeographicMapCellPosition :jm_getColumn_0) 0) (> (JR/invoke @l_possibleStepGeographicMapCellPosition :jm_getRow_0) 0)) (< (JR/invoke @l_possibleStepGeographicMapCellPosition :jm_getColumn_0) (JR/invoke @l_tiledLayer :jm_getColumns_0))) (< (JR/invoke @l_possibleStepGeographicMapCellPosition :jm_getRow_0) (JR/invoke @l_tiledLayer :jm_getRows_0)))
                    (do
                    (JR/invoke (JR/fget this :geographicMapBehavior) :jm_getCellTypeAt_3 l_geographicMapInterfaceArray l_geographicMapCellTypeArray @l_possibleStepGeographicMapCellPosition)
                    (vreset! l_hasSolidBlock (JR/invoke this :jm_hasSolidBlock_2 l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
                    (vreset! l_hasOffMap (JR/invoke this :jm_isOffMap_2 l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
                    (if (or @l_hasSolidBlock @l_hasOffMap)
                        (do
                        (JR/jreturn (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
                        (do
                        (JR/invoke (JR/fget this :unsafePossibleGeographicMapCellPositionList) :jm_add_1 @l_possibleStepGeographicMapCellPosition)))))))
            (if (> (JR/invoke (JR/fget this :unsafePossibleGeographicMapCellPositionList) :jm_size_0) 0)
                (do
                (JR/jreturn (JR/invoke (JR/fget this :unsafePossibleGeographicMapCellPositionList) :jm_get_1 0)))))
            (do
            nil))
        (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/util/BasicArrayList;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;" 'jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5)

    
(defn jm_moveAndLand_7 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_geographicMapCellPosition p_velocityProperties p_layer p_x p_y]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_geographicMapCellPosition p_geographicMapCellPosition l_velocityProperties p_velocityProperties l_layer p_layer l_x p_x l_y p_y l_topViewCharacterInterface (volatile! nil)]
        (if (not (JR/eq l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
            (do
            (vreset! l_topViewCharacterInterface l_layer)
            (JR/invoke @l_topViewCharacterInterface :jm_terrainMove_4 l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_x l_y))
            (do
            nil))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_moveAndLand_7 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;II" 'jm_moveAndLand_7)

    
(defn jm_move_6 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_velocityProperties p_layer p_x p_y]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_velocityProperties p_velocityProperties l_layer p_layer l_x p_x l_y p_y l_geographicMapCellPosition (volatile! nil)]
        (vreset! l_geographicMapCellPosition (JR/invoke this :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y))
        (JR/invoke this :jm_moveAndLand_7 l_geographicMapInterfaceArray l_geographicMapCellTypeArray @l_geographicMapCellPosition l_velocityProperties l_layer l_x l_y)
        (if (JR/eq @l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            (do
            false)
            (do
            true))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_move_6 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;II" 'jm_move_6)

    
(defn jm_left_4 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_velocityProperties p_layer]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_velocityProperties p_velocityProperties l_layer p_layer l_geographicMapCellPosition (volatile! nil) l_possibleStepGeographicMapCellPosition (volatile! nil) l_hasSolidBlock (volatile! nil) l_topViewCharacterInterface (volatile! nil)]
        (vreset! l_geographicMapCellPosition (GeographicMapTopViewMaskGameLayerBehavior/jm_getLeftPosition_2 this l_geographicMapInterfaceArray l_layer))
        (if (not (JR/eq @l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
            (do
            (vreset! l_possibleStepGeographicMapCellPosition (JR/invoke (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getGeographicMapCellPositionFactory_0) :jm_getAt_2 (JR/invoke @l_geographicMapCellPosition :jm_getColumn_0) (- (JR/invoke @l_geographicMapCellPosition :jm_getRow_0) 1)))
            (JR/invoke (JR/fget this :geographicMapBehavior) :jm_getCellTypeAt_3 l_geographicMapInterfaceArray l_geographicMapCellTypeArray @l_possibleStepGeographicMapCellPosition)
            (vreset! l_hasSolidBlock (JR/invoke this :jm_hasSolidBlock_2 l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (vreset! l_topViewCharacterInterface l_layer)
            (if @l_hasSolidBlock
                (do
                (if (JR/fget this :autoStepBlocks)
                    (do
                    (JR/invoke @l_topViewCharacterInterface :jm_leftp_0))
                    (do
                    (JR/invoke (JR/invoke l_velocityProperties :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 0))))
                (do
                (JR/invoke @l_topViewCharacterInterface :jm_leftp_0)))))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_left_4 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;" 'jm_left_4)

    
(defn jm_right_4 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_velocityProperties p_layer]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_velocityProperties p_velocityProperties l_layer p_layer l_geographicMapCellPosition (volatile! nil) l_possibleStepGeographicMapCellPosition (volatile! nil) l_hasSolidBlock (volatile! nil) l_topViewCharacterInterface (volatile! nil)]
        (vreset! l_geographicMapCellPosition (GeographicMapTopViewMaskGameLayerBehavior/jm_getRightPosition_2 this l_geographicMapInterfaceArray l_layer))
        (if (not (JR/eq @l_geographicMapCellPosition (JR/sget 'SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION")))
            (do
            (vreset! l_possibleStepGeographicMapCellPosition (JR/invoke (JR/invoke (JR/aget* l_geographicMapInterfaceArray 0) :jm_getGeographicMapCellPositionFactory_0) :jm_getAt_2 (JR/invoke @l_geographicMapCellPosition :jm_getColumn_0) (- (JR/invoke @l_geographicMapCellPosition :jm_getRow_0) 1)))
            (JR/invoke (JR/fget this :geographicMapBehavior) :jm_getCellTypeAt_3 l_geographicMapInterfaceArray l_geographicMapCellTypeArray @l_possibleStepGeographicMapCellPosition)
            (vreset! l_hasSolidBlock (JR/invoke this :jm_hasSolidBlock_2 l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (vreset! l_topViewCharacterInterface l_layer)
            (if @l_hasSolidBlock
                (do
                (if (JR/fget this :autoStepBlocks)
                    (do
                    (JR/invoke @l_topViewCharacterInterface :jm_rightp_0))
                    (do
                    (JR/invoke (JR/invoke l_velocityProperties :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 0))))
                (do
                (JR/invoke @l_topViewCharacterInterface :jm_rightp_0)))))))
(JR/signature 'GeographicMapTopViewMaskGameLayerBehavior :jm_right_4 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/game/physics/velocity/VelocityProperties;Lorg/allbinary/layer/AllBinaryLayer;" 'jm_right_4)



