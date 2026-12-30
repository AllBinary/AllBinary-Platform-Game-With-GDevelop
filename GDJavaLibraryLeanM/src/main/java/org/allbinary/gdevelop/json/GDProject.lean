-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDProject

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "LOAD" (JV.str "load")
    JR.setField this "OBJECTS" (JV.str "GDObjects: ")
    JR.setField this "VARIABLES" (JV.str "GDVariables: ")
    JR.setField this "LAYOUTS" (JV.str "GDLayouts: ")
    JR.setField this "EXTERNAL_LAYOUT" (JV.str "GDExternalLayouts: ")
    JR.setField this "gdIde" (<- JR.new "GDIde" #[])
    JR.setField this "packageName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "name" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "version" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "gameResolutionSize" (<- JR.getStatic "RectangleFactory" "SINGLETON")
    JR.setField this "scaleMode" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "sizeOnStartupMode" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "projectUuid" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "resourcesManager" (<- JR.getStatic "GDResourcesManager" "NULL_GDRESOURCEMANAGER")
    JR.setField this "objectList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "variableList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "layoutList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "externalLayoutList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameAsConfiguration : JV := (JR.arg jargs 0)
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "gdIde") "load_1" #[l_gameAsConfiguration])
    let mut l_properties : JV := (<- JR.call l_gameAsConfiguration "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "PROPERTIES")])
    JR.setField this "packageName" (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "PACKAGE_NAME")])
    JR.setField this "name" (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "version" (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "VERSION")])
    let mut l_width : JV := (JR.asI (<- JR.call l_properties "getInt_1" #[(<- JR.getField l_gdProjectStrings "WINDOW_WIDTH")]))
    let mut l_height : JV := (JR.asI (<- JR.call l_properties "getInt_1" #[(<- JR.getField l_gdProjectStrings "WINDOW_HEIGHT")]))
    JR.setField this "gameResolutionSize" (<- JR.new "J_org_allbinary_graphics_Rectangle" #[(<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), l_width, l_height])
    JR.setField this "maxFPS" (JR.asI (<- JR.call l_properties "getInt_1" #[(<- JR.getField l_gdProjectStrings "MAX_FPS")]))
    JR.setField this "minFPS" (JR.asI (<- JR.call l_properties "getInt_1" #[(<- JR.getField l_gdProjectStrings "MIN_FPS")]))
    JR.setField this "verticalSyncActivatedByDefault" (<- JR.call l_properties "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "VERTICAL_SYNC")])
    JR.setField this "scaleMode" (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "SCALE_MODE")])
    JR.setField this "adaptGameResolutionAtRuntime" (<- JR.cand (<- JR.call l_properties "has_1" #[(<- JR.getField l_gdProjectStrings "ADAPT_GAME_RESOLUTION_AT_RUNTIME")]) (do pure (<- JR.call l_properties "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "ADAPT_GAME_RESOLUTION_AT_RUNTIME")])))
    JR.setField this "sizeOnStartupMode" (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "SIZE_ON_STARTUP_MODE")])
    JR.setField this "projectUuid" (<- JR.cond (<- JR.call l_properties "has_1" #[(<- JR.getField l_gdProjectStrings "PROJECT_UUID")]) (do pure (<- JR.call l_properties "getString_1" #[(<- JR.getField l_gdProjectStrings "PROJECT_UUID")])) (do pure (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")))
    let mut l_resourceJSONObject : JV := (<- JR.call l_gameAsConfiguration "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "RESOURCES")])
    JR.setField this "resourcesManager" (<- JR.new "GDResourcesManager" #[l_resourceJSONObject])
    let mut l_objectFactory : JV := (<- JR.callStatic "GDObjectFactory" "getInstance_0" #[])
    let mut l_objectJSONArray : JV := (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "OBJECTS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_objectJSONArray "length_0" #[]))
    let mut l_objectJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_objectJSONObject := (<- JR.call l_objectJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "objectList") "add_1" #[(<- JR.call l_objectFactory "create_1" #[l_objectJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "OBJECTS") (<- JR.call (<- JR.getField this "objectList") "size_0" #[])), this, (<- JR.getField this "LOAD")])
    let mut l_variableJSONArray : JV := (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "VARIABLES")])
    l_size := (JR.asI (<- JR.call l_variableJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "variableList") "add_1" #[(<- JR.new "GDVariable" #[(<- JR.call l_variableJSONArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "VARIABLES") (<- JR.call (<- JR.getField this "variableList") "size_0" #[])), this, (<- JR.getField this "LOAD")])
    let mut l_layoutsJSONArray : JV := (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "LAYOUTS")])
    l_size := (JR.asI (<- JR.call l_layoutsJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_objectJSONObject := (<- JR.call l_layoutsJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "layoutList") "add_1" #[(<- JR.new "GDLayout" #[l_objectJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "LAYOUTS") (<- JR.call (<- JR.getField this "layoutList") "size_0" #[])), this, (<- JR.getField this "LOAD")])
    let mut l_externalLayoutsJSONArray : JV := (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EXTERNAL_LAYOUTS")])
    l_size := (JR.asI (<- JR.call l_externalLayoutsJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_objectJSONObject := (<- JR.call l_externalLayoutsJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "externalLayoutList") "add_1" #[(<- JR.new "GDExternalLayout" #[l_objectJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "EXTERNAL_LAYOUT") (<- JR.call (<- JR.getField this "externalLayoutList") "size_0" #[])), this, (<- JR.getField this "LOAD")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDProject",
    javaName := "org.allbinary.gdevelop.json.GDProject",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("LOAD", JV.null), ("OBJECTS", JV.null), ("VARIABLES", JV.null), ("LAYOUTS", JV.null), ("EXTERNAL_LAYOUT", JV.null), ("gdIde", JV.null), ("packageName", JV.null), ("name", JV.null), ("version", JV.null), ("gameResolutionSize", JV.null), ("maxFPS", (JV.int 0)), ("minFPS", (JV.int 0)), ("verticalSyncActivatedByDefault", (JV.bool false)), ("scaleMode", JV.null), ("adaptGameResolutionAtRuntime", (JV.bool false)), ("sizeOnStartupMode", JV.null), ("projectUuid", JV.null), ("resourcesManager", JV.null), ("objectList", JV.null), ("variableList", JV.null), ("layoutList", JV.null), ("externalLayoutList", JV.null)],
    statics := #[],
    methods := #[
        ("load_1", #["JSONObject"], false, m_load_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDProject


