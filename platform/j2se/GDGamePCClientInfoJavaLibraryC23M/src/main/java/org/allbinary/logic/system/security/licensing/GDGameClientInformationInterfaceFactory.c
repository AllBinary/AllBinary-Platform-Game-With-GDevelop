// Generated Code Do Not Modify
#include "org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h"
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformationFactory.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformation.h"
#endif


static ClientInformationFactory* GDGameClientInformationInterfaceFactory_instance;



void GDGameClientInformationInterfaceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameClientInformationInterfaceFactory_instance = GDGameClientInformationInterfaceFactory_new();
}

void GDGameClientInformationInterfaceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameClientInformationInterfaceFactory", "ClientInformationFactory");
    java_register_method("GDGameClientInformationInterfaceFactory", "<new>", (void*) GDGameClientInformationInterfaceFactory_new);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance", (void*) GDGameClientInformationInterfaceFactory_getInstance);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance()", (void*) GDGameClientInformationInterfaceFactory_getInstance);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance@1", (void*) GDGameClientInformationInterfaceFactory_getInstance);
}

void GDGameClientInformationInterfaceFactory_init(GDGameClientInformationInterfaceFactory* this) {
    GDGameClientInformationInterfaceFactory_register();
    GDGameClientInformationInterfaceFactory_staticInit();
    ClientInformationFactory_init(&this->base);
}

GDGameClientInformationInterfaceFactory* GDGameClientInformationInterfaceFactory_new(void) {
    GDGameClientInformationInterfaceFactory* this = java_object_alloc(sizeof(GDGameClientInformationInterfaceFactory), "GDGameClientInformationInterfaceFactory");
    GDGameClientInformationInterfaceFactory_init(this);
    return this;
}


ClientInformationFactory* GDGameClientInformationInterfaceFactory_getFactoryInstance(void) {
    GDGameClientInformationInterfaceFactory_staticInit();
        return (GDGameClientInformationInterfaceFactory_staticInit(), GDGameClientInformationInterfaceFactory_instance);
}


ClientInformation* GDGameClientInformationInterfaceFactory_getInstance(GDGameClientInformationInterfaceFactory* this) {
        return (GDGamePCClientInformation_staticInit(), GDGamePCClientInformation_instance);
}

