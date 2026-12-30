-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPlatformExtension

def jfields (this : JV) : JM JV := do
    JR.setField this "NAMESPACE_SEP" (JV.str "::")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDPlatformExtension" "instance" (<- JR.new "GDPlatformExtension" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDPlatformExtension" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDBehaviorMetadata" this #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getStatic "GDProjectBehavior" "NULL_GDBEHAVIOR"), (<- JR.getStatic "GDProjectBehaviorsSharedData" "NULL_GDBEHAVIORSHAREDDATA")]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPlatformExtension",
    javaName := "org.allbinary.gdevelop.extensions.GDPlatformExtension",
    super := "GDBehaviorMetadata",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAMESPACE_SEP", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPlatformExtension


