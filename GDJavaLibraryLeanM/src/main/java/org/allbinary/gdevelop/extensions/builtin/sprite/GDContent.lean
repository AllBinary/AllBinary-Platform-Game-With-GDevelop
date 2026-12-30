-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDContent

def jfields (this : JV) : JM JV := do
    JR.setField this "directionList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "tilemapJsonFile" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "TILEMAP_JSON_FILE")])
    JR.setField this "tilesetJsonFile" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "TILESET_JSON_FILE")])
    JR.setField this "tilemapAtlasImage" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "TILEMAP_ATLAS_IMAGE")])
    JR.setField this "displayMode" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "DISPLAY_MODE")])
    JR.setField this "layerIndex" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "LAYER_INDEX")]))
    let mut l_levelIndex : JV := (JR.asI (JV.int 0))
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_projectStrings "LEVEL_INDEX")]) then
        l_levelIndex := (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "LEVEL_INDEX")]))
        pure ()
    JR.setField this "levelIndex" (JR.asI l_levelIndex)
    JR.setField this "animationSpeedScale" (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_projectStrings "ANIMATION_SPEED_SCALE")])])
    JR.setField this "animationFps" (<- JR.callStatic "Double" "valueOf_1" #[(<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_projectStrings "ANIMATION_FPS")])])
    pure this

initialize JR.registerClass {
    name := "GDContent",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("tilemapJsonFile", JV.null), ("tilesetJsonFile", JV.null), ("tilemapAtlasImage", JV.null), ("displayMode", JV.null), ("layerIndex", (JV.int 0)), ("levelIndex", (JV.int 0)), ("animationSpeedScale", JV.null), ("animationFps", JV.null), ("directionList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDContent


