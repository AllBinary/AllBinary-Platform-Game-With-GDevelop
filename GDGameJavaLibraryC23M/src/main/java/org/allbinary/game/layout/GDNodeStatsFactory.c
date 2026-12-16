// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#include "org/allbinary/logic/string/StringMaker.h"
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallCountGDNodeStats.h")
#include "org/allbinary/game/layout/CallCountGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/CallStackGDNodeStats.h")
#include "org/allbinary/game/layout/CallStackGDNodeStats.h"
#endif


static BaseGDNodeStats* GDNodeStatsFactory_instance;





void GDNodeStatsFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDNodeStatsFactory_instance = BaseGDNodeStats_new();
}

void GDNodeStatsFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDNodeStatsFactory", "BaseGDNodeStats");
    java_register_method("GDNodeStatsFactory", "<new>", (void*) GDNodeStatsFactory_new);
    java_register_method("GDNodeStatsFactory", "reset", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "reset()", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "reset@1", (void*) GDNodeStatsFactory_reset);
    java_register_method("GDNodeStatsFactory", "push", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "push(int|int|)", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "push@3", (void*) GDNodeStatsFactory_push);
    java_register_method("GDNodeStatsFactory", "log", (void*) GDNodeStatsFactory_log);
    java_register_method("GDNodeStatsFactory", "log(StringMaker|Any|)", (void*) GDNodeStatsFactory_log);
    java_register_method("GDNodeStatsFactory", "log@3", (void*) GDNodeStatsFactory_log);
}

static void GDNodeStatsFactory_initFields(GDNodeStatsFactory* this) {
    this->callCountGDNodeStats = CallCountGDNodeStats_new();
    this->callStackGDNodeStats = CallStackGDNodeStats_new();
}

void GDNodeStatsFactory_init(GDNodeStatsFactory* this) {
    GDNodeStatsFactory_register();
    GDNodeStatsFactory_staticInit();
    BaseGDNodeStats_init(&this->base);
    GDNodeStatsFactory_initFields(this);
}

GDNodeStatsFactory* GDNodeStatsFactory_new(void) {
    GDNodeStatsFactory* this = java_object_alloc(sizeof(GDNodeStatsFactory), "GDNodeStatsFactory");
    GDNodeStatsFactory_init(this);
    return this;
}


BaseGDNodeStats* GDNodeStatsFactory_getInstance(void) {
    GDNodeStatsFactory_staticInit();
        return (GDNodeStatsFactory_staticInit(), GDNodeStatsFactory_instance);
}


void GDNodeStatsFactory_reset(GDNodeStatsFactory* this) {
        ({ void* c23_receiver = (void*) (this->callCountGDNodeStats); ((typeof(&CallCountGDNodeStats_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &CallCountGDNodeStats_reset))(c23_receiver); });
        ({ void* c23_receiver = (void*) (this->callStackGDNodeStats); ((typeof(&CallStackGDNodeStats_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &CallStackGDNodeStats_reset))(c23_receiver); });
}


void GDNodeStatsFactory_push(GDNodeStatsFactory* this, int32_t index, int32_t name) {
        ({ void* c23_receiver = (void*) (this->callCountGDNodeStats); ((typeof(&CallCountGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &CallCountGDNodeStats_push))(c23_receiver, index, name); });
        ({ void* c23_receiver = (void*) (this->callStackGDNodeStats); ((typeof(&CallStackGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &CallStackGDNodeStats_push))(c23_receiver, index, name); });
}


void GDNodeStatsFactory_log(GDNodeStatsFactory* this, StringMaker* stringBuilder, void* anyType) {
        ({ void* c23_receiver = (void*) (this->callCountGDNodeStats); ((typeof(&CallCountGDNodeStats_log)) java_virtual_method(c23_receiver, "log", "log(StringMaker|)", (void*) &CallCountGDNodeStats_log))(c23_receiver, stringBuilder); });
        ({ void* c23_receiver = (void*) (this->callStackGDNodeStats); ((typeof(&CallStackGDNodeStats_log)) java_virtual_method(c23_receiver, "log", "log(StringMaker|Any|)", (void*) &CallStackGDNodeStats_log))(c23_receiver, stringBuilder, anyType); });
}

