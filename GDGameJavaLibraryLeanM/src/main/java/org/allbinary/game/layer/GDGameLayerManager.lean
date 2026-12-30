-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameLayerManager

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapInterfaceArray" (<- JR.getStatic "BasicGeographicMap" "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY")
    JR.setField this "geographicMapCellTypeArray" (<- JR.getStatic "GeographicMapCellType" "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY")
    JR.setField this "layout" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq l_layerInterface JV.null) then
        let _ := (<- JR.call (<- JR.getInherited this "GDGameLayerManager" "logUtil") "putF_3" #[(JV.str "Remove: null"), this, (JV.str "remove")])
        return JV.null
    let _ := (<- JR.callSuper "AllBinaryGameLayerManager" this "remove_1" #[l_layerInterface])
    pure JV.null


def m_getGeographicMapInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapInterfaceArray")


def m_setGeographicMapInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameLayerManager" "logUtil") "putF_3" #[(<- JR.add (<- JR.getField l_commonStrings "START") this), this, (<- JR.getField l_commonStrings "PROCESS")])
    JR.setField this "geographicMapInterfaceArray" l_geographicMapInterfaceArray
    JR.setField this "geographicMapCellTypeArray" (<- JR.newArray "L" 1 #[(<- JR.alen (<- JR.getField this "geographicMapInterfaceArray"))])
    let mut l_geographicMapEventHandler : JV := (<- JR.callStatic "GeographicMapEventHandler" "getInstance_0" #[])
    let _ := (<- JR.call l_geographicMapEventHandler "fireEvent_0" #[])
    let _ := (<- JR.call l_geographicMapEventHandler "removeAllListeners_0" #[])
    pure JV.null


def m_geographicMapCellTypeArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "geographicMapCellTypeArray")


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 0)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 1)
    let mut l_gameInfo : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AllBinaryGameLayerManager" this #[l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameLayerManager",
    javaName := "org.allbinary.game.layer.GDGameLayerManager",
    super := "AllBinaryGameLayerManager",
    interfaces := #["GeographicMapCompositeInterface"],
    isInterface := false,
    fields := #[("geographicMapInterfaceArray", JV.null), ("geographicMapCellTypeArray", JV.null), ("layout", (JV.int 0))],
    statics := #[("MAX_LEVEL", (JR.asI (JV.int 7)))],
    methods := #[
        ("remove_1", #["AllBinaryLayer"], false, m_remove_1), 
        ("getGeographicMapInterface_0", #[], false, m_getGeographicMapInterface_0), 
        ("setGeographicMapInterface_1", #["BasicGeographicMapArr"], false, m_setGeographicMapInterface_1), 
        ("geographicMapCellTypeArray_0", #[], false, m_geographicMapCellTypeArray_0), 
        ("jinit_3", #["BasicColor", "BasicColor", "GameInfo"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayerManager


