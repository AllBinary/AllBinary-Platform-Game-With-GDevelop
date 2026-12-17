# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
class_name GDGameClientInformationInterfaceFactory
extends ClientInformationFactory

const jinterfaces_GDGameClientInformationInterfaceFactory = " "
const jclassname_GDGameClientInformationInterfaceFactory = "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory"
static var instance = null
static func jget_instance():
    jclinit_GDGameClientInformationInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_GDGameClientInformationInterfaceFactory()
    instance = value
    return value

static var jclinitstate_GDGameClientInformationInterfaceFactory = false
static func jclinit_GDGameClientInformationInterfaceFactory():
    if jclinitstate_GDGameClientInformationInterfaceFactory:
        return
    jclinitstate_GDGameClientInformationInterfaceFactory = true
    instance = GDGameClientInformationInterfaceFactory.new().jinit_GDGameClientInformationInterfaceFactory_0()

func jfields_GDGameClientInformationInterfaceFactory():
    return self

func jinit_GDGameClientInformationInterfaceFactory_0():
    jclinit_GDGameClientInformationInterfaceFactory()
    super.jinit_ClientInformationFactory_0()
    self.jfields_GDGameClientInformationInterfaceFactory()
    return self

static func getFactoryInstance_0():
    jclinit_GDGameClientInformationInterfaceFactory()
    return GDGameClientInformationInterfaceFactory.instance

func getInstance_0():
    return GDGamePCClientInformation.jget_instance()

