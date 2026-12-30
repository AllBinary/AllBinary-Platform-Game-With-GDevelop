-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFlagResources

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDFlagResources" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "GDFlagResources" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GDFlagResources" "instance" (<- JR.new "GDFlagResources" #[])
        pure ()
    return (<- JR.getStatic "GDFlagResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "FlagGameResources" this #[]
    let _ <- jfields this
    let mut l_ROOT : JV := (JV.str "/gd_flag")
    let mut l_SMALL : JV := (JV.str "_64_by_64.png")
    let mut l_MEDIUM : JV := l_SMALL
    let mut l_SIZE_FOUR : JV := l_SMALL
    let mut l_SIZE_FIVE : JV := l_SMALL
    let mut l_SIZE_SIX : JV := l_SMALL
    let mut l_SIZE : JV := (<- JR.arrayOf "L" #[l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])
    let _ := (<- JR.callSuper "FlagGameResources" this "init_2" #[l_ROOT, l_SIZE])
    JR.setInherited this "GDFlagResources" "NAME" (JV.str "Player Waypoint")
    pure this

initialize JR.registerClass {
    name := "GDFlagResources",
    javaName := "org.allbinary.game.layer.GDFlagResources",
    super := "FlagGameResources",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlagResources


