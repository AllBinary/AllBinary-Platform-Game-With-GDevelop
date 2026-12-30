-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDLinkEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_includeConfigFactory : JV := (<- JR.callStatic "GDIncludeConfigFactory" "getInstance_0" #[])
    let mut l_includeJSONObject : JV := (<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "INCLUDE")])
    JR.setField this "includeConfig" (JR.asI (<- JR.call l_includeJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "INCLUDE_CONFIG")]))
    JR.setField this "target" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TARGET")])
    if JR.truth (<- JR.eq (<- JR.getField this "includeConfig") (<- JR.getField l_includeConfigFactory "INCLUDE_ALL")) then
        JR.setField this "eventsGroupName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.getField this "includeConfig") (<- JR.getField l_includeConfigFactory "INCLUDE_EVENTS_GROUP")) then
            JR.setField this "eventsGroupName" (<- JR.call l_includeJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "EVENTS_GROUP")])
            pure ()
        else
            JR.setField this "eventsGroupName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), (<- JR.new "Exception" #[])])
            pure ()
    JR.setField this "includeStart" (JR.asI (JV.int 0))
    JR.setField this "includeEnd" (JR.asI (JV.int 0))
    JR.setField this "linkWasInvalid" (JV.bool false)
    pure this

initialize JR.registerClass {
    name := "GDLinkEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent",
    super := "GDEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("target", JV.null), ("includeConfig", (JV.int 0)), ("eventsGroupName", JV.null), ("includeStart", (JV.int 0)), ("includeEnd", (JV.int 0)), ("linkWasInvalid", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDLinkEvent


