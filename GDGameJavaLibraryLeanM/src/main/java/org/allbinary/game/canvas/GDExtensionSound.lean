-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExtensionSound

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CompositeSound" this #[(<- JR.concat (JV.str "resource:/wav/") l_fileName)]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDExtensionSound",
    javaName := "org.allbinary.game.canvas.GDExtensionSound",
    super := "CompositeSound",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtensionSound


