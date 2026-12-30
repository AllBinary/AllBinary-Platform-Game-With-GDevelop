-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameStaticInitializer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceInitializationArray : JV := (JR.arg jargs 0)
    let mut l_portion : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "CommonGameInitialization" this #[l_resourceInitializationArray, l_portion]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameStaticInitializer",
    javaName := "org.allbinary.game.init.GDGameStaticInitializer",
    super := "CommonGameInitialization",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("initGame_0", #[], false, m_initGame_0), 
        ("jinit_2", #["ResourceInitializationArr", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameStaticInitializer


