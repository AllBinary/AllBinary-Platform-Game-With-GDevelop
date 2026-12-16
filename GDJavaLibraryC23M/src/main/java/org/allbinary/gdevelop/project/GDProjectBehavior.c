// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/project/GDProjectBehavior.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


GDProjectBehavior* GDProjectBehavior_NULL_GDBEHAVIOR;


void GDProjectBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDProjectBehavior_NULL_GDBEHAVIOR = GDProjectBehavior_new(StringUtil_getInstance()->NULL_STRING);
}

void GDProjectBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDProjectBehavior", nullptr);
}

static void GDProjectBehavior_initFields(GDProjectBehavior* this) {
    
}


void GDProjectBehavior_init(GDProjectBehavior* this, const char* type) {
    GDProjectBehavior_register();
    GDProjectBehavior_staticInit();
    GDProjectBehavior_initFields(this);
        this->type = type;
}

GDProjectBehavior* GDProjectBehavior_new(const char* type) {
    GDProjectBehavior* this = java_object_alloc(sizeof(GDProjectBehavior), "GDProjectBehavior");
    GDProjectBehavior_init(this, type);
    return this;
}

