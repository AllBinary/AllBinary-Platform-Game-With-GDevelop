-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSceneSave

def jfields (this : JV) : JM JV := do
    JR.setField this "settings" (<- JR.new "HashMap" #[])
    JR.setField this "saveFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "loadFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastSave" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastLoad" (JR.asJ (JR.toJ (JV.int (-1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "saveFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "loadFrame" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastSave" (JR.asJ (JR.toJ (JV.int (-1))))
    JR.setField this "lastLoad" (JR.asJ (JR.toJ (JV.int (-1))))
    let _ := (<- JR.call (<- JR.getField this "settings") "clear_0" #[])
    pure JV.null


def m_configure_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_standard : JV := (JR.arg jargs 1)
    let mut l_profiles : JV := (JR.arg jargs 2)
    let _ := (<- JR.call (<- JR.getField this "settings") "put_2" #[l_name, (<- JR.new "GDSceneSave_Profiles" #[l_standard, l_profiles])])
    pure JV.null


def m_completed_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_save : JV := (JR.arg jargs 0)
    let mut l_success : JV := (JR.arg jargs 1)
    let mut l_frame : JV := (JR.asJ (JR.arg jargs 2))
    return (<- JR.cond l_save (do pure (<- JR.cand (<- JR.eq (<- JR.getField this "saveFrame") l_frame) (do pure (<- JR.eq (<- JR.getField this "saved") l_success)))) (do pure (<- JR.cand (<- JR.eq (<- JR.getField this "loadFrame") l_frame) (do pure (<- JR.eq (<- JR.getField this "loaded") l_success)))))


def m_elapsed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_save : JV := (JR.arg jargs 0)
    let mut l_now : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_then : JV := (JR.asJ (<- JR.cond l_save (do pure (<- JR.getField this "lastSave")) (do pure (<- JR.getField this "lastLoad"))))
    return (JR.asD (<- JR.cond (<- JR.lt l_then (JV.long 0)) (do pure (JV.int (-1))) (do pure (<- JR.mul (JR.toD ((<- JR.sub l_now l_then))) (JV.double 0.001)))))


def m_allowed_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_variable : JV := (JR.arg jargs 0)
    let mut l_profile : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "settings") "containsKey_1" #[l_variable]) then
        return (<- JR.call (<- JR.call (<- JR.getField this "settings") "get_1" #[l_variable]) "allows_1" #[l_profile])
    return (<- JR.cor (<- JR.call l_profile "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.getStatic "GDSceneSave" "DEFAULT") "equals_1" #[l_profile])))


def m_variables_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vars : JV := (JR.arg jargs 0)
    let mut l_scope : JV := (JR.arg jargs 1)
    let mut l_names : JV := (JR.arg jargs 2)
    let mut l_profile : JV := (JR.arg jargs 3)
    let mut l_data : JV := (JR.arg jargs 4)
    let mut l_save : JV := (JR.arg jargs 5)
    for jeach2 in (<- JR.elements l_names) do
        let mut l_name : JV := jeach2
        if JR.truth (JR.not (<- JR.call this "allowed_2" #[l_name, l_profile])) then
            continue
        if JR.truth l_save then
            let mut l_value : JV := (<- JR.call l_vars "get_2" #[l_scope, l_name])
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.instanceOf l_value "Number") (do pure (<- JR.instanceOf l_value "String"))) (do pure (<- JR.instanceOf l_value "Boolean"))) then
                let _ := (<- JR.call l_data "put_2" #[l_name, l_value])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call l_data "has_1" #[l_name]) then
                let _ := (<- JR.call l_vars "set_3" #[l_scope, l_name, (<- JR.call l_data "get_1" #[l_name])])
                pure ()
        pure ()
    pure JV.null


def m_capture_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_factory : JV := (JR.arg jargs 0)
    let mut l_records : JV := (<- JR.new "JSONArray" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call (<- JR.getField l_factory "instances") "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call (<- JR.getField l_factory "instances") "get_1" #[l_i])
            if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
                continue
            let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
            let mut l_row : JV := (<- JR.new "JSONObject" #[])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "x"), (<- JR.call l_anyType "X_0" #[])])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "y"), (<- JR.call l_anyType "Y_0" #[])])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "angle"), (JR.toI (<- JR.call l_anyType "Angle_0" #[]))])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "animation"), (<- JR.getField l_anyType "animation")])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "z"), (<- JR.getField l_anyType "zOrder")])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "layer"), (<- JR.getField l_anyType "gdLayerName")])
            let _ := (<- JR.call l_row "put_2" #[(JV.str "visible"), (<- JR.call l_layer "isVisible_0" #[])])
            let _ := (<- JR.call l_records "put_1" #[l_row])
            pure ()
        pure ()
    return l_records


def m_restore_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let mut l_records : JV := (JR.arg jargs 2)
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField l_factory "instances") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (<- JR.call l_records "length_0" #[]))) then break
            let _ := (<- JR.call ((<- JR.call (<- JR.getField l_factory "instances") "get_1" #[l_i])) "setDestroyed_1" #[(JV.bool true)])
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_records "length_0" #[]))) then break
            let mut l_row : JV := (<- JR.call l_records "getJSONObject_1" #[l_i])
            let mut l_x : JV := (JR.asI (<- JR.call l_row "getInt_1" #[(JV.str "x")]))
            let mut l_y : JV := (JR.asI (<- JR.call l_row "getInt_1" #[(JV.str "y")]))
            let mut l_layerName : JV := (<- JR.call l_row "getString_1" #[(JV.str "layer")])
            let mut l_layer : JV := (<- JR.cond (<- JR.lt l_i (<- JR.call (<- JR.getField l_factory "instances") "size_0" #[])) (do pure (<- JR.call (<- JR.getField l_factory "instances") "get_1" #[l_i])) (do pure (<- JR.call l_factory "create_4" #[l_state, l_x, l_y, l_layerName])))
            let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
            JR.setField l_anyType "gdLayerName" l_layerName
            JR.setField l_anyType "zOrder" (JR.asI (<- JR.call l_row "getInt_1" #[(JV.str "z")]))
            let _ := (<- JR.call l_layer "setPosition_3" #[l_x, l_y, (<- JR.getField l_anyType "zOrder")])
            let _ := (<- JR.call l_layer "updateGDObject_1" #[(JV.int 0)])
            if JR.truth (<- JR.call l_anyType "setAnimationByIndex_1" #[(<- JR.call l_row "getInt_1" #[(JV.str "animation")])]) then
                let _ := (<- JR.call l_layer "resetAnimation_0" #[])
                pure ()
            let _ := (<- JR.call l_anyType "setAngle_2" #[(JR.toS (<- JR.call l_row "getInt_1" #[(JV.str "angle")])), l_layer])
            if JR.truth (<- JR.call l_state "hasPhysics_0" #[]) then
                let _ := (<- JR.call (<- JR.call l_state "physics_0" #[]) "restorePlacement_1" #[l_layer])
                pure ()
            let _ := (<- JR.call l_layer "setVisible_1" #[(<- JR.call l_row "getBoolean_1" #[(JV.str "visible")])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    pure JV.null


def m_run_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_scene : JV := (JR.arg jargs 1)
    let mut l_globals : JV := (JR.arg jargs 2)
    let mut l_definition : JV := (JR.arg jargs 3)
    let mut l_slot : JV := (JR.arg jargs 4)
    let mut l_profile : JV := (JR.arg jargs 5)
    let mut l_save : JV := (JR.arg jargs 6)
    let mut l_client : JV := (JR.arg jargs 7)
    let mut l_name : JV := (<- JR.concat (JV.str "GDState_") (<- JR.call (<- JR.call l_slot "replace_2" #[(JV.char 47), (JV.char 95)]) "replace_2" #[(JV.char 92), (JV.char 95)]))
    try
        let mut l_data : JV := JV.null
        if JR.truth l_save then
            l_data := (<- JR.new "JSONObject" #[])
            let _ := (<- JR.call l_data "put_2" #[(JV.str "globals"), (<- JR.new "JSONObject" #[])])
            let _ := (<- JR.call l_data "put_2" #[(JV.str "scene"), (<- JR.new "JSONObject" #[])])
            let _ := (<- JR.call l_data "put_2" #[(JV.str "sprites"), (<- JR.new "JSONObject" #[])])
            pure ()
        else
            l_data := (<- JR.call (<- JR.call (<- JR.call l_state "load_3" #[l_name, l_client, (JV.bool false)]) "getJSONObject_1" #[(JV.str "snapshot")]) "getJSONObject_1" #[(JV.str "value")])
            pure ()
        let _ := (<- JR.call this "variables_6" #[(<- JR.getField l_state "variables"), l_globals, (<- JR.getField l_definition "globals"), l_profile, (<- JR.call l_data "getJSONObject_1" #[(JV.str "globals")]), l_save])
        let _ := (<- JR.call this "variables_6" #[(<- JR.getField l_state "variables"), l_scene, (<- JR.getField l_definition "locals"), l_profile, (<- JR.call l_data "getJSONObject_1" #[(JV.str "scene")]), l_save])
        let mut l_sprites : JV := (<- JR.call l_data "getJSONObject_1" #[(JV.str "sprites")])
        for jeach3 in (<- JR.elements (<- JR.call (<- JR.getField l_definition "types") "keySet_0" #[])) do
            let mut l_type : JV := jeach3
            if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.getField l_definition "profiles") "get_1" #[l_type]) "allows_1" #[l_profile])) then
                continue
            let mut l_factory : JV := (<- JR.call (<- JR.getField l_definition "types") "get_1" #[l_type])
            if JR.truth l_save then
                let _ := (<- JR.call l_sprites "put_2" #[l_type, (<- JR.callStatic "GDSceneSave" "capture_1" #[l_factory])])
                pure ()
            else
                if JR.truth (<- JR.call l_sprites "has_1" #[l_type]) then
                    let _ := (<- JR.callStatic "GDSceneSave" "restore_3" #[l_state, l_factory, (<- JR.call l_sprites "getJSONArray_1" #[l_type])])
                    pure ()
            pure ()
        if JR.truth l_save then
            let _ := (<- JR.call l_state "storeValue_5" #[l_name, (<- JR.new "JSONObject" #[]), (JV.str "snapshot"), l_data, l_client])
            JR.setField this "lastSave" (JR.asJ (<- JR.call l_state "sceneTime_0" #[]))
            JR.setField this "saved" (JV.bool true)
            pure ()
        else
            JR.setField this "lastLoad" (JR.asJ (<- JR.call l_state "sceneTime_0" #[]))
            JR.setField this "loaded" (JV.bool true)
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_failure : JV := jex0
            if JR.truth l_save then
                JR.setField this "saved" (JV.bool false)
                pure ()
            else
                JR.setField this "loaded" (JV.bool false)
                pure ()
            pure ()
        else
            throw jex0
    if JR.truth l_save then
        JR.setField this "saveFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
        pure ()
    else
        JR.setField this "loadFrame" (JR.asJ (<- JR.call l_state "frameIndex_0" #[]))
        pure ()
    return (<- JR.cond l_save (do pure (<- JR.getField this "saved")) (do pure (<- JR.getField this "loaded")))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSceneSave",
    javaName := "org.allbinary.game.canvas.GDSceneSave",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("settings", JV.null), ("saveFrame", (JV.long 0)), ("loadFrame", (JV.long 0)), ("lastSave", (JV.long 0)), ("lastLoad", (JV.long 0)), ("saved", (JV.bool false)), ("loaded", (JV.bool false))],
    statics := #[("DEFAULT", (JV.str "default"))],
    methods := #[
        ("clear_0", #[], false, m_clear_0), 
        ("configure_3", #["String", "boolean", "String"], false, m_configure_3), 
        ("completed_3", #["boolean", "boolean", "long"], false, m_completed_3), 
        ("elapsed_2", #["boolean", "long"], false, m_elapsed_2), 
        ("allowed_2", #["String", "String"], false, m_allowed_2), 
        ("variables_6", #["GDInstructionVariables", "Any", "ArrayList", "String", "JSONObject", "boolean"], false, m_variables_6), 
        ("capture_1", #["GDExtensionObjectList"], true, m_capture_1), 
        ("restore_3", #["GDInstructionState", "GDExtensionObjectList", "JSONArray"], true, m_restore_3), 
        ("run_8", #["GDInstructionState", "GDSceneGlobals", "GDGlobals", "Definition", "String", "String", "boolean", "AbeClientInformationInterface"], false, m_run_8), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSceneSave


namespace jclass_GDSceneSave_Profiles

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_allows_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profile : JV := (JR.arg jargs 0)
    for jeach0 in (<- JR.elements (<- JR.call l_profile "split_1" #[(JV.str ",")])) do
        let mut l_candidate : JV := jeach0
        let mut l_value : JV := (<- JR.call l_candidate "trim_0" #[])
        if JR.truth (<- JR.cand ((<- JR.cor (<- JR.call l_value "isEmpty_0" #[]) (do pure (<- JR.call (<- JR.getStatic "GDSceneSave" "DEFAULT") "equals_1" #[l_value])))) (do pure (<- JR.getField this "standard"))) then
            return (JV.bool true)
        if JR.truth (<- JR.call l_value "isEmpty_0" #[]) then
            continue
        for jeach1 in (<- JR.elements (<- JR.getField this "names")) do
            let mut l_name : JV := jeach1
            if JR.truth (<- JR.call l_value "equals_1" #[(<- JR.call l_name "trim_0" #[])]) then
                return (JV.bool true)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_standard : JV := (JR.arg jargs 0)
    let mut l_names : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "standard" l_standard
    JR.setField this "names" (<- JR.call l_names "split_1" #[(JV.str ",")])
    pure this

initialize JR.registerClass {
    name := "GDSceneSave_Profiles",
    javaName := "org.allbinary.game.canvas.GDSceneSave$Profiles",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("standard", (JV.bool false)), ("names", JV.null)],
    statics := #[],
    methods := #[
        ("allows_1", #["String"], false, m_allows_1), 
        ("jinit_2", #["boolean", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSceneSave_Profiles


namespace jclass_GDSceneSave_Definition

def jfields (this : JV) : JM JV := do
    JR.setField this "profiles" (<- JR.new "HashMap" #[])
    JR.setField this "types" (<- JR.new "HashMap" #[])
    JR.setField this "globals" (<- JR.new "ArrayList" #[])
    JR.setField this "locals" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_variable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_global : JV := (JR.arg jargs 1)
    if JR.truth l_global then
        let _ := (<- JR.call (<- JR.getField this "globals") "add_1" #[l_name])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "locals") "add_1" #[l_name])
        pure ()
    pure JV.null


def m_anyType_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let mut l_standard : JV := (JR.arg jargs 2)
    let mut l_profiles : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "profiles") "put_2" #[l_name, (<- JR.new "GDSceneSave_Profiles" #[l_standard, l_profiles])])
    let _ := (<- JR.call (<- JR.getField this "types") "put_2" #[l_name, l_factory])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSceneSave_Definition",
    javaName := "org.allbinary.game.canvas.GDSceneSave$Definition",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("profiles", JV.null), ("types", JV.null), ("globals", JV.null), ("locals", JV.null)],
    statics := #[],
    methods := #[
        ("variable_2", #["String", "boolean"], false, m_variable_2), 
        ("anyType_4", #["String", "GDExtensionObjectList", "boolean", "String"], false, m_anyType_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSceneSave_Definition


