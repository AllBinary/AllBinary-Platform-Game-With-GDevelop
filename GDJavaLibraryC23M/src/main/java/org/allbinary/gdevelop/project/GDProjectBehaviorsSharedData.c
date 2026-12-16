// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


GDProjectBehaviorsSharedData* GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA;


void GDProjectBehaviorsSharedData_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData_new(StringUtil_getInstance()->NULL_STRING);
}

void GDProjectBehaviorsSharedData_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDProjectBehaviorsSharedData", nullptr);
}

static void GDProjectBehaviorsSharedData_initFields(GDProjectBehaviorsSharedData* this) {
    
}


void GDProjectBehaviorsSharedData_init(GDProjectBehaviorsSharedData* this, const char* type) {
    GDProjectBehaviorsSharedData_register();
    GDProjectBehaviorsSharedData_staticInit();
    GDProjectBehaviorsSharedData_initFields(this);
        this->type = type;
}

GDProjectBehaviorsSharedData* GDProjectBehaviorsSharedData_new(const char* type) {
    GDProjectBehaviorsSharedData* this = java_object_alloc(sizeof(GDProjectBehaviorsSharedData), "GDProjectBehaviorsSharedData");
    GDProjectBehaviorsSharedData_init(this, type);
    return this;
}

