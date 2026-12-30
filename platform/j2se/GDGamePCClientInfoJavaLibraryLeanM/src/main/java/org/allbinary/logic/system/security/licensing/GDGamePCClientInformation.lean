-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGamePCClientInformation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGamePCClientInformation" "instance" (<- JR.new "GDGamePCClientInformation" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbeClientInformation" this #[(<- JR.concat (<- JR.call (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[]) "getName_0" #[]) (<- JR.getStatic "GDGamePCClientInformation" "PC_DESC")), (<- JR.call (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[]) "getVersion_0" #[]), (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.call (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[]) "getName_0" #[]) (<- JR.getStatic "GDGamePCClientInformation" "PC_DESC")) (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")) (<- JR.call (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[]) "getVersion_0" #[])), (<- JR.call (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[]) "toShortString_0" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGamePCClientInformation",
    javaName := "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation",
    super := "AbeClientInformation",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null), ("PC_DESC", (JV.str "PC"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamePCClientInformation


