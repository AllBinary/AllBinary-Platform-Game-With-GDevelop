// Generated Code Do Not Modify
#include "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#if __has_include("org/allbinary/logic/system/security/licensing/AbeClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/SoftwareInformation.h")
#include "org/allbinary/logic/system/security/licensing/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/SoftwareInformation.h")
#include "org/allbinary/string/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/game/canvas/SoftwareInformation.h")
#include "org/allbinary/game/canvas/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/SoftwareInformation.h")
#include "org/allbinary/logic/system/security/licensing/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/SoftwareInformation.h")
#include "org/allbinary/string/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/game/canvas/SoftwareInformation.h")
#include "org/allbinary/game/canvas/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/SoftwareInformation.h")
#include "org/allbinary/logic/system/security/licensing/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/SoftwareInformation.h")
#include "org/allbinary/string/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/game/canvas/SoftwareInformation.h")
#include "org/allbinary/game/canvas/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/SoftwareInformation.h")
#include "org/allbinary/logic/system/security/licensing/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/SoftwareInformation.h")
#include "org/allbinary/string/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/game/canvas/SoftwareInformation.h")
#include "org/allbinary/game/canvas/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/SoftwareInformation.h")
#include "org/allbinary/logic/system/security/licensing/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/string/SoftwareInformation.h")
#include "org/allbinary/string/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/game/canvas/SoftwareInformation.h")
#include "org/allbinary/game/canvas/SoftwareInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/SoftwareInformation.h")
#include "org/allbinary/logic/system/SoftwareInformation.h"
#endif


GDGamePCClientInformation* GDGamePCClientInformation_instance;
static const char* GDGamePCClientInformation_PC_DESC = "PC";
JAVA_REFS_OF(GDGamePCClientInformation, &AbeClientInformation_refs, -1);



static void GDGamePCClientInformation_staticInitBody(void) {
    AbeClientInformation_staticInit();
    J_S(J_SET(GDGamePCClientInformation_instance, J_X(GDGamePCClientInformation_new())));
}

void GDGamePCClientInformation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation", GDGamePCClientInformation_staticInitBody);
}

void GDGamePCClientInformation_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGamePCClientInformation", "AbeClientInformation");
    java_register_class_name("GDGamePCClientInformation", "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation");
    java_register_method("GDGamePCClientInformation", "<new>", (void*) GDGamePCClientInformation_new);
    registered = true;
}


void GDGamePCClientInformation_init(GDGamePCClientInformation* this) {
    GDGamePCClientInformation_register();
    GDGamePCClientInformation_staticInit();
        J_S(({ auto jo1 = J_X(J_X(java_concat(J_X(({ void* c23_receiver = (void*) (J_X(GDGameSoftwareInfo_getInstance())); ((typeof(&SoftwareInformation_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &SoftwareInformation_getName))(c23_receiver); })), J_F(GDGamePCClientInformation_PC_DESC)))); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDGameSoftwareInfo_getInstance())); ((typeof(&SoftwareInformation_getVersion)) java_virtual_method(c23_receiver, "getVersion", "getVersion()", (void*) &SoftwareInformation_getVersion))(c23_receiver); }))); auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ auto jo5 = J_X(J_X(java_concat(J_X(({ void* c23_receiver = (void*) (J_X(GDGameSoftwareInfo_getInstance())); ((typeof(&SoftwareInformation_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &SoftwareInformation_getName))(c23_receiver); })), J_F(GDGamePCClientInformation_PC_DESC)))); java_concat(jo5, J_L(J_X(CommonSeps_getInstance())->SPACE)); }))); java_concat(jo4, J_X(({ void* c23_receiver = (void*) (J_X(GDGameSoftwareInfo_getInstance())); ((typeof(&SoftwareInformation_getVersion)) java_virtual_method(c23_receiver, "getVersion", "getVersion()", (void*) &SoftwareInformation_getVersion))(c23_receiver); }))); }))); AbeClientInformation_init(&this->base, jo1, jo2, jo3, J_X(({ void* c23_receiver = (void*) (J_X(GDGameSoftwareInfo_getInstance())); ((typeof(&SoftwareInformation_toShortString)) java_virtual_method(c23_receiver, "toShortString", "toShortString()", (void*) &SoftwareInformation_toShortString))(c23_receiver); }))); }));
}

GDGamePCClientInformation* GDGamePCClientInformation_new(void) {
    GDGamePCClientInformation* this = JAVA_NEW(GDGamePCClientInformation);
    GDGamePCClientInformation_init(this);
    return this;
}

