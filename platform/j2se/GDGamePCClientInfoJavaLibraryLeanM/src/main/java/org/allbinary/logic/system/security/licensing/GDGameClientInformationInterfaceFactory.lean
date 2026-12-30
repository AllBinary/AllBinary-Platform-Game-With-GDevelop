-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameClientInformationInterfaceFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameClientInformationInterfaceFactory" "instance" (<- JR.new "GDGameClientInformationInterfaceFactory" #[])
    pure JV.null


def m_getFactoryInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGameClientInformationInterfaceFactory" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGamePCClientInformation" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ClientInformationFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameClientInformationInterfaceFactory",
    javaName := "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory",
    super := "ClientInformationFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getFactoryInstance_0", #[], true, m_getFactoryInstance_0), 
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameClientInformationInterfaceFactory


