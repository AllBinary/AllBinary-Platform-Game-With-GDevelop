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
JAVA_REFS_OF(GDGameClientInformationInterfaceFactory, &ClientInformationFactory_refs, -1);




static void GDGameClientInformationInterfaceFactory_staticInitBody(void) {
    ClientInformationFactory_staticInit();
    J_S(J_SET(GDGameClientInformationInterfaceFactory_instance, J_X(GDGameClientInformationInterfaceFactory_new())));
}

void GDGameClientInformationInterfaceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory", GDGameClientInformationInterfaceFactory_staticInitBody);
}

void GDGameClientInformationInterfaceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameClientInformationInterfaceFactory", "ClientInformationFactory");
    java_register_class_name("GDGameClientInformationInterfaceFactory", "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory");
    java_register_method("GDGameClientInformationInterfaceFactory", "<new>", (void*) GDGameClientInformationInterfaceFactory_new);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance", (void*) GDGameClientInformationInterfaceFactory_getInstance);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance()", (void*) GDGameClientInformationInterfaceFactory_getInstance);
    java_register_method("GDGameClientInformationInterfaceFactory", "getInstance@1", (void*) GDGameClientInformationInterfaceFactory_getInstance);
    registered = true;
}

void GDGameClientInformationInterfaceFactory_init(GDGameClientInformationInterfaceFactory* this) {
    GDGameClientInformationInterfaceFactory_register();
    GDGameClientInformationInterfaceFactory_staticInit();
    ClientInformationFactory_init(&this->base);
}

GDGameClientInformationInterfaceFactory* GDGameClientInformationInterfaceFactory_new(void) {
    GDGameClientInformationInterfaceFactory* this = JAVA_NEW(GDGameClientInformationInterfaceFactory);
    GDGameClientInformationInterfaceFactory_init(this);
    return this;
}


ClientInformationFactory* GDGameClientInformationInterfaceFactory_getFactoryInstance(void) {
    GDGameClientInformationInterfaceFactory_staticInit();
        return J_X(J_LS(GDGameClientInformationInterfaceFactory_staticInit(), GDGameClientInformationInterfaceFactory_instance));
}


ClientInformation* GDGameClientInformationInterfaceFactory_getInstance(GDGameClientInformationInterfaceFactory* this) {
        return J_X(J_LS(GDGamePCClientInformation_staticInit(), GDGamePCClientInformation_instance));
}

