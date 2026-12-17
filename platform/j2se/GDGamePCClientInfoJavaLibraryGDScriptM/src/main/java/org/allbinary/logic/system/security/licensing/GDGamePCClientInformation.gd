# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name GDGamePCClientInformation
extends AbeClientInformation

const jinterfaces_GDGamePCClientInformation = " "
const jclassname_GDGamePCClientInformation = "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation"
static var instance = null
static func jget_instance():
    jclinit_GDGamePCClientInformation()
    return instance
static func jset_instance(value):
    jclinit_GDGamePCClientInformation()
    instance = value
    return value
static var PC_DESC = "PC"
static func jget_PC_DESC():
    jclinit_GDGamePCClientInformation()
    return PC_DESC
static func jset_PC_DESC(value):
    jclinit_GDGamePCClientInformation()
    PC_DESC = value
    return value

static var jclinitstate_GDGamePCClientInformation = false
static func jclinit_GDGamePCClientInformation():
    if jclinitstate_GDGamePCClientInformation:
        return
    jclinitstate_GDGamePCClientInformation = true
    instance = GDGamePCClientInformation.new().jinit_GDGamePCClientInformation_0()

func jfields_GDGamePCClientInformation():
    return self

func jinit_GDGamePCClientInformation_0():
    jclinit_GDGamePCClientInformation()
    super.jinit_AbeClientInformation_4((J.jstrs(GDGameSoftwareInfo.getInstance_0().getName_0()) + J.jstrs(GDGamePCClientInformation.PC_DESC)), GDGameSoftwareInfo.getInstance_0().getVersion_0(), (J.jstrs((J.jstrs((J.jstrs(GDGameSoftwareInfo.getInstance_0().getName_0()) + J.jstrs(GDGamePCClientInformation.PC_DESC))) + J.jstrs(CommonSeps.getInstance_0().SPACE))) + J.jstrs(GDGameSoftwareInfo.getInstance_0().getVersion_0())), GDGameSoftwareInfo.getInstance_0().toShortString_0())
    self.jfields_GDGamePCClientInformation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

