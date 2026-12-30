-- Generated Code Do Not Modify
-- package org.allbinary.game.map
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTiledLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    JR.setField this "useAsMiniAllBinaryTiledLayerLateInit" (<- JR.new "PlacementAllBinaryJ2METiledLayer" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int (-1))]), (<- JR.new "TiledLayer" #[(<- JR.call (<- JR.getField this "map") "getWidth_0" #[]), (<- JR.call (<- JR.getField this "map") "getHeight_0" #[]), (<- JR.getField this "tileSetImage"), (JR.toI ((<- JR.call (<- JR.getField this "map") "getTileWidth_0" #[]))), (JR.toI ((<- JR.call (<- JR.getField this "map") "getTileHeight_0" #[])))]), (<- JR.call (<- JR.getField this "tileLayer") "getMapArray_0" #[]), (<- JR.call (<- JR.getField this "debugColor") "intValue_0" #[])])
    return (<- JR.getField this "useAsMiniAllBinaryTiledLayerLateInit")


def m_getMiniInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    return (<- JR.getField this "useAsMiniAllBinaryTiledLayerLateInit")


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tileLayer : JV := (JR.arg jargs 0)
    let mut l_cellTypeIdToGeographicMapCellType : JV := (JR.arg jargs 1)
    let mut l_map : JV := (JR.arg jargs 2)
    let mut l_tileSetImage : JV := (JR.arg jargs 3)
    let mut l_debugColor : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "tileLayer" l_tileLayer
    JR.setField this "map" l_map
    JR.setField this "tileSetImage" l_tileSetImage
    JR.setField this "debugColor" l_debugColor
    pure this

initialize JR.registerClass {
    name := "GDTiledLayerFactory",
    javaName := "org.allbinary.game.map.GDTiledLayerFactory",
    super := "Object",
    interfaces := #["AllBinaryTiledLayerFactoryInterface"],
    isInterface := false,
    fields := #[("tileLayer", JV.null), ("map", JV.null), ("tileSetImage", JV.null), ("debugColor", JV.null), ("useAsMiniAllBinaryTiledLayerLateInit", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_2", #["RaceTrackInfo", "RaceTrackData"], false, m_getInstance_2), 
        ("getMiniInstance_1", #["RaceTrackData"], false, m_getMiniInstance_1), 
        ("jinit_5", #["TileLayer", "intArr", "TiledMap", "J_javax_microedition_lcdui_Image", "BasicColor"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTiledLayerFactory


