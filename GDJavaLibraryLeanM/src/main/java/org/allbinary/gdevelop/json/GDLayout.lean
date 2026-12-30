-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLayout

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "objectList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "initialInstanceList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "layerList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "variableList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "behaviorContentList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "eventList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "basicColor" (<- JR.call (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "createInstanceARGB_5" #[(<- JR.getField (<- JR.callStatic "BasicColorUtil" "getInstance_0" #[]) "ALPHA"), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "R")]), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "G_V")]), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "B")]), (<- JR.getField this "name")])
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "TITLE")]) then
        JR.setField this "title" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TITLE")])
        pure ()
    else
        JR.setField this "title" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        pure ()
    JR.setField this "standardSortMethod" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "STANDARD_SORT_METHOD")])
    JR.setField this "stopSoundsOnStartup" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "STOP_SOUNDS_ON_STARTUP")])
    JR.setField this "disableInputWhenNotFocused" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "DISABLE_INPUT_WHEN_NOT_FOCUSED")])
    let mut l_objectFactory : JV := (<- JR.callStatic "GDObjectFactory" "getInstance_0" #[])
    let mut l_objectJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "OBJECTS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_objectJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_objectJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "objectList") "add_1" #[(<- JR.call l_objectFactory "create_1" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_initialInstancesJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "INSTANCES")])
    l_size := (JR.asI (<- JR.call l_initialInstancesJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_initialInstancesJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "initialInstanceList") "add_1" #[(<- JR.new "GDInitialInstance" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_variableJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "VARIABLES")])
    l_size := (JR.asI (<- JR.call l_variableJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "variableList") "add_1" #[(<- JR.new "GDVariable" #[(<- JR.call l_variableJSONArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_layersJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "LAYERS")])
    l_size := (JR.asI (<- JR.call l_layersJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_layersJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "layerList") "add_1" #[(<- JR.new "GDLayer" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_behaviorsJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "BEHAVIORS_SHARED_DATA")])
    l_size := (JR.asI (<- JR.call l_behaviorsJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_behaviorsJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "behaviorContentList") "add_1" #[(<- JR.new "GDBehavior" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_eventFactory : JV := (<- JR.callStatic "GDEventFactory" "getInstance_0" #[])
    let mut l_eventJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EVENTS")])
    l_size := (JR.asI (<- JR.call l_eventJSONArray "length_0" #[]))
    let mut l_event : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_event := (<- JR.call l_eventFactory "create_1" #[(<- JR.call l_eventJSONArray "getJSONObject_1" #[l_index])])
            if JR.truth (<- JR.ne l_event (<- JR.getStatic "GDEvent" "NULL_GDEVENT")) then
                let _ := (<- JR.call (<- JR.getField this "eventList") "add_1" #[l_event])
                pure ()
            else
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), (<- JR.new "Exception" #[])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDLayout",
    javaName := "org.allbinary.gdevelop.json.GDLayout",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("basicColor", JV.null), ("title", JV.null), ("standardSortMethod", (JV.bool false)), ("stopSoundsOnStartup", (JV.bool false)), ("disableInputWhenNotFocused", (JV.bool false)), ("objectList", JV.null), ("initialInstanceList", JV.null), ("layerList", JV.null), ("variableList", JV.null), ("behaviorContentList", JV.null), ("eventList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLayout


