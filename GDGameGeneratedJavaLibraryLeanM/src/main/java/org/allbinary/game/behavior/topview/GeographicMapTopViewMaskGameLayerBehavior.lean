-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapTopViewMaskGameLayerBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "gravityUtil" (<- JR.callStatic "GravityUtil" "getInstance_0" #[])
    JR.setField this "geographicMapBehavior" (<- JR.new "MultiGeographicMapBehavior" #[])
    JR.setField this "unsafeGeographicMapCellPositionList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "unsafePossibleGeographicMapCellPositionList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_gravity_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let _ := (<- JR.call (<- JR.getField this "geographicMapBehavior") "getCellTypeAt_3" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition])
        let mut l_hasSolidBlock : JV := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "hasSolidBlock_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
        if JR.truth (JR.not l_hasSolidBlock) then
            let _ := (<- JR.call (<- JR.getField this "gravityUtil") "process_2" #[l_velocityProperties, (<- JR.getField (<- JR.getField this "gravityUtil") "GAME_GRAVITY_VELOCITY")])
            let _ := (<- JR.call l_velocityProperties "limitXYToForwardAndReverseMaxVelocity_0" #[])
            let _ := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "gravity_0" #[])
            pure ()
        else
            pure ()
        pure ()
    pure JV.null


def m_get_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPositionList : JV := (JR.arg jargs 1)
    let mut l_layer : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_customGameLayer : JV := l_layer
    let mut l_frame : JV := (JR.asI (<- JR.call (<- JR.call l_customGameLayer "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
    let mut l_maskRectangle : JV := (<- JR.aget (<- JR.aget (<- JR.getField l_customGameLayer "rectangleArrayOfArrays") (<- JR.getField (<- JR.getField l_customGameLayer "gdObject") "animation")) l_frame)
    let mut l_maskPoint : JV := (<- JR.call l_maskRectangle "getPoint_0" #[])
    let mut l_viewPosition : JV := (<- JR.call l_customGameLayer "getViewPosition_0" #[])
    let mut l_viewX : JV := (JR.asI (<- JR.call l_viewPosition "getX_0" #[]))
    let mut l_viewY : JV := (JR.asI (<- JR.call l_viewPosition "getY_0" #[]))
    let mut l_xCellPosition : JV := (JR.asI (<- JR.add (<- JR.add l_viewX (<- JR.call l_maskPoint "getX_0" #[])) (JR.neg l_x)))
    let mut l_yCellPosition : JV := (JR.asI (<- JR.add (<- JR.add l_viewY (<- JR.call l_maskPoint "getY_0" #[])) (JR.neg l_y)))
    let mut l_x2CellPosition : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.add l_viewX (<- JR.call l_maskPoint "getX_0" #[])) (JR.neg l_x)) (<- JR.call l_maskRectangle "getWidth_0" #[])))
    let mut l_y2CellPosition : JV := (JR.asI (<- JR.add (<- JR.add (<- JR.add l_viewY (<- JR.call l_maskPoint "getY_0" #[])) (JR.neg l_y)) (<- JR.call l_maskRectangle "getHeight_0" #[])))
    return (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getCellPositionAtNoThrow_5" #[l_xCellPosition, l_yCellPosition, l_x2CellPosition, l_y2CellPosition, l_geographicMapCellPositionList])


def m_getLeftPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_customGameLayer : JV := l_layer
    let mut l_frame : JV := (JR.asI (<- JR.call (<- JR.call l_customGameLayer "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
    let mut l_maskRectangle : JV := (<- JR.aget (<- JR.aget (<- JR.getField l_customGameLayer "rectangleArrayOfArrays") (<- JR.getField (<- JR.getField l_customGameLayer "gdObject") "animation")) l_frame)
    let mut l_maskPoint : JV := (<- JR.call l_maskRectangle "getPoint_0" #[])
    let mut l_viewPosition : JV := (<- JR.call l_customGameLayer "getViewPosition_0" #[])
    let mut l_viewX : JV := (JR.asI (<- JR.call l_viewPosition "getX_0" #[]))
    let mut l_viewY : JV := (JR.asI (<- JR.call l_viewPosition "getY_0" #[]))
    let mut l_xCellPosition : JV := (JR.asI (<- JR.add l_viewX (<- JR.call l_maskPoint "getX_0" #[])))
    let mut l_yCellPosition : JV := (JR.asI (<- JR.add (<- JR.add l_viewY (<- JR.call l_maskPoint "getY_0" #[])) (<- JR.call l_maskRectangle "getHeight_0" #[])))
    return (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getCellPositionAtXYNoThrow_2" #[l_xCellPosition, l_yCellPosition])


def m_getRightPosition_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let mut l_customGameLayer : JV := l_layer
    let mut l_frame : JV := (JR.asI (<- JR.call (<- JR.call l_customGameLayer "getIndexedAnimationInterface_0" #[]) "getFrame_0" #[]))
    let mut l_maskRectangle : JV := (<- JR.aget (<- JR.aget (<- JR.getField l_customGameLayer "rectangleArrayOfArrays") (<- JR.getField (<- JR.getField l_customGameLayer "gdObject") "animation")) l_frame)
    let mut l_maskPoint : JV := (<- JR.call l_maskRectangle "getPoint_0" #[])
    let mut l_viewPosition : JV := (<- JR.call l_customGameLayer "getViewPosition_0" #[])
    let mut l_viewX : JV := (JR.asI (<- JR.call l_viewPosition "getX_0" #[]))
    let mut l_viewY : JV := (JR.asI (<- JR.call l_viewPosition "getY_0" #[]))
    let mut l_xCellPosition : JV := (JR.asI (<- JR.add (<- JR.add l_viewX (<- JR.call l_maskPoint "getX_0" #[])) (<- JR.call l_maskRectangle "getWidth_0" #[])))
    let mut l_yCellPosition : JV := (JR.asI (<- JR.add (<- JR.add l_viewY (<- JR.call l_maskPoint "getY_0" #[])) (<- JR.call l_maskRectangle "getHeight_0" #[])))
    return (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getCellPositionAtXYNoThrow_2" #[l_xCellPosition, l_yCellPosition])


def m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let mut l_geographicMapCellPositionList : JV := (<- JR.getField this "unsafeGeographicMapCellPositionList")
    let _ := (<- JR.call this "get_5" #[l_geographicMapInterfaceArray, l_geographicMapCellPositionList, l_layer, l_x, l_y])
    let mut l_geographicMapCellPosition : JV := (<- JR.call this "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPositionList, l_velocityProperties, l_layer])
    if JR.truth (<- JR.eq l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
    else
        pure ()
    return l_geographicMapCellPosition


def m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPositionList : JV := (JR.arg jargs 2)
    let mut l_velocityProperties : JV := (JR.arg jargs 3)
    let mut l_layer : JV := (JR.arg jargs 4)
    let _ := (<- JR.call (<- JR.getField this "unsafePossibleGeographicMapCellPositionList") "clear_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_geographicMapCellPositionList "size_0" #[]) (JV.int 0)) then
        let mut l_size : JV := (JR.asI (<- JR.call l_geographicMapCellPositionList "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_possibleStepGeographicMapCellPosition : JV := (<- JR.call l_geographicMapCellPositionList "get_1" #[l_index])
                let mut l_tiledLayer : JV := (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getAllBinaryTiledLayer_0" #[])
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.gt (<- JR.call l_possibleStepGeographicMapCellPosition "getColumn_0" #[]) (JV.int 0)) (do pure (<- JR.gt (<- JR.call l_possibleStepGeographicMapCellPosition "getRow_0" #[]) (JV.int 0)))) (do pure (<- JR.lt (<- JR.call l_possibleStepGeographicMapCellPosition "getColumn_0" #[]) (<- JR.call l_tiledLayer "getColumns_0" #[])))) (do pure (<- JR.lt (<- JR.call l_possibleStepGeographicMapCellPosition "getRow_0" #[]) (<- JR.call l_tiledLayer "getRows_0" #[])))) then
                    let _ := (<- JR.call (<- JR.getField this "geographicMapBehavior") "getCellTypeAt_3" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
                    let mut l_hasSolidBlock : JV := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "hasSolidBlock_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
                    let mut l_hasOffMap : JV := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "isOffMap_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
                    if JR.truth (<- JR.cor l_hasSolidBlock (do pure l_hasOffMap)) then
                        return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
                    else
                        let _ := (<- JR.call (<- JR.getField this "unsafePossibleGeographicMapCellPositionList") "add_1" #[l_possibleStepGeographicMapCellPosition])
                        pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "unsafePossibleGeographicMapCellPositionList") "size_0" #[]) (JV.int 0)) then
            return (<- JR.call (<- JR.getField this "unsafePossibleGeographicMapCellPositionList") "get_1" #[(JV.int 0)])
        pure ()
    else
        pure ()
    return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")


def m_moveAndLand_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_velocityProperties : JV := (JR.arg jargs 3)
    let mut l_layer : JV := (JR.arg jargs 4)
    let mut l_x : JV := (JR.asI (JR.arg jargs 5))
    let mut l_y : JV := (JR.asI (JR.arg jargs 6))
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let mut l_topViewCharacterInterface : JV := (l_layer)
        let _ := (<- JR.call l_topViewCharacterInterface "terrainMove_4" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_x, l_y])
        pure ()
    else
        pure ()
    pure JV.null


def m_move_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    let mut l_geographicMapCellPosition : JV := (<- JR.call this "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_velocityProperties, l_layer, l_x, l_y])
    let _ := (<- JR.call this "moveAndLand_7" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_geographicMapCellPosition, l_velocityProperties, l_layer, l_x, l_y])
    if JR.truth (<- JR.eq l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_left_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellPosition : JV := (<- JR.call this "getLeftPosition_2" #[l_geographicMapInterfaceArray, l_layer])
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let mut l_possibleStepGeographicMapCellPosition : JV := (<- JR.call (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getGeographicMapCellPositionFactory_0" #[]) "getAt_2" #[(<- JR.call l_geographicMapCellPosition "getColumn_0" #[]), (<- JR.sub (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField this "geographicMapBehavior") "getCellTypeAt_3" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
        let mut l_hasSolidBlock : JV := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "hasSolidBlock_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
        let mut l_topViewCharacterInterface : JV := (l_layer)
        if JR.truth l_hasSolidBlock then
            if JR.truth (<- JR.getField this "autoStepBlocks") then
                let _ := (<- JR.call l_topViewCharacterInterface "leftp_0" #[])
                pure ()
            else
                let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(JV.int 0)])
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_topViewCharacterInterface "leftp_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_right_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellPosition : JV := (<- JR.call this "getRightPosition_2" #[l_geographicMapInterfaceArray, l_layer])
    if JR.truth (<- JR.ne l_geographicMapCellPosition (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")) then
        let mut l_possibleStepGeographicMapCellPosition : JV := (<- JR.call (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getGeographicMapCellPositionFactory_0" #[]) "getAt_2" #[(<- JR.call l_geographicMapCellPosition "getColumn_0" #[]), (<- JR.sub (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) (JV.int 1))])
        let _ := (<- JR.call (<- JR.getField this "geographicMapBehavior") "getCellTypeAt_3" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_possibleStepGeographicMapCellPosition])
        let mut l_hasSolidBlock : JV := (<- JR.callInherited this "GeographicMapTopViewMaskGameLayerBehavior" "hasSolidBlock_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
        let mut l_topViewCharacterInterface : JV := (l_layer)
        if JR.truth l_hasSolidBlock then
            if JR.truth (<- JR.getField this "autoStepBlocks") then
                let _ := (<- JR.call l_topViewCharacterInterface "rightp_0" #[])
                pure ()
            else
                let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityXBasicDecimalP_0" #[]) "setint_1" #[(JV.int 0)])
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_topViewCharacterInterface "rightp_0" #[])
            pure ()
        pure ()
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGravityActionIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_autoStepBlocks : JV := (JR.arg jargs 1)
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "GeographicMapTopViewLayerBehavior" this #[l_maxGravityActionIndex]
    let _ <- jfields this
    JR.setField this "autoStepBlocks" l_autoStepBlocks
    pure this

initialize JR.registerClass {
    name := "GeographicMapTopViewMaskGameLayerBehavior",
    javaName := "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior",
    super := "GeographicMapTopViewLayerBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("gravityUtil", JV.null), ("geographicMapBehavior", JV.null), ("unsafeGeographicMapCellPositionList", JV.null), ("unsafePossibleGeographicMapCellPositionList", JV.null), ("autoStepBlocks", (JV.bool false))],
    statics := #[],
    methods := #[
        ("gravity_4", #["VelocityProperties", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], false, m_gravity_4), 
        ("get_5", #["BasicGeographicMapArr", "BasicArrayList", "AllBinaryLayer", "int", "int"], false, m_get_5), 
        ("getLeftPosition_2", #["BasicGeographicMapArr", "AllBinaryLayer"], false, m_getLeftPosition_2), 
        ("getRightPosition_2", #["BasicGeographicMapArr", "AllBinaryLayer"], false, m_getRightPosition_2), 
        ("getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6), 
        ("getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "BasicArrayList", "VelocityProperties", "AllBinaryLayer"], false, m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5), 
        ("moveAndLand_7", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_moveAndLand_7), 
        ("move_6", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_move_6), 
        ("left_4", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], false, m_left_4), 
        ("right_4", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], false, m_right_4), 
        ("jinit_3", #["int", "boolean", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapTopViewMaskGameLayerBehavior


