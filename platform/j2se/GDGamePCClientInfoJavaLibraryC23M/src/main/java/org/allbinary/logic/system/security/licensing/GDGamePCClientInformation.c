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


void GDGamePCClientInformation_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGamePCClientInformation_instance = GDGamePCClientInformation_new();
}

void GDGamePCClientInformation_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGamePCClientInformation", "AbeClientInformation");
    java_register_method("GDGamePCClientInformation", "<new>", (void*) GDGamePCClientInformation_new);
}


void GDGamePCClientInformation_init(GDGamePCClientInformation* this) {
    GDGamePCClientInformation_register();
    GDGamePCClientInformation_staticInit();
        AbeClientInformation_init(&this->base, java_concat(({ void* c23_receiver = (void*) (GDGameSoftwareInfo_getInstance()); ((typeof(&SoftwareInformation_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &SoftwareInformation_getName))(c23_receiver); }), GDGamePCClientInformation_PC_DESC), ({ void* c23_receiver = (void*) (GDGameSoftwareInfo_getInstance()); ((typeof(&SoftwareInformation_getVersion)) java_virtual_method(c23_receiver, "getVersion", "getVersion()", (void*) &SoftwareInformation_getVersion))(c23_receiver); }), java_concat(java_concat(java_concat(({ void* c23_receiver = (void*) (GDGameSoftwareInfo_getInstance()); ((typeof(&SoftwareInformation_getName)) java_virtual_method(c23_receiver, "getName", "getName()", (void*) &SoftwareInformation_getName))(c23_receiver); }), GDGamePCClientInformation_PC_DESC), CommonSeps_getInstance()->SPACE), ({ void* c23_receiver = (void*) (GDGameSoftwareInfo_getInstance()); ((typeof(&SoftwareInformation_getVersion)) java_virtual_method(c23_receiver, "getVersion", "getVersion()", (void*) &SoftwareInformation_getVersion))(c23_receiver); })), ({ void* c23_receiver = (void*) (GDGameSoftwareInfo_getInstance()); ((typeof(&SoftwareInformation_toShortString)) java_virtual_method(c23_receiver, "toShortString", "toShortString()", (void*) &SoftwareInformation_toShortString))(c23_receiver); }));
}

GDGamePCClientInformation* GDGamePCClientInformation_new(void) {
    GDGamePCClientInformation* this = java_object_alloc(sizeof(GDGamePCClientInformation), "GDGamePCClientInformation");
    GDGamePCClientInformation_init(this);
    return this;
}

