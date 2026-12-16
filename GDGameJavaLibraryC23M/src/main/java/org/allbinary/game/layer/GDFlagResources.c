// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDFlagResources.h"
#include "org/allbinary/logic/NullUtil.h"
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif


static void* GDFlagResources_instance;



void GDFlagResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDFlagResources_instance = NullUtil_getInstance()->NULL_OBJECT;
}

void GDFlagResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDFlagResources", "FlagGameResources");
    java_register_method("GDFlagResources", "<new>", (void*) GDFlagResources_new);
}


FlagGameResources* GDFlagResources_getInstance(void) {
    GDFlagResources_staticInit();
        if ((GDFlagResources_staticInit(), GDFlagResources_instance) == NullUtil_getInstance()->NULL_OBJECT) {
            GDFlagResources_instance = GDFlagResources_new();
        }
        return ((GDFlagResources*) (GDFlagResources_staticInit(), GDFlagResources_instance));
}


void GDFlagResources_init(GDFlagResources* this) {
    GDFlagResources_register();
    GDFlagResources_staticInit();
    FlagGameResources_init(&this->base);
        const char* ROOT = "/gd_flag";
        const char* SMALL = "_64_by_64.png";
        const char* MEDIUM = SMALL;
        const char* SIZE_FOUR = SMALL;
        const char* SIZE_FIVE = SMALL;
        const char* SIZE_SIX = SMALL;
        const char** SIZE = ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX }) / sizeof(const char*), (const char*[]){ SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX }));
        BasicGameResources_initMethod((void*) (&this->base), ROOT, SIZE);
        this->base.NAME = "Player Waypoint";
}

GDFlagResources* GDFlagResources_new(void) {
    GDFlagResources* this = java_object_alloc(sizeof(GDFlagResources), "GDFlagResources");
    GDFlagResources_init(this);
    return this;
}

