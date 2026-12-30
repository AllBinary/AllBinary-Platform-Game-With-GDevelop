-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScalableProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ScalableProcessor" "instance" (<- JR.new "ScalableProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ScalableProcessor" "instance")


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_initIndexedAnimationInterface : JV := (JR.arg jargs 1)
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    let _ := (<- JR.call l_initIndexedAnimationInterface "setScale_2" #[(<- JR.getField l_gdObject "scaleX"), (<- JR.getField l_gdObject "scaleY")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ScalableBaseProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ScalableProcessor",
    javaName := "org.allbinary.game.layer.ScalableProcessor",
    super := "ScalableBaseProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_2", #["GDGameLayer", "IndexedAnimation"], false, m_process_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScalableProcessor


