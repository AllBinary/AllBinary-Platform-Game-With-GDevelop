-- Generated Code Do Not Modify
-- package org.allbinary.game.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGeographicMap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "map")


def m_createAnimationTiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileList : JV := (JR.arg jargs 0)
    let mut l_tileSetList : JV := (<- JR.call (<- JR.getField this "map") "getTileSets_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_tileSetList "size_0" #[]))
    if JR.truth (<- JR.gt l_size (JV.int 0)) then
        let mut l_tileSet : JV := JV.null
        let mut l_tile : JV := JV.null
        let mut l_animation : JV := JV.null
        let mut l_tileCount : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_tileSet := (<- JR.call l_tileSetList "get_1" #[l_index])
                l_tileCount := (JR.asI (<- JR.call l_tileSet "getTilecount_0" #[]))
                if true then
                    let mut l_index2 : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index2 l_tileCount)) then break
                        l_tile := (<- JR.call l_tileSet "getTile_1" #[l_index2])
                        l_animation := (<- JR.call l_tile "getAnimation_0" #[])
                        if JR.truth (<- JR.ne l_animation (<- JR.getStatic "Animation" "NULL_ANIMATION")) then
                            let _ := (<- JR.call l_tileList "add_1" #[l_tile])
                            pure ()
                        l_index2 := (JR.inc l_index2)
                        pure ()
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_setAnimations_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileList : JV := (JR.arg jargs 0)
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    if JR.truth (<- JR.cor (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        return JV.null
    let mut l_size : JV := (JR.asI (<- JR.call l_tileList "size_0" #[]))
    let mut l_animationTileIndex : JV := (JR.asI (JV.int 0))
    let mut l_CREATING_ANIMATION_TILE : JV := (JV.str "Creating AnimationTile: ")
    let mut l_tile : JV := JV.null
    let mut l_animation : JV := JV.null
    let mut l_allBinaryJ2METiledLayer : JV := (<- JR.callInherited this "GDGeographicMap" "getAllBinaryTiledLayer_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call l_allBinaryJ2METiledLayer "getTiledLayer_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_tile := (<- JR.call l_tileList "get_1" #[l_index])
            l_animationTileIndex := (JR.asI (<- JR.call l_tiledLayer "createAnimatedTile_1" #[(<- JR.call l_tile "getId_0" #[])]))
            let _ := (<- JR.call (<- JR.getInherited this "GDGeographicMap" "logUtil") "putF_3" #[(<- JR.concat l_CREATING_ANIMATION_TILE l_animationTileIndex), this, (<- JR.getField (<- JR.getInherited this "GDGeographicMap" "commonStrings") "PROCESS")])
            l_animation := (<- JR.call l_tile "getAnimation_0" #[])
            JR.aset (<- JR.getField this "animationArray") l_index l_animation
            JR.aset (<- JR.getField this "animationTileIndexArray") l_index (JR.asI l_animationTileIndex)
            let _ := (<- JR.call l_allBinaryJ2METiledLayer "updateCells_3" #[(<- JR.call ((<- JR.call (<- JR.getField this "map") "getLayer_1" #[(JV.int 0)])) "getMapArray_0" #[]), (<- JR.call ((<- JR.call (<- JR.call l_animation "getFrame_0" #[]) "get_1" #[(JV.int 0)])) "getTileid_0" #[]), l_animationTileIndex])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    if JR.truth (<- JR.cor (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        return JV.null
    let mut l_startTime : JV := (JR.asJ (<- JR.getField (<- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[]) "startTime"))
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "animationArray")))
    let mut l_animation : JV := JV.null
    let mut l_frame : JV := JV.null
    let mut l_tiledLayer : JV := (<- JR.call ((<- JR.callInherited this "GDGeographicMap" "getAllBinaryTiledLayer_0" #[])) "getTiledLayer_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_animation := (<- JR.aget (<- JR.getField this "animationArray") l_index)
            l_frame := (<- JR.call (<- JR.call l_animation "getFrame_0" #[]) "get_1" #[(<- JR.aget (<- JR.getField this "currentFrameArray") l_index)])
            if JR.truth (<- JR.gt (<- JR.sub l_startTime (<- JR.aget (<- JR.getField this "startTimeFrameArray") l_index)) (<- JR.call l_frame "getDuration_0" #[])) then
                JR.aset (<- JR.getField this "startTimeFrameArray") l_index (JR.asJ l_startTime)
                let _ := (<- JR.call l_tiledLayer "setAnimatedTile_2" #[(<- JR.aget (<- JR.getField this "animationTileIndexArray") l_index), (<- JR.call l_frame "getTileid_0" #[])])
                if JR.truth (<- JR.lt (<- JR.add (<- JR.aget (<- JR.getField this "currentFrameArray") l_index) (JV.int 1)) (<- JR.call (<- JR.call l_animation "getFrame_0" #[]) "size_0" #[])) then
                    JR.aset (<- JR.getField this "currentFrameArray") l_index (JR.inc (<- JR.aget (<- JR.getField this "currentFrameArray") l_index))
                    pure ()
                else
                    JR.aset (<- JR.getField this "currentFrameArray") l_index (JR.asI (JV.int 0))
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryTiledLayer : JV := (<- JR.callInherited this "GDGeographicMap" "getAllBinaryTiledLayer_0" #[])
    let mut l_lastHeight : JV := (JR.asI (<- JR.call (<- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[]) "getLastHeight_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.add (JR.neg l_lastHeight) (<- JR.call l_allBinaryTiledLayer "getHeight_0" #[])))
    let _ := (<- JR.call l_allBinaryTiledLayer "setPosition_3" #[(JV.int 0), (JR.neg l_y), (<- JR.call l_allBinaryTiledLayer "getZP_0" #[])])
    pure JV.null


def m_getCellPositionAtXY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_allBinaryTiledLayer : JV := (<- JR.callInherited this "GDGeographicMap" "getAllBinaryTiledLayer_0" #[])
    return (<- JR.callSuper "RaceTrackGeographicMap" this "getCellPositionAtXY_2" #[(<- JR.add l_x (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])), (<- JR.add l_y (<- JR.call l_allBinaryTiledLayer "getYP_0" #[]))])


def m_getCellPositionAtXYNoThrow_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_allBinaryTiledLayer : JV := (<- JR.callInherited this "GDGeographicMap" "getAllBinaryTiledLayer_0" #[])
    return (<- JR.callSuper "RaceTrackGeographicMap" this "getCellPositionAtXYNoThrow_2" #[(<- JR.add l_x (<- JR.call l_allBinaryTiledLayer "getXP_0" #[])), (<- JR.add l_y (<- JR.call l_allBinaryTiledLayer "getYP_0" #[]))])


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayerFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_tileLayer : JV := (JR.arg jargs 1)
    let mut l_cellTypeIdToGeographicMapCellType : JV := (JR.arg jargs 2)
    let mut l_map : JV := (JR.arg jargs 3)
    let mut l_tileSetImage : JV := (JR.arg jargs 4)
    let mut l_geographicMapCellTypeFactory : JV := (JR.arg jargs 5)
    let mut l_foregroundColor : JV := (JR.arg jargs 6)
    let mut l_backgroundColor : JV := (JR.arg jargs 7)
    let mut l_debugColor : JV := (JR.arg jargs 8)
    let mut l_customMapGeneratorBaseFactory : JV := (JR.arg jargs 9)
    let _ <- JR.superInit "RaceTrackGeographicMap" this #[(<- JR.new "RaceTrackInfo" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(<- JR.call l_tileLayer "getId_0" #[])]), (<- JR.call (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(<- JR.call l_tileLayer "getId_0" #[])]) "toString_0" #[]), (<- JR.new "RaceTrackFrictionProperties" #[(JV.int 0), (JV.int 0)]), l_foregroundColor, l_backgroundColor, (JV.int 0), (JV.int 0), (JV.int 0)]), (<- JR.new "RaceTrackData" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)]), (<- JR.call l_map "getTileWidth_0" #[]), (<- JR.call l_map "getTileHeight_0" #[]), (<- JR.div (<- JR.call l_map "getTileWidth_0" #[]) (JV.int 4)), (<- JR.div (<- JR.call l_map "getTileHeight_0" #[]) (JV.int 4)), l_cellTypeIdToGeographicMapCellType, (<- JR.call l_tileLayer "getMapArray_0" #[])]), l_tiledLayerFactoryInterface, (<- JR.new "SimpleGeographicMapCellPositionFactory" #[]), (<- JR.new "GeographicMapCellPositionBaseFactory" #[]), l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory]
    let _ <- jfields this
    JR.setField this "map" l_map
    let mut l_tileList : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "createAnimationTiles_1" #[l_tileList])
    let mut l_size : JV := (JR.asI (<- JR.call l_tileList "size_0" #[]))
    JR.setField this "animationTileIndexArray" (<- JR.newArray "I" 1 #[l_size])
    JR.setField this "startTimeFrameArray" (<- JR.newArray "J" 1 #[l_size])
    JR.setField this "currentFrameArray" (<- JR.newArray "I" 1 #[l_size])
    JR.setField this "animationArray" (<- JR.newArray "L" 1 #[l_size])
    let _ := (<- JR.call this "setAnimations_1" #[l_tileList])
    pure this

initialize JR.registerClass {
    name := "GDGeographicMap",
    javaName := "org.allbinary.game.map.GDGeographicMap",
    super := "RaceTrackGeographicMap",
    interfaces := #[],
    isInterface := false,
    fields := #[("map", JV.null), ("animationTileIndexArray", JV.null), ("startTimeFrameArray", JV.null), ("currentFrameArray", JV.null), ("animationArray", JV.null)],
    statics := #[],
    methods := #[
        ("getMap_0", #[], false, m_getMap_0), 
        ("createAnimationTiles_1", #["BasicArrayList"], false, m_createAnimationTiles_1), 
        ("setAnimations_1", #["BasicArrayList"], false, m_setAnimations_1), 
        ("update_0", #[], false, m_update_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getCellPositionAtXY_2", #["int", "int"], false, m_getCellPositionAtXY_2), 
        ("getCellPositionAtXYNoThrow_2", #["int", "int"], false, m_getCellPositionAtXYNoThrow_2), 
        ("jinit_10", #["AllBinaryTiledLayerFactoryInterface", "TileLayer", "intArr", "TiledMap", "J_javax_microedition_lcdui_Image", "GeographicMapCellTypeFactory", "BasicColor", "BasicColor", "BasicColor", "CustomMapGeneratorBaseFactory"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGeographicMap


