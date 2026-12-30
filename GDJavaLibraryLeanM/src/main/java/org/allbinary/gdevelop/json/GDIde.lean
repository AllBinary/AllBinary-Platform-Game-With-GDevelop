-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDIde

def jfields (this : JV) : JM JV := do
    JR.setField this "author" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "packageName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "orientation" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "latestCompilationDirectory" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "platformSpecificAssets" (<- JR.getStatic "JSONObject" "NULL_JSONOBJECT")
    JR.setField this "loadingScreen" (<- JR.getStatic "JSONObject" "NULL_JSONOBJECT")
    JR.setField this "extensionProperties" (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")
    JR.setField this "currentPlatformName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "platforms" (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")
    JR.setField this "objectsGroups" (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")
    JR.setField this "externalEvents" (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")
    JR.setField this "eventsFunctionsExtensions" (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_load_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameAsConfiguration : JV := (JR.arg jargs 0)
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_versionJSONObject : JV := (<- JR.call l_gameAsConfiguration "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "GD_VERSION")])
    JR.setField this "major" (JR.asI (<- JR.call l_versionJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "MAJOR")]))
    JR.setField this "minor" (JR.asI (<- JR.call l_versionJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "MINOR")]))
    JR.setField this "build" (JR.asI (<- JR.call l_versionJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "BUILD")]))
    JR.setField this "revision" (JR.asI (<- JR.call l_versionJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "REVISION")]))
    let mut l_propertiesJSONObject : JV := (<- JR.call l_gameAsConfiguration "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "PROPERTIES")])
    JR.setField this "author" (<- JR.call l_propertiesJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "AUTHOR")])
    JR.setField this "packageName" (<- JR.call l_propertiesJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "PACKAGE_NAME")])
    JR.setField this "orientation" (<- JR.call l_propertiesJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "ORIENTATION")])
    JR.setField this "folderProject" (<- JR.call l_propertiesJSONObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "FOLDER_PROJECT")])
    JR.setField this "latestCompilationDirectory" (<- JR.call l_propertiesJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "LATEST_COMPILATION_DIRECTORY")])
    JR.setField this "platformSpecificAssets" (<- JR.call l_propertiesJSONObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "PLATFORM_SPECIFIC_ASSETS")])
    JR.setField this "loadingScreen" (<- JR.call l_propertiesJSONObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "LOADING_SCREEN")])
    JR.setField this "extensionProperties" (<- JR.cond (<- JR.call l_propertiesJSONObject "has_1" #[(<- JR.getField l_gdProjectStrings "EXTENSION_PROPERTIES")]) (do pure (<- JR.call l_propertiesJSONObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EXTENSION_PROPERTIES")])) (do pure (<- JR.getStatic "JSONArray" "NULL_JSONARRAY")))
    JR.setField this "currentPlatformName" (<- JR.call l_propertiesJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "CURRENT_PLATFORM")])
    JR.setField this "platforms" (<- JR.call l_propertiesJSONObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "PLATFORMS")])
    JR.setField this "objectsGroups" (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "OBJECT_GROUPS")])
    JR.setField this "externalEvents" (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EXTERNAL_EVENTS")])
    JR.setField this "eventsFunctionsExtensions" (<- JR.call l_gameAsConfiguration "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EVENTS_FUNCTIONS_EXTENSIONS")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDIde",
    javaName := "org.allbinary.gdevelop.json.GDIde",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("major", (JV.int 0)), ("minor", (JV.int 0)), ("build", (JV.int 0)), ("revision", (JV.int 0)), ("author", JV.null), ("packageName", JV.null), ("orientation", JV.null), ("folderProject", (JV.bool false)), ("latestCompilationDirectory", JV.null), ("platformSpecificAssets", JV.null), ("loadingScreen", JV.null), ("extensionProperties", JV.null), ("currentPlatformName", JV.null), ("platforms", JV.null), ("objectsGroups", JV.null), ("externalEvents", JV.null), ("eventsFunctionsExtensions", JV.null)],
    statics := #[],
    methods := #[
        ("load_1", #["JSONObject"], false, m_load_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDIde


