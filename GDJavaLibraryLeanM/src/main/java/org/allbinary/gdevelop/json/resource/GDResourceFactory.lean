-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDResourceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "KIND" (JV.str "kind")
    JR.setField this "IMAGE" (JV.str "image")
    JR.setField this "AUDIO" (JV.str "audio")
    JR.setField this "ATLAS" (JV.str "atlas")
    JR.setField this "SPINE" (JV.str "spine")
    JR.setField this "MODEL_3D" (JV.str "model3D")
    JR.setField this "FONT" (JV.str "font")
    JR.setField this "VIDEO" (JV.str "video")
    JR.setField this "JSON" (JV.str "json")
    JR.setField this "BITMAP_FONT" (JV.str "bitmapFont")
    JR.setField this "TILE_MAP" (JV.str "tilemap")
    JR.setField this "TILE_SET" (JV.str "tileset")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDResourceFactory" "instance" (<- JR.new "GDResourceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDResourceFactory" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "ATLAS") "equals_1" #[l_kind]) then
        return (<- JR.getField this "ATLAS")
    if JR.truth (<- JR.call (<- JR.getField this "SPINE") "equals_1" #[l_kind]) then
        return (<- JR.getField this "SPINE")
    if JR.truth (<- JR.call (<- JR.getField this "MODEL_3D") "equals_1" #[l_kind]) then
        return (<- JR.getField this "MODEL_3D")
    if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "IMAGE")]) (JV.int 0)) then
        return (<- JR.getField this "IMAGE")
    else
        if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "AUDIO")]) (JV.int 0)) then
            return (<- JR.getField this "AUDIO")
        else
            if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "FONT")]) (JV.int 0)) then
                return (<- JR.getField this "FONT")
            else
                if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "VIDEO")]) (JV.int 0)) then
                    return (<- JR.getField this "VIDEO")
                else
                    if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "JSON")]) (JV.int 0)) then
                        return (<- JR.getField this "JSON")
                    else
                        if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "TILE_MAP")]) (JV.int 0)) then
                            return (<- JR.getField this "TILE_MAP")
                        else
                            if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "TILE_SET")]) (JV.int 0)) then
                                return (<- JR.getField this "TILE_SET")
                            else
                                if JR.truth (<- JR.eq (<- JR.call l_kind "compareTo_1" #[(<- JR.getField this "BITMAP_FONT")]) (JV.int 0)) then
                                    return (<- JR.getField this "BITMAP_FONT")
                                else
                                    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_kind, this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
                                    throw (<- JR.new "RuntimeException" #[l_kind])
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let mut l_kind : JV := (<- JR.call this "get_1" #[(<- JR.call l_jsonObject "getString_1" #[(<- JR.getField this "KIND")])])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_kind (<- JR.getField this "ATLAS")) (do pure (<- JR.eq l_kind (<- JR.getField this "SPINE")))) (do pure (<- JR.eq l_kind (<- JR.getField this "MODEL_3D")))) then
        return (<- JR.new "GDResource" #[l_kind, l_jsonObject])
    if JR.truth (<- JR.eq l_kind (<- JR.getField this "IMAGE")) then
        return (<- JR.new "GDImageResource" #[l_kind, l_jsonObject])
    else
        if JR.truth (<- JR.eq l_kind (<- JR.getField this "AUDIO")) then
            return (<- JR.new "GDAudioResource" #[l_kind, l_jsonObject])
        else
            if JR.truth (<- JR.eq l_kind (<- JR.getField this "FONT")) then
                return (<- JR.new "GDFontResource" #[l_kind, l_jsonObject])
            else
                if JR.truth (<- JR.eq l_kind (<- JR.getField this "VIDEO")) then
                    return (<- JR.new "GDVideoResource" #[l_kind, l_jsonObject])
                else
                    if JR.truth (<- JR.eq l_kind (<- JR.getField this "JSON")) then
                        return (<- JR.new "GDJsonResource" #[l_kind, l_jsonObject])
                    else
                        if JR.truth (<- JR.eq l_kind (<- JR.getField this "TILE_MAP")) then
                            return (<- JR.new "GDJsonResource" #[l_kind, l_jsonObject])
                        else
                            if JR.truth (<- JR.eq l_kind (<- JR.getField this "TILE_SET")) then
                                return (<- JR.new "GDJsonResource" #[l_kind, l_jsonObject])
                            else
                                if JR.truth (<- JR.eq l_kind (<- JR.getField this "BITMAP_FONT")) then
                                    return (<- JR.new "GDBitmapFontResource" #[l_kind, l_jsonObject])
                                else
                                    throw (<- JR.new "RuntimeException" #[l_kind])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDResourceFactory",
    javaName := "org.allbinary.gdevelop.json.resource.GDResourceFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("KIND", JV.null), ("IMAGE", JV.null), ("AUDIO", JV.null), ("ATLAS", JV.null), ("SPINE", JV.null), ("MODEL_3D", JV.null), ("FONT", JV.null), ("VIDEO", JV.null), ("JSON", JV.null), ("BITMAP_FONT", JV.null), ("TILE_MAP", JV.null), ("TILE_SET", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("create_1", #["JSONObject"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDResourceFactory


