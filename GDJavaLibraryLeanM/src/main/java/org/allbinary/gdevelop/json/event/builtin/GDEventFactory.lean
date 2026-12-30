-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDEventFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDEventFactory" "instance" (<- JR.new "GDEventFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDEventFactory" "instance")


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_eventTypeFactory : JV := (<- JR.callStatic "GDEventTypeFactory" "getInstance_0" #[])
    let mut l_type : JV := (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TYPE")])
    if JR.truth (<- JR.call (JV.str "BuiltinCommonInstructions::JsCode") "equals_1" #[l_type]) then
        return (<- JR.new "GDEvent" #[l_type, l_jsonObject])
    l_type := (<- JR.call l_eventTypeFactory "get_1" #[l_type])
    if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "COMMENT")) then
        return (<- JR.new "GDCommentEvent" #[l_type, l_jsonObject])
    else
        if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "FOR_EACH")) then
            return (<- JR.new "GDForEachEvent" #[l_type, l_jsonObject])
        else
            if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "FOR_EACH_CHILD")) then
                return (<- JR.new "GDForEachChildVariableEvent" #[l_type, l_jsonObject])
            else
                if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "GROUP")) then
                    return (<- JR.new "GDGroupEvent" #[l_type, l_jsonObject])
                else
                    if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "LINK")) then
                        return (<- JR.new "GDLinkEvent" #[l_type, l_jsonObject])
                    else
                        if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "REPEAT")) then
                            return (<- JR.new "GDRepeatEvent" #[l_type, l_jsonObject])
                        else
                            if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "STANDARD")) then
                                return (<- JR.new "GDStandardEvent" #[l_type, l_jsonObject])
                            else
                                if JR.truth (<- JR.eq l_type (<- JR.getField l_eventTypeFactory "WHILE")) then
                                    return (<- JR.new "GDWhileEvent" #[l_type, l_jsonObject])
    return (<- JR.getStatic "GDEvent" "NULL_GDEVENT")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDEventFactory",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDEventFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_1", #["JSONObject"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEventFactory


