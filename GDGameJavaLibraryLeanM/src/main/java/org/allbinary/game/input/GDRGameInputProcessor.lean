-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRGameInputProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "releasedGameInputProcessor" (<- JR.callStatic "GameInputProcessor" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GameInputProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRGameInputProcessor",
    javaName := "org.allbinary.game.input.GDRGameInputProcessor",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("releasedGameInputProcessor", JV.null)],
    statics := #[],
    methods := #[
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRGameInputProcessor


