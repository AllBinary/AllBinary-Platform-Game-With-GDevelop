// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
#include "org/allbinary/gdevelop/project/GDProjectBehavior.h"
#include "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


static GDPlatformExtension* GDPlatformExtension_instance;



void GDPlatformExtension_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDPlatformExtension_instance = GDPlatformExtension_new();
}

void GDPlatformExtension_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDPlatformExtension", "GDBehaviorMetadata");
    java_register_method("GDPlatformExtension", "<new>", (void*) GDPlatformExtension_new);
}

static void GDPlatformExtension_initFields(GDPlatformExtension* this) {
    this->NAMESPACE_SEP = "::";
}


GDPlatformExtension* GDPlatformExtension_getInstance(void) {
    GDPlatformExtension_staticInit();
        return (GDPlatformExtension_staticInit(), GDPlatformExtension_instance);
}


void GDPlatformExtension_init(GDPlatformExtension* this) {
    GDPlatformExtension_register();
    GDPlatformExtension_staticInit();
        GDBehaviorMetadata_init(&this->base, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, StringUtil_getInstance()->EMPTY_STRING, (GDProjectBehavior_staticInit(), GDProjectBehavior_NULL_GDBEHAVIOR), (GDProjectBehaviorsSharedData_staticInit(), GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA));
        GDPlatformExtension_initFields(this);
}

GDPlatformExtension* GDPlatformExtension_new(void) {
    GDPlatformExtension* this = java_object_alloc(sizeof(GDPlatformExtension), "GDPlatformExtension");
    GDPlatformExtension_init(this);
    return this;
}

