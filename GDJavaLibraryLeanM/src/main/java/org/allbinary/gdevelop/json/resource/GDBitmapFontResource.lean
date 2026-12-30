-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDBitmapFontResource

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDResource" this #[l_kind, l_jsonObject]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDBitmapFontResource",
    javaName := "org.allbinary.gdevelop.json.resource.GDBitmapFontResource",
    super := "GDResource",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDBitmapFontResource


