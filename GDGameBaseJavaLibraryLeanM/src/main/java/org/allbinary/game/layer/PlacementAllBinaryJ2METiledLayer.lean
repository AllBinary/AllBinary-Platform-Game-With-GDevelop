-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PlacementAllBinaryJ2METiledLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "colorArray" (<- JR.arrayOf "I" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREEN") "intValue_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "YELLOW") "intValue_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLUE") "intValue_0" #[])])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_z : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.callSuper "AllBinaryJ2METiledLayer" this "setPosition_3" #[l_x, l_y, l_z])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AllBinaryJ2METiledLayer" this "paint_1" #[l_graphics])
    pure JV.null


def m_paintPlacementDebug_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dataId : JV := (JR.arg jargs 0)
    let mut l_tiledLayer : JV := (JR.arg jargs 1)
    let mut l_i_Map2DArray : JV := (JR.arg jargs 2)
    let mut l_debugColor : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "AllBinaryJ2METiledLayer" this #[l_dataId, l_tiledLayer, l_i_Map2DArray, l_debugColor]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PlacementAllBinaryJ2METiledLayer",
    javaName := "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer",
    super := "AllBinaryJ2METiledLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("colorArray", JV.null)],
    statics := #[],
    methods := #[
        ("setPosition_3", #["int", "int", "int"], false, m_setPosition_3), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintPlacementDebug_1", #["Graphics"], false, m_paintPlacementDebug_1), 
        ("jinit_4", #["Integer", "TiledLayer", "intArrArr", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PlacementAllBinaryJ2METiledLayer


