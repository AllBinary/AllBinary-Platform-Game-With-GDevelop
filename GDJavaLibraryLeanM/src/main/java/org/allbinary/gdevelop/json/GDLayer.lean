-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "cameraList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "effectsList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_name : JV := JV.null
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "NAME")]) then
        l_name := (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
        pure ()
    else
        l_name := (<- JR.callStatic "Integer" "toHexString_1" #[(<- JR.callInherited this "GDLayer" "hashCode_0" #[])])
        pure ()
    JR.setField this "name" l_name
    let mut l_isVisible : JV := (JV.bool false)
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "VISIBILITY")]) then
        l_isVisible := (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "VISIBILITY")])
        pure ()
    else
        l_isVisible := (JV.bool false)
        pure ()
    JR.setField this "isVisible" l_isVisible
    let mut l_isLightingLayer : JV := (JV.bool false)
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "IS_LIGHTING_LAYER")]) then
        l_isLightingLayer := (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "IS_LIGHTING_LAYER")])
        pure ()
    else
        l_isLightingLayer := (JV.bool false)
        pure ()
    JR.setField this "isLightingLayer" l_isLightingLayer
    let mut l_followBaseLayerCamera : JV := (JV.bool false)
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "FOLLOW_BASE_LAYER_CAMERA")]) then
        l_followBaseLayerCamera := (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "FOLLOW_BASE_LAYER_CAMERA")])
        pure ()
    else
        l_followBaseLayerCamera := (JV.bool false)
        pure ()
    JR.setField this "followBaseLayerCamera" l_followBaseLayerCamera
    let mut l_ambientLightBasicColor : JV := JV.null
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "AMBIENT_LIGHT_COLOR_R")]) then
        l_ambientLightBasicColor := (<- JR.call (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "createInstanceARGB_5" #[(<- JR.getField (<- JR.callStatic "BasicColorUtil" "getInstance_0" #[]) "ALPHA"), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "AMBIENT_LIGHT_COLOR_R")]), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "AMBIENT_LIGHT_COLOR_G")]), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "AMBIENT_LIGHT_COLOR_B")]), (<- JR.getField this "name")])
        pure ()
    else
        l_ambientLightBasicColor := (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLACK")
        pure ()
    JR.setField this "ambientLightBasicColor" l_ambientLightBasicColor
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "CAMERAS")]) then
        let mut l_camerasJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "CAMERAS")])
        let mut l_size : JV := (JR.asI (<- JR.call l_camerasJSONArray "length_0" #[]))
        let mut l_nextJSONObject : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextJSONObject := (<- JR.call l_camerasJSONArray "getJSONObject_1" #[l_index])
                let _ := (<- JR.call (<- JR.getField this "cameraList") "add_1" #[(<- JR.new "GDLayer" #[l_nextJSONObject])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDLayer",
    javaName := "org.allbinary.gdevelop.json.GDLayer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("isVisible", (JV.bool false)), ("isLightingLayer", (JV.bool false)), ("followBaseLayerCamera", (JV.bool false)), ("ambientLightBasicColor", JV.null), ("cameraList", JV.null), ("effectsList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLayer


